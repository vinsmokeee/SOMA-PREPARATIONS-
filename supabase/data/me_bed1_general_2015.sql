-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ད་རིས་ནངས་པ་གི་ གནས་སྟངས་ལུ་བལྟཝ་ད་ ཤེས་ཡོན་གྱི་སྤུས་ཚད་འདི་ གནམ་མེད་ས་མེད་ལེགས་ཤོམ་ཅིག་ མེད་པའི་སྐོར་ལས་ བཤདཔ་ཨིན་པས། ཁྱོད་རའི་ བསམ་འཆར་ལས་འབད་བ་ཅིན་ ག་ཅི་བཟུམ་ཅིག་ འཆརཝ་མས་གོ?', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ཤེས་ཡོན་གྱི་ སྤུས་ཚད་ ཟེར་མི་འདི་ སློབ་ཕྲུག་གིས་ ཡིག་རྒྱུགས་ནང་ སྐུགས་ ལེགས་ཤོམ་ ལེན་ནི་ཁོ་ར་མེན་པར་ ཤེས་ཚད་ ལག་རྩལ་དང་ ཀུན་སྤྱོད་ བཟང་པོ་ ཡོད་མི་ཅིག་ ཨིན། ད་རེས་ ཕ་མ་དང་ ལས་འཛིན་ལ་ལུ་གིས་ སློབ་རིམ་མཐར་འཁྱོལ་མི་ཚུ་གི་ ཁ་སྐད་ ཡིག་བྲིས་དང་ ལཱ་ཤེས་ ཉུང་ཟེར་ བཤདཔ་ཨིན།
ང་གི་བསམ་འཆར། ༡. སློབ་ཁང་ རེ་ནང་ སློབ་ཕྲུག་ མང་དྲགས་ཏེ་ སློབ་དཔོན་གྱིས་ རེ་རེ་ལུ་ དོ་སྣང་ བཏང་མ་ཚུགས། ༢. སློབ་དཔོན་ལུ་ སློབ་སྟོན་མ་ཚད་ ལཱ་འགན་ གཞན་ ལེ་ཤ་ཡོད། ༣. སློབ་སྦྱོང་འདི་ ཡིག་རྒྱུགས་ལུ་ གཙོ་བོར་བཏོན་ཏེ་ བློ་ལུ་གཟུང་ནི་ཁོ་ར་ འབདཝ་ཨིན། ༤. ཕ་མ་ལ་ལུ་གིས་ ཁྱིམ་ནང་ རྒྱབ་སྐྱོར་ མ་འབད། ༥. ཐག་རིང་ས་ཁོངས་ཀྱི་ སློབ་གྲྭ་ཚུ་ནང་ ཅ་ཆས་དང་ དཔེ་མཛོད་ མ་ལངམ། ཨིན་རུང་ ལེགས་ཤོམ་ཡོད་སའི་ ཐད་ཚུ་ཡང་ ཡོད། དཔེར་ན་ སློབ་གྲྭ་ ཐོབ་ཚད་ ཡར་སེང་ཡོདཔ་དང་ ཡི་གུ་ཤེས་ཚད་ ཡར་འཕར་ཡོད།
ཐབས་ལམ། སློབ་དཔོན་ལུ་ སྦྱོང་བརྡར་ཐེངས་ཐེངས་ བྱིན་ནི། སློབ་སྟོན་ཐབས་ཤེས་ གསརཔ་ (ལག་ལེན། འཕྲུལ་རིག) ལག་ལེན་འཐབ་ནི། ཕ་མ་དང་ མི་སྡེ་ མཉམ་འབྲེལ་ འབད་ནི། དབྱེ་ཞིབ་ཀྱི་ ལམ་ལུགས་ ལེགས་བཅོས་ འབད་ནི།
མཇུག་བསྡུ། ཤེས་ཡོན་གྱི་ སྤུས་ཚད་ ཡར་དྲག་གཏང་ནི་འདི་ སློབ་དཔོན་ ཕ་མ་ སློབ་ཕྲུག་དང་ གཞུང་ ག་ར་གི་ འགན་ཁུར་ ཨིན།', null, '[{"point": "མགོ་བཙུགས། ཤེས་ཡོན་གྱི་ སྤུས་ཚད་ ཟེར་མི་ (སློབ་ཕྲུག་གི་ ཤེས་ཚད། ལག་རྩལ། ཀུན་སྤྱོད) དང་ ད་རེས་ཀྱི་ བློ་གཏམ།", "marks": 4}, {"point": "ཁྱོད་རའི་ བསམ་འཆར་ ཁུངས་དང་བཅས་ - རྒྱུ་རྐྱེན་ ༤-༥ (སློབ་ཕྲུག་ མང་དྲགས་པ། སློབ་དཔོན་ ཉུང་བ་དང་ ལཱ་འགན་ལྕི་བ། ཡིག་རྒྱུགས་ལུ་ གཙོ་བོར་བཏོན་པ། ཕ་མའི་ རྒྱབ་སྐྱོར་ ཉུང་བ། ཅ་ཆས་དང་ སློབ་ཁང་ མ་ལངམ) དང་ ལེགས་ཤོམ་ཡོད་སའི་ ཐད་ཚུ།", "marks": 15}, {"point": "ཐབས་ལམ་ (སློབ་དཔོན་གྱི་ སྦྱོང་བརྡར། སློབ་སྟོན་ཐབས་ཤེས་ གསརཔ། ཕ་མ་དང་ མི་སྡེའི་ མཉམ་འབྲེལ། དབྱེ་ཞིབ་ ལེགས་བཅོས)", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་ཏེ་འབད་རུང་ ལོ་གཅིག་བ་ལོ་གཅིག་ ན་གཞོན་གཡོག་མ་འཐོབ་མི་ མང་སུ་མང་སུ་ འཐོནམ་ཨིན་པས། དཀའ་ངལ་འདི་བསལ་ནི་གི་དོན་ལུ་ ཐབས་ལམ་ག་ཅི་ར་བཏོན་དགོཔ་འདུག? བསམ་འཆར་བཀོད།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ལོ་ལྟར་ མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ ཡར་སེང་འགྱོ་རུང་ ཞི་གཡོག་དང་ ལས་འཛིན་ཚུ་ནང་ ལཱ་གི་ གོ་སྐབས་ ཉུང་བའི་ཁར་ ན་གཞོན་ ལེ་ཤ་ ལཱ་མེད་སྦེ་ ལུསཔ་ཨིན། འདི་གིས་ ཕ་མ་ལུ་ ལྕི་བ་དང་ མི་སྡེ་ནང་ དཀའ་ངལ་ (ཆང་ སྨྱོ་རྫས་ ཉེས་འགེལ) བཟོཝ་ཨིན།
ཐབས་ལམ། ༡. སྒེར་སྡེ་དང་ ཚོང་ལཱ་ ཡར་དྲག་གཏང་སྟེ་ ལཱ་གི་ གོ་སྐབས་ གསརཔ་ བཟོ་ནི། ༢. ན་གཞོན་ཚུ་ལུ་ ལག་རྩལ་དང་ བཟོ་རིག་གི་ སྦྱོང་བརྡར་ བྱིན་ནི། ༣. རང་ལཱ་ འགོ་བཙུགས་མི་ལུ་ བུན་དངུལ་དང་ རྒྱབ་སྐྱོར། ༤. སོ་ནམ་ཡང་ བཟོ་ཚོང་ཅིག་སྦེ་ ཁེ་ཕན་ཡོདཔ་ བཟོ་ནི། ༥. སློབ་གྲྭ་ལས་ར་ ལཱ་གི་ དགོས་མཁོ་དང་འཁྲིལ་བའི་ སློབ་ཚན་ བྱིན་ནི།
འགན་ཁུར། ན་གཞོན་ཚུ་གིས་ ཞི་གཡོག་ཁོ་ར་ མ་སྒུག་པར་ ལཱ་ཆ་མཉམ་ལུ་ བརྩི་མཐོང་ བསྐྱེད་དེ་ རང་མགོ་རང་འདྲོངས་ འབད་དགོ། ཕ་མ་དང་ མི་སྡེ་གིས་ རྒྱབ་སྐྱོར་ འབད་དགོ།
མཇུག་བསྡུ། གཞུང་ སྒེར་སྡེ་ ན་གཞོན་ ག་ར་ མཉམ་འབྲེལ་ འབད་བ་ཅིན་ དཀའ་ངལ་འདི་ མར་ཕབ་ འབད་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། ན་གཞོན་ ལཱ་མེད་ཀྱི་ གནས་སྟངས་ (ལོ་ལྟར་ མཐར་འཁྱོལ་མི་ ཡར་སེང་ ཞི་གཡོག་གི་ གོ་སྐབས་ ཉུང་བ)།", "marks": 4}, {"point": "ཐབས་ལམ་ ༤-༥ ཁུངས་དང་བཅས་ (སྒེར་སྡེ་དང་ རང་ལཱ་ ཡར་དྲག། ལག་རྩལ་ སྦྱོང་བརྡར། སོ་ནམ་དང་ ཚོང་ལཱ་ལུ་ རྒྱབ་སྐྱོར། ཤེས་ཡོན་དང་ ལཱ་གི་ དགོས་མཁོ་ མཐུན་སྒྲིག། ན་གཞོན་གྱི་ བློ་ཁ་ - ལཱ་ཆ་མཉམ་ལུ་ བརྩི་མཐོང)", "marks": 15}, {"point": "ན་གཞོན་ རང་སོའི་ འགན་ཁུར་དང་ ཕ་མ་ མི་སྡེའི་ རྒྱབ་སྐྱོར།", "marks": 6}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ འི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

a) མིང་དང་ བྱ་ཚིག་གི་ ཁྱད་པར་བྲིས། (2 marks)', 'a) མིང་འདི་ མི་ སེམས་ཅན་ དངོས་པོ་ ས་གནས་ ལ་སོགས་པའི་ མིང་ སྟོན་མི་ཚིག་ ཨིན། དཔེ། སློབ་གྲྭ། པདྨ། ཀ་དཔེ། བྱ་ཚིག་འདི་ བྱ་བ་ ཡང་ན་ ལཱ་ འབད་མི་ ཡང་ན་ གནས་སྟངས་ སྟོན་མི་ཚིག་ཨིནམ་ལས་ འདས་པ་ ད་ལྟ་བ་ མ་འོངས་པ་ ཟེར་ དུས་གསུམ་ལུ་ འགྱུར་བ་ ཡོདཔ་ཨིན། དཔེ། འགྱོ། བྲི། བཟའ།', null, '[{"point": "མིང་ - མི་ དངོས་པོ་ ས་གནས་ཀྱི་ མིང་ (དཔེ། སློབ་གྲྭ)། བྱ་ཚིག་ - བྱ་བ་ / ལཱ་ སྟོན་མི་ དུས་གསུམ་ལུ་ འགྱུར་བ་ཡོད་མི་ (དཔེ། འགྱོ། བྲི)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b) and c) are new: the real b) (non-agentive form of དཀྲུམ) could not be confirmed and the real c) (particles of comparison) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ འི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

b) (New question) བཏོན། བཀང་། གཅད། ཟེར་མི་ བྱ་ཚིག་འདི་ཚུ་ བྱེད་མེད་ལས་ཚིག་ལུ་ སྒྱུར་བཅོས་འབད། (2 marks)', 'b) བཏོན་ - ཐོན། (DDC p.366) བཀང་ - གང་། (p.104) གཅད་ - ཆད། (p.246) བྱེད་མེད་ལས་ཚིག་ནང་ བྱེད་པ་པོ་ མེད་པར་ བྱ་བ་ རང་བཞིན་གྱིས་ འབྱུང་མི་ སྟོནམ་ཨིན། དཔེ། ཆུ་ གང་ཡི། ཐག་པ་ ཆད་ཡི།', null, '[{"point": "བཏོན་ - ཐོན། བཀང་ - གང་། གཅད་ - ཆད། (༣ ཆ་ར་ ༢། ༢ ཕོག་ན་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b) and c) are new: the real b) (non-agentive form of དཀྲུམ) could not be confirmed and the real c) (particles of comparison) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ འི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

c) (New question) གྱངས་ཁ་ ༢༥ དང་ ༡༠༠ ཚུ་ ཡི་གུའི་ཐོག་ལས་ (ཚིག་ཐོག་ལུ་) བྲིས། (2 marks)', 'c) ༢༥ - རྩ་ལྔ་ (ཡང་ན་ ཉེར་ལྔ)། ༡༠༠ - གཅིག་བརྒྱ་ (ཡང་ན་ བརྒྱ་ཐམ་པ)། (Grammar of Dzongkha p.131, 134, 137)', null, '[{"point": "༢༥ - རྩ་ལྔ་ (ཡང་ན་ ཉེར་ལྔ)", "marks": 1}, {"point": "༡༠༠ - གཅིག་བརྒྱ་ (ཡང་ན་ བརྒྱ་ཐམ་པ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b) and c) are new: the real b) (non-agentive form of དཀྲུམ) could not be confirmed and the real c) (particles of comparison) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ འི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

d) ལྟ། འབྲི། སྒྲུབ། སྤང་། ཟེར་བའི་ ད་ལྟ་བའི་ཚིག་ཚུ་ འདས་ཚིག་ལུ་སྒྱུར་བཅོས་རྐྱབ། (2 marks)', 'd) ལྟ་ - བལྟ། (DDC p.345) འབྲི་ - བྲིས། སྒྲུབ་ - བསྒྲུབས། (DDC p.690) སྤང་ - སྤངས། (DDC p.536)', null, '[{"point": "ལྟ་ - བལྟ། འབྲི་ - བྲིས།", "marks": 1}, {"point": "སྒྲུབ་ - བསྒྲུབས། སྤང་ - སྤངས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b) and c) are new: the real b) (non-agentive form of དཀྲུམ) could not be confirmed and the real c) (particles of comparison) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་༥ འི་ལན་བྲིས། (སྐུགས་༢x༥=༡༠)

e) ཡེ་ཤེས་རྡོ་རྗེ་གིས་ ཚོན་ གཏང་དེས། ཟེར་བའི་རྗོད་ཚིག་ནང་། ༡. བྱེད་སྒྲ། ༢. བྱ་ཚིག། ༣. བྱ་བའི་ཡུལ་/ལས། ༤. བྱེད་པ་པོ་/བརྗོད་དོན་གཙོ་བོ། ག་ཅི་འདི་ཨིན་ན? དབྱེ་བ་ཕྱེས། (2 marks)', 'e) ༡. བྱེད་སྒྲ་ - གིས། ༢. བྱ་ཚིག་ - གཏང་དེས་ (ཚོན་གཏང་ནི)། ༣. བྱ་བའི་ཡུལ་ / ལས་ - ཚོན། ༤. བྱེད་པ་པོ་ / བརྗོད་དོན་གཙོ་བོ་ - ཡེ་ཤེས་རྡོ་རྗེ།', null, '[{"point": "བྱེད་སྒྲ་ - གིས། བྱ་ཚིག་ - གཏང་དེས་ (གཏང)།", "marks": 1}, {"point": "བྱ་བའི་ཡུལ་ / ལས་ - ཚོན། བྱེད་པ་པོ་ - ཡེ་ཤེས་རྡོ་རྗེ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts b) and c) are new: the real b) (non-agentive form of དཀྲུམ) could not be confirmed and the real c) (particles of comparison) repeats the 2020 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིང་མཐའ་ ཟེར་མི་འདི་', null, 'མིང་མཐའ་ (པ་ པོ་ བ་ བོ་ མ་ མོ་ ལ་སོགས་པ) འདི་ མིང་ཅིག་ ཆ་ཚང་སྦེ་ འགྲུབ་ནིའི་དོན་ལུ་ མཇུག་ལུ་ སྦྱར་མི་ ཆ་རོགས་ཨིན། དཔེ། ཤེས་ + པ = ཤེས་པ། བུ་ + མོ = བུམོ། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིག་འགྲུབ་ནི་གི་དོན་ལུ་ ཚིག་གི་ཆ་རོགས་ཅིག་ལུ་སླབ་ཨིན།', false, 1), ('B', 'མིང་དང་ཚིག་ གཅིག་ཁར་ སྦྱར་ནིའི་ཚིག་གི་ཆ་རོགས་ཅིག་ལུ་སླབ་ཨིན།', false, 2), ('C', 'མིང་དང་མིང་ གཅིག་ཁར་ སྦྱར་ནིའི་ཚིག་གི་ཆ་རོགས་ཅིག་ལུ་སླབ་ཨིན།', false, 3), ('D', 'མིང་འགྲུབ་ནི་གི་དོན་ལུ་ ཚིག་གི་ཆ་རོགས་ཅིག་ལུ་སླབ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'པད་མ་ ---- ཨ་ལོ་སྔུ་དེས། ཟེར་བའི་ས་སྟོང་ནང་', null, 'པད་མ་ ཨ་ལོ་ སྔུ་ (ངུ་བཅུག) མི་ བྱེད་པ་པོ་ཨིནམ་ལས་ བྱེད་སྒྲ་ དགོ། མཐའ་མ་ མ་ ལུ་ གྱིས་ འཐོབ། (Grammar of Dzongkha p.103, 169: གྱིས after ན མ ར ལ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གིས་ འཐོབ།', false, 1), ('B', 'གྱི་ འཐོབ།', false, 2), ('C', 'གྱིས་ འཐོབ།', true, 3), ('D', 'གི་ འཐོབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཀར། ཟེར་མི་ཚིག་འདི་གིས་ རྗོད་ཚིག་ནང་ བྱ་ཚིག་འབད་འཇུག་ཡོདཔ།', null, 'ཤ་དཀར་བས་ - དཀར་ འདི་ རྗོད་ཚིག་གི་ བྱ་ཚིག་ (ཚིག་མཇུག) སྦེ་ འཇུགཔ་ཨིན། ཀ་ནང་ ཁྱད་ཚིག (དཀརཔོ)། ཁ་ནང་ བྱ་ཚིག་ ལྷོད་ ཨིན་ (མགུ་དཀར་ - མིང)། ག་ནང་ མིང་ (དཀར་ནག)། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Key ང chosen by Claude: in ཁ the verb is ལྷོད; a Dzongkha teacher should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པད་མ་བཟང་མོ་ཤ་དཀར་བས།', true, 1), ('B', 'དཀར་ནག་གཉིས་འདུག།', false, 2), ('C', 'རྟ་དཀརཔོ་འདུག།', false, 3), ('D', 'མགུ་དཀར་ལྷོད་ནུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་༡x༥=༥)

a) ཞབས་ཁྲ་ཅིག་ལས་ཚིག། ངེ་གི་མིག་ཁར་ལུ། ཟེར་འཐོན་ནི་འདུག། ཚིག་འདི་ནང་ སྐྱོན་ ག་ཅི་འདུག་ག? (1 mark)', 'a) ཁར་ དང་ ལུ་ གཉིས་ཆ་ར་ ལ་དོན་ (གནས་གཞི) སྟོན་མི་ ཕྲད་ཨིནམ་ལས་ གཅིག་ཁར་ བཙུགས་མི་འདི་ ཚིག་ལྷག་ ཨིན། ངེ་གི་མིག་ཁར། ཡང་ན་ ངེ་གི་མིག་ལུ། ཟེར་ བྲི་དགོ། (Claude''s answer: check)', null, '[{"point": "ཁར་ དང་ ལུ་ གཉིས་ཆ་ར་ ལ་དོན་གྱི་ཕྲད་ཨིནམ་ལས་ ཚིག་ལྷག་ (ཟློས་པ) ཡོད། ངེ་གི་མིག་ཁར། ཡང་ན་ ངེ་གི་མིག་ལུ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Parts b), c) and d) are new: the real b) (གཅིག as a verb), c) (causative of བུད) and d) (ཆི ད སོ) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་༡x༥=༥)

b) (New question) ཞེ་ས་བྲིས། མིག་ཏོ། རྣམ་ཅོ། (1 mark)', 'b) མིག་ཏོ་ - སྤྱན། (DDC p.684) རྣམ་ཅོ་ - སྙན། (DDC p.309)', null, '[{"point": "མིག་ཏོ་ - སྤྱན། རྣམ་ཅོ་ - སྙན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Parts b), c) and d) are new: the real b) (གཅིག as a verb), c) (causative of བུད) and d) (ཆི ད སོ) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་༡x༥=༥)

c) (New question) བཙུགས། ཟེར་མི་ བྱ་ཚིག་གི་ ལྡོག་ཟླ་ (ཟློག་ཚིག) བྲིས་ཏེ་ རྗོད་ཚིག་ཅིག་བཟོ། (1 mark)', 'c) བཙུགས་ - བཏོན། (DDC p.727) དཔེ། སྡོང་པོ་ བཙུགས་ཡི། / ཕད་ཅུང་ནང་ལས་ དེབ་ བཏོན་ཡི།', null, '[{"point": "བཙུགས་ - བཏོན། རྗོད་ཚིག་ ཅོག་འཐདཔ་ཅིག།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Parts b), c) and d) are new: the real b) (གཅིག as a verb), c) (causative of བུད) and d) (ཆི ད སོ) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་༡x༥=༥)

d) (New question) དགག་ཚིག་གི་ཕྲད་ མ་ དང་ མི་ བཙུགས་ཏེ་ རྗོད་ཚིག་རེ་བཟོ། (1 mark)', 'd) མ་ - ཁོ་ ཁ་ཙ་ སློབ་གྲྭ་ལུ་ མ་འགྱོ། མི་ - ང་ ཤ་ མི་ཟ། (Grammar of Dzongkha p.176-178)', null, '[{"point": "མ་ (འདས་པ) དང་ མི་ (ད་ལྟ་བ / མ་འོངས་པ) རྗོད་ཚིག་ རེ་རེ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Parts b), c) and d) are new: the real b) (གཅིག as a verb), c) (causative of བུད) and d) (ཆི ད སོ) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་༡x༥=༥)

e) གཅུ། ཟེར་མི་གི་ དོན་དག་མནོ་བསམ་བཏང་སྟེ་ རྗོད་ཚིག་ཅིག་བཟོ། (1 mark)', 'e) ལྡེ་མིག་ གཡས་ཁ་ཐུག་ལུ་ གཅུ་སྟེ་ སྒོ་ ཕྱེ་ཡི། (གཅུ་ - twist, screw: DDC p.231)', null, '[{"point": "གཅུ་ - འཁྱིལ་ནི་ / ཕར་ཚུར་ བསྒྱིར་ནི་ གི་ དོན་དང་མཐུན་པའི་ རྗོད་ཚིག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Parts b), c) and d) are new: the real b) (གཅིག as a verb), c) (causative of བུད) and d) (ཆི ད སོ) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ (ཀ་ཁ་ག་ང་) གི་ལན་བྲི་དགོཔ་ཨིན།

རི་ཕག།
(ཡིག་རྒྱུགས་འདི། འབྲུག་གི་འོ་འཐུང་སེམས་ཅན་གྱི་ལམ་སྟོན་ལག་དེབ་ལས་ འདྲ་ཕབ་ཡོད།)

༈ འབྲུག་གི་ ས་གནས་ཆ་མཉམ་གྱི་ནང་ མཐོང་སྲོལ་ཡོད་མི་ རི་ཕག་འདི་ རྒྱལ་ཁབ་ཀྱི་ས་གནས་ཁག་སོ་སོའི་ནང་ ལོ་ཐོག་ལུ་ གནོདཔ་བཀལ་ནི་དང་། མི་སེར་ཚུ་ལུ་ མི་སྡེའི་དཔལ་འབྱོར་གྱི་ གྱོང་རྒུད་གཏང་བའི་བྱ་སྤྱོད་ལུ་བརྟེན་ ལོ་ཐོག་ལུ་གནོདཔ་བཀལ་མི་སེམས་ཅན་ཅིག་ལུ་ ངོས་འཛིན་འབདཝ་ཨིན། འབྲུག་ལུ་ཡོད་མི་ རི་ཕག་དེ་ ཨིའུ་རེ་སི་ཡཱན་ རི་ཕག་དང་སྒོ་ཁའི་ཕགཔ་གཉིས་སླ་སྲེ་གི་ རིགས་རྒྱུད་ཨིན། འདི་ལུ་ རྣམ་ཅོ་སྦོམ་འབད་ཡོད་མི་ཚུ་ རྩེ་འགྱུར་ཅནམ་དང་ གདོང་ཕྱོགས་ལུ་འབད་ སྐྱེས་ཡོདཔ་མ་ཚད་ སྤུ་སྟུག་དྲགས་འབད་འོངམ་ཨིན། མིག་ཏོ་ཚུ་ཆུང་ཀུ་འབད་ཡོདཔ་ལས་ ལེགས་ཤོམ་འབད་ མཐོང་མ་ཚུགསཔ་ཨིན།

འདི་གི་སྤུ་མདོག་ སྐྱ་ཐལ་ཐལ་འབད་ཡོདཔ་མ་ཚད་ གཟུགས་ཆ་མཉམ་ལུ་གནགཔོ་དང་ རྒྱ་སྨུག་འབད་ཡོད་མི་ ཟེ་སྤུ་སྲ་ཀྲག་ཀྲ་གིས་ཁྱབ་སྟེ་ཡོདཔ་ལས་ འདི་ཚུ་ ལྟག་ཀོ་དང་ ཕྱག་ལྟག་ཚུ་ལུ་ ཟེ་ཏོ་ བཟུམ་ཡར་ལོངས་སྦེ་ འོངམ་ཨིན། ཕག་ཅུང་ཚུ་ལུ་སྤུ་མདོག་སྐྱ་ཐལ་ཐལ་ འཚམས་ཡོད་མི་ཚུ་ གཟུགས་ཀྱི་རྩིབས་ལོགས་ གཡས་དང་གཡོན་ལས་ སྤུའི་ཐིག་ཁྲ་གསུམ་དང་ ཡང་ན་ བཞི་དང་བཅས་ གསལ་རིལ་རི་འབད་སྐྱེ་དོ་ཡོདཔ་ལས་ ཕྱུག་གུ་དེ་ ཟླ་༤-༥ ལངམ་ད་ ཐིག་ཁྲ་འདི་ ཡལ་འགྱོཝ་ཨིན།

ཡ་མཆུའི་མཆེཝ་ཚུ་དང་པ་ར་ ཁ་ཡར་བལྟ་ སྐྱེས་པའི་ཤུལ་ལུ་ ཕྱི་ཁ་ཐུག་ལུ་སྐྱེས་སྦེ་ མཆེཝ་རྣོས་ཁིག་ཁི་ལུ་འགྱུརཝ་ཨིན། འདི་ཚུ་ཉེན་ཁ་ཅན་གྱི་ ཁ་གནོན་ཅིག་ཨིནམ་ལས་ ཕོ་ཚུ་གིས་ སྲུང་སྐྱོབ་དང་དོ་འགྲན་གྱི་དོན་ལུ་ ལག་ལེན་འཐབ་ཨིན། ཕགཔ་ཚུ་ རྩི་ཤིང་དང་ ཤ་ཁྲག་ གཉིས་ཆ་ར་ལུ་བརྟེན་ འཚོ་མི་སེམས་ཅན་ཅིག་ཨིནམ་ལས། སེམས་ཅན་གྱི་ཤ་རུལ་རུལཝ་དང་ ཤིང་འབྲས་ འབྲུ་སྣ་ སོན་རིགས་པགས་ཀོ་ སྲ་ཀྲག་ཡོད་མི་དང་། ཤིང་འབྲས་ཨེ་ཀཱོན། དེ་ལས་ ས་འོག་གི་རྩི་ཤིང་ ར་ཏོ་དང་ རྩ་རྡོག་ཚུ་བཟའཝ་ཨིན།

རི་ཕག་ཚུ་ཤ་གཟན་ཅན་གྱི་ སེམས་ཅན་ སྟག་ གཟིག་ སྤྱང་ཁྱི་ཚུ་གིས་ བཟའཝ་ཨིན། རི་ཕག་ཚུ་གིས་ མོན་བྱཱ་དང་ ཀེ་བ་དེ་ལས་ གེ་ཟ་དང་ དཀར་ ནག་ཚུ་ལུ་ གནོདཔ་སྦོམ་འབད་ བཀལ་ཡོདཔ་ལས་ མི་སེར་ཚུ་ལུ་དཀའ་སྡུག་བྱིན་མི་ སེམས་ཅན་གཙོ་བོ་ཅིག་འབད་ བརྩིཝ་ཨིན། ཕྱོགས་གཅིག་ལས་ འབད་བ་ཅིན་ རི་ཕག་ཚུ་གིས་ ལོ་ཐོག་ལུ་གནོདཔ་བཀལ་མི་ སྲོག་ཆགས་ བྱི་ཙི་དང་ འབུཔ་གྱངས་ཁ་མེདཔ་ཅིག་ འཇོམས་གཏང་དོ་ཡོདཔ་ལས་ ཕན་ཐོགས་ཡང་ཡོདཔ་མ་ཚད་ ནགས་ཤིང་གི་སོན་ཚུ་ ཁྱབ་སྤེལ་ལུ་ཡང་ ཕན་ཐོགས་སྦོམ་ཡོད་མི་ཅིག་ཨིན།

ཕགཔ་གི་རིགས་འདི་ གནམ་མེད་ས་མེད་གསལ་དྲགས་ཡོདཔ་ལས་ ང་བཅས་ཀྱིས་ མཐོང་ཚུགས་པར་ལཱ་ཁག་ཡོད། རི་ཕག་ཚུ་ཉིན་མར་ཁུ་སིམ་སིམ་འབད་སྡོད་མི་དང་། ནུབ་མོ་དང་ དྲོ་པ་ཧ་སག་ལས་ འགྲོ་འགྲུལ་འབད་མི་ཅིག་ཨིན། རི་ཕག་ཚུ་གིས་ནུབ་མོ་ཅིག་ལུ་ བཟའ་བཏུབ་ག་ཅི་ཡོདཔ་ཅིག་བསློངས་ཏེ་ ཐག་རིང་ས་ལུ་འགྲོ་འགྲུལ་འབད་འོང་། རི་ཕག་ཚུ་ སྤུ་སྲབ་འཕྲོས་འཕྲོས་ལས་ མེདཔ་ལས། ཉི་མའི་ཚ་དྲོད་བཟེད་མ་ཚུགས་པར་ ཉི་མའི་ཚ་དྲོད་དང་ གནོད་འཚེ་ཅན་གྱི་སེམས་ཅན་ཚུ་ལས་ སྲུང་ཐབས་ལུ་ ཉིན་མར་ནགས་ཚལ་སྟུགས་དྲགས་དང་ འདམ་ཚང་ནང་སྡོདཔ་ཨིན།

ཕོ་ཚུ་འདོད་སྤྱོད་ཀྱི་དུས་ཚོད་ལུ་ མ་གཏོགས་ མང་ཤོས་ཅིག་ར་ གཅིག་རྐྱང་འབད་སྡོད་ཡོདཔ་ཨིན། རེས་ཚེ་སྐབས་ ཕོ་གཞན་དང་ ཡང་ན་ མོ་གཅིག་དང་ ཡང་ན་ གཉིས་དང་སྦྲགས་ཏེ་འོངམ་ཨིན། རི་ཕག་གི་ཁྱུ་སྦོམ་ཤོས་ནང་ ཕགཔ་མོ་དང་ ཕག་ཅུང་དེ་ལས་ གཞོན་ཅུང་༢༠-༤༠ གི་རྩིས་གཅིག་ཁར་འོངམ་ཨིན། རི་ཕག་ཚུ་ལུ་ སྐད་རྐྱབ་ཐངས་མ་འདྲཝ་ ལེ་ཤ་ཡོདཔ་ལས་ འདྲོག་སྣང་མེད་པའི་གྲལ་རིམ་དང་བཅས་ སྒྲ་གདངས་ཅོག་འཐདཔ་འབད་ སྐད་རྐྱབ་རྐྱབ་སར་སྡོད་འོང་།

ཁོང་གི་ གཟུགས་ཁའི་དྲིམ་ ཁག་དྲགས་ཡོད་མི་ལུ་བརྟེན་ དྲིམ་ཧུམ་སྟེ་ སྡེ་ཚན་གཅིག་ཁར་ སྡོད་ཚུགསཔ་ཨིན། སྡེ་ཚན་འབད་ ལྟོ་འཚོལ་བཟའ་བའི་སྐབས་ལུ་ ལྷ་པའི་སྐད་ཧན་ཏོང་ཏོ་འབད་ རྐྱབ་སྟེ་ གཅིག་གིས་གཅིག་ལུ་ འབྲེལ་བ་འབད་དོ་ཡོདཔ་དང་། ཁོང་ལུ་གནོད་རྐྱེན་འབྱུང་པའི་སྐབས་ལུ་ ལྷ་པའི་སྐད་མགྱོགས་དྲགས་རྐྱབ་ནི་དང་ ཡང་ན་ ཕགཔ་ཕོ་རྒན་ཤོས་ཚུ་གིས་ འཇིགས་སྐུལ་དང་ མཆེཝ་གིས་ ཙིགཔ་ཟ་བའི་རྣམ་འགྱུར་ཚུ་ སྟོནམ་ཨིན། ཁོང་ལུ་ དྲིམ་གི་ ཚོར་བ་གསལ་དྲགས་ཡོད་རུང་ གོ་ཐོས་ཀྱི་ཚོར་བ་ལེགས་ཤོམ་མེད། ཕགཔ་འདི་ཚུ་ རིགས་རྒྱུད་རྒྱ་ཆེཝ་འབད་ སྤེལ་ཚུགས་མི་ཨིནམ་ལས་ འདོད་སྤྱོད་ཀྱི་དུས་ཚོད་མེདཔ་ཨིན་ནོ།།

(ཀ) ༡. ཕགཔ་འདི་ གནོདཔ་བཀལ་མི་སེམས་ཅན་ཅིག་ལུ་ ངོས་འཛིན་འབད་དགོ་པའི་ ཁུངས་ག་ཅི་ཨིན་པས། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ རི་ཕག་འདི་གིས་ མོན་བྱཱ་ ཀེ་བ་ གེ་ཟ་ དཀར་ ནག་ ལ་སོགས་པའི་ ལོ་ཐོག་ལུ་ གནོདཔ་སྦོམ་ བཀལཝ་ལས་ མི་སེར་ཚུ་ལུ་ དཔལ་འབྱོར་གྱི་ གྱོང་རྒུད་དང་ དཀའ་སྡུག་ བྱིནམ་ཨིན། དེ་འབདཝ་ལས་ གནོདཔ་བཀལ་མི་ སེམས་ཅན་ གཙོ་བོ་ཅིག་སྦེ་ ངོས་འཛིན་འབདཝ་ཨིན།', null, '[{"point": "ལོ་ཐོག་ (མོན་བྱཱ། ཀེ་བ། གེ་ཟ། དཀར་ ནག) ལུ་ གནོདཔ་ སྦོམ་ བཀལཝ་ཨིན།", "marks": 2}, {"point": "མི་སེར་ཚུ་ལུ་ དཔལ་འབྱོར་གྱི་ གྱོང་རྒུད་ དང་ དཀའ་སྡུག་ བྱིནམ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢. རི་ཕག་འདི་གིས་ ང་བཅས་ལུ་ཕན་པ་དང་ གནོད་པ་ག་ཅི་ར་ཡོད་ག་ ངོས་འཛིན་འབད། (སྐུགས་ 4)', 'ཕན་པ། རི་ཕག་ཚུ་གིས་ ལོ་ཐོག་ལུ་ གནོདཔ་བཀལ་མི་ བྱི་ཙི་དང་ འབུཔ་ གྱངས་ཁ་མེདཔ་ཅིག་ འཇོམས་གཏངམ་ཨིན། དེ་ལས་ ནགས་ཤིང་གི་ སོན་ཚུ་ ཁྱབ་སྤེལ་འབད་ནི་ལུ་ ཕན་ཐོགས་ཡོད།
གནོད་པ། མོན་བྱཱ་ ཀེ་བ་ གེ་ཟ་ དཀར་ ནག་ ལ་སོགས་པའི་ ལོ་ཐོག་ལུ་ གནོདཔ་སྦོམ་ བཀལཝ་ལས་ མི་སེར་ཚུ་ལུ་ གྱོང་རྒུད་དང་ དཀའ་སྡུག་ བྱིནམ་ཨིན།', null, '[{"point": "ཕན་པ་ - ལོ་ཐོག་ལུ་ གནོད་མི་ བྱི་ཙི་དང་ འབུཔ་ འཇོམས་ནི། ནགས་ཤིང་གི་ སོན་ ཁྱབ་སྤེལ་ འབད་ནི།", "marks": 2}, {"point": "གནོད་པ་ - ལོ་ཐོག་ལུ་ གནོདཔ་ བཀལ་ནི། མི་སེར་ལུ་ གྱོང་རྒུད་དང་ དཀའ་སྡུག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣. རི་ཕག་གི་ སྤྱོད་རྣམ་ ག་ཅི་བཟུམ་ར་ཨིན་པས་གོ་ བྲིས། (སྐུགས་ 4)', '༡. ཉིན་མར་ ཁུ་སིམ་སིམ་སྦེ་ ནགས་ཚལ་ སྟུག་དྲགས་དང་ འདམ་ཚང་ནང་ སྡོདཔ་ཨིན། ༢. ནུབ་མོ་དང་ དྲོ་པ་ ཧ་སག་ལས་ བཟའ་ནི་ འཚོལ་ཏེ་ ཐག་རིང་ས་ལུ་ འགྲོ་འགྲུལ་འབདཝ་ཨིན། ༣. ཕོ་ཚུ་ འདོད་སྤྱོད་ཀྱི་ དུས་ཚོད་ མ་གཏོགས་ གཅིག་རྐྱང་ སྡོདཔ་དང་ ཁྱུ་སྦོམ་ཤོས་ནང་ ༢༠-༤༠ ཚུན་ འོངམ་ཨིན། ༤. སྐད་རྐྱབ་ཐངས་ མ་འདྲཝ་ ལེ་ཤ་ཡོདཔ་ལས་ གཅིག་གིས་གཅིག་ལུ་ འབྲེལ་བ་འབདཝ་དང་ ཉེན་ཁ་ཐོན་པ་ཅིན་ སྐད་ མགྱོགས་དྲགས་ རྐྱབ་ནི་ ཡང་ན་ ཕོ་རྒན་ཤོས་ཚུ་གིས་ མཆེཝ་ སྟོན་ཏེ་ འཇིགས་སྐུལ་འབདཝ་ཨིན།', null, '[{"point": "སྤྱོད་རྣམ་ ༤ (རེ་ལུ་ ༡) - ཉིན་མར་ ནགས་ཚལ་ སྟུག་ས་ / འདམ་ཚང་ནང་ སྡོད། ནུབ་མོ་དང་ དྲོ་པ་ ཧ་སག་ལས་ འགྲོ་འགྲུལ། ཕོ་ཚུ་ གཅིག་རྐྱང་ སྡོད། ཁྱུ་ (༢༠-༤༠)། སྐད་ མ་འདྲཝ་ རྐྱབ་ཏེ་ འབྲེལ་བ། ཉེན་ཁ་ཐོན་པ་ཅིན་ སྐད་ མགྱོགས་དྲགས། ཕོ་རྒན་ཚུ་གིས་ མཆེཝ་ སྟོན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤. ཕག་ཅུང་དང་ སྦོམ་གྱི་བར་ན་ མ་འདྲ་བའི་ཁྱད་པར་ བྲིས། (སྐུགས་ 4)', 'ཕག་ཅུང་ཚུ་ལུ་ སྤུ་མདོག་ སྐྱ་ཐལ་ཐལ་ འཚམས་ཡོད་མི་ཚུ་ གཟུགས་ཀྱི་ རྩིབས་ལོགས་ གཡས་གཡོན་ལས་ སྤུའི་ ཐིག་ཁྲ་ གསུམ་ ཡང་ན་ བཞི་ གསལ་རིལ་རི་ སྐྱེཝ་ཨིན། ཟླ་ ༤-༥ ལངམ་ད་ ཐིག་ཁྲ་འདི་ ཡལ་འགྱོཝ་ཨིན། སྦོམ་ཚུ་ ཐིག་ཁྲ་ མེད་པར་ སྤུ་མདོག་ སྐྱ་ཐལ་ཐལ་ ཡོདཔ་མ་ཚད་ གཟུགས་ཆ་མཉམ་ལུ་ གནགཔོ་དང་ རྒྱ་སྨུག་གི་ ཟེ་སྤུ་ སྲ་ཀྲག་ཀྲ་ ཡོདཔ་དང་ ལྟག་ཀོ་དང་ ཕྱག་ལྟག་ལུ་ ཟེ་ཏོ་བཟུམ་ ཡར་ལོངས་ཏེ་ འོངམ་ཨིན། ཕོ་ཚུ་ལུ་ མཆེཝ་ རྣོཝ་ ཡོད།', null, '[{"point": "ཕག་ཅུང་ - སྤུ་མདོག་ སྐྱ་ཐལ་ཐལ་ (འཚམས) དང་ རྩིབས་ལོགས་ཀྱི་ གཡས་གཡོན་ལུ་ ཐིག་ཁྲ་ ༣-༤ ཡོད། ཟླ་ ༤-༥ ལངམ་ད་ ཡལ་འགྱོ།", "marks": 2}, {"point": "སྦོམ་ - སྤུ་མདོག་ སྐྱ་ཐལ་ཐལ་ གཟུགས་ལུ་ གནགཔོ་དང་ རྒྱ་སྨུག་གི་ ཟེ་སྤུ་ སྲ་ཀྲག་ཀྲ། ལྟག་ཀོ་ ཕྱག་ལྟག་ལུ་ ཟེ་ཏོ་ ཡར་ལོངས། ཐིག་ཁྲ་ མེད། (མཆེཝ་ རྣོ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥. ཕགཔ་འདི་ འཚོ་བ་གཙོ་བོ་ ག་ཅི་ལུ་བསྟེན་དགོ་པས་ག? ཐོ་བཀོད། (སྐུགས་ 4)', 'ཕགཔ་འདི་ རྩི་ཤིང་དང་ ཤ་ཁྲག་ གཉིས་ཆ་ར་ལུ་ བརྟེན་ཏེ་ འཚོ་མི་ སེམས་ཅན་ཨིན། ༡. སེམས་ཅན་གྱི་ ཤ་ རུལ་རུལཝ། ༢. ཤིང་འབྲས་ (ཨེ་ཀཱོན)། ༣. འབྲུ་སྣ་དང་ པགས་ཀོ་ སྲ་ཀྲག་ཡོད་མི་ སོན་རིགས། ༤. ས་འོག་གི་ རྩི་ཤིང་ ར་ཏོ་དང་ རྩ་རྡོག། (མོན་བྱཱ་ ཀེ་བ་ ལ་སོགས་པའི་ ལོ་ཐོག་ཡང་ བཟའཝ་ཨིན།)', null, '[{"point": "རྩི་ཤིང་དང་ ཤ་ཁྲག་ གཉིས་ཆ་ར་ལུ་ བརྟེན། ཐོ་ ༤ (རེ་ལུ་ ༡) - སེམས་ཅན་གྱི་ ཤ་རུལ། ཤིང་འབྲས་ / ཨེ་ཀཱོན། འབྲུ་སྣ་ / སོན་ སྲ་ཀྲག། ས་འོག་གི་ ར་ཏོ་དང་ རྩ་རྡོག། (ལོ་ཐོག)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ལན་གདམ་ཁ་ཅན། དྲི་བ་རེའི་འོག་ལུ་ ལན་བཞི་རེ་བཀོད་ཡོད་མི་ལས་ ལན་ངེས་ཏིག་འབད་ཕོག་མི་འདི་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་༡x༥=༥)
༡. ང་བཅས་ཀྱི་འབྲུག་ལུ་མཐོང་ཚུགས་མི་ཕགཔ་འདི་ ཀ རྒྱ་ཕག་དང་ ས་ཕག་གཉིས་ སླ་སྲེ་གི་རིགས་རྒྱུད་ཨིན། ཁ རི་ཕག་དང་ ཨཱསི་ཀྲི་ལི་ཡཱན་ སླ་སྲེ་གི་རིགས་རྒྱུད་ཨིན། ག རི་ཕག་དང་གཡུས་ཕག་ ཨིའུ་རེ་སི་ཡཱན་རི་ཕག་དང་ སླ་སྲེ་གི་རིགས་རྒྱུད་ཨིན། ང ཨིའུ་རེ་སི་ཡཱན་རི་ཕག་དང་ སྒོ་ཁའི་ཕགཔ་གཉིས་སླ་སྲེ་གི་ རིགས་རྒྱུད་ཨིན།
༢. ཁོང་གི་ མཆེཝ་འདི་ ག་ཅི་གི་དོན་ལུ་ ལག་ལེན་འཐབ་སྨོ? ཟེར་བ་ཅིན། ཀ སྲུང་སྐྱོབ་དང་དོ་འགྲན་གྱི་དོན་ལུ་ལག་ལེན་འཐབ་ཨིན། ཁ སྲུང་སྐྱོབ་དང་ཕན་ནུས་ཅན་གྱི་དོན་ལུ་ལག་ལེན་འཐབ་ཨིན། ག སྲུང་སྐྱོབ་དང་ལག་ཆ་དོ་འགྲན་གྱི་དོན་ལུ་ལག་ལེན་འཐབ་ཨིན། ང སྲུང་སྐྱོབ་འབད་ནི་དང་ལག་ཆ་ཕན་ནུས་ཀྱི་དོན་ལུ་ལག་ལེན་འཐབ་ཨིན།
༣. ཕགཔ་ཚུ་ དྲིམ་ཧུམ་སྟེ་ སྡེ་ཚན་གཅིག་ནང་སྡོད་ཚུགས་མི་འདི་ ཀ གཟུགས་ཁའི་དྲིམ་མཐའ་རྡུགས་སི་སི་ཡོད་ནི་དེ་གིས་ཨིན། ཁ གཟུགས་ཁའི་དྲིམ་ཁམས་ལོག་སི་སི་ཡོད་ནི་དེ་གིས་ཨིན། ག གཟུགས་ཁའི་དྲིམ་ཁག་དྲགས་ཡོད་ནི་དེ་གིས་ཨིན། ང གཟུགས་ཁའི་དྲིམ་དུག་ཁིག་ཁི་ཡོད་ནི་དེ་གིས་ཨིན།
༤. ཕགཔ་གི་རིགས་ལེ་ཤ་འབད་འཕྱེལ་ཚུགས་མི་འདི་ རྒྱུ་རྐྱེན་གཙོ་བོ་ར། ཀ མོ་ལེ་ཤ་ཡོད་ནི་དེ་གིས་ཨིན། ཁ ཕྱུག་གུ་ལེ་ཤ་འབད་འཚའ་ནི་དེ་གིས་ཨིན། ག འདོད་སྤྱོད་ཀྱི་དུས་ཚོད་མེད་ནི་དེ་གིས་ཨིན། ང ཚར་གཅིག་ལུ་ཕྱུག་གུ་ལེ་ཤ་འཚའ་ནི་དེ་གིས་ཨིན།
༥. ཕགཔ་ཚུ་གསལ་དྲགས་ཡོད་རུང་འོག་གི་ཚོར་བ་གཉིས་ལེགས་ཤོམ་མེདཔ་ཨིན། དེ་ཡང་ ཀ གོ་ཐོས་དང་དྲིམ་ཧུམ་ནི། ཁ གོ་ཐོས་དང་མིག་གིས་མཐོང་ནི། ག གོ་ཐོས་དང་གཟུགས་ཀྱིས་རེག་ནི། ང མིག་གིས་མཐོང་ནི་དང་དྲིམ་ཧུམ་ནི། (སྐུགས་ 5)', '༡) ང  ༢) ཀ  ༣) ག  ༤) ག  ༥) ཁ (ཡིག་རྒྱུགས་ནང་ - གོ་ཐོས་ཀྱི་ ཚོར་བ་ ལེགས་ཤོམ་ མེད། མིག་ཏོ་ ཆུང་ཀུ་ཨིནམ་ལས་ ལེགས་ཤོམ་ མཐོང་མ་ཚུགས།)', null, '[{"point": "༡) ང", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ག", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ཁ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་ མིང་ཚིག་ཚུ་དང་དོན་འདྲ་མི་ ཡིག་རྒྱུགས་ནང་ལས་བཏོན། (སྐུགས་༡x༥=༥)
༡) (New) བྱི་བ། ༢) ཉེན་སྲུང་། ༣) སྡེ་ཚན། ༤) རང་གཅིག། ༥) ཕར་ཚུར་འགྱོ་ནི། (སྐུགས་ 5)', '༡) བྱི་ཙི། (DDC p.613) ༢) སྲུང་སྐྱོབ། (p.1030) ༣) ཁྱུ། (p.81) ༤) གཅིག་རྐྱང་། (p.229) ༥) འགྲོ་འགྲུལ། (p.165)', null, '[{"point": "༡) བྱི་ཙི།", "marks": 1}, {"point": "༢) སྲུང་སྐྱོབ།", "marks": 1}, {"point": "༣) ཁྱུ།", "marks": 1}, {"point": "༤) གཅིག་རྐྱང་།", "marks": 1}, {"point": "༥) འགྲོ་འགྲུལ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "Word 1 is new: the real word ལམ་ལུགས has no clear synonym in the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་༡x༥=༥)
༡) གོ་ཐོས། ༢) འདོད་སྤྱོད། ༣) གནོད་འཚེ། ༤) གྱོང་རྒུད། ༥) དཀའ་སྡུག། (སྐུགས་ 5)', '༡) གོ་ཐོས་ - རྣམ་ཅོ་གིས་ ཐོས་ཚུགས་མི་ ཚོར་བ། (DDC p.110 ''hearing'') ༢) འདོད་སྤྱོད་ - ཕོ་མོ་ འཁྲིག་པའི་ འདོད་པ། (p.452-453) ༣) གནོད་འཚེ་ - གཞན་ལུ་ གནོད་པ་ སྐྱེལ་ནི། (p.508) ༤) གྱོང་རྒུད་ - ཁེ་ཕན་གྱི་ ལྡོག་ཟླ་ གྱོང་། (p.118 ''loss'') ༥) དཀའ་སྡུག་ - དཀའ་ངལ་དང་ སྡུག་བསྔལ།', null, '[{"point": "༡) གོ་ཐོས་ - རྣམ་ཅོ་གིས་ ཐོས་ནི་ (hearing)", "marks": 1}, {"point": "༢) འདོད་སྤྱོད་ - ཕོ་མོ་ འཁྲིག་པའི་ འདོད་པ་ / ཕྲུ་གུ་ སྐྱེ་ནིའི་ དུས་", "marks": 1}, {"point": "༣) གནོད་འཚེ་ - གནོད་པ་ / འཚེ་བ་ སྐྱེལ་ནི", "marks": 1}, {"point": "༤) གྱོང་རྒུད་ - ཁེ་ཕན་ མེད་པར་ ཆུད་ཟོས་ / གྱོང་ (loss)", "marks": 1}, {"point": "༥) དཀའ་སྡུག་ - དཀའ་ངལ་ / སྡུག་བསྔལ་ (hardship)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2015-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་ཡོད་མི་དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད་དགོཔ་ཨིན། (དབྱེ་ཞིབ་ཀྱི་ཚད་གཞི། - སྐད་སྒྱུར་༡༠ ། - ཚིག་གི་སྦྱོར་བ་༥) (སྐུགས་ ༡༥)

Communication system

His Majesty gave the communications sector high priority during the initial years of his reign. From less than 800 kilometres of motor roads in 1972, an extensive network of highways and feeder roads, extending 3,100 kilometres, connected all the Dzongkhags and population centres. Despite limited resources and the difficult mountain terrain, such achievements were possible as resources and attention were committed to this sector by Royal Command.

In the area of telecommunications, Bhutan was already linked by satellite with the rest of the world by 1990. In 1994, all Dzongkhags were also connected to the satellite network. Information dissemination to all corners of the country was also provided by the national media system incorporating daily short wave radio broadcasting and the weekly newspaper published in Thimphu. The national airline, incorporated in 1983, covered six international destinations as of 1996, serving as vital link to the outside world.

(Source: A HISTORY OF BHUTAN COURSE BOOK FOR CLASS X, Page 78-79)', 'ལན་གྱི་དཔེ།
བརྡ་བརྒྱུད་ལམ་ལུགས།
མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ རྒྱལ་སྲིད་སྐྱོང་བཞེས་གནང་བའི་ ལོ་ཚིགས་ འགོ་དང་པ་ཚུ་ནང་ བརྡ་བརྒྱུད་ཀྱི་ ལས་སྡེ་ལུ་ གཙོ་རིམ་ མཐོ་ཤོས་ གནང་ཡི། སྤྱི་ལོ་ ༡༩༧༢ ལུ་ སྣུམ་འཁོར་ལམ་ ཀི་ལོ་མི་ཊར་ ༨༠༠ ལས་ ཉུང་བ་ཅིག་ ཡོད་ས་ལས་ ཀི་ལོ་མི་ཊར་ ༣,༡༠༠ ཚུན་ རྒྱ་བསྐྱེད་ཡོད་པའི་ ལམ་གཞུང་དང་ ཡན་ལག་ལམ་གྱི་ དྲ་རྒྱ་ རྒྱ་ཆེཝ་ཅིག་གིས་ རྫོང་ཁག་ཆ་མཉམ་དང་ མི་མང་འཛོམས་སའི་ ས་གནས་ཚུ་ མཐུད་ཡི། ཐོན་ཁུངས་ ཉུང་བ་དང་ རི་ཁ་ དཀའ་ངལ་ཅན་གྱི་ ས་ཁོངས་ ཨིན་རུང་ བཀའ་རྒྱ་གི་ཐོག་ལས་ ལས་སྡེ་འདི་ལུ་ ཐོན་ཁུངས་དང་ དོ་སྣང་ བཀྲམ་ཡོདཔ་ལས་ གྲུབ་འབྲས་ དེ་བཟུམ་ ཐོན་ཚུགས་ཅི།
འཕྲུལ་རིག་བརྡ་འཕྲིན་གྱི་ཐད་ལུ་ སྤྱི་ལོ་ ༡༩༩༠ ཚུན་ འབྲུག་འདི་ འཛམ་གླིང་ གཞན་དང་ སྐར་འཁོར་གྱི་ཐོག་ལས་ མཐུད་ཚར་ཡི། སྤྱི་ལོ་ ༡༩༩༤ ལུ་ རྫོང་ཁག་ཆ་མཉམ་ཡང་ སྐར་འཁོར་གྱི་ དྲ་རྒྱ་ལུ་ མཐུད་ཅི། ཉིན་བསྟར་ ཐུང་རླབས་ རླུང་འཕྲིན་ བསྒྲགས་ནི་དང་ ཐིམ་ཕུག་ལུ་ བདུན་ཕྲག་རེ་ལུ་ དཔར་བསྐྲུན་འབད་མི་ གསར་ཤོག་ཚུ་ཚུད་པའི་ རྒྱལ་ཡོངས་བརྡ་ལམ་གྱི་ ལམ་ལུགས་ཀྱིས་ རྒྱལ་ཁབ་ཀྱི་ ས་ཁོངས་ ག་ར་ལུ་ བརྡ་དོན་ ཁྱབ་སྤེལ་འབད་ཡི། སྤྱི་ལོ་ ༡༩༨༣ ལུ་ གཞི་བཙུགས་འབད་མི་ རྒྱལ་ཡོངས་གནམ་གྲུ་ ལས་འཛིན་འདི་གིས་ སྤྱི་ལོ་ ༡༩༩༦ ཚུན་ རྒྱལ་སྤྱིའི་ ས་གནས་ ༦ ལུ་ འགྲུལ་བཞུད་འབད་དེ་ ཕྱི་རྒྱལ་དང་ མཐུད་མཚམས་ གལ་ཅན་ཅིག་ལུ་ གྱུར་ཡི།', null, '[{"point": "ལམ་ - རྒྱལ་སྲིད་ཀྱི་ ལོ་འགོ་ལུ་ བརྡ་བརྒྱུད་ལུ་ གཙོ་རིམ། ༡༩༧༢ ལུ་ ཀི་ལོ་མི་ཊར་ ༨༠༠ ལས་ཉུང་བ་ལས་ ༣,༡༠༠ ཚུན། རྫོང་ཁག་དང་ མི་འཛོམས་ས། ཐོན་ཁུངས་ཉུང་བ་དང་ རི་ཁ་ཅན་གྱི་ ས་ཁོངས། བཀའ་རྒྱ།", "marks": 5}, {"point": "འཕྲུལ་རིག་བརྡ་འཕྲིན་ - ༡༩༩༠ ཚུན་ སྐར་འཁོར་གྱིས་ འཛམ་གླིང་དང་ མཐུད། ༡༩༩༤ ལུ་ རྫོང་ཁག་ཆ་མཉམ།", "marks": 3}, {"point": "བརྡ་ལམ་ - ཉིན་བསྟར་ ཐུང་རླབས་ རླུང་འཕྲིན། ཐིམ་ཕུག་གི་ བདུན་ཕྲག་རེའི་ གསར་ཤོག། གནམ་གྲུ་ - ༡༩༨༣ ལུ་ གཞི་བཙུགས། ༡༩༩༦ ཚུན་ རྒྱལ་སྤྱིའི་ས་གནས་ ༦།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྡེབ་ ངེས་བདེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text taken from the PDF text layer and checked against the page images: compare it with the RCSC PDF.", "The figures (roads, years) are as printed in 2015 from the Class X history book: part of the text to translate, not current facts."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for B.Ed General Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སེམས་ཁར་ དགའ་བ་ བསྐྱེད་ ---- ལཱ་འབད་ཡི། ཟེར་བའི་ས་སྟོང་ནང་ ཚུད་མི་ ལྷག་བཅས་ཀྱི་ཕྲད་འདི།', null, 'བསྐྱེད་ ཀྱི་ མཐའ་མ་ ད་ ཨིནམ་ལས་ དེ་ འཐོབ། ཏེ་ - ན་ ར་ ལ་ ས་ གི་ མཐའ་མར། སྟེ་ - གཞན་ཚུ་ལུ། (Grammar of Dzongkha p.272)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཏེ།', false, 1), ('B', 'དེ།', true, 2), ('C', 'སྟེ།', false, 3), ('D', 'ཅིག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སློབ་དཔོན་ ---- དཔེ་དེབ་ ལེགས་ཤོམ་འདུག། ཟེར་བའི་ས་སྟོང་ནང་ ཚུད་མི་ འབྲེལ་སྒྲའི་ཕྲད་འདི།', null, 'སློབ་དཔོན་ གྱི་ མཐའ་མ་ ན་ ཨིནམ་ལས་ གྱི་ འཐོབ། ག་ ང་ ལུ་ གི། ད་ བ་ ས་ ལུ་ ཀྱི། ན་ མ་ ར་ ལ་ ལུ་ གྱི། (Grammar of Dzongkha p.103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱི།', true, 1), ('B', 'ཀྱི།', false, 2), ('C', 'འི།', false, 3), ('D', 'གི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
commit;

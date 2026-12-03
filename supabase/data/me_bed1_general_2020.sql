-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

མི་ཚེ་ རང་མགོ་རང་འདྲོངས་ཀྱི་དོན་ལུ་ ཞི་གཡོག་ནང་འཛུལ་ཏེ་ གཞུང་གཡོག་རྐྱབ་མི་དང་ གཡུས་ཁར་སོང་སྟེ་ རང་གི་ཕ་མའི་ས་ཞིང་ནང་ སོ་ནམ་གྱི་ལཱ་འབད་མི་གཉིས་ལས་ ག་འདི་དྲག་ནི་བཟུམ་ཅིག་འདུག? དྲག་དགོ་པའི་ཁུངས་ཁ་གསལ་འབད་སྐྱེལ་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline) - སོ་ནམ་ གདམ་ཁ་རྐྱབ་མིའི་ དཔེ། (གཞུང་གཡོག་ གདམ་ཁ་རྐྱབ་རུང་ ཁུངས་ ཁ་གསལ་ཡོད་པ་ཅིན་ སྐུགས་ ཆ་མཉམ་ བྱིན་ནི།)
མགོ་བཙུགས། ད་རེས་ནངས་པར་ ན་གཞོན་ ལེ་ཤ་གིས་ ཞི་གཡོག་ཁོ་ར་ བལྟ་སྡོདཔ་ལས་ ལཱ་གཡོག་མེད་པའི་ དཀའ་ངལ་ ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། ང་གི་ བསམ་འཆར་ལུ་ གཡུས་ཁར་ ཕ་མའི་ ས་ཞིང་ནང་ སོ་ནམ་གྱི་ལཱ་ འབད་ནི་འདི་ དྲག་ནི་བཟུམ་ཅིག་འདུག
ཁུངས། ༡. ས་ཞིང་ ཡོད་ཅིན་ ཞི་གཡོག་ སྒུག་མ་དགོཔ་ར་ རང་སོའི་ ལཱ་ འགོ་བཙུགས་ཚུགས། ༢. སོ་ནམ་ཐོག་ལས་ ཟས་ལུ་ རང་བདག་རང་འཚོ་ འབད་ཚུགསཔ་དང་ ལྷག་ལུས་མི་ ཚོང་བསྒྱུར་ཐོག་ལས་ འོང་འབབ་ ཐོབ་ཚུགས། ༣. ཕ་མ་ ཡར་སོང་པའི་ཤུལ་ལས་ ས་ཞིང་ སྟོངམ་ (གཡུས་ཁ་ སྟོངམ་) ལུས་ནི་ བཀག་ཚུགས། ༤. སོ་ནམ་ གསར་བཏོད་ (འཕྲུལ་ཆས། སྲུང་ཁང་ ནང་གི་ ཚོད་བསྐྱེད་) ལག་ལེན་འཐབ་པ་ཅིན་ ཁེ་ཕན་ཆེ། ༥. ཕ་མ་དང་ ཉེ་འབྲེལ་ཚུ་དང་ མཉམ་སྡོད་ཐོག་ སེམས་ཁར་ བདེ་སྐྱིད།
ག་བསྡུར། གཞུང་གཡོག་ལུ་ གླ་ཆ་ བརྟན་པོ་ དང་ ཕྱག་ཞུ་བའི་ མཐོང་སྣང་ ཡོད་རུང་ ས་གོ་ ཉུང་ཤོས་ཅིག་ཁོ་ར་ ཡོདཔ་ལས་ ག་ར་ལུ་ མི་ཐོབ། སོ་ནམ་ལུ་ ངལ་རྩོལ་ཆེ། གནམ་གཤིས་དང་ ཁྱི་ཕག་ སྲོག་ཆགས་ཀྱི་ གནོད་པ་ ཡོད་རུང་ གཞུང་གི་ རྒྱབ་སྐྱོར་ཚུ་ ལག་ལེན་འཐབ་ཚུགས།
མཇུག་བསྡུ། སོ་ནམ་འདི་ རང་མགོ་རང་འདྲོངས་དང་ རྒྱལ་ཁབ་ཀྱི་ ཟས་ཀྱི་ ཉེན་སྲུང་ གཉིས་ཆ་ར་ལུ་ ཕན་ཐོགས་ཡོདཔ་ལས་ ང་གི་ གདམ་ཁ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། གཞུང་གཡོག་དང་ སོ་ནམ་ གཉིས་ཆ་ར་ རང་མགོ་རང་འདྲོངས་ཀྱི་ ལམ་ཨིནམ། ཁྱོད་ཀྱིས་ གདམ་ཁ་རྐྱབ་མི་ ཁ་གསལ་སྦེ་ སྟོན་ནི།", "marks": 4}, {"point": "གདམ་ཁ་རྐྱབ་མིའི་ ཁུངས་ ༣-༤ (དཔལ་འབྱོར། ཟས་ལུ་རང་བདག་རང་འཚོ། རྒྱལ་ཁབ་ལུ་ ཕན་ཐོགས། སེམས་ཀྱི་ བདེ་སྐྱིད།) དཔེ་དང་བཅས།", "marks": 14}, {"point": "ལམ་གཞན་དེ་གི་ ཁེ་ཕན་དང་ དཀའ་ངལ་ (ག་བསྡུར) - ཟུར་ཕྱོགས་གཅིག་ཁོ་ར་ མ་བྲིས་པར་ མཐའ་གཉིས་ལུ་ བལྟ་ནི།", "marks": 7}, {"point": "མཇུག་བསྡུ། ཁྱོད་རའི་ གྲུབ་དོན་ ཁ་གསལ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ད་རེས་ནངས་པར་ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ མི་མང་འཛོམས་སར་སྤྲོ་སྟོན་གྱི་ལས་རིམ་ཚུ་ནང་ མང་ཤོས་ཀྱིས་ རང་གི་གླུ་གཞས་ལས་ རྒྱལ་ཁབ་གཞན་གྱི་གླུ་གཞས་ལུ་དགའ་དོ་ཡོདཔ་ལས་ དེ་གིས་ མ་འོངས་པའི་ནང་ རྒྱལ་ཁབ་ཀྱི་རང་དབང་དང་ སྲུང་སྐྱོབ་ལུ་ ཉེན་ཁ་སྦོམ་ཡོདཔ་ལས་ དེ་ཚུ་བཀག་ཐབས་ཀྱི་ཐབས་ལམ་ ག་ཅི་བཟུམ་ཅིག་སྟོན་པ་ཅིན་ དྲག་ནི་བཟུམ་སྦེ་ཚོརཔ་མས? ཁྱོད་རའི་བསམ་འཆར་ཚུ་ཁུངས་སྐྱེལ་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། གླུ་གཞས་འདི་ རྒྱལ་ཁབ་ཀྱི་ ལམ་སྲོལ་དང་ ངོ་རྟགས་ཀྱི་ ཆ་ཤས་ གལ་ཅན་ཅིག་ཨིན། ད་རེས་ ཚེས་བཅུ་དང་ སྤྲོ་སྟོན་ མང་ཤོས་ཅིག་ནང་ ཕྱི་རྒྱལ་གྱི་ གླུ་གཞས་ ལེན་མི་དང་ ཉན་མི་ མང་སུ་ཡོདཔ་ལས་ རང་གི་ སྒྲ་དང་ ཞབས་བྲོ་ ཉམས་རྒུད་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད། ལམ་སྲོལ་ བརླག་སོང་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས་དང་ རང་དབང་ལུ་ ཉེན་ཁ་ཡོད།
ཐབས་ལམ། ༡. སློབ་གྲྭ་ཚུ་ནང་ སྒྲ་གཞས་ ཞབས་བྲོ་ (རིག་གཞུང་ སློབ་ཚན) གཙོ་བོར་བཏོན་ཏེ་ སློབ་སྟོན་འབད་ནི། ༢. མི་མང་ སྤྲོ་སྟོན་དང་ གཞུང་གི་ ལས་རིམ་ཚུ་ནང་ རང་གི་ གླུ་གཞས་ ལེན་ནི་ བཅའ་ཡིག་ སྒྲིག་ནི། ༣. བརྙན་འཕྲིན་ སྒྲ་འཕྲིན་ ཡོངས་འབྲེལ་ཐོག་ སྒྲ་གཞས་ ལེགས་ཤོམ་ཚུ་ སྤེལ་ནི། ༤. རང་རྒྱལ་གྱི་ གླུ་པ་དང་ རྩོམ་པ་པོ་ཚུ་ལུ་ རྒྱབ་སྐྱོར་དང་ བྱ་དགའ་ བྱིན་ནི། ༥. ཕ་མ་ཚུ་གིས་ ཁྱིམ་ནང་ལས་ར་ ཨ་ལོ་ཚུ་ལུ་ རང་གི་ ལམ་སྲོལ་ལུ་ གཅེས་སེམས་ བསྐྱེད་བཅུག་ནི།
ཆ་སྙོམས། ཕྱི་རྒྱལ་གྱི་ གླུ་གཞས་ ཉན་ནི་ ཉེས་པ་ མེན་རུང་ རང་གི་ གླུ་གཞས་ མ་བརྗེད་པར་ གཙོ་བོར་བཏོན་དགོ།
མཇུག་བསྡུ། རང་གི་ གླུ་གཞས་ཀྱིས་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས་ ཉམས་སྲུང་འབད་དེ་ རང་དབང་ སྲུང་སྐྱོབ་ལུ་ ཕན་ཐོགས་ཡོདཔ་ལས་ ང་བཅས་ ག་ར་གིས་ འགན་ཁུར་ལེན་དགོ།', null, '[{"point": "མགོ་བཙུགས། ཕྱི་རྒྱལ་གྱི་ གླུ་གཞས་ལུ་ དགའ་མི་ ཡར་སེང་ (སྤྲོ་སྟོན་ཚུ་ནང) དང་ རང་དབང་ལུ་ ཉེན་ཁ་ ག་ཅི་སྦེ་ ཡོདཔ་ཨིན་ན།", "marks": 5}, {"point": "བཀག་ཐབས་ཀྱི་ ཐབས་ལམ་ ༤-༥ (སློབ་གྲྭ་ནང་ རང་གི་ གླུ་གཞས་ སློབ་སྟོན། སྤྲོ་སྟོན་ནང་ རང་གི་ གླུ་གཞས་ གཙོ་བོར་བཏོན། བརྙན་འཕྲིན་/ སྒྲ་འཕྲིན་ནང་ སྤེལ་ནི། གླུ་པ་ཚུ་ལུ་ རྒྱབ་སྐྱོར། བཅའ་ཡིག་/ སྲིད་བྱུས།) ཁུངས་དང་བཅས།", "marks": 15}, {"point": "ཕྱི་རྒྱལ་གྱི་ ལེགས་ཤོམ་ཚུ་ ལེན་ཚུགས་རུང་ རང་གི་ ངོ་རྟགས་ མ་བརླག་ནི། (ཆ་སྙོམས་ཀྱི་ ལྟ་བ)", "marks": 5}, {"point": "མཇུག་བསྡུ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) ཐེ་ཚོམ་ཟེར་བའི་ངེས་ཚིག་དང་ ཐེ་ཚོམ་གྱི་སྒྲ་ ༢ བྲིས། (2 marks)', 'a) ཐེ་ཚོམ་ ཟེརཝ་ད་ བློ་ ཐག་ མ་ཆོདཔ་ར་ ཡིད་གཉིས་ ཟ་སྟེ་ དྲི་བ་ བཀོད་མི་ ཡང་ན་ ངེས་པ་ མེད་མི་ཅིག་ལུ་ གོཝ་ཨིན། ཐེ་ཚོམ་གྱི་སྒྲ་ - ག་ (ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་ག?) སྨོ་ (ཁོ་ འོང་ནི་ཨིན་ན་སྨོ?)', null, '[{"point": "ངེས་ཚིག་ - བློ་ ཐག་ཆོད་མེད་པར་ ཡིད་གཉིས་ ཟ་བ་/ དྲི་བ་ དྲི་བའི་ དོན། (༡) སྒྲ་ ༢ - ག་ གོ་ ན་ སྨོ་ ལས་ ༢ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts c) and e) are new: the real c) (ཁྱད་གཞི / ཁྱད་ཆོས) could not be confirmed and the real e) (benefits of learning ཡི་གུའི་སྦྱོར་བ) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ཚུ་ལས་ ༤ བྲིས། (2 marks)', 'b) བཟུམ། འདྲ། ལྟར། ལྟ་བུ། (བཞིན)', null, '[{"point": "བཟུམ་ འདྲ་ ལྟར་ ལྟ་བུ་ བཞིན་ ལས་ ༤ (རེ་ལུ་ ༠.༥)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts c) and e) are new: the real c) (ཁྱད་གཞི / ཁྱད་ཆོས) could not be confirmed and the real e) (benefits of learning ཡི་གུའི་སྦྱོར་བ) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) ཁ་སྐད་དང་ ཡིག་སྐད་གཉིས་ཀྱི་ ཁྱད་པར་ ༢ བྲིས། (2 marks)', 'c) ཁ་སྐད་འདི་ ཁ་ལས་ སླབ་མི་ སྐད་ཨིནམ་ལས་ ཡིག་སྡེབ་ ཕྲ་མོ་ མ་བལྟ་བར་ སླབ་ཚུགས་ཏེ་ ས་གནས་ ཕྱོགས་ ལུ་ ཁྱད་པར་ཡོད། ཡིག་སྐད་འདི་ ཡི་གུའི་ཐོག་ བྲི་མི་ཨིནམ་ལས་ དག་ཆ་དང་ བརྡ་སྤྲོད་ཀྱི་ ལམ་ལུགས་ ཁ་གསལ་སྦེ་ ལག་ལེན་འཐབ་དགོཔ་དང་ ཚིག་ ཞེ་ས་ཅན་ ཡང་ མང་ཤོས་ཅིག་ ལག་ལེན་འཐབ་ཨིན།', null, '[{"point": "ཁ་སྐད་ - ཁ་ལས་ སླབ་མི། ཡིག་སྡེབ་ ཕྲ་མོ་ མ་བལྟ། ས་གནས་ཀྱི་ ཁྱད་པར་ཡོད། ཡིག་སྐད་ - ཡི་གུའི་ཐོག་ བྲི་མི། དག་ཆ་དང་ བརྡ་སྤྲོད་ཀྱི་ ལམ་ལུགས་ ཁ་གསལ་ ལག་ལེན། (ཁྱད་པར་ ༢)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts c) and e) are new: the real c) (ཁྱད་གཞི / ཁྱད་ཆོས) could not be confirmed and the real e) (benefits of learning ཡི་གུའི་སྦྱོར་བ) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) དངོས་པོ་བདག་སྒྲུབ་དང་ གཞན་སྒྲུབ་གཉིས་ལུ་ ཁྱད་པར་ག་ཅི་ར་འདུག? (2 marks)', 'd) བདག་སྒྲུབ་འདི་ བྱ་བ་ བྱེད་པ་པོ་ རང་ཉིད་ལུ་ གཙོ་བོར་བཏོན་མི་ ཚིག་ཨིན་ཏེ་ དུས་ ད་ལྟ་བ་ལུ་ འཇུགཔ་མང་། དཔེ་ - སྒྲུབ། གཞན་སྒྲུབ་འདི་ བྱ་བ་ ཐོབ་ས་ ལས་ ཡང་ན་ གཞན་ལུ་ གཙོ་བོར་བཏོན་མི་ ཚིག་ཨིན་ཏེ་ མ་འོངས་པ་ལུ་ འཇུགཔ་མང་། དཔེ་ - བསྒྲུབ། (Claude: check)', null, '[{"point": "བདག་སྒྲུབ་ - བྱེད་པ་པོ་ རང་ ལུ་ གཙོ་བོར་བཏོན་ (ད་ལྟ་བ་ བཟུམ) དཔེ་ སྒྲུབ། གཞན་སྒྲུབ་ - ལས་ ཡང་ན་ བྱ་བ་ ཐོབ་ས་ གཞན་ ལུ་ གཙོ་བོར་བཏོན་ (མ་འོངས་པ་ བཟུམ) དཔེ་ བསྒྲུབ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts c) and e) are new: the real c) (ཁྱད་གཞི / ཁྱད་ཆོས) could not be confirmed and the real e) (benefits of learning ཡི་གུའི་སྦྱོར་བ) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ༥ གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) (New question) སྔོན་འཇུག་གི་ཡི་གུ་ ག་ཅི་ར་ཨིན་ན་བྲིས་ཞིནམ་ལས་ སྔོན་འཇུག་ཅན་གྱི་མིང་ཚིག་ དཔེར་བརྗོད་ ༢ བྲིས། (2 marks)', 'e) སྔོན་འཇུག་ ལྔ་ཡོད་ - ག་ ད་ བ་ མ་ འ། དཔེ། གཅིག (ག) བཀའ (བ)', null, '[{"point": "སྔོན་འཇུག་ ལྔ་ - ག་ ད་ བ་ མ་ འ། (༡) དཔེ་ ༢ - གཅིག། དཔེ། བཀའ། མགོ། འབྲུག ལས་ ༢ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Parts c) and e) are new: the real c) (ཁྱད་གཞི / ཁྱད་ཆོས) could not be confirmed and the real e) (benefits of learning ཡི་གུའི་སྦྱོར་བ) repeats the live 2021 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་ཚུ་ལས་ ཕོའི་ཡི་གུ་འདི།', null, 'སུམ་རྟགས་ནང་ ཀ་ཅ་ཏ་པ་ཙ་ ལྔ་ ཕོ་ཡིག་ཨིན། ཁ་ཆ་ཐ་ཕ་ཚ་ - ཕོ་ཡིག་ མེན། ག་ད་བ་མ་འ་ - སྔོན་འཇུག། ཨི་ཨུ་ཨེ་ཨོ་ - དབྱངས། (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ཅ་ཏ་པ་ཙ་ ཨིན།', true, 1), ('B', 'ག་ད་བ་མ་འ་ ཨིན།', false, 2), ('C', 'ཨི་ཨུ་ཨེ་ཨོ་ ཨིན།', false, 3), ('D', 'ཁ་ཆ་ཐ་ཕ་ཚ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིང་ཚིག་གསར་བཟོའི་ཐ་སྙད་ ཟེར་མི་འདི།', null, 'མིང་ཚིག་གསར་བཟོ་འདི་ དུས་དང་ ཡར་རྒྱས་ཀྱི་ འགྱུར་བ་དང་འཁྲིལ་ཏེ་ དངོས་པོ་དང་ གོ་དོན་ གསརཔ་ཚུ་གི་དོན་ལུ་ བཟོ་མི་ ཐ་སྙད་ཨིན། (དཔེ། གློག་རིག། བརྙན་འཕྲིན།)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་བཟོ་ཡོད་པའི་མིང་ཚིག་ཚུ་ལུ་གོ་ནི་ཨིན།', true, 1), ('B', 'ཁ་སྐད་གཞན་ལས་བརྟེན་ཏེ་བྱུང་ཡོད་པའི་མིང་ཚིག་ཚུ་ལུ་གོ་ནི་ཨིན།', false, 2), ('C', 'ཆོས་སྐད་ལས་ཧ་དྲངས་ཏེ་རྫོང་ཁའི་མིང་ཚིག་བཟོ་ཡོད་མི་ཚུ་ལུ་གོ་ནི་ཨིན།', false, 3), ('D', 'ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ལས་ར་བྱུང་ཡོད་པའི་སྐད་ཡིག་ཚུ་ལུ་གོ་ནི་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་ཚིག་གི་ཚིག་གྲོགས་ (ནི་ འོང་ གེ) གསུམ་འདི་ དུས།', null, 'ནི་ (འགྱོ་ནི) འོང་ (འོང་འོང) གེ་ (འགྱོ་གེ) - མ་འོངས་པ་ སྟོནམ་ཨིན། (Grammar of Dzongkha p.88, 315)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསུམ་དབྱེ་བ་མེད་པར་འཇུགཔ་ཨིན།', false, 1), ('B', 'ད་ལྟ་བ་ལུ་འཇུགཔ་ཨིན།', false, 2), ('C', 'འདས་པ་ལུ་འཇུགཔ་ཨིན།', false, 3), ('D', 'མ་འོངས་པ་ལུ་འཇུགཔ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) རྣམ་དབྱེ་དྲུག་པ་ འབྲེལ་སྒྲའི་ནང་གསེས་ལས་ གང་ཟག་དང་དངོས་པོ་ལུ་འཇུག་པའི་དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'a) གང་ཟག་ལུ་ - དོན་གྲུབ་ཀྱི་ དེབ། དངོས་པོ་ལུ་ - ཤིང་གི་ ཡལ་ག།', null, '[{"point": "གང་ཟག་ - དོན་གྲུབ་ཀྱི་ དེབ། དངོས་པོ་ - ཤིང་གི་ ཡལ་ག། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Part e) is new: the real part (examples of སྤྱི་མིང and རྟགས་མིང) was left out because what a རྟགས་མིང is could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) འབྱུང་ཁུངས་དངོས་ལུ་འཇུག་པའི་དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'b) ཨོམ་ལས་ མར་ ཐོནམ་ཨིན། ཕ་ལས་ བུ་ སྐྱེསཔ་ཨིན།', null, '[{"point": "ཨོམ་ལས་ མར་ཐོནམ། ཕ་ལས་ བུ་ སྐྱེས། (ཡང་ན་ འདྲ་མཚུངས)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Part e) is new: the real part (examples of སྤྱི་མིང and རྟགས་མིང) was left out because what a རྟགས་མིང is could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) རྗེས་འཇུག་ ད་ བ་ གཉིས་ཀྱི་མཐའ་མར་ཕྲད་ ཀྱིས་ བཙུགས་ཏེ་ བྱེད་པ་པོ་གཙོ་བོ་ལུ་འཇུག་པའི་ དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'c) ད་ - ཁྱོད་ཀྱིས་ ཡི་གུ་ བྲིས་ཅི་ག? བ་ - དོན་གྲུབ་ཀྱིས་ ཤིང་ བཏོག་ཅི།', null, '[{"point": "ད་ - ཁྱོད་ཀྱིས་ ཡི་གུ་ བྲིས་ཅི་ག? བ་ - དོན་གྲུབ་ཀྱིས་ ཤིང་ བཏོག་ཅི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Part e) is new: the real part (examples of སྤྱི་མིང and རྟགས་མིང) was left out because what a རྟགས་མིང is could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) མིང་ཚིག་ བསྒྲུབས་ ཟེར་མི་འདི་ དུས་མ་འོངས་པ་དང་ ད་ལྟ་བ་གཉིས་ལུ་འགྱུར་བཅོས་འབད། (1 mark)', 'd) མ་འོངས་པ་ - བསྒྲུབ། ད་ལྟ་བ་ - སྒྲུབ། (Grammar of Dzongkha p.88)', null, '[{"point": "མ་འོངས་པ་ - བསྒྲུབ། ད་ལྟ་བ་ - སྒྲུབ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Part e) is new: the real part (examples of སྤྱི་མིང and རྟགས་མིང) was left out because what a རྟགས་མིང is could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) ཞེ་ས་བྲིས། ལག་པ། མགོ། (1 mark)', 'e) ལག་པ་ - ཕྱག། མགོ་ - དབུ། (DDC p.944, p.149)', null, '[{"point": "ལག་པ་ - ཕྱག། མགོ་ - དབུ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF.", "Part e) is new: the real part (examples of སྤྱི་མིང and རྟགས་མིང) was left out because what a རྟགས་མིང is could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།

༉ ང་བཅས་ར་འབྲུག་པའི་མི་སེར་ཆ་ཁྱབ་ དཔེ་གཏམ་ལས་ གངས་བར་ནང་གི་ཆུ་འབྱུང་།། སྤྲིན་བར་ནང་གི་ཉིམ་བསྲོ།། ཟེར་སླབ་སྲོལ་ཡོདཔ་དང་ ད་རུང་ ལྟོ་གོས་ཆོས་གསུམ་བླམ་ལས། ཟེར་དོ་བཟུམ་སྦེ་ དགའ་དགའ་སྤྲོ་སྤྲོ་གི་སྒོ་ལས་ སྟབས་མ་བདེཝ་ཟེར་མི་འདི་ ཁབ་ཀྱི་རྩེ་ཙམ་ཅིག་ཡང་མེད་པར་སྡོད་ནི་ཡོད་མི་འདི་ སྤྱིར་དཀོན་མཆོག་གསུམ་གྱི་ཐུགས་རྗེ་དང་ ལྷག་པར་དུ་ མི་དབང་རྒྱལཔོ་རིམ་བྱོན་ཚུ་གིས་ རང་དོན་བློས་བཏང་སྟེ་ རྒྱལ་ཁབ་དང་མི་སེར་གྱི་མཐའ་དོན་ལུ་ ཡོདཔ་རང་ལས་བཏོན། མེདཔ་རོགས་ལས་འཚོལ། ཟེར་བའི་དཔེ་བཟུམ་འབད་ རང་ལས་འཐོན་ཁུངས་མེད་མི་ཚུ་ ཕྱི་རྒྱལ་ལས་གྲོགས་རམ་ལེན་ཏེ་ རྒྱལ་ཁབ་སྐྱོངམ་ལས་བརྟེན་ཏེ་ཨིནམ་ ང་བཅས་འབྲུག་པའི་མི་སེར་ ག་ར་གིས་ཤེས་དགོ།

འཛམ་གླིང་རྒྱལ་ཁབ་མང་ཤོས་ཅིག་ནང་ མི་སེར་ཚུ་ཞི་བདེ་མ་འཐོབ་པར་ དཀའ་སྡུག་མྱོང་མི་ལེ་ཤ་ཡོདཔ་ མིག་གིས་མཐོང་སར་ཨིན། རྒྱལ་ཁབ་མང་ཤོས་ཅིག་ནང་ དམག་གི་ཨུར་བྱེལ་དང་ ནང་འཁྲུག་གི་དཀའ་ངལ་གྱིས་ མི་སེར་ཚུ་དགའཝ་སྐྱིདཔ་ཟེར་མི་འདི་ མ་པ་ལས་མེད་པར་ དམག་འཐབ་དང་ནང་འཁྲུག་ལུ་བརྟེན་ཏེ་ ཤི་རྐྱེན་དང་ བཟའ་ཚང་ཁ་འཐོར་ཏེ་འགྱོ་དགོཔ་ལ་སོགས་པ་ མ་ཤིཝ་ལས་ དམྱལ་བའི་གནས་ནང་སྡོད་སྡོདཔ་བཟུམ་གྱི་ སྡུག་བསྔལ་རྣམ་པ་སྣ་ཚོགས་མྱོངམ་ཨིན་པས།

དེ་གིས་ཡང་མ་ཚད་པར་ མི་སེར་ཚུ་ལུ་ གཞུང་ལས་སྐྱིད་སྡུག་འདྲ་མཉམ་མ་ཐོབ་པར་ དབུལ་ཕོངས་ཀྱི་དཀའ་ངལ་ལུ་བརྟེན་ཏེ་ ཤི་རྐྱེན་བྱུང་མི་དང་ གཙང་སྦྲ་འཕྲོད་བསྟེན་གྱི་མཐུན་རྐྱེན་མེདཔ་ལས་ ནད་གཞི་མ་འདྲཝ་ཐོབ་སྟེ་ན་མི་དང་ ཕམ་གིས་ཨ་ལུ་ཚུ་ལུ་ ཤེས་ཡོན་སྦྱང་ནིའི་མཐུན་རྐྱེན་སྦྱོར་མ་ཚུགསཔ་ལས་ ན་གཞོན་ཚུ་ཤེས་ཡོན་སྦྱང་མ་ཚུགསཔ་ལ་སོགས་པའི་དཀའ་ངལ་མ་འདྲཝ་ལེ་ཤ་ འབྱུང་དང་འབྱུང་བཞིན་ཡོདཔ་ཨིན།

ང་བཅས་རའི་འབྲུག་རྒྱལ་ཁབ་འདི་ནི་ ལྷ་ཡུལ་དང་དབྱེ་བ་མེདཔ་ལས་ མི་སེར་ཚུ་ཞི་བདེའི་སྒོ་ལས་ དཀའ་ངལ་ག་ནི་ཡང་མེད་པར་ ལ་ལུ་གིས་གཞུང་གི་ཕྱག་ཞུ་ ལ་ལུ་གིས་སྒེར་གྱི་ཚོང་ལཱ་འབད་ ལ་ལུ་གིས་གཡུས་ཁ་ལས་ཕར་སོ་ནམ་གྱི་ལཱ་འབད་དེ་ བཟའ་ཚང་གཅིག་གི་མི་བཟུམ་སྦེ་ དཀའ་ངལ་ཟེར་མི་འདི་ སྐྲ་ཙམ་ཅིག་ཡང་མེད་པར་ མི་སེར་ཆ་ཁྱབ་ཁྱིམ་གཅིག་གི་མི་བཟུམ་སྦེ་ མཐུན་ལམ་དམ་ཟབ་ཀྱི་སྒོ་ལས་ དཔའ་ཉམས་དང་སྤྲོ་ཉམས་ཀྱི་ངང་ལུ་སྡོད་ནི་ཡོད་མི་འདི་ མི་དབང་རྒྱལཔོ་རིམ་བྱོན་ཚུ་གི་ མཛད་ཕྲིན་བཟང་པོ་དང་ བཀྲིན་ལས་བརྟེན་ཏེ་ཨིནམ་ཤེས་དགོ། ང་བཅས་ར་ཆ་ཁྱབ་ འབྲུག་རྒྱལ་ཁབ་འདི་ནང་སྐྱེས་མི་འདི་ སྐྱེ་བ་ཧེ་མའི་སྨོན་ལམ་དང་ ཚོགས་བསགས་ཀྱི་འབྲས་བུ་ཨིནམ་ ག་ར་གིས་ཤེས་དགོཔ་འདི་ ཁག་ཆེ། དེ་ཡང་ སྔོན་བྱོན་རྒྱལ་བ་གོངམ་ཚུ་གིས་ འཇིག་རྟེན་སྣ་ཚོགས་ལས་ལས་བྱུང་།། ཟེར་ གསུངས་ཏེ་ཡོད་དོ་བཟུམ་སྦེ་ ད་ལྟོ་འབྲུག་རྒྱལ་ཁབ་འདི་ནང་སྐྱེས་མི་འདི་ སྐྱེ་བ་སྔ་མའི་ ལས་བཟང་པོ་ལས་བརྟེན་སྐྱེས་སྐྱེཔ་ཨིནམ་ ག་ར་གིས་མནོ་བསམ་གཏང་དགོ།

དེ་འབད་ རྒྱལ་ཁབ་འདི་ནང་ དཀའ་ངལ་ག་ནི་ཡང་མེད་པར་ སྡོད་ནི་ཐོབ་པའི་སྐབས་ མི་དབང་ཡབ་སྲས་ཚུ་གི་བཀྲིན་རྗེས་སུ་དྲན་ཞིནམ་ལས་ རང་གི་ལྕོགས་གྲུབ་དང་འཁྲིལ་ཏེ་ རྒྱལ་ཁབ་ལུ་ ལྷག་བསམ་རྣམ་དག་གི་ཐོག་ལས་ ཕྱག་ཞུ་དགོཔ་དང་ དུས་ཨ་རྟག་ར་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་གིས་ གསུངས་མི་གསུང་བཤད་དང་ཞལ་གདམས་ཚུ་སེམས་ཁར་བཞག་སྟེ་ རྒྱལ་ཁབ་ལུ་ རྒྱལ་གཅེས་ཤ་ཞེན་གྱི་ཐོག་ལས་ ལས་རྒྱུ་འབྲས་དང་ཐ་དམ་ཚིག་དཔང་ལུ་བཙུགས་ཏེ་ཕྱག་ཞུ་དགོ། དེ་སྦེ་ འབད་མ་ཤེས་པ་ཅིན་ མིའི་ལུས་ཐོབ་རུང་ མནོ་མེད་དུད་འགྲོ་སེམས་ཅན་དང་དབྱེ་བ་མེདཔ་ལས་ རྒྱལ་ཁབ་འདི་ནང་སྐྱེ་བ་ལེན་ཞིནམ་ལས་ ལཱ་ག་ཅི་ར་འབད་རུང་དོན་དང་ལྡནམ་ཅིག་འབད་དགོཔ་འདི་ ཁག་ཆེ་ཟེར་ཞུ་ནི་ཨིན།

(ཀ) ༡) གངས་བར་ནང་གི་ཆུ་འབྱུང་།། སྤྲིན་བར་ནང་གི་ཉིམ་བསྲོ།། ཟེར་མི་དེ་དཔེ་ཨིན་པས་ དེ་གི་དོན་དག་ག་ཅི་སྟོནམ་སྨོ? ཁ་གསལ་འབད་བྲིས། (སྐུགས་ 4)', 'གངས་ཀྱི་བར་ན་ཡང་ ཆུ་ འབྱུངམ་དང་ སྤྲིན་པའི་བར་ན་ཡང་ ཉིམ་ ཤར་སྟེ་ ཉིམ་བསྲོ་ (DDC p.290 ''bask in the sun'') ཚུགས་ཟེར་བའི་ དཔེ་ཨིན། དེ་གི་ དོན་དག་འདི་ དཀའ་ངལ་དང་ རྐྱེན་ངན་གྱི་ བར་ན་ཡང་ བདེ་སྐྱིད་དང་ ཕན་ཐོགས་ ཐོབ་ཚུགས་ཟེར་ སྟོནམ་ཨིན། ཡིག་རྒྱུགས་ནང་ འབྲུག་མི་ཚུ་ དཀོན་མཆོག་གི་ ཐུགས་རྗེ་དང་ མི་དབང་རྒྱལཔོ་ཚུ་གི་ བཀའ་དྲིན་ལས་ ཕྱི་རྒྱལ་ མང་ཤོས་ཅིག་ནང་ དཀའ་ངལ་ ཡོད་རུང་ ང་བཅས་ སྐྱིད་པོ་ སྡོད་ཚུགསཔ་ དེ་ལུ་ ག་བསྡུར་འབད་ཡོདཔ་ཨིན། (Claude: check)', null, '[{"point": "དཔེ་དོན་ - མཐོང་མ་ཚུགསཔ་ལས་ ལོག་སྟེ་ ཕན་ཐོགས་ ཐོབ་ནི་/ དཀའ་ངལ་གྱི་བར་ན་ཡང་ བདེ་སྐྱིད་ ཐོབ་ནི།", "marks": 2}, {"point": "ཡིག་རྒྱུགས་དང་ འབྲེལ་བ་ - འབྲུག་མི་ཚུ་ རྒྱལ་པོའི་ བཀའ་དྲིན་ལས་ དཀའ་ངལ་མེད་པར་ སྐྱིད་པོ་སྡོདཔ། ཁ་གསལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢) དམྱལ་བའི་སྡུག་བསྔལ་ཟེར་མི་དེ་ ག་ཅི་བཟུམ་ཅིག་ལུ་སླབ་སྨོ? སྡུག་བསྔལ་དེ་ཚུ་ རྒྱུ་ག་ཅི་ལས་བརྟེན་ཏེ་འབྱུངམ་ཨིན་ན་ ཁུངས་ གྱལ་ཐིག་བཞིའི་ནང་ཚངམ་སྦེ་སྐྱེལ། (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་ནང་ དམྱལ་བའི་སྡུག་བསྔལ་ ཟེར་མི་འདི་ མི་ཚུ་ མ་ཤི་བར་ ཚེ་འདི་ནང་ར་ དམྱལ་བའི་གནས་ནང་ སྡོད་སྡོདཔ་བཟུམ་ ཤི་རྐྱེན་དང་ བཟའ་ཚང་ ཁ་འཐོར་ ལ་སོགས་པའི་ སྡུག་བསྔལ་ ཚབས་ཆེན་ མྱོང་དགོཔ་ལུ་ སླབ་ཨིན། སྡུག་བསྔལ་དེ་ཚུ་ རྒྱལ་ཁབ་ མང་ཤོས་ཅིག་ནང་ དམག་འཁྲུག་དང་ ནང་འཁྲུག་ལས་ བརྟེན་ཏེ་ འབྱུངམ་ཨིན། ད་རུང་ དབུལ་ཕོངས་དང་ གཙང་སྦྲ་འཕྲོད་བསྟེན་གྱི་ མཐུན་རྐྱེན་ མེདཔ་ལས་ ནད་གཞི་ཐོབ་ནི་དང་ ཤེས་ཡོན་ སྦྱང་མ་ཚུགསཔ་ལས་ཡང་ འབྱུངམ་ཨིན།', null, '[{"point": "དམྱལ་བའི་སྡུག་བསྔལ་ - མ་ཤི་བར་ ཚེ་འདི་ནང་ར་ སྡུག་བསྔལ་ ཚབས་ཆེན་ མྱོང་ནི། (ཤི་རྐྱེན། བཟའ་ཚང་ ཁ་འཐོར)", "marks": 2}, {"point": "རྒྱུ་ - དམག་འཁྲུག། ནང་འཁྲུག། དབུལ་ཕོངས། ནད་གཞི། ཤེས་ཡོན་ མེདཔ། (ཡིག་རྒྱུགས་ལས) གྱལ་ཐིག་ ༤ ནང་", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣) འབྲུག་རྒྱལ་ཁབ་འདི་ ལྷ་ཡུལ་དང་དབྱེ་བ་མེད་པའི་ཁུངས་ག་དེ་སྦེ་ཨིན་ན? (སྐུགས་ 4)', 'ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་ནང་ མི་སེར་ཚུ་ ཞི་བདེའི་ངང་ལུ་ དཀའ་ངལ་ ག་ནི་ཡང་ མེད་པར་ སྡོདཔ་ཨིན། ལ་ལུ་གིས་ གཞུང་གི་ཕྱག་ཞུ་ ལ་ལུ་གིས་ ཚོང་ ལ་ལུ་གིས་ སོ་ནམ་ འབད་དེ་ ཁྱིམ་གཅིག་གི་ མི་བཟུམ་ མཐུན་ལམ་ དམ་ཟབ་ཀྱི་ཐོག་ལས་ དཔའ་ཉམས་དང་ སྤྲོ་ཉམས་ཀྱི་ ངང་ལུ་ སྡོདཔ་ཨིན། དེ་ཚུ་ མི་དབང་རྒྱལཔོ་ རིམ་བྱོན་ཚུ་གི་ བཀྲིན་ལས་ ཨིནམ་ལས་ ལྷ་ཡུལ་དང་ དབྱེ་བ་མེད།', null, '[{"point": "ཞི་བདེ་ དཀའ་ངལ་མེད། མི་སེར་ ཁྱིམ་གཅིག་གི་ མི་བཟུམ་ མཐུན་ལམ་དམ་ཟབ།", "marks": 2}, {"point": "རང་སོའི་ ལཱ་ (གཞུང་གཡོག་ ཚོང་ སོ་ནམ) འབད་དེ་ དཔའ་ཉམས་དང་ སྤྲོ་ཉམས་ཀྱི་ ངང་ལུ་ སྡོད། རྒྱལཔོའི་ བཀྲིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤) འབྲུག་རྒྱལ་ཁབ་འདི་ ཞི་བདེའི་ངང་ལུ་སྡོད་ནི་ཡོད་མི་འདི་ མི་སེར་གྱི་འཇོན་སྟབས་ལས་བརྟེན་ཏེ་ཨིན་ན? ག་ཅི་འབད། (སྐུགས་ 4)', 'མེན། ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་ ཞི་བདེའི་ ངང་ལུ་ སྡོད་ནི་ཡོད་མི་འདི་ སྤྱིར་ དཀོན་མཆོག་གསུམ་གྱི་ ཐུགས་རྗེ་དང་ ལྷག་པར་དུ་ མི་དབང་རྒྱལཔོ་ རིམ་བྱོན་ཚུ་གིས་ རང་དོན་ བློས་བཏང་སྟེ་ རྒྱལ་ཁབ་དང་ མི་སེར་གྱི་ མཐའ་དོན་ལུ་ མཛད་པ་ གནང་མི་ལས་ ཨིན། རང་ལུ་ མེད་མི་ཚུ་ ཕྱི་རྒྱལ་ལས་ གྲོགས་རམ་ ལེན་ཏེ་ རྒྱལ་ཁབ་ སྐྱོང་གནང་ཡི། དེ་འབདཝ་ལས་ མི་སེར་གྱི་ འཇོན་སྟབས་ ཁོ་ན་ལས་ མེན་པར་ རྒྱལཔོ་ཚུ་གི་ བཀྲིན་ལས་ ཨིན།', null, '[{"point": "ལན་ - མེན། མི་དབང་རྒྱལཔོ་ རིམ་བྱོན་ཚུ་གི་ མཛད་ཕྲིན་དང་ བཀྲིན་ (དཀོན་མཆོག་གི་ ཐུགས་རྗེ) ལས་ ཨིན།", "marks": 2}, {"point": "ཁུངས་ - རང་དོན་ བློས་བཏང་སྟེ་ མི་སེར་གྱི་ མཐའ་དོན། ཕྱི་རྒྱལ་ལས་ གྲོགས་རམ་ ལེན་ཏེ་ རྒྱལ་ཁབ་ སྐྱོང་། (ཡིག་རྒྱུགས་ལས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥) གོང་གི་ཡིག་རྒྱུགས་དེ་ལུ་བརྟེན་ཏེ་ ཁྱོད་ཀྱི་སེམས་ལུ་འགྱུར་བ་ག་ཅི་ར་འོང་ཡི? བསམ་འཆར་ གྱལ་ཐིག་བཞིའི་ནང་བཅུད་བསྡུ་སྟེ་བྲིས། (སྐུགས་ 4)', '༡. ང་ འབྲུག་ནང་ སྐྱེས་མི་འདི་ ལས་བཟང་པོའི་ འབྲས་བུ་ཨིནམ་ ཧ་གོ་ཡི། ༢. མི་དབང་ཡབ་སྲས་ཚུ་གི་ བཀྲིན་ དུས་ཨ་རྟག་ར་ དྲན་དགོཔ་ ཤེས་ཡི། ༣. ང་གིས་ རང་གི་ ལྕོགས་གྲུབ་དང་འཁྲིལ་ཏེ་ ལྷག་བསམ་ རྣམ་དག་གི་ཐོག་ལས་ ལས་རྒྱུ་འབྲས་དང་ ཐ་དམ་ཚིག་ དཔང་ལུ་བཙུགས་ཏེ་ ཕྱག་ཞུ་ནི་ཨིན། ༤. ལཱ་ ག་ཅི་ འབད་རུང་ དོན་དང་ལྡནམ་ཅིག་ འབད་ནི་གི་ སེམས་ཤུགས་ བསྐྱེད་ཡི།', null, '[{"point": "བསམ་འཆར་ ༤ (རེ་ལུ་ ༡) - རྒྱལཔོའི་ བཀྲིན་ དྲན། ལྷག་བསམ་ རྣམ་དག་གིས་ ཕྱག་ཞུ། ལས་རྒྱུ་འབྲས་དང་ ཐ་དམ་ཚིག། ལཱ་ དོན་དང་ལྡནམ་ འབད། (ཡང་ན་ འདྲ་མཚུངས) གྱལ་ཐིག་ ༤ ནང་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་ ཀ་ ཁ་ ག་ ང་ སྦེ་བཞི་རེ་ཡོདཔ་ལས་ ལན་ངོ་མ་ག་ཨིན་མི་འདི་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་ལུ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ཕྱི་རྒྱལ་ལས་གྲོགས་རམ་ལེན་མི་འདི། ཀ རང་ལས་འཐོན་ཁུངས་མེད་མི་ཚུ་གི་དོན་ལུ་ཨིན། ཁ ཕྱི་རྒྱལ་གྱི་མི་ཚུ་ལུ་སྟེར་ནིའི་དོན་ལུ་ཨིན། ག དམག་འཐབ་ནིའི་དོན་ལུ་ཨིན། ང ཚོང་ལཱ་འབད་ནིའི་དོན་ལུ་ཨིན།
༢) རྒྱལ་ཁབ་མང་ཤོས་ཅིག་ནང་། ཀ ཞི་བདེ་མེད། ཁ ནང་འཁྲུག་མེད། ག དམག་འཁྲུག་མེད། ང དམག་འཐབ་མེད།
༣) འབྲུག་རྒྱལ་ཁབ་ནང་ མཐུན་ལམ་དམ་ཟབ་ཡོད་མི་འདི། ཀ དཀོན་མཆོག་གི་ཐུགས་རྗེ་ལས་ཨིན། ཁ མི་སེར་གྱི་བསོད་ནམས་ལས་ཨིན། ག རྒྱལ་པོའི་བཀའ་དྲིན་ལས་ཨིན། ང ཕ་མའི་སྨོན་ལམ་ལས་ཨིན།
༤) ཐ་དམ་ཚིག་ཟེར་མི་འདི། ཀ ཁས་བླངས་འབད་བའི་ཐ་ཚིག་ལས་འགལ་མི་ལུ་སླབ་ཨིན། ཁ ཁས་བླངས་འབད་བའི་ཐ་ཚིག་ལས་མ་འགལ་མི་ལུ་སླབ་ཨིན། ག ཁས་བླངས་འབད་བའི་ཐ་ཚིག་ལུ་བརྩི་བཀུར་མེད་མི་ལུ་སླབ་ཨིན། ང ཁས་བླངས་འབད་བའི་ཐ་ཚིག་ལུ་བརྩི་མཐོང་མེད་མི་ལུ་སླབ་ཨིན།
༥) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་རྒྱལ་ཁབ་ནང་སྐྱེས་མི་འདི། ཀ སྐྱེ་བ་ཧེ་མའི་སྨོན་ལམ་དང་ཚོགས་བསགས་ཀྱི་འབྲས་བུ་ཨིན། ཁ ཕ་མའི་ནོར་གྱི་འབྲས་བུ་ཨིན། ག གཞུང་གི་ཁྲིམས་ཀྱི་འབྲས་བུ་ཨིན། ང ཕྱི་རྒྱལ་གྱི་གྲོགས་རམ་གྱི་འབྲས་བུ་ཨིན། (སྐུགས་ 5)', '༡) ཀ  ༢) ཀ  ༣) ག  ༤) ཁ  ༥) ཀ', null, '[{"point": "༡) ཀ (new)", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ག", "marks": 1}, {"point": "༤) ཁ", "marks": 1}, {"point": "༥) ཀ (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲཝ་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New) ཞི་འཇམ། ༢) མ་འདྲཝ། ༣) (New) ཕ་མ། ༤) (New) ན་ཚ། ༥) (New) དཀའ་སྡུག། (སྐུགས་ 5)', '༡) ཞི་བདེ། (DDC p.810) ༢) སྣ་ཚོགས། (p.664-665) ༣) ཕམ། (p.557) ༤) ནད་གཞི། (p.477, 487) ༥) དཀའ་ངལ། (p.8) (Claude''s answers: check)', null, '[{"point": "༡) ཞི་བདེ། (new)", "marks": 1}, {"point": "༢) སྣ་ཚོགས།", "marks": 1}, {"point": "༣) ཕམ། (new)", "marks": 1}, {"point": "༤) ནད་གཞི། (new)", "marks": 1}, {"point": "༥) དཀའ་ངལ། (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་ མིང་ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) མཐུན་རྐྱེན། ༢) ནང་འཁྲུག། ༣) རྒྱུ་འབྲས། ༤) (New) དབུལ་ཕོངས། ༥) ལྕོགས་གྲུབ། (སྐུགས་ 5)', '༡) མཐུན་རྐྱེན་ - ལཱ་ཅིག་ འབད་ནི་ལུ་ དགོ་པའི་ ཅ་ཆས་དང་ རོགས་རམ། (DDC p.374) ༢) ནང་འཁྲུག་ - རྒྱལ་ཁབ་ཅིག་ ནང་འཁོད་ མི་ཚུ་ ཕན་ཚུན་ འཁྲུག་ནི། (p.482) ༣) རྒྱུ་འབྲས་ - རྒྱུ་དང་ འབྲས་བུ། ལས་ བཟང་ངན་གྱི་ འབྲས་བུ། (p.181) ༤) དབུལ་ཕོངས་ - ལྟོ་གོས་ མ་ལང་བའི་ དབུལ་པོ། (p.633) ༥) ལྕོགས་གྲུབ་ - ལཱ་ འབད་ཚུགས་པའི་ ནུས་པ། (p.239)', null, '[{"point": "༡) མཐུན་རྐྱེན་ - ལཱ་ཅིག་ འབད་ནི་ལུ་ དགོ་པའི་ ཅ་ཆས་དང་ རོགས་རམ།", "marks": 1}, {"point": "༢) ནང་འཁྲུག་ - རྒྱལ་ཁབ་ ནང་འཁོད་ མི་ནང་ ཕན་ཚུན་ བར་ན་ འཁྲུག་ནི།", "marks": 1}, {"point": "༣) རྒྱུ་འབྲས་ - རྒྱུ་དང་ འབྲས་བུ། (ལས་ བཟང་ངན་ ཀྱི་ འབྲས་བུ)", "marks": 1}, {"point": "༤) དབུལ་ཕོངས་ - ལྟོ་གོས་ ལ་སོགས་པ་ མ་ལང་བར་ དབུལ་པོ་ཡོདཔ། (new)", "marks": 1}, {"point": "༥) ལྕོགས་གྲུབ་ - ལཱ་ འབད་ཚུགས་པའི་ ནུས་པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2020-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་སྐད་སྒྱུར་འབད། གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་སྐུགས་བྱིན་ནི་ཨིན། (སྐུགས་ ༡༥)

Professional Standards for Teachers

Quality teaching arises from sound knowledge of subject and classroom practices, founded on teacher''s deep love for children, enduring passion for learning, and firm conviction that education can transform lives. The BPST is built on the unique Bhutanese values of tha dam-tshig ley gju-drey and philosophies of child centeredness, inclusivity and lifelong learning.

The BPST articulates teacher quality within the framework of seven standards, which are elaborated in 37 focus areas, comprehensively encompassing teacher''s professional and personal practices. It ensures quality teacher preparation in pre-service teacher training to being exemplary in-service classroom practitioners.

Each focus area is elaborated into well-defined indicators across four career stages, viz. Beginning, Proficient, Accomplished, and Distinguished.

The indicators across the career stages are designed to stand as a continuum with gradual progression in professional learning, classroom practices and professional engagement.

(Source: Bhutan Professional Standards for Teachers Policy Document 2020, Ministry of Education, Bhutan)', 'ལན་གྱི་དཔེ།
སློབ་དཔོན་གྱི་ ལཱ་རིགས་ཀྱི་ ཚད་གཞི།
སློབ་སྟོན་ སྤུས་ཚད་ལྡན་པ་འདི་ སློབ་ཚན་དང་ སློབ་ཁང་ནང་གི་ ལག་ལེན་ལུ་ ཤེས་ཚད་ བརྟན་ཏོག་ཏོ་ ཡོད་མི་ལས་ འབྱུངམ་ཨིན་ཏེ་ དེ་ཡང་ སློབ་དཔོན་གྱིས་ ཨ་ལོ་ཚུ་ལུ་ བརྩེ་བ་ གཏིང་ཟབ་ ཡོདཔ་དང་ སློབ་སྦྱོང་ལུ་ སྤྲོ་བ་ ཡུན་བརྟན་ཡོདཔ་ དེ་ལས་ ཤེས་ཡོན་གྱིས་ མི་ཚེ་ འགྱུར་བ་ བཏང་ཚུགས་ཟེར་བའི་ ངེས་ཤེས་ བརྟན་པོ་ལུ་ གཞི་བཞགཔ་ཨིན། BPST འདི་ འབྲུག་གི་ ཐུན་མོང་མ་ཡིན་པའི་ གཞི་རྩའི་ཁྱད་ཆོས་ ཐ་དམ་ཚིག་ ལས་རྒྱུ་འབྲས་དང་ ཨ་ལོ་ གཙོ་བོར་བཏོན་ནི། ག་ར་ ཚུད་པའི་ ཤེས་ཡོན། དེ་ལས་ མི་ཚེ་ཧྲིལ་བུམ་གྱི་ སློབ་སྦྱོང་ ཟེར་བའི་ ལྟ་བ་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ བཟོ་ཡོདཔ་ཨིན།
BPST གིས་ སློབ་དཔོན་གྱི་ སྤུས་ཚད་འདི་ ཚད་གཞི་ བདུན་གྱི་ སྒྲོམ་གཞི་ནང་ གསལ་བཀོད་འབད་དེ་ཡོདཔ་དང་ ཚད་གཞི་དེ་ཚུ་ དམིགས་ཕྱོགས་ ༣༧ ནང་ རྒྱས་བཤད་འབད་དེ་ སློབ་དཔོན་གྱི་ ལཱ་རིགས་དང་ སྒེར་གྱི་ ལག་ལེན་ ཆ་མཉམ་ ཚུད་དེ་ཡོད། དེ་གིས་ ལཱ་ཧེ་མའི་ སློབ་དཔོན་ སྦྱོང་བརྡར་ལས་ འགོ་བཙུགས་ཏེ་ ལཱ་འཁོད་ སློབ་ཁང་ནང་གི་ ལག་ལེན་པ་ དཔེ་སྟོན་ཅན་ ཨིན་ཚུན་ཚོད་ སློབ་དཔོན་གྲ་སྒྲིག་ སྤུས་ཚད་ལྡན་པ་ ངེས་བརྟན་བཟོཝ་ཨིན།
དམིགས་ཕྱོགས་རེ་རེ་ ལཱ་རིགས་ཀྱི་ གནས་རིམ་ བཞི་ ཟེར་བ་ འགོ་བཙུགས་པ། ཉམས་མྱོང་ཅན། ཀུན་རྫོགས། དེ་ལས་ ཁྱད་འཕགས་ ཚུ་ནང་ ཁ་གསལ་ཅན་གྱི་ རྟགས་མཚན་ཚུ་ནང་ རྒྱས་བཤད་འབད་དེ་ཡོད།
གནས་རིམ་ཚུ་ནང་གི་ རྟགས་མཚན་ཚུ་ ལཱ་རིགས་ཀྱི་ སློབ་སྦྱོང་། སློབ་ཁང་ནང་གི་ ལག་ལེན། ལཱ་རིགས་ཀྱི་ བཅའ་མར་གཏོགས་ནི་ཚུ་ནང་ རིམ་གྱིས་ ཡར་འཕེལ་འགྱོ་བའི་ རྒྱུན་རིམ་ཅིག་སྦེ་ བཟོ་ཡོདཔ་ཨིན།
(འབྱུང་ཁུངས། འབྲུག་གི་ སློབ་དཔོན་གྱི་ ལཱ་རིགས་ཀྱི་ ཚད་གཞི་ སྲིད་བྱུས་ཡིག་ཆ་ ༢༠༢༠ ཤེས་རིག་ལྷན་ཁག)', null, '[{"point": "དོན་ཚན་དང་པ་ - སློབ་སྟོན་ སྤུས་ཚད་ཀྱི་ གཞི་རྩ་ (ཤེས་ཚད། ཨ་ལོ་ལུ་ བརྩེ་བ། སྤྲོ་བ། ངེས་ཤེས) དང་ ཐ་དམ་ཚིག་ ལས་རྒྱུ་འབྲས། ཨ་ལོ་ གཙོ་བོ། ག་ར་ཚུད། མི་ཚེ་གཅིག་གི་ སློབ་སྦྱོང་།", "marks": 5}, {"point": "དོན་ཚན་གཉིས་པ་ - ཚད་གཞི་ ༧ དམིགས་ཕྱོགས་ ༣༧ ལཱ་ཧེ་མའི་ སྦྱོང་བརྡར་ལས་ ལཱ་འཁོད་ དཔེ་སྟོན་ཅན་ ཚུན་ཚོད།", "marks": 4}, {"point": "དོན་ཚན་གསུམ་པ་དང་ བཞི་པ་ - གནས་རིམ་ བཞི་ (འགོ་བཙུགས། ཉམས་མྱོང་ཅན། ཀུན་རྫོགས། ཁྱད་འཕགས) དང་ རིམ་གྱིས་ ཡར་འཕེལ།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྡེབ་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text typed again from the page images (the PDF text layer is mangled): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for General Graduates", "year": 2020, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New) རྫོང་ཁའི་ ཡི་གུ་ནང་ གསལ་བྱེད་ཀྱི་ ཡི་གུ་ ག་དེམ་ཅིག་ཡོད?', null, 'གསལ་བྱེད་ སུམ་ཅུ་ (ཀ་ལས་ ཨ་ཚུན) ཡོད། ༤ - དབྱངས། ༥ - སྔོན་འཇུག། ༡༠ - རྗེས་འཇུག། (Grammar of Dzongkha p.11 ''Thirty Letters'')', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤ ཡོད།', false, 1), ('B', '༣༠ ཡོད།', true, 2), ('C', '༥ ཡོད།', false, 3), ('D', '༡༠ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New) རྗེས་འཇུག་གི་ཡི་གུ་ ག་དེམ་ཅིག་ཡོད?', null, 'རྗེས་འཇུག་ བཅུ་ - ག་ ང་ ད་ ན་ བ་ མ་ འ་ ར་ ལ་ ས། ༥ - སྔོན་འཇུག། ༢ - ཡང་འཇུག། ༣༠ - གསལ་བྱེད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢ ཡོད།', false, 1), ('B', '༣༠ ཡོད།', false, 2), ('C', '༡༠ ཡོད།', true, 3), ('D', '༥ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
commit;

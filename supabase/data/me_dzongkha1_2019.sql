-- ME Paper I (Dzongkha category): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'), 'formal-writing', 'Formal writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཀ༽ འབྲུག་གི་རྒྱལ་ས་ལྟེ་བ་ཐིམ་ཕུག་ཁྲོམ་ཁར་ ལོ་ཅིག་བ་ལོ་ཅིག་ སྣུམ་འཁོར་གྱི་གྱངས་ཁ་ ཡར་སེང་འགྱོཝ་ལས་ འཁོར་ལམ་བདའ་སྟེ་ སྣུམ་འཁོར་མ་ཤོང་པའི་དཀའ་ངལ་ འཐོན་དོ་ཡོད་མི་འདི་ ཐབས་ལམ་ག་ཅིའི་ཐོག་ལས་ བསལ་ཚུགས་ག་ འཆར་སྣང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ཐིམ་ཕུག་ཁྲོམ་ནང་ ལོ་ཅིག་བ་ལོ་ཅིག་ སྣུམ་འཁོར་ ཡར་སེང་ འགྱོ་སྟེ་ ཉིནམ་རེ་ ལམ་བདའ་ (traffic jam) དང་ བཞག་ས་ མ་ལངམ་གི་ དཀའ་ངལ་ སྦོམ་ ཐོན་ཡོད།
རྒྱུ་རྐྱེན: ༡. ཁྱིམ་ཚང་ མང་ཤོས་ཀྱིས་ སྒེར་གྱི་ སྣུམ་འཁོར་ ཉོ་ནི། ༢. ཁྲོམ་གྱི་ འཁོར་ལམ་ ཞེང་ཚད་ ཆུང་སུ་ཡོདཔ། ༣. ལཱ་གཡོག་ དང་ སློབ་གྲྭ་ ཚུ་ ཁྲོམ་ ལྟེ་བ་ ནང་ རྐྱངམ་ཅིག་ ཡོདཔ། ༤. བྷཱསི་ ཞབས་ཏོག་ ཉུང་བ།
ཐབས་ལམ: ༡. མི་དམངས་ བྷཱསི་ ཡར་སེང་ དང་ དུས་ཚོད་ ཀྲིག་ཀྲི། ༢. ཁྲོམ་ ནང་ སྣུམ་འཁོར་ བཞག་ས་ ཐོག་བརྩེགས་ ཅན་ བཟོ། ༣. སྣུམ་འཁོར་ ནང་འདྲེན་ལུ་ ཚད་འཛིན་ དང་ ཁྲལ། ༤. ལཱ་གཡོག་པ་ ཚུ་གིས་ སྣུམ་འཁོར་ མཉམ་སྤྱོད། ༥. གོམ་ལམ་ དང་ རྐང་འཁོར་ (bicycle) གྱི་ ལམ། ༦. ཁྲོམ་གཞི་ ལྟེ་བ་ ཕྱི་ཁ་ལུ་ ཡང་ བཀྲམ།
མཇུག་བསྡུ: གཞུང་ དང་ མི་སེར་ གཉིས་ཆ་ར་གིས་ མཉམ་འབྲེལ་ འབད་བ་ཅིན་ ཐིམ་ཕུག་ ཁྲོམ་ ཞི་བདེ་ དང་ གཙང་སྦྲ་ ཅན་ཅིག་ བཟོ་ཚུགས།', null, '[{"point": "དཀའ་ངལ་གྱི་ རྒྱུ་རྐྱེན་: སྣུམ་འཁོར་ སྒེར་གྱི་ གྱངས་ཁ་ ཡར་སེང། འཁོར་ལམ་ ཞེང་ཚད་ ཆུང། ཕྱི་ཁར་ བཞག་སའི་ ས་ཁོངས་ (parking) མ་ལངམ། མི་དམངས་ སྐྱེལ་འདྲེན་ (བྷཱསི) ཞན་པ།", "marks": 6}, {"point": "ཐབས་ལམ་: མི་དམངས་ སྐྱེལ་འདྲེན་ ལེགས་བཅོས། སྣུམ་འཁོར་ བཞག་ས་ གསརཔ། འཁོར་ལམ་ རྒྱ་སྐྱེད་ དང་ གོམ་ལམ། ནང་འདྲེན་ ཚད་འཛིན་ (ཁྲལ)། སྣུམ་འཁོར་ མཉམ་སྤྱོད (car pool)། ཁྲོམ་གཞི་ འཆར་གཞི་ ཕྱོགས་ཡོངས།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ ང་བཅས་ར་འབྲུག་ནང་འཁོད་ཀྱི་ ལུང་ཕྱོགས་ཁག་ལས་ཐོན་པའི་ དུག་རྫས་དང་མ་འདྲེས་པའི་ རང་བཞིན་གྱི་ཚོད་བསྲེ་ཚུ་ལུ་བརྟེན་ བཙོང་མི་དང་ཉོ་ཟ་མི་གཉིས་ཆ་ར་ལུ་ ཁེ་ཕན་ཡོད་པའི་ཁར་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་ལུ་ཡང་ ཕན་ཐོགས་ཡོད་པའི་སྐོར་ལས་ རྒྱས་བཤད་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་ནང་ ལུང་ཕྱོགས་ སོ་སོ་ལས་ ཐོན་མི་ རང་བཞིན་གྱི་ (organic) ཚོད་བསྲེ་ ཚུ་ ལུ་ དུག་རྫས་ (ལྡུམ་སྨན་ སྲིན་སྨན) མ་འདྲེས་པས།
ཉོ་ཟ་མི་ལུ་ ཁེ་ཕན: ༡. ལུས་ཀྱི་ འཕྲོད་བསྟེན་ ལུ་ ཕན། ནད་ཀྱི་ ཉེན་ཁ་ ཉུང་། ༢. ཚོད་བསྲེ་ སོ་སོར་ བཞུགས་ ཞིམ་པ།
བཙོང་མི་ལུ་ ཁེ་ཕན: ༡. གོང་ཚད་ ལེགས་ཤོམ་ ཐོབ། ༢. དུག་རྫས་ ཉོ་ནིའི་ འགྲོ་སོང་ མེད། ༣. ས་ཆ་ བཅུད་ ཉམས་ མི་འགྱོ།
རྒྱལ་ཁབ་ཀྱི་ དཔལ་འབྱོར: ༡. ཕྱི་ཁ་ལས་ ཚོད་བསྲེ་ ནང་འདྲེན་ མར་ཕབ་ འགྱོཝ་ལས་ དངུལ་ ནང་འཁོད་ ལུ་ ལུས། ༢. ཞིང་བདག་ ཚུ་ ལུ་ ལཱ་གཡོག་ དང་ ཡོང་འབབ། ༣. རང་མགོ་རང་འདྲོང་ ཡར་སེང། ༤. "བཟའ་ཆས་ ཉེན་སྲུང་" (food security) ༥. ཕྱིར་ཚོང་ དང་ ལྟ་བཤལ་ (organic) གི་ མིང་གཏམ།
མཇུག་བསྡུ: གཞུང་གིས་ ཞིང་བདག་ ཚུ་ལུ་ རྒྱབ་སྐྱོར་ (ས་བཅུད་ སྦྱོང་བརྡར་ ཚོང་ཁང) འབད་དེ་ རང་བཞིན་ གྱི་ སོ་ནམ་ ཡར་རྒྱས་ གཏང་དགོ།', null, '[{"point": "ཁེ་ཕན་: ཉོ་ཟ་མི་ལུ་ འཕྲོད་བསྟེན་ (དུག་རྫས་ མེདཔ) བཙོང་མི་ (ཞིང་བདག) ལུ་ ཁེ་འབབ། ས་ཆ་ དང་ མཐའ་འཁོར་ སྲུང་སྐྱོབ།", "marks": 6}, {"point": "དཔལ་འབྱོར་: ནང་འདྲེན་ མར་ཕབ་ (དངུལ་ ཕྱི་ཁར་ མ་འཐོན)། རང་མགོ་རང་འདྲོང། ལཱ་གཡོག། ཕྱིར་ཚོང་ གི་ གོ་སྐབས། ལྟ་བཤལ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ ཁྱོད་ར་ཆུང་ཀུ་བསྒང་ལས་ ཕྱི་རྒྱལ་ཨ་མི་རི་ཀ་ལུ་ ཤེས་ཡོན་སྦྱངས་ཏེ་ ད་རེས་གཙུག་ལག་མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་མི་ རྣམ་རྒྱལ་ཟེར་མི་ཅིག་ཨིནམ་བཟོ་སྟེ་ ཁྱོད་ཀྱིས་ཤེས་རིག་ལྷན་ཁག་གི་དྲུང་ཆེན་ལུ་ ང་བཅས་རའི་རྒྱལ་ཁབ་ཀྱི་ཤེས་རིག་རྩ་གཞུང་ཚུ་ དུས་མཐུན་དང་ལེགས་བཅོས་འབད་དགོ་པའི་ ཁུངས་དང་དགོས་པ་ཚུ་ གསལ་རིལ་རི་སྦེ་བཀོད་ཐོག་ལས་ ད་རིས་ནངས་པའི་ལུགས་སྲོལ་དང་མཐུན་པའི་ ད་སྲོལ་གྱི་ཞུ་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ཞུ་མི: རྣམ་རྒྱལ། (ཁ་བྱང ...) ཟླ་ཚེས ......
ཞུ་ས: དྲུང་ཆེན་ མཆོག ཤེས་རིག་ལྷན་ཁག ཐིམ་ཕུག
ཞུ་དོན: ཤེས་རིག་ རྩ་གཞུང་ དུས་མཐུན་ དང་ ལེགས་བཅོས་ འབད་དགོ་པའི་ སྐོར།
ང་ ཆུང་ཀུ་ བསྒང་ལས་ ཨ་མི་རི་ཀ་ནང་ ཤེས་ཡོན་ སྦྱངས་ཏེ་ ད་རེས་ གཙུག་ལག་ མཐོ་རིམ་ མཐར་འཁྱོལ་ ཡོདཔ་ལས་ ཉམས་མྱོང་ དུམ་གྲ་ ཞུ་ནི་ཨིན།
༡. སློབ་སྦྱོང་ འདི་ ངག་བཤད་ དང་ ཁ་ཐུག་ཁར་ བཟུང་ནི་ ལས་ ལག་ལེན་ (project, research) གུ་ གཙོ་བོ་ བཏོན་དགོ།
༢. ཚན་རིག་ འཕྲུལ་རིག་ དང་ བརྡ་དོན་ འཕྲུལ་རིག་ (ICT) གི་ ཤེས་ཡོན་ ཡར་སེང་ གཏང་དགོ།
༣. ལག་ཤེས་ སྦྱོང་བརྡར་ དང་ ལཱ་གཡོག་ ཁ་ཐུག་ཅན་ གྱི་ སློབ་ཚན་ ཚུ་ བཙུགས་དགོ།
༤. རྒྱལ་ཡོངས་ སྐད་ཡིག་ རྫོང་ཁ་ དང་ སྲོལ་རྒྱུན་ གྱི་ ཁྱད་ཆོས་ མ་ཉམས་པར་ བཞག་དགོ།
༥. སློབ་དཔོན་ ཚུ་ལུ་ སྦྱོང་བརྡར་ དང་ མཐུན་རྐྱེན་ བྱིན་དགོ།
དེ་ཚུ་གིས་ ན་གཞོན་ ཚུ་ འཛམ་གླིང་ ལུ་ འགྲན་ཚུགས་མི་ དང་ རྒྱལ་ཁབ་ལུ་ ཕན་མི་ ཅིག་ བཟོ་ཚུགས་ཟེར་ ཞུ་ནི་ཨིན། ཞུ་བ་ ཕུལ།
ཞུ་མི་ རྣམ་རྒྱལ། (མཚན་རྟགས)', null, '[{"point": "ད་སྲོལ་ ཞུ་ཡིག་གི་ བཀོད་རྣམ་: ཞུ་མི་ ཁ་བྱང་ ཟླ་ཚེས། ཞུ་ས་ (དྲུང་ཆེན། ཤེས་རིག་ལྷན་ཁག ཐིམ་ཕུག)། ཞུ་དོན།", "marks": 5}, {"point": "ཁུངས་ དང་ དགོས་པ་: དུས་མཐུན་ ལག་ལེན་ (ཚན་རིག་ འཕྲུལ་རིག) ལག་ཤེས། ལཱ་གཡོག་ཁ་ཐུག་ཅན། ཕྱི་རྒྱལ་ ཉམས་མྱོང་གི་ དཔེ། རང་ལུགས་ སྲོལ་རྒྱུན་ མ་ཉམས་པ།", "marks": 7}, {"point": "ཞེ་ས་ མཇུག་ཚིག་ མཚན་རྟགས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་ར་བསོད་ནམས་ཨིནམ་སྦེ་ ཆ་བཞག་ཞིནམ་ལས་ ཁྱོད་ཟླ་ངོ་ ༡ གཡུས་ཁ་ལུ་ ཕ་མའི་ཆ་རོགས་སྦེ་ སོ་ནམ་དང་སྒོ་ནོར་འཚོ་སྐྱོང་གི་ ལཱ་རིགས་སྣ་ཚོགས་འབད་ཡོད་པའི་ དགའ་སྤྲོའི་ཚོར་བ་དང་ཉམས་མོང་ཚུ་ དོན་ཚན་སྦེ་བཙུགས་ཞིནམ་ལས་ ཁྱོད་རའི་ནུ་གཅུང་ ཁྲོམ་ཁར་ལཱ་གཡོག་འཚོལ་སྡོད་མི་པདྨ་ལུ་ ཁོ་གི་ཚོར་སྣང་འགྱུར་ཏེ་ ལོག་གཡུས་ཁར་ ཕ་མའི་ཆ་རོགས་འབད་བར་ལོག་ཚུགས་པའི་ སྔར་སྲོལ་གྱི་གཏང་ཡིག་ ཚད་ལྡན་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
ཁ་བྱང་ ...... ཟླ་ཚེས་ ......
གཅེས་པའི་ ནུ་གཅུང་ པདྨ་ ལུ།
ཁྱོད་ ཁྲོམ་ཁར་ བདེ་ཏོག་ཏོ་ ཡོདཔ་ རེ་ཞུ། ང་ ཟླ་ངོ་ གཅིག་ གཡུས་ཁ་ལུ་ ཕ་མའི་ ཆ་རོགས་ འབད་ ཡོདཔ་ལས་ ཉམས་མྱོང་ དུམ་གྲ་ སླབ་ནི།
༡. ཞིང་ རྨོ་ སོན་ བཏབ་ ཆུ་ བཏང་ སྟེ་ ལཱ་ འབདཝ་ད་ ལུས་ སྟོབས་ ལྡན་ སེམས་ ཡང་ སྐྱིད།
༢. ནོར་ ལུ་ རྩྭ་ བྱིན་ འོམ་ བཞོ་ མར་ བཙོས་ ཏེ་ རང་ ཟ་ནི་ ལེ་ཤ་ ཐོབ།
༣. ཕ་མ་ ཚུ་ ང་ ལོག་ ཡོང་ཡོདཔ་ལས་ དགའ་ཏོག་ཏོ་ འདུག
ཁྲོམ་ ནང་ གླ་ཆ་ ཁྲལ་ ཆེ་ ལཱ་གཡོག་ ཐོབ་ ནི་ ལཱ་ཁག་ ཡོདཔ་ ཤེས། གཡུས་ཁ་ལུ་ སོ་ནམ་ སྒོ་ནོར་ དང་ ཚོད་བསྲེ་ འབད་ བ་ཅིན་ རང་ ཁེ་ཕན་ ཡང་ ཡོད། ཕ་མ་ རྒས་ཤུལ་ ལུ་ རྒྱབ་སྐྱོར་ ཡང་ འབད་ ཚུགས། ཁྱོད་ ལོག་ཡོང་ ཟེར་ རེ་བ་ཨིན།
ཁྱོད་ཀྱི་ ཨཱ་ཅུ་ བསོད་ནམས། (མཚན་རྟགས)', null, '[{"point": "སྔར་སྲོལ་ གཏང་ཡིག་ གི་ བཀོད་རྣམ་: མགོ་ཡིག (བཀྲ་ཤིས་བདེ་ལེགས / ཕྱག་འཚལ) ཁ་བྱང་ ཟླ་ཚེས། ནུ་གཅུང་ ལུ་ འཚམས་འདྲི།", "marks": 4}, {"point": "ཉམས་མྱོང་ དོན་ཚན་: ཞིང་ལཱ་ (ཞིང་རྨོ་ སོན་བཏབ་ ཆུ་བཏང) སྒོ་ནོར་ (ནོར་ ལུག་ བྱ) ཕ་མ་ དགའ་ཚོར། ལུས་སེམས་ བདེ་བ།", "marks": 5}, {"point": "པདྨ་ ལུ་ བློ་སླབ་: ཁྲོམ་གྱི་ དཀའ་ངལ་ (གླ་ཆ་ ལཱ་མེད) གཡུས་ཁ་ལུ་ རང་ལཱ་ དང་ ཁེ་ཕན། ཕ་མ་ ཆ་རོགས་ - བྱ་བ་བཟང་པོ། མཇུག་ཚིག་ མཚན་རྟགས།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF.", "The PDF''s last word before ''letter'' (ཧན་ཏོང་ཏོ) was not readable with certainty; written as ཚད་ལྡན་ཅིག."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

ད་རིས་ནངས་པ་འཛམ་གླིང་གཅིག་འགྱུར་གྱི་གནས་སྟངས་དང་ རང་གི་རྒྱལ་ཁབ་ཀྱི་ཡར་རྒྱས་གོང་འཕེལ་གྱི་འགྱུར་བ་ཚུ་དང་འཁྲིལ་ཏེ་ མི་སྤྱིར་བཏང་ལུ་ར་ སེམས་རྣམ་གཡེང་དང་བག་མེད་སྦེ་ སྡོད་ནིའི་མཐུན་རྐྱེན་དང་ཡུལ་ཤུགས་ཆེ་བའི་རྒྱུ་རྐྱེན་དང་། སྔར་སྲོལ་གྱི་འགྲོ་ལུགས་སྡོད་ལུགས་ཚུ་ཡང་ རིམ་པ་བཞིན་དུ་བསྒྱུར་བཅོས་འགྱོ་སྟེ་ རིག་གསར་གྱི་ལམ་ལུགས་དབང་ཆེ་བའི་རྒྱུ་རྐྱེན། དེ་དང་འདྲཝ་སྦེ་ སློབ་ཕྲུག་གི་དབང་ཆ་དང་ཐོབ་དབང་བསྒྲིགས་ཏེ་ བཅའ་ཁྲིམས་དང་བཅའ་ཡིག་མང་བའི་རྒྱུ་རྐྱེན་ཚུ་ལུ་བརྟེན་ཏེ་ ན་གཞོན་སློབ་ཕྲུག་ཚུ་གི་སེམས་ཁར་དཔའ་ཉམས་བསྐྱེད་ཐོག་ལས་ ཉོན་མོངས་པའི་དབང་ལུ་ཐལ་ཏེ་ ང་རྒྱལ་ཕྲག་དོག་དང་ གཏི་མུག་དང་འཁོན་འཛིན་ལ་སོགས་པ་ཚུ་ བསྐྱེདཔ་ཨིན་མས།

དེ་གིས་འབད་ སློབ་ཕྲུག་ལ་ལུ་ཅིག་གིས་ རང་ལུ་ཚེ་འདི་དང་ཕྱི་མ་གཉིས་ལུ་ཕན་པའི་ སློབ་སྟོན་དང་ལམ་སྟོན་གནང་མིའི་སློབ་དཔོན་ཚུ་ལུ་ དད་པ་དང་མོས་གུས་བསྐྱེད་དེ་ གུས་ཞབས་དང་བརྩི་བཀུར་མ་འབད་བར་ སྐྱོན་བཏགས་ཚུགས་ཚུགསཔ་བཏགས། སྨོད་པ་རྐྱབ་ཚུགས་ཚུགསཔ་རྐྱབ་སྟེ་ ཁོང་ཐུགས་འཁྲུལ་བཅུག་ནི་དང་། ཡང་ན་ གདོང་གཟང་ངོ་རྒོལ་འབད་དེ་ བང་ཕད་རྐྱབ་ནི་ལ་སོགས་པའི་བྱ་ངན་ཚུ་འབདཝ་ཨིན་མས། དེ་སྦེ་འབད་བའི་བསྒང་ལས་ དཔེ་གཏམ་ལས། མི་ངོ་ཚ་མེདན་ཁྱི་དང་འདྲ། །ཁྱི་མཇུག་མ་མེདན་ཧཝ་རིལ་རི།། ཟེར་སླབ་དོ་བཟུམ་སྦེ་ མི་གཞན་གྱིས་རང་ལུ་ཁྲེལ་དང་ངོ་ཚ་མེད་པའི་མི་ དཔེར་ན། མཇུགམ་མེད་པའི་རོ་ཁྱི་སྤྱང་ཁྱི་ ཧཝ་རིལ་རི་ཅིག་བཟུམ་སྦེ་ བརྩི་ནི་ཨིན་པའི་ཁར་ དམ་ཚིག་ཉམས་ཉམས་དང་བསམ་པ་སྐྱོ་སྐྱོཝ་ཅིག་སྦེ་ཆ་བཞག་སྟེ་ མིའི་སྦུག་ལུ་ཚུད་ཚུགས་པར་ཡང་ལཱ་ཁག་ཡོདཔ་ཨིན།

དེ་གིས་ཡང་མ་ཚད་པར་ བླ་མ་ལྔ་བཅུ་པ་ལས། སློབ་དཔོན་ལ་ནི་སྨོད་པ་དེ། །ཡམས་དང་འཚེ་བའི་ནད་རྣམས་དང་། །གདོན་དང་རིམས་དང་དུག་རྣམས་ཀྱིས། །རྨོངས་ཆེན་དེ་ནི་འཆི་བར་འགྱུར།། ཞེས་དང་། རྒྱུད་ལས། ཚིགས་བཅད་གཅིག་ཙམ་བསྟན་པ་ལའང༌། །བླ་མ་དག་ཏུ་མ་འཛིན་ན། །ཁྱི་ཡི་སྐྱེ་བ་བརྒྱར་བླངས་ཏེ། །རྨེ་ཤ་ཅན་དུ་སྐྱེ་བར་འགྱུར།། ཟེར་གསུང་དོ་བཟུམ་སྦེ་ ཚེ་ད་རེས་ནད་ཀྱིས་ཟུན་ནི་དང་། གདོན་གྱིས་གནོད་ནི། དུག་རྫས་ཀྱིས་མནར་ཏེ་ཤི་ནི་ལ་སོགས་པའི་ཉེན་ཁ་དང་། དེ་བཟུམ་སྦེ་ ཚེ་ཤུལ་མར་རོ་ཁྱིའི་སྐྱེ་བ་བརྒྱ་སྦེ་བླངས་ཏེ་རིགས་ངན་ལུ་སྐྱེ་ནི་དང་། དམྱལ་བར་སྐྱེ་ནི་ལ་སོགས་པའི་ཉེན་ཁ་ཚུ་ཡང་ སྦོམ་ར་ཡོདཔ་ལས་ དུས་དང་རྣམ་པ་ཀུན་ཏུ་ སེམས་དྲན་པ་བཏོན་ཞིནམ་ལས་ རང་གི་སློབ་དཔོན་ཚུ་ལུ་ ཡོན་ཏན་སྣ་ཅིག་བ་མ་སྟོན་རུང་ སེམས་ཀྱི་གདིང་ལས་ར་ བཀའ་དྲིན་དགའ་ཚོར་བསམས་ཏེ་ གུས་ཞབས་དང་བརྩི་བཀུར་ཞུ་དགོཔ་ཨིན།།

༡༽ རང་གི་སློབ་དཔོན་ཚུ་ལུ་ དད་པ་དང་མོས་གུས་བསྐྱེད་དེ་ གུས་ཞབས་དང་བརྩི་བཀུར་མ་འབད་བ་ཅིན་ མི་གཞན་གྱིས་རང་ལུ་ ག་ཅི་མེད་པའི་མི་ དཔེ་འབད་བ་ཅིན་ ག་བཟུམ་ཅིག་སྦེ་བརྩི་ནི་སྨོ? (སྐུགས་ ༣)', 'སློབ་དཔོན་ལུ་ གུས་ཞབས་ མ་འབད་བ་ཅིན་ མི་གཞན་གྱིས་ ཁྲེལ་ དང་ ངོ་ཚ་ མེད་པའི་ མི་ ཟེར་ བརྩི་ནི་ཨིན། དཔེར་ན་ མཇུགམ་ མེད་པའི་ རོ་ཁྱི་ སྤྱང་ཁྱི་ ཧཝ་རིལ་རི་ ཅིག་ བཟུམ་སྦེ་ བརྩི་སྟེ་ དམ་ཚིག་ ཉམས་ཉམས་ དང་ བསམ་པ་ སྐྱོ་སྐྱོཝ་ ཅིག་ སྦེ་ ཆ་བཞགཔ་ཨིན།', null, '[{"point": "ཁྲེལ་ དང་ ངོ་ཚ་ མེད་པའི་ མི། མཇུགམ་ མེད་པའི་ རོ་ཁྱི་ སྤྱང་ཁྱི་ ཧཝ་རིལ་རི་ ཅིག་ བཟུམ་སྦེ་ བརྩི། (དམ་ཚིག་ ཉམས་མི་ དང་ བསམ་པ་ སྐྱོ་སྐྱོཝ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2019b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ལུང་ལས་གསུངས་པའི་གོ་དོན་དང་བསྟུནམ་ད་ ཚེ་འདི་ཕྱི་གཉིས་ལུ་ ག་ཅི་ཡོད་ཟེརཝ་སྨོ? (སྐུགས་ ༣)', 'ཚེ་ད་རེས་ ནད་ཀྱིས་ ཟུན་ནི་ དང་ གདོན་གྱིས་ གནོད་ནི་ དུག་རྫས་ཀྱིས་ མནར་ཏེ་ ཤི་ནི་ ལ་སོགས་པའི་ ཉེན་ཁ་ ཡོད། ཚེ་ཤུལ་མར་ རོ་ཁྱིའི་ སྐྱེ་བ་ བརྒྱ་ བླངས་ཏེ་ རིགས་ངན་ལུ་ སྐྱེ་ནི་ དང་ དམྱལ་བར་ སྐྱེ་ནི་ ལ་སོགས་པའི་ ཉེན་ཁ་ ཡོད།', null, '[{"point": "ཚེ་འདི་ལུ་ ནད་ཀྱིས་ ཟུན་ནི། གདོན་གྱིས་ གནོད་ནི། དུག་རྫས་ཀྱིས་ ཤི་ནིའི་ ཉེན་ཁ། ཕྱི་མ་ལུ་ རོ་ཁྱིའི་ སྐྱེ་བ་ བརྒྱ། རིགས་ངན། དམྱལ་བར་ སྐྱེ་ནིའི་ ཉེན་ཁ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2019b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ སློབ་ཕྲུག་གིས་ སློབ་དཔོན་ལུ་ གུས་ཞབས་དང་བརྩི་བཀུར་ འབད་མ་བཏུབ་མི་འདི་ རྒྱུ་རྐྱེན་ག་ཅི་བཟུམ་ལུ་བརྟེན་ཏེ་ཨིན་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'འཛམ་གླིང་ གཅིག་འགྱུར་ དང་ རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་ གྱི་ འགྱུར་བ་ ཚུ་ལུ་ བརྟེན་ སེམས་ རྣམ་གཡེང་ དང་ བག་མེད་ སྦེ་ སྡོད་ནིའི་ ཡུལ་ཤུགས་ ཆེ་བ། སྔར་སྲོལ་གྱི་ འགྲོ་ལུགས་ སྡོད་ལུགས་ བསྒྱུར་བཅོས་ འགྱོ་སྟེ་ རིག་གསར་ དབང་ཆེ་བ། སློབ་ཕྲུག་གི་ དབང་ཆ་ ཐོབ་དབང་ དང་ བཅའ་ཁྲིམས་ མང་བ་ ཚུ་ལུ་ བརྟེན་ ཉོན་མོངས་ (ང་རྒྱལ་ ཕྲག་དོག་ གཏི་མུག་ འཁོན་འཛིན) སྐྱེས་ཏེ་ཨིན།', null, '[{"point": "འཛམ་གླིང་ གཅིག་འགྱུར་ དང་ གོང་འཕེལ་ གྱི་ འགྱུར་བ། སེམས་ རྣམ་གཡེང་ བག་མེད་ ཀྱི་ ཡུལ་ཤུགས། སྔར་སྲོལ་ བསྒྱུར་བཅོས་ རིག་གསར་ དབང་ཆེ། སློབ་ཕྲུག་གི་ ཐོབ་དབང་ བཅའ་ཁྲིམས་ མང་བ - ཉོན་མོངས་ (ང་རྒྱལ་ ཕྲག་དོག་ གཏི་མུག་ འཁོན་འཛིན) བསྐྱེདཔ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2019b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ དམྱལ་བར་སྐྱེ་ནི་ལ་སོགས་པའི་ཉེན་ཁ་ཚུ་ སྦོམ་ར་ཡོདཔ་ལས་ དུས་ནམ་ ག་ལུ་ ག་ཅི་བསམས་ཏེ་ ག་ཅི་འབད་དགོཔ་ཨིན་ན? (སྐུགས་ ༣)', 'དུས་ དང་ རྣམ་པ་ ཀུན་ཏུ་ སེམས་ དྲན་པ་ བཏོན་ཞིནམ་ལས་ རང་གི་ སློབ་དཔོན་ ཚུ་གིས་ ཡོན་ཏན་ སྣ་ཅིག་ བ་མ་ སྟོན་རུང་ སེམས་ཀྱི་ གདིང་ལས་ར་ བཀའ་དྲིན་ དགའ་ཚོར་ བསམས་ཏེ་ གུས་ཞབས་ དང་ བརྩི་བཀུར་ ཞུ་དགོཔ་ཨིན།', null, '[{"point": "དུས་ དང་ རྣམ་པ་ ཀུན་ཏུ་ སེམས་ དྲན་པ་ བཏོན་ཏེ་ སློབ་དཔོན་ཚུ་ ལུ་ (ཡོན་ཏན་ སྣ་ཅིག་ བ་མ་ སྟོན་རུང) སེམས་ཀྱི་ གདིང་ལས་ བཀའ་དྲིན་ དགའ་ཚོར་ བསམས་ཏེ་ གུས་ཞབས་ བརྩི་བཀུར་ ཞུ་དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2019b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ན་གཞོན་སློབ་ཕྲུག་ཚུ་གིས་ རང་གི་སློབ་དཔོན་ལུ་ གུས་ཞབས་དང་བརྩི་བཀུར་འབད་ནིའི་དོན་ལུ་ རྒྱུད་ལུ་ག་ཅི་སྤང་དགོཔ་འདུག་ག་ ཁ་གསལ་སྦེ་བྲིས། (སྐུགས་ ༣)', 'རང་གི་ རྒྱུད་ལུ་ ཡོད་པའི་ ཉོན་མོངས་ - ང་རྒྱལ་ དང་ ཕྲག་དོག གཏི་མུག འཁོན་འཛིན་ ཚུ་ སྤང་དགོ། དེ་ཡང་ སློབ་དཔོན་ལུ་ སྐྱོན་ འདོགས་ནི་ དང་ སྨོད་པ་ རྐྱབ་ནི་ གདོང་གཟང་ ངོ་རྒོལ་ འབད་ནི་ བང་ཕད་ རྐྱབ་ནི་ ཚུ་ ཡོངས་རྫོགས་ སྤང་སྟེ་ དད་པ་ དང་ མོས་གུས་ བསྐྱེད་དགོ།', null, '[{"point": "ཉོན་མོངས་ (ང་རྒྱལ་ ཕྲག་དོག་ གཏི་མུག་ འཁོན་འཛིན) སྤང་དགོ། སྐྱོན་ འདོགས་ནི་ སྨོད་པ་ རྐྱབ་ནི་ ངོ་རྒོལ་ བང་ཕད་ ལ་སོགས་པའི་ བྱ་ངན་ ཡང་ སྤང་དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2019b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ དགེ་བསྙེན་ཇག་པ་མེ་ལེན་གྱི་རྣམ་ཐར་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

དཔལ་འབྲུག་པའི་བཀའ་སྲུང་ཆེན་པོ་དགེ་བསྙེན་ཇག་པ་མེ་ལེན་དེ་ནི་མཁས་གྲུབ་འཇམ་དབྱངས་ཀུན་དགའ་སེང་གེ་མཆོག་འབྲུག་བདེ་ཆེན་ཕུག་གི་གནས་གཞི་གཟུང་བར་ཕེབས་དུས། སྲུང་མའི་དབང་པོ་འདི་ཉིད་ཀྱིས་ཀྱང་རང་གཟུགས་བསྟན་ནས་བཀའི་འབངས་སུ་ཞུགས་པའི་སྐབས། གནས་མཆོག་བདེ་ཆེན་ཕུག་ཏུ་བཙན་ཆེན་ཇག་པ་མེ་ལེན་གྱི་དཀྱིལ་སྒར་དུ་ཆགས་པ་ལས། ཆོས་རྗེ་འབྲུག་པའི་བསྟན་སྲུང་འཕྲིན་ལས་ཀྱི་བདག་པོར་ཡང་རང་བཞིན་ལྷུན་གྲུབ་ཏུ་གྱུར།

དེ་ནས་མཐུ་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོ་ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་སྤྱན་སྔར་ཡང་ཅི་བཅོལ་གྱི་འཕྲིན་ལས་ཐོགས་མེད་བསྒྲུབ་པས་ན། སྲིད་གསུམ་ཟིལ་གནོན་དགྲ་དཔུང་འཇོམས་པའི་དམག་དཔོན་ཆེན་པོར་དཔའ་བོའི་དར་ཆེན་ཕྱག་ཏུ་འབུལ་བར་བྱས་སོ།། དོན་དུ་སྲུང་མའི་དབང་པོ་འདི་ཉིད་སྣང་མཐའ་རྟ་མཆོག་དབང་གི་ངོ་བོར་གྲུབ་པས་ཡི་དམ་གྱི་ལྷར་བསྙེན་ནས་བསྒྲུབ་ཀྱང་ཆོག་པ་ལུང་རིགས་གཉིས་ཀས་གྲུབ་པ་ཡིན་ཅིང༌།

གལ་ཏེ་ཡེ་གདོད་མ་ནས་དྲེགས་པ་རང་ག་བ་ཙམ་ཞིག་ཡིན་དུ་ཟད་ན་ཡང༌། དཔལ་རྟ་མགྲིན་དང༌། སློབ་དཔོན་པདྨས་གསང་བ་ཆེན་པོའི་དཀྱིལ་འཁོར་དུ་བཅུག་སྟེ་དབང་བསྐུར་ནས། དམ་ཚིག་ཚུལ་བཞིན་དུ་བསྲུང་བར་དམ་མནོས་ནས་ཡུན་དེ་ཙམ་ཞིག་སོང་བས། དེ་ནི་དམ་ཚིག་ལྔ་པའི་ལུང་དོན་ལྟར་ན་ངེས་པར་རྡོ་རྗེ་འཆང་གི་གོ་འཕང་བརྙེས་པར་གདོན་མི་ཟ་བ་ཡིན་ནོ།།', 'ལན་གྱི་དཔེ།
དཔལ་འབྲུག་པའི་ བཀའ་སྲུང་ ཆེན་པོ་ དགེ་བསྙེན་ ཇག་པ་མེ་ལེན་ འདི་ - མཁས་གྲུབ་ འཇམ་དབྱངས་ ཀུན་དགའ་སེང་གེ་ མཆོག་ འབྲུག་ བདེ་ཆེན་ཕུག་ གི་ གནས་ འཛིན་བཟུང་ འབད་བར་ ཕེབས་པའི་ སྐབས་ སྲུང་མའི་ དབང་པོ་ འདི་གིས་ཡང་ རང་གི་ གཟུགས་ སྟོན་ཏེ་ བཀའ་འབངས་ ལུ་ ཞུགས་ཡི། དེ་སྐབས་ གནས་ མཆོག་ བདེ་ཆེན་ཕུག་ འདི་ བཙན་ཆེན་ ཇག་པ་མེ་ལེན་ གྱི་ སྡོད་ས་ (དཀྱིལ་སྒར) ལུ་ གྱུར་ཏེ་ ཆོས་རྗེ་ འབྲུག་པའི་ བསྟན་པ་ སྲུང་མི་ འཕྲིན་ལས་ ཀྱི་ བདག་པོ་ ཡང་ རང་བཞིན་གྱིས་ འགྱོ་ཡི།
དེ་ལས་ མཐུ་ཆེན་ ཆོས་ཀྱི་ རྒྱལ་པོ་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱི་ སྐུ་མདུན་ལུ་ཡང་ ག་ཅི་ བཀའ་བཀོད་ གནང་མི་ ཚུ་ བར་ཆད་ མེད་པར་ བསྒྲུབས་པའི་ ཁར་ ཞབས་དྲུང་ གིས་ ཁོ་ལུ་ སྲིད་པ་ གསུམ་ ཟིལ་གྱིས་ གནོན་ཏེ་ དགྲ་ དཔུང་ ཚར་གཅོད་ འབད་མི་ དམག་དཔོན་ ཆེན་པོ་ སྦེ་ དཔའ་བོའི་ དར་ཆེན་ ཕྱག་ཁར་ གནང་ཡི། དོན་ངོ་མ་ལུ་ སྲུང་མའི་ དབང་པོ་ འདི་ སྣང་མཐའ་ རྟ་མཆོག་ དབང་ གི་ ངོ་བོ་ ཨིནམ་ལས་ ཡི་དམ་ གྱི་ ལྷ་ སྦེ་ བསྙེན་ཏེ་ བསྒྲུབ་རུང་ ཆོགཔ་ ཨིན་པའི་ ལུང་ དང་ རིགས་པ་ གཉིས་ཆ་ར་ གིས་ གྲུབ་ཡོད།
ཧེ་མ་ ཐོག་མ་ ལས་ར་ སྲུང་མ་ དྲེགས་པ་ རྐྱངམ་ཅིག་ ཨིན་རུང་ དཔལ་ རྟ་མགྲིན་ དང་ སློབ་དཔོན་ པདྨ་འབྱུང་གནས་ ཀྱིས་ གསང་སྔགས་ ཆེན་པོའི་ དཀྱིལ་འཁོར་ ནང་ བཅུག་སྟེ་ དབང་ བསྐུར་ཞིནམ་ལས་ དམ་ཚིག་ ལམ་ལུགས་ བཞིན་ སྲུང་ནི་ ཨིན་ ཟེར་ དམ་བཅའ་ བཞེས་ཏེ་ ཡུན་རིངམོ་ སོང་ཡོདཔ་ལས་ དམ་ཚིག་ ལྔ་པའི་ ལུང་དོན་ ལྟར་ འབད་བ་ཅིན་ ངེས་པར་དུ་ རྡོ་རྗེ་འཆང་ གི་ གོ་འཕང་ ཐོབ་ཡོདཔ་ ལུ་ དོགས་པ་ ག་ནི་ཡང་ མེད།', null, '[{"point": "དོན་ཚན་ ཆ་ཚང་ མ་ལུས་པར་ དོན་ མ་འཛོལ་བར་ (ཀུན་དགའ་སེང་གེ་ བདེ་ཆེན་ཕུག་ལུ་ ཕེབས་དུས་ བཀའ་འབངས་ ལུ་ ཞུགས། ཞབས་དྲུང་ གི་ སྤྱན་སྔར་ འཕྲིན་ལས། དམག་དཔོན་ ཆེན་པོ་ སྦེ་ དཔའ་བོའི་ དར་ཆེན། རྟ་མཆོག་ གི་ ངོ་བོ - ཡི་དམ་ ལྷ་ སྦེ་ བསྒྲུབ་ ཆོག རྟ་མགྲིན་ དང་ སློབ་དཔོན་ པདྨ་ གིས་ དབང་ བསྐུར་ དམ་བཅའ། རྡོ་རྗེ་འཆང་ གི་ གོ་འཕང)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (བཀའ་འབངས་ དཀྱིལ་སྒར་ ལྷུན་གྲུབ་ ཟིལ་གནོན་ དམ་མནོས་ གདོན་མི་ཟ) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྗེ་མཁན་པོ་ ཁྲི་རབས་ ༦༨ པའི་ མཚན་ ག་ཅི་ཞུཝ་སྨོ? (སྐུགས་ ༢)', 'རྗེ་མཁན་པོ་ ཁྲི་རབས་ ༦༨ པ་ བསྟན་འཛིན་དོན་གྲུབ་ (རྗེ་ཁྲི་ཟུར) ཨིན། སྤྱི་ལོ་ ༡༩༨༦ ལས་ ༡༩༩༠ ཚུན་ ཁྲི་ཐོག་ལུ་ བཞུགས་ཡི།', null, '[{"point": "རྗེ་མཁན་པོ་ ཁྲི་རབས་ ༦༨ པ་ བསྟན་འཛིན་དོན་གྲུབ་ (རྗེ་ཁྲི་ཟུར) ཨིན། སྤྱི་ལོ་ ༡༩༨༦ ལས་ ༡༩༩༠ ཚུན་ ཁྲི་ཐོག་ལུ་ བཞུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་འདི་ འཛམ་གླིང་སྤྱི་ཚོགས་ཀྱི་འཐུས་མིའི་གྲངས་སུ་ ནམ་འཛུལ་ཞུགས་འབད་ཡི་ག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༧༡ (སྤྱི་ཟླ་ ༩ པའི་ ཚེས་ ༢༡) ལུ་ འཛུལ་ཞུགས་འབད་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༧༡ (སྤྱི་ཟླ་ ༩ པའི་ ཚེས་ ༢༡) ལུ་ འཛུལ་ཞུགས་འབད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཛམ་གླིང་ནང་ དམག་ཆེན་དང་པ་འདི་ སྤྱི་ལོ་ག་ཅི་ནང་ལངས་ཞིནམ་ལས་ ག་དེམ་ཅིག་ལུ་མཇུག་བསྡུ་ནུག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༡༤ ལུ་ ལངས་ཏེ་ ༡༩༡༨ ལུ་ མཇུག་བསྡུ་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༡༤ ལུ་ ལངས་ཏེ་ ༡༩༡༨ ལུ་ མཇུག་བསྡུ་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕུན་ཚོགས་གླིང་ལུ་ཡོད་པའི་ ག་ནི་བ་ཁག་ཆེ་བའི་ རྒྱལ་གཞུང་འཛིན་སྐྱོང་དང་ཐབས་རིག་སྤེལ་ཁང་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་ ནམ་གཞི་བཙུགས་གནང་ཡི་ག་ཟེར་བ་ཅིན།', null, 'རྒྱལ་གཞུང་འཛིན་སྐྱོང་དང་ཐབས་རིག་སྤེལ་ཁང་ (RIGSS) སྤྱི་ལོ་ ༢༠༡༣ ལུ་ གཞི་བཙུགས་གནང་ཡི། (Source: rigss.bt)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ལོ་ ༢༠༡༤ ལུ་གནང་ནུག', false, 1), ('B', 'སྤྱི་ལོ་ ༢༠༡༢ ལུ་གནང་ནུག', false, 2), ('C', 'སྤྱི་ལོ་ ༢༠༡༥ ལུ་གནང་ནུག', false, 3), ('D', 'སྤྱི་ལོ་ ༢༠༡༣ ལུ་གནང་ནུག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༡༨ ཀྱི་འབྲུག་གི་བཙག་འཐུ་ཐེངས་ ༣ པ་ནང་ འབྲུག་ཉམ་རུབ་ཚོགས་པ་གིས་ ཚོགས་ཁང་འོག་མའི་སྡོད་ཁྲི་ག་དེམ་ཅིག་ རྒྱལ་ཁ་ཐོབ་ཅི?', null, 'སྤྱི་ལོ་ ༢༠༡༨ གི་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་ བཙག་འཐུ་ ནང་ འབྲུག་ཉམ་རུབ་ཚོགས་པ་ (DNT) གིས་ སྡོད་ཁྲི་ ༤༧ ལས་ ༣༠ ཐོབ་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྡོད་ཁྲི་ ༢༩ ཐོབ་ཅི།', false, 1), ('B', 'སྡོད་ཁྲི་ ༣༤ ཐོབ་ཅི།', false, 2), ('C', 'སྡོད་ཁྲི་ ༣༡ ཐོབ་ཅི།', false, 3), ('D', 'སྡོད་ཁྲི་ ༣༠ ཐོབ་ཅི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་དང་མཐུན་འབྲེལ་ཆེ་བའི་ ཁྱིམ་མཚེས་བྷང་ལ་དེཤ་གི་རྒྱལ་ཁབ་འདི་ པ་ཀིས་ཏཱན་གྱི་མངའ་འོག་ལས་ རང་དབང་རང་བཙན་སྦེ་ སྤྱི་ལོ་ ་་་་་་་་་ ལུ་ཐོབ་ནུག', null, 'བྷང་ལ་དེཤ་ སྤྱི་ལོ་ ༡༩༧༡ ལུ་ རང་བཙན་ ཐོབ་ཡི། འབྲུག་གིས་ (སྤྱི་ཟླ་ ༡༢ པའི་ ཚེས་ ༦) ངོས་ལེན་ འགོ་དང་པ་ འབད་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༩༧༡', true, 1), ('B', '༡༩༧༠', false, 2), ('C', '༡༩༧༢', false, 3), ('D', '༡༨༧༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡུལ་གོང་མ་ལུ་ གསོལཝ་ཚོགས་བཞེས་པའི་སྐབས་ དྲང་སྲོལ་ཡོད་པའི་དརཝ་ལུ་ ཞེ་ས་ནང་ ་་་་་་་་་ ཟེར་སླབ་ཨིན།', null, 'དརཝ་ (buttermilk) གི་ ཞེ་ས་ བཞེས་དར་ ཨིན། (Source: DDC Dzongkha-English Dictionary, p. 388, p. 831)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཞེས་དར།', true, 1), ('B', 'གསོལ་དར།', false, 2), ('C', 'སྐྱེམས་དར།', false, 3), ('D', 'སྐུ་དར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༠༧ ལུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ རྒྱལ་གཞུང་གི་ ད་ལྟོ་ཡོད་མི་དང་མ་འོངས་པའི་ མ་རྩ་གཞི་བཙུགས་ཚུ་ འབྲུག་གི་མི་སེར་ཡོངས་ཀྱིས་ ཁེ་ཕན་ཡུན་རིངམོ་སྦེ་སྤྱོད་ཚུགས་ནིའི་དོན་ལུ་ བདག་འཛིན་དང་འཛིན་སྐྱོང་འཐབ་ནིའི་ཆེད་དུ་', null, 'འབྲུག་རྒྱུ་ནོར་གཞི་བཟུང་ཚད་འཛིན་ (Druk Holding and Investments, DHI) སྤྱི་ལོ་ ༢༠༠༧ ལུ་ རྒྱལ་པོའི་ བཀའ་རྒྱ་ (Royal Charter) ཐོག་ལས་ གཞི་བཙུགས་གནང་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་འཛིན་ཤེས་རིག་ཚོགས་སྡེ་གཞི་བཙུགས་གནང་ཡི།', false, 1), ('B', 'འབྲུག་མི་སེར་རྒྱུ་ནོར་གཞི་བཟུང་ཚད་འཛིན་གཞི་བཙུགས་གནང་ཡི།', true, 2), ('C', 'རྒྱལ་གཞུང་འཛིན་སྐྱོང་དང་ཐབས་རིག་སྤེལ་ཁང་གཞི་བཙུགས་གནང་ཡི།', false, 3), ('D', 'སྤུ་ན་གཙང་ཆུ་གློག་མེ་ལས་འགུལ་གཞི་བཙུགས་གནང་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་མི་དབང་བརྒྱུད་འཛིན་གྱི་ རྒྱལ་སྲས་དམ་པ་ སྐུ་མངོན་པར་མཐོ་བའི་མཚན་ ག་ཅི་ཞུཝ་སྨོ?', null, 'རྒྱལ་སྲས་ འཇིགས་མེད་རྣམ་རྒྱལ་དབང་ཕྱུག་ (སྤྱི་ལོ་ ༢༠༡༦ ལུ་ སྐུ་འཁྲུངས) ཨིན། (ག་ ནང་ ''འཇིགས'' ཡིག་སྦྱོར་ འཛོལ་ཡོད)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper I", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཇིགས་མེད་དབང་ཕྱུག', false, 1), ('B', 'འཇིགས་མེད་རྣམ་རྒྱལ།', false, 2), ('C', 'འཇིགས་མེད་རྣམ་རྒྱལ་དབང་ཕྱུག', true, 3), ('D', 'འཇིག་མེད་རྣམ་རྒྱལ་དབང་ཕྱུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཛམ་གླིང་ སྤྱི་ཚོགས་ (UN) གི་ ཡིག་ཚང་ ལྟེ་བ་ འདི་ རྒྱལ་ཁབ་ ག་ཅི་ གི་ ཁྲོམ་སྡེ་ ག་ཏེ་ལུ་ ཡོདཔ་སྨོ? (སྐུགས་ ༢)', 'ཨ་མི་རི་ཀ་ གི་ ཁྲོམ་སྡེ་ ནིའུ་ཡོཀ་ (New York) ལུ་ ཡོད།', null, '[{"point": "ཨ་མི་རི་ཀ་ གི་ ཁྲོམ་སྡེ་ ནིའུ་ཡོཀ་ (New York) ལུ་ ཡོད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྒྱལ་ཡོངས་ ལྗོན་ཤིང་ (national tree) འདི་ ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)', 'ཙན་དན་ (Bhutan cypress, Cupressus torulosa; ཤུག་པ་ གི་ རིགས) ཨིན།', null, '[{"point": "ཙན་དན་ (Bhutan cypress, Cupressus torulosa; ཤུག་པ་ གི་ རིགས) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྤྱི་ལོ་ ༢༠༠༨ ལུ་ འབྲུག་གི་ དམངས་གཙོའི་ བཙག་འཐུ་ ཐེངས་དང་པ་ ཤུལ་མར་ བཙག་འཐུ་ ཐོག་ལས་ འཐོན་མི་ ལྷན་རྒྱས་ གཞུང་ཚོགས་ ཀྱི་ བློན་ཆེན་ དང་པ་ ག་སྨོ? (སྐུགས་ ༢)', 'བློན་ཆེན་ འཇིགས་མེད་འོད་ཟེར་འཕྲིན་ལས་ (Jigmi Y. Thinley, འབྲུག་ཕུན་སུམ་ཚོགས་པ) ཨིན།', null, '[{"point": "བློན་ཆེན་ འཇིགས་མེད་འོད་ཟེར་འཕྲིན་ལས་ (Jigmi Y. Thinley, འབྲུག་ཕུན་སུམ་ཚོགས་པ) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ ནང་ རྒྱང་མཐོང་ (television) དང་ ཡོངས་འབྲེལ་ (internet) ཞབས་ཏོག་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ ལུ་ འགོ་བཙུགས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༩༩ ལུ་ (སྤྱི་ཟླ་ ༦ པའི་ ཚེས་ ༢ - མི་དབང་ འབྲུག་རྒྱལ་ བཞི་པའི་ མངའ་གསོལ་ ལོ་ ༢༥ པའི་ དུས་དྲན) འགོ་བཙུགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༩༩ ལུ་ (སྤྱི་ཟླ་ ༦ པའི་ ཚེས་ ༢ - མི་དབང་ འབྲུག་རྒྱལ་ བཞི་པའི་ མངའ་གསོལ་ ལོ་ ༢༥ པའི་ དུས་དྲན) འགོ་བཙུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཆོས་ལུགས་ འབྲུག་པ་བཀའ་བརྒྱུད་ ཀྱི་ སྲོལ་འབྱེད་ (founder) བླམ་ ག་སྨོ? (སྐུགས་ ༢)', 'གཙང་པ་རྒྱ་རས་ ཡེ་ཤེས་རྡོ་རྗེ་ (སྤྱི་ལོ་ ༡༡༦༡-༡༢༡༡) ཨིན།', null, '[{"point": "གཙང་པ་རྒྱ་རས་ ཡེ་ཤེས་རྡོ་རྗེ་ (སྤྱི་ལོ་ ༡༡༦༡-༡༢༡༡) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཨོ་རྒྱན་ གུ་རུ་ རིན་པོ་ཆེ་ འབྲུག་ལུ་ ཐེངས་དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ག་ཏེ་ལུ་ བྱོན་ཡི་ག? (སྐུགས་ ༢)', 'ལོ་རྒྱུས་ ལྟར་ སྤྱི་ལོ་ ༧༤༦ ལུ་ བུམ་ཐང་ (སྐུ་རྗེས) ལུ་ རྒྱལ་པོ་ སིནྡྷུ་རཱ་ཛ་ གི་ ན་ཚ་ སེལ་བར་ བྱོན་ཡི།', null, '[{"point": "ལོ་རྒྱུས་ ལྟར་ སྤྱི་ལོ་ ༧༤༦ ལུ་ བུམ་ཐང་ (སྐུ་རྗེས) ལུ་ རྒྱལ་པོ་ སིནྡྷུ་རཱ་ཛ་ གི་ ན་ཚ་ སེལ་བར་ བྱོན་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཛམ་གླིང་ སྤྱི་ཚོགས་ ཀྱིས་ འབྲུག་གི་ བསམ་འཆར་ ལྟར་ གཏན་འཁེལ་ འབད་ཡོད་པའི་ ''འཛམ་གླིང་ དགའ་སྐྱིད་ ཀྱི་ ཉིནམ'' (International Day of Happiness) འདི་ ལོ་ཨ་རྟག་ར་ སྤྱི་ཟླ་ དང་ སྤྱི་ཚེས་ ག་དེམ་ཅིག་ ལུ་ བརྩི་སྲུང་ ཞུཝ་སྨོ? (སྐུགས་ ༢)', 'སྤྱི་ཟླ་ ༣ པའི་ སྤྱི་ཚེས་ ༢༠ ལུ་ (སྤྱི་ལོ་ ༢༠༡༢ གི་ UN གྲོས་ཆོད་ ལྟར) བརྩི་སྲུང་ ཞུཝ་ཨིན།', null, '[{"point": "སྤྱི་ཟླ་ ༣ པའི་ སྤྱི་ཚེས་ ༢༠ ལུ་ (སྤྱི་ལོ་ ༢༠༡༢ གི་ UN གྲོས་ཆོད་ ལྟར) བརྩི་སྲུང་ ཞུཝ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ལྟར་ མི་དབང་ འབྲུག་རྒྱལ་ མཆོག་ དགུང་ལོ་ ག་དེམ་ཅིག་ ལུ་ ཕེབས་པའི་ ཤུལ་མར་ གསེར་ཁྲི་ རྒྱལ་སྲས་ ལུ་ གནང་དགོ་པ་ ...', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢ པའི་ དོན་ཚན་ ༦ པ་ ལྟར་ དགུང་ལོ་ ༦༥ ལུ་ ཕེབས་ཞིནམ་ལས་ (བརྒྱུད་འཛིན་ ན་ཚོད་ ལོན་ཡོད་ པ་ཅིན) གསེར་ཁྲི་ གནང་དགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགུང་ལོ་ ༧༠ ཨིན།', false, 1), ('B', 'དགུང་ལོ་ ༧༥ ཨིན།', false, 2), ('C', 'དགུང་ལོ་ ༦༥ ཨིན།', true, 3), ('D', 'དགུང་ལོ་ ༦༠ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ དངུལ་ཀྲམ་ (Ngultrum) འདི་ གོང་ཚད་ འདྲ་མཉམ་ སྦེ་ ...', null, 'དངུལ་ཀྲམ་ འདི་ རྒྱ་གར་གྱི་ རུ་པི་ དང་ ༡:༡ སྦེ་ མཉམ་ (pegged) བཞག་ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནེ་པཱལ་ གྱི་ རུ་པི་ དང་ མཉམ་ཨིན།', false, 1), ('B', 'རྒྱ་གར་གྱི་ རུ་པི་ དང་ མཉམ་ཨིན།', true, 2), ('C', 'ཨ་མི་རི་ཀའི་ ཌོ་ལར་ དང་ མཉམ་ཨིན།', false, 3), ('D', 'རྒྱ་ནག་ གི་ ཡུ་ཨན་ དང་ མཉམ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲྭ་ཚང་ ལྷན་ཚོགས་ (Dratshang Lhentshog) གི་ ཁྲི་འཛིན་ (chairman) འདི་ ...', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༣ པ་ ལྟར་ གྲྭ་ཚང་ ལྷན་ཚོགས་ ནང་ རྗེ་མཁན་པོ་ (ཁྲི་འཛིན) སློབ་དཔོན་ ལྔ་ དང་ དྲུང་ཆེན་ (ཞི་གཡོག་པ) ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱབས་རྗེ་ རྗེ་མཁན་པོ་ ཨིན།', true, 1), ('B', 'རྡོ་རྗེ་སློབ་དཔོན་ ཨིན།', false, 2), ('C', 'ལྷན་ཚོགས་ ཀྱི་ དྲུང་ཆེན་ ཨིན།', false, 3), ('D', 'ནང་སྲིད་ བློན་པོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༨ པ་ འདི་ ...', null, 'རྩ་ཚན་ ༧ པ་ ཐོབ་དབང་ གཞི་རྩ (Fundamental Rights) དང་ རྩ་ཚན་ ༨ པ་ གཞི་རྩའི་ འགན་ཁུར་ (Fundamental Duties) ཨིན། (རྩ་ཚན་ ༤ ལམ་སྲོལ། རྩ་ཚན་ ༥ མཐའ་འཁོར)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐོབ་དབང་ གཞི་རྩ་ (Fundamental Rights) ཨིན།', false, 1), ('B', 'གཞི་རྩའི་ འགན་ཁུར་ (Fundamental Duties) ཨིན།', true, 2), ('C', 'མཐའ་འཁོར་ གནས་སྟངས་ ཨིན།', false, 3), ('D', 'ལམ་སྲོལ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
commit;

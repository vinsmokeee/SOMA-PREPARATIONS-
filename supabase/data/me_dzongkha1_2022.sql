-- ME Paper I (Dzongkha category): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི་དགོ།

འཛམ་གླིང་ནང་ ཚ་དྲོད་ཡར་སེང་ ཤུགས་སྦེ་ར་འགྱོཝ་འདྲཝ་ཅིག་འབད་བ་ཅིན་ དེ་གིས་རང་བཞིན་མཐའ་འཁོར་གནས་སྟངས་དང་ འགྲོ་བ་མི་དང་སེམས་ཅན་སྤྱི་ཡོངས་ཀྱི་ འཚོ་བའི་གནས་སྟངས་ལུ་ གནོད་པ་ག་ཅི་བཟུམ་ར་འབྱུང་ནི་ཨིན་ན་དང་། ལྷག་པར་དུ་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ནང་འཁོད་ཐོན་སྐྱེད་ཡོངས་འབོར་ཚུ་ལུ་ ག་དེ་སྦེ་ཐོ་ཕོག་ནི་ཨིན་ན་ཚུ་གི་སྐོར་ལས་ འཆར་སྣང་འབྲི་རྩོམ་འབྲེལ་ཆགས་ཏོག་ཏོ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འཛམ་གླིང་ནང་ ཁ་རླངས་ (CO2) ཡར་སེང་འགྱོ་སྟེ་ ཚ་དྲོད་ མགྱོགས་དྲགས་སྦེ་ ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ལས་ གནམ་གཤིས་འགྱུར་བ་འདི་ མི་དང་ སེམས་ཅན་ ག་རའི་ འཚོ་བ་ལུ་ ཉེན་ཁ་ སྦོམ་ཅིག་ཨིན།
རང་བཞིན་མཐའ་འཁོར་ལུ་ གནོད་པ: ༡. གངས་རི་ཚུ་ ཞུ་སྟེ་ གངས་མཚོ་ རྡོལ་ནིའི་ ཉེན་ཁ་ (GLOF) ཡར་སེང་། ༢. ཆརཔ་ མ་དུས་པར་ ཕབ་སྟེ་ ཆུ་ལོག་ ས་རུད་ དང་ ཐན་པ། ༣. ནགས་མེ་ དང་ སྐྱེ་ལྡན་ རྣམ་མང་ ཉམས་ནི། ༤. ནད་ཡམས་ གསརཔ་ ཁྱབ་སྤེལ།
འབྲུག་གི་ ནང་འཁོད་ཐོན་སྐྱེད་ཡོངས་འབོར་ལུ་ ཐོ་ཕོག་ཐངས: ༡. ཆུ་གློག་ - འབྲུག་གི་ ཁེ་འབབ་ གཙོ་བོ་ཨིན། ཆུ་ཚད་ མར་ཕབ་ ཡང་ན་ ཆུ་ལོག་ཐོན་པ་ཅིན་ གློག་མེ་ཐོན་སྐྱེད་ ཉུང་སུ་དང་ ལས་འགུལ་ ཆུད་ཟོས། ༢. སོ་ནམ་ - ལོ་ཐོག་ ཐོན་སྐྱེད་ མར་ཕབ། ༣. ལྟ་བཤལ་ - ལམ་ དང་ གཞི་རྟེན་མཐུན་རྐྱེན་ ཆུད་ཟོས། ༤. ལྟ་བཤལ་ དང་ ཁོར་ཡུག་གི་ ཁྱད་ཆོས་ ཉམས། འཆར་དངུལ་ ཆུ་ལོག་ ལེགས་བཅོས་ལུ་ ཟད།
ཐབས་ལམ: ནགས་ཚལ་ སྲུང་སྐྱོབ་ ཁ་རླངས་ མར་ཕབ་ གློག་མེ་སྣུམ་འཁོར་ གནམ་གཤིས་ ཉེན་སྲུང་གི་ འཆར་གཞི་ དང་ འཛམ་གླིང་ མཉམ་འབྲེལ།
མཇུག་བསྡུ: འབྲུག་ ཁ་རླངས་ ཉུང་ཤོས་ ཐོན་མི་ རྒྱལ་ཁབ་ ཨིན་རུང་ གནོད་པ་ སྦོམ་ ཕོག་མི་ཨིན་པས། རང་གི་ ཉེན་སྲུང་ དང་ རྒྱལ་སྤྱིའི་ རྒྱབ་སྐྱོར་ གཉིས་ཆ་ དགོ།', null, '[{"point": "ནང་དོན་: ཚ་དྲོད་ཡར་སེང་གི་ གནོད་པ་ - གངས་ཞུ་སྟེ་ མཚོ་རྡོལ་ (GLOF) ཆུ་ལོག ས་རུད། ཆརཔ་ མ་དུས། ཐན་པ། ནགས་མེ། སྐྱེ་ལྡན་ རྣམ་མང་ ཉམས། ནད་ཡམས། མི་དང་ སེམས་ཅན་གྱི་ འཚོ་བ།", "marks": 6}, {"point": "འབྲུག་གི་ ནང་འཁོད་ཐོན་སྐྱེད་ཡོངས་འབོར་ (GDP) ལུ་ ཐོ་ཕོག་ཐངས་ - ཆུ་གློག་ (ཆུ་ཚད་ འགྱུར་བ) སོ་ནམ་ ལྟ་བཤལ། གཞི་རྟེན་མཐུན་རྐྱེན་ ཆུད་ཟོས། ཐབས་ལམ་ཁ་སྐོང།", "marks": 6}, {"point": "འབྲི་བཀོད་: འབྲེལ་ཆགས་ཏོག་ཏོ། ཚིག་འབྲུ་ ༤༥༠-༥༠༠", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི་དགོ།

དུས་དང་ཕུ་ཕ་མའི་སྐབས་ལས་ གོམས་གཤིས་ཚུད་དེ་འོངས་པའི་ ཆོས་ལུགས་དང་སྔར་སྲོལ་གྱི་ལྟ་བ་ཚུ་དང་། ད་རེས་ནངས་པ་ངམ་ངམ་ཤུགས་ཀྱིས་གྲ་རྒྱས་ཏེ་འོངས་པའི་ ཚན་རིག་དང་འཕྲུལ་རིག་གི་གསར་གཏོད་རིག་པའི་ལྟ་བ་གཉིས་ རྒྱབ་འགལ་འགྱོ་ནིའི་ཉེན་ཁ་ཡོདཔ་ལས་ ཁྱོད་ཀྱིས་ལྟ་བ་དེ་གཉིས་ལུ་བསྟེན་པའི་ཁེ་ཕན་དང་མ་བསྟེན་པའི་གྱོང་རྒུད་ཚུ་ སོ་སོ་སྦེ་བཤད་ཞིནམ་ལས་མཇུག་ལུ་ལྟ་བ་དེ་གཉིས་ཟུང་འབྲེལ་སྦེ་ ལག་ལེན་འཐབ་བཏུབ་པའི་ཐབས་ཤེས་ཚུ་ཡང་དྲངས་ཏེ་ འགྲེལ་བཤད་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་མི་ཚུ་ ཕུ་ཕ་མའི་སྐབས་ལས་ ཆོས་དང་ སྔར་སྲོལ་ལུ་ བརྟེན་ཏེ་ སྡོད་ཡོད། ད་རེས་ ཚན་རིག་དང་ འཕྲུལ་རིག་ མགྱོགས་དྲགས་སྦེ་ དར་ཁྱབ་འགྱོཝ་ལས་ ལྟ་བ་ གཉིས་ རྒྱབ་འགལ་ འགྱོ་ནིའི་ ཉེན་ཁ་ ཡོད།
ཆོས་དང་ སྔར་སྲོལ་ལུ་ བསྟེན་པའི་ ཁེ་ཕན: སེམས་ཞི་དུལ་ ལས་རྒྱུ་འབྲས་ལུ་ ཡིད་ཆེས་ཏེ་ བསམ་སྤྱོད་ བཟང་པོ། ཐ་དམ་ཚིག ལམ་སྲོལ་ སྐད་ཡིག་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས། ཁོར་ཡུག་ སྲུང་སྐྱོབ། མ་བསྟེན་པའི་ གྱོང་རྒུད: ངོ་རྟགས་ ཉམས་ ན་གཞོན་ཚུ་ ཕྱི་ལུགས་ལུ་ ཞེན།
ཚན་རིག་འཕྲུལ་རིག་ལུ་ བསྟེན་པའི་ ཁེ་ཕན: གསོ་བའི་ཞབས་ཏོག་ ཤེས་ཡོན་ བརྡ་དོན་ དཔལ་འབྱོར་ ཡར་རྒྱས། ལཱ་ སླ་བསླ། མ་བསྟེན་པའི་ གྱོང་རྒུད: རྒྱལ་ཁབ་ རྒྱབ་ཁར་ ལུས་ འཛམ་གླིང་ དང་ དོ་འགྲན་ འབད་མ་ཚུགས།
ཟུང་འབྲེལ་གྱི་ ཐབས་ཤེས: ༡. རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་ལྟར་ ཕྱི་ནང་ ཆ་སྙོམས། ༢. སློབ་གྲྭ་ནང་ ཚན་རིག་དང་ ཡ་རབས་ཀྱི་ སློབ་སྟོན་ མཉམ་སྦྲགས། ༣. འཕྲུལ་རིག་ ལག་ལེན་འཐབ་སྟེ་ ཆོས་དཔེ་ དང་ ལམ་སྲོལ་ ཡིག་ཐོག་ བཀོད་ནི། ༤. སྨན་བཅོས་ནང་ གསོ་བ་རིག་པ་ དང་ ཕྱི་ལུགས་ སྨན་བཅོས་ གཉིས་ཆ་ ལག་ལེན།
མཇུག་བསྡུ: ཆོས་དང་ ཚན་རིག་ གཉིས་ཆ་ རྒྱབ་འགལ་ མེན་པར་ ཟུང་འབྲེལ་སྦེ་ ལག་ལེན་ འཐབ་པ་ཅིན་ མི་སྡེ་ བདེ་སྐྱིད་ཅན་ཅིག་ ཐོབ་ཚུགས།', null, '[{"point": "ཆོས་ལུགས་དང་ སྔར་སྲོལ་གྱི་ ལྟ་བ་ལུ་ བསྟེན་པའི་ ཁེ་ཕན་ (སེམས་ཞི་ བསམ་སྤྱོད་ བཟང་པོ་ ངོ་རྟགས་ ཁོར་ཡུག་ སྲུང་སྐྱོབ) དང་ མ་བསྟེན་པའི་ གྱོང་རྒུད།", "marks": 5}, {"point": "ཚན་རིག་འཕྲུལ་རིག་གི་ ལྟ་བ་ལུ་ བསྟེན་པའི་ ཁེ་ཕན་ (གསོ་བ་ ཤེས་ཡོན་ དཔལ་འབྱོར་ བརྡ་དོན) དང་ མ་བསྟེན་པའི་ གྱོང་རྒུད།", "marks": 5}, {"point": "ཟུང་འབྲེལ་གྱི་ ཐབས་ཤེས་ (རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས། ཆོས་སྲིད་གཉིས་ལྡན། དཔེ)", "marks": 5}, {"point": "འབྲི་བཀོད་ དང་ སྐད་ཡིག་ཡིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་ དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

ཕྱི་རྒྱལ་ལུ་ལཱ་འབད་སྡོད་མི་ ཁྱོད་ཀྱི་ཆ་རོགས་པདྨ་ཟེར་མི་ཅིག་ཡོདཔ་སྦེ་ ཆ་བཞག་ཞིནམ་ལས་ མོ་གི་གཡུས་ཁ་ལུ་ མོ་རའི་ཕམ་རྒན་རྒས་གཉིས་ ལཱ་འབད་བར་འབུང་གིས་སྡུག་ ཟ་བར་འབད་འབདཝ་མེད་པར་ ཨ་རྟག་ར་ འུ་སྡུག་ཐང་ཆད་ཀྱི་ངང་ལུ་ ཆ་རོགས་འབད་མི་མེད་པར་ དཀའ་ངལ་གྱིས་ཉམས་ཐག་སྟེ་ཡོདཔ་ལས་ ཁྱོད་ཀྱིས་མོ་ལུ་ ཕྱི་རྒྱལ་ལས་ལོག་སྟེ་ རང་གི་གཡུས་ཁར་འོངས་ཞིནམ་ལས་ ཕམ་རྒན་རྒས་གཉིས་ལུ་ ཞབས་ཏོག་གང་དྲག་ཞུ་ཐོག་ལས་ དྲིན་ལན་འཇལ་བར་ཤོག་ཟེར་བའི་ དོན་ཚན་ཚུ་བཙུགས་ཏེ་ གཏང་ཡིག་འཁྲུལ་སི་སི་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ཁ་བྱང: (རང་གི་ མིང་ ཁ་བྱང)                ཟླ་ཚེས། ......
བྱམས་བརྩེ་ཆེ་བའི་ ཆ་རོགས་ པདྨ་ལུ།
ཁྱོད་ ཕྱི་རྒྱལ་ནང་ བདེ་ཏོག་ཏོ་ ཡོད་ག? ང་ ཁྱོད་ཀྱི་ ཕམ་ རྒན་རྒས་ གཉིས་ཀྱི་ སྐོར་ལས་ ཡི་གུ་ འདི་ བྲི་དོ་ཨིན། ང་ ཉེ་འཁོར་ལུ་ གཡུས་ཁ་ལུ་ ལོག་འགྱོཝ་ད་ ཁྱོད་ཀྱི་ ཕམ་ གཉིས་ཆ་ ཞིང་ལཱ་ འབད་མ་ཚུགས་ ཟ་ནི་ཡང་ བཟོ་མ་ཚུགས་པར་ ཆ་རོགས་ མེད་པར་ འུ་སྡུག་ཐང་ཆད་ ཡོདཔ་ མཐོང་ཡི། ཨའི་ ན་ཚ་ཡང་ ཡོད་ནུག།
ཕམ་གཉིས་ཀྱིས་ ཁྱོད་ ཆུང་ཀུ་ལས་ བྱམས་བརྩེ་ དང་ དཀའ་ཚེགས་ཀྱི་ཐོག་ལས་ གསོ་སྐྱོང་འབད་ཡི། ད་ ཁོང་གཉིས་ རྒས་ཏེ་ ཁྱོད་ཀྱི་ རྒྱབ་སྐྱོར་ དགོཔ་ཨིན། དངུལ་ རྐྱངམ་ཅིག་ བཏང་ནི་ལས་ ཁྱོད་ ཁོང་གི་ མདུན་ལུ་ ཡོད་མི་ འདི་ ཁོང་གི་དོན་ལུ་ དགའ་སྐྱིད་ ཆེ་ཤོས་ཨིན།
ཁྱོད་ ལོག་འོང་པ་ཅིན་ ད་རེས་ གཡུས་ཁར་ སོ་ནམ་ ཚོང་ ཡང་ན་ ལཱ་གཡོག་གི་ གོ་སྐབས་ ཡོད། ང་གིས་ཡང་ རྒྱབ་སྐྱོར་ འབད་གེ། ཕམ་གཉིས་ལུ་ ཞབས་ཏོག་ ཞུ་སྟེ་ དྲིན་ལན་ འཇལ་ནི་འདི་ བུ་མོ་ཅིག་གི་ འགན་ཁུར་ ཆེ་ཤོས་ ཨིན་པས།
ཁྱོད་ མགྱོགས་དྲགས་ ལོག་ཤོག། ལུས་སེམས་ བདེ་བར་ སྡོད།
ཁྱོད་ཀྱི་ ཆ་རོགས།
(མིང་ མཚན་རྟགས)', null, '[{"point": "གཏང་ཡིག་གི་ བཀོད་རྣམ་: གཏང་མི་གི་ ཁ་བྱང་ ཟླ་ཚེས་ བྱམས་བརྩེའི་ མགོ་བརྗོད་ (ཆ་རོགས་ པདྨ) མཇུག་ མཚན་རྟགས།", "marks": 4}, {"point": "ནང་དོན་ - ཕམ་ རྒན་རྒས་ཀྱི་ གནས་སྟངས་ (ལཱ་འབད་མ་ཚུགས། ཟ་ནི་ བཟོ་མ་ཚུགས། འུ་སྡུག) ཕམ་གྱི་ དྲིན་ལན་ འཇལ་དགོ་པའི་ གལ་གནད། ལོག་འོང་པ་ཅིན་ ལཱ་གི་ གོ་སྐབས།", "marks": 7}, {"point": "འཁྲུལ་སི་སི་ (ཕན་ཚུན་ བྱམས་ཞེན) ཚིག་སྦྱོར་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་ དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

ཁྱོད་ར་འབྲུག་གི་མི་རྗེ་བློན་ཆེན་ཅིག་ཨིནམ་བཟོ་ཞིནམ་ལས་ ད་ལས་ཕར་ གཞུང་དང་གཞུང་མིན་ལས་ཚོགས་ཀྱི་འགོ་དཔོན་ཚུ་གིས་ གཞུང་དང་མི་སེར་ལུ་ གྱོང་རྒུད་ཆེ་བའི་ སྤང་བྱ་ལྔ་སྤང་དགོཔ་དང་། ཕན་ཐོགས་ཆེ་བའི་བླང་བྱ་ལྔ་ གཙོ་བོར་བཏོན་ཐོག་ལས་ ཞི་གཡོག་གི་བཅའ་ཡིག་དང་སྒྲིག་གཞི་ལས་མ་འགལ་བར་ རྩ་བ་གསུམ་ལུ་ཕྱག་ཕྱི་གང་དྲག་ཞུ་དགོ་པའི་བཀའ་ཤོག་ ན་རི་རི་ཅིག་བྲིས། སྤང་བྱ་ལྔ་དང་བླང་བྱ་ལྔའི་ཐད་ཁར་ ཁྱོད་ར་གིས་བཟོ་སྟེ་བྲི་ནི་ཨིན།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་ཡིག: འབྲུག་རྒྱལ་གཞུང་། བློན་ཆེན་གྱི་ཡིག་ཚང་། བཀྲིས་ཆོས་རྫོང་། ཐིམ་ཕུ།      ཡིག་ཨང་ ......  ཟླ་ཚེས། ......
ཕུལ་ཡུལ: གཞུང་དང་ གཞུང་མིན་ ལས་ཚོགས་ཀྱི་ འགོ་དཔོན་ ག་ར།
དོན་ཚན: རྩ་བ་གསུམ་ལུ་ ཕྱག་ཕྱི་ ཞུ་ནིའི་ སྤང་བྱ་དང་ བླང་བྱའི་ སྐོར་ལས་ བཀའ་ཤོག
ནང་དོན: ད་ལས་ཕར་ ལས་ཚོགས་ ག་རའི་ འགོ་དཔོན་ཚུ་གིས་ ཞི་གཡོག་གི་ བཅའ་ཡིག་དང་ སྒྲིག་གཞི་ལས་ མ་འགལ་བར་ འོག་གི་ སྤང་བྱ་ ལྔ་ སྤངས་ཏེ་ བླང་བྱ་ ལྔ་ གཙོ་བོར་ བཏོན་དགོ།
སྤང་བྱ་ ལྔ: ༡. ཉོ་ལོག་དང་ ངན་ལྷད། ༢. ཉེ་ཚན་ ཕྱོགས་རིས། ༣. གོ་གནས་ཀྱི་ དབང་ཚད་ ལོག་སྤྱོད། ༤. གཞུང་གི་ རྒྱུ་དངོས་ (སྣུམ་འཁོར་ དངུལ) སྒེར་སྤྱོད། ༥. ལཱ་ ཕྱི་འགྱངས་ དང་ མི་མང་ལུ་ ཞབས་ཏོག་ ཞན་པ།
བླང་བྱ་ ལྔ: ༡. ཁ་གསལ་དང་ འགན་འཁྲི། ༢. དུས་ཚོད་ལྟར་ ཞབས་ཏོག་ ལེགས་ཤོམ། ༣. ཐ་དམ་ཚིག་ དང་ རྩ་བ་གསུམ་ལུ་ དམ་ཚིག ༤. ལས་གཡོགཔ་ཚུ་ལུ་ སྐུལ་མ་ དང་ ལཱ་ཁྱད་ཚད་ཅན་ སྦྱོང་བརྡར། ༥. འཆར་དངུལ་ དང་ ཐོན་ཁུངས་ ཕན་ཐོགས་ཅན་སྦེ་ ལག་ལེན།
མཇུག: བཀའ་ཤོག་འདི་ ཟླ་ཚེས་ ...... ལས་ ལག་ལེན་ འཐབ་དགོ། མི་རྗེ་བློན་ཆེན། (མཚན་རྟགས་ ཐམ་ཀ)', null, '[{"point": "བཀའ་ཤོག་གི་ བཀོད་རྣམ་: འབྲུག་རྒྱལ་གཞུང་། བློན་ཆེན་གྱི་ ཡིག་ཚང་། ཡིག་ཨང་ ཟླ་ཚེས་ ཕུལ་ཡུལ་ (གཞུང་དང་ གཞུང་མིན་ ལས་ཚོགས་ཀྱི་ འགོ་དཔོན་ ག་ར) དོན་ཚན།", "marks": 4}, {"point": "སྤང་བྱ་ ལྔ་ (ཉོ་ལོག ཕྱོགས་རིས་ (ཉེ་ཚན) དབང་ཚད་ ལོག་སྤྱོད། གཞུང་གི་ རྒྱུ་དངོས་ སྒེར་སྤྱོད། ལཱ་ ཕྱི་འགྱངས་/ ཞབས་ཏོག་ ཞན) དང་ བླང་བྱ་ ལྔ་ (ཁ་གསལ་ འགན་འཁྲི། དུས་ཚོད་ལྟར་ ཞབས་ཏོག ཐ་དམ་ཚིག ལས་གཡོགཔ་ལུ་ སྐུལ་མ། འཆར་དངུལ་ ཕན་ཐོགས་ཅན)", "marks": 8}, {"point": "ཞི་གཡོག་གི་ བཅའ་ཡིག་ ལག་ལེན་ ཞེ་ས་ མཇུག་ མཚན་རྟགས་ ཐམ་ཀ", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་རྐྱབ། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣)

འགོ་ཁྲིད་པའི་ངོ་སྤྲོད་དང་འགན་དབང་སྤྱོད་ཐངས།
༉ སྤྱིར་བཏང་འགོ་ཁྲིདཔ་ཟེར་མི་འདི་ ལཱ་དང་བྱ་བ་ག་ཅི་འབད་རུང་ དེ་འགོ་འདྲེན་འཐབ་མི་ཅིག་ལུ་གོ་ནི་ཨིན། དེ་ལུ་དང་ཕུའི་རྒས་ཤོས་ཚུ་གིས་འབད་བ་ཅིན་ སྣ་ཁྲིདཔ་དང་། སྣ་ཁྱིདཔ། ལྷ་ཁྱིདཔ་ཟེར་སླབ་སྲོལ་འདུག། ལྷ་ཁྱིདཔ་ཟེར་སླབ་མི་འདི་ གཙོ་བོ་ཆོས་སྐད་ནང་གསལ་བྱེད་ང་ཉ་ན་གསུམ་ལུ་མགོ་ཅན་ཞུགས་ཡོད་པའི་ཡིག་སྡེབ་ལ་ལུ་ཅིག་ རྫོང་ཁ་ནང་ཧ་སྒྲ་ལུ་གྱུར་ཏེ་ སླབ་སྲོལ་ཡོད་ནི་འདི་གིས་ཨིན་མས། ད་རུང་མིང་ཚིག་དེ་ལུ་ ཞེ་ས་སྦྱར་ཏེ་སླབ་པ་ཅིན་ དབུ་ཁྲིདཔ་ཟེར་སླབ་དགོཔ་ཨིན། སླབ་ཐངས་ཀྱི་ཐད་ཁར་ ག་དེ་སྦེ་སླབ་སྟེ་འབད་རུང་ དོན་དག་གཙོ་བོ་ ༼འགོ་ཁྲིདཔ་༽ ཟེར་བའི་ཐ་སྙད་འདི་ ག་ནི་བ་ཁག་ཆེ་ཤོས་ཅིག་དང་རྩ་ཆེ་ཤོས་ཅིག་ཨིན། ང་བཅས་ར་འཇིག་རྟེན་ནང་ མི་སྟོབས་དང་། རིག་སྟོབས། རྒྱུ་སྟོབས་ལ་སོགས་པའི་ནུས་པ་ ག་ར་གཅིག་ཁར་སྤུངས་ཏེ་འབད་དགོ་པའི་ལཱ་རིགས་བཟང་ངན་དང་ཆེ་ཆུང་ ག་ཅི་བཟུམ་ཅིག་ཡོད་རུང་ དེ་ལུ་གྲུབ་འབྲས་སྦོམ་སྦེ་བཏོན་དགོ་པ་ཅིན་ གཙོ་བོ་ར་ལཱ་དེ་འགོ་འདྲེན་འཐབ་སྟེ་འབད་མིའི་ འགོ་ཁྲིདཔ་འདི་ལུ་རག་ལསཔ་ཨིན། འགོ་ཁྲིདཔ་ཟེར་སླབ་ད་ མི་ངོམ་ཡོད་ཚད་ཅིགཔ་གིས་ འགོ་ཁྲིདཔ་བཏུབ་ཡང་མི་བཏུབ་ ལྕོགས་ཡང་མི་ལྕོགས། འགོ་ཁྲིདཔ་ལུ་འགོ་ཁྲིད་པའི་སྤུས་ཚད་དང་གནས་ཚད་ལྡན་དགོ། དེ་ལས་ཡ་རབས་བཟང་པོའི་ཁྱད་ཆོས་ཚང་དགོ། དེ་དང་འདྲཝ་སྦེ་ འགོ་ཁྲིདཔ་འདི་ ཉོན་མོངས་པ་དུག་ལྔ་ རྩ་བ་ལས་སྤངས་མ་ཚུགས་རུང་ ཤུགས་མ་ཐལ་མི་ཅིག་དགོ། དེ་ཚུ་རེ་རེ་བཞིན་དུ་བཤད་པ་ཅིན་ སྤུས་ཚད་དང་གནས་ཚད་ཟེརཝ་ད་ འགོ་ཁྲིདཔ་ལུ་དང་པ་རྒྱབ་རྟེན་གྱི་ཤེས་ཡོན་ གཏིང་ཟབ་དྲགས་སྦེ་སྦྱངས་སྦྱངསམ་ཅིག་དགོཔ་མ་ཚད་ འགོ་ཁྲིད་འབད་ནི་ཨིན་པའི་ལཱ་རིགས་འདི་ལུ་ མཁས་མཆོག་དང་། ཉམས་མྱོང་། སྦྱོང་བརྡར། རིག་རྩལ། ལྕོགས་གྲུབ། འཇོན་ཐང་ཚུ་ ག་དེ་མང་མང་དགོཔ་ཨིན། དེ་ལས་ ཡ་རབས་བཟང་པོའི་ཁྱད་ཆོས་ཚང་དགོ་ཟེར་མི་འདི་ འགོ་ཁྲིདཔ་འདིའི་རྒྱུད་ལུ་ ལྷག་བསམ་དང་། དྲང་བདེན། དྭངས་གསལ། སྙིང་སྟོབས། སྙིང་རུས། བློ་ཁོག། དཔྱད་ཞིབ། ཚུལ་མཐུན། བཟོད་པ་ལ་སོགས་པའི་ཁྱད་ཆོས་ཚུ་ཚང་དགོ་པའི་ལོ་རྒྱུས་ཨིན། དེ་དང་གཅིག་ཁར་ ཉོན་མོངས་པ་དུག་ལྔ་ལུ་ ཤུགས་མ་ཐལ་མི་ཅིག་དགོ་ཟེར་མི་འདི་ཡང་ གཙོ་བོ་འགོ་ཁྲིདཔ་འདི་ ཆགས་སྡང་ཕྱོགས་རིས་མེད་པར་ བཏང་སྙོམས་སྦེ་སྡོད་ཚུགས་མི་ཅིག་དང་། གོ་གནས་ལུ་བརྟེན་ ང་རྒྱལ་ཕྲག་དོག་མ་བསྐྱེད་པར་ སྤྱོད་ལམ་ཞི་ཞིང་དུལ་བ་སྦེ་སྡོད་མི་ཅིག། རང་གིས་མནོ་མི་འདི་ར་ ཐག་གཅད་དགོ་པའི་རྨོངས་པ་མེན་པར་ གཞན་གྱི་བསམ་འཆར་ལེན་ཚུགས་པའི་ བློ་ཁ་ཡངས་དྲགས་ཅིག། ཕར་དཀྲོག་ཚུར་དཀྲོག་ཡོད་ཚད་མི་ཉན་པར་ བློ་སེམས་བརྟན་ཏོག་ཏོ་ཡོད་མི་ཅིག། ངན་ལྷད་དང་གཡོ་སྒྱུའི་ལཱ་བྱེལ་མི་འཐབ་པར་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་དཔང་དུ་བཙུགས་ཏེ་ དྲང་པོ་དྲང་རྐྱང་སྦེ་ ཕྱག་ཞུ་ཚུགས་པའི་མི་ངོམ་ཅིག་དགོཔ་ཨིན། དེ་འབད་ནི་འདི་གིས་ སྤྱི་རུབ་དང་མཉམ་རུབ་ཀྱི་སྒོ་ལས་ གྲུབ་འབྲས་བཏོན་དགོ་པའི་ལཱ་ཅིག་ཨིན་པ་ཅིན་ དེ་ནང་ཨིན་ཅི་མིན་ཅི་ གོང་གི་ངོ་སྤྲོད་དང་མཐུན་པའི་ འགོ་ཁྲིདཔ་ཅིག་དགོ་ར་དགོཔ་ཨིན། འགོ་ཁྲིདཔ་མེདཔ་འདྲཝ་ཅིག་འབད་བ་ཅིན་ ཡིག་ཚང་ནང་ལཱ་འབད་མི་ལས་གཡོགཔ་གྱངས་ཁ་ལེ་ཤ་ཡོད་རུང་ཡོད། ལས་གཡོགཔ་ལྕོགས་གྲུབ་ཅན་དང་ སེམས་ཤུགས་ཅན་ཡོད་རུང་ཡོད། ཤེས་ཡོན་ཅན་དང་རིག་རྩལ་ཅན་ ག་དེམ་ཅིག་ཡོད་རུང་། དཔེ་གཏམ་ལས། བྱམོ་མེད་པའི་བྱི་ཅུང་མགུ་རིལ་རི། །ཟེར་སླབ་དོཝ་བཟུམ་སྦེ་ ག་གིས་ག་ཅི་འབད་དགོཔ་ཨིན་ན་མ་ཤེས་པར་ མགུ་འཐོམས་ཏེ་ལུས་ནི་དང་། ཞུངམ་མ་འབད་བར་ལུས་ནི། ཡང་ན་ཁན་མ་འཚོགས་པར་ལུས་ནི་ལ་སོགས་པའི་ འགལ་རྐྱེན་རྣམ་པ་སྣ་ཚོགས་ཅིག་བྱུང་སྟེ་ མཐའན་མཇུག་ལུ་ ནུས་པ་གཅིག་བསྡོམས་ཀྱི་ལཱ་ཤུལ་གྲུབ་འབྲས་ ཕུན་སུམ་ཚོགས་ཏོག་ཏོ་ཅིག་བཏོན་ཚུགས་པར་ ལཱ་ཁག་ཡོད། ཐ་ན་ང་བཅས་ར་ བཞེས་སྒོ་དུས་ཕྱོགས་གཅིག་གི་ མཛར་ཅུམ་ཅིག་ཟ་རུང་ དེ་ནང་འགོ་འདྲེན་འཐབ་མིའི་འགོ་ཁྲིདཔ་སྒྲིང་སྒྲི་ཅིག་མེད་པ་ཅིན་ མཛར་ཅུམ་གྱི་བཞེས་སྒོ་ཚུ་ ཞིམ་ཏོང་ཏོ་ཅིག་མི་འོང་ནི་ཨིན་པའི་ཁར་ ལས་རིམ་ཚུ་ཡང་ གྲ་སྒྲིག་ཏོག་ཏོ་ཅིག་དང་ སྤྲོ་བ་ཆེ་ཏོག་ཏོ་ཅིག་ འབྱུང་ཚུགས་པར་ལཱ་ཁག་ཡོདཔ་ཨིན། གལ་སྲིད་འགོ་ཁྲིདཔ་ལུ་ གོང་གི་ཡོན་ཏན་དང་ཁྱད་ཆོས་ཚུ་ མ་ཚངམ་འདྲཝ་ཅིག་འབད་བ་ཅིན་ ཉེས་སྐྱོན་ག་ཅི་ར་ཡོདཔ་ཨིན་ན་ཟེར་བ་ཅིན། དེ་བཟུམ་གྱི་ཡོན་ཏན་དང་ཁྱད་ཆོས་ མ་ཚང་བའི་འགོ་ཁྲིདཔ་འདི་གིས་ དང་པ་ར་ གོ་གནས་དང་བསྟུན་པའི་ལཱ་གི་ཉེན་ཁ་དང་འགན་ཁག་ སྦོམ་སྦེ་ཕོག་མི་ཚུ་ གཡས་ཟུར་གཡོན་ཟུར་འབད་དེ་ རྩ་ལས་འབག་མི་བཏུབ། གཉིས་པ་བརྡ་བརྒྱུད་དང་མི་མང་གི་གདོང་ཁར་ཨིན་པ་ཅིན་ གནམ་མེད་ས་མེད་རྩ་འགེངས་ཏེ་འབད་འབདཝ་བཟུམ་བཟོ་ཞིནམ་ལས་ གནད་དོན་ལ་ལུ་ཤོབ་རྐྱབ་སྟེ་སླབ། ལ་ལུ་བཟོ་བཅོས་འབད་དེ་སླབ། ལ་ལུ་ཆུང་ཀུ་ཅིག་བ་མ་འབད་རུང་ སྤྲོས་པ་རྒྱས་ཏེ་སླབ་འོང་། གསུམ་པ་ཁོང་རའི་དངུལ་ཕྱོགས་ལ་སོགས་པའི་ཐོབ་ལམ་ཡོད་ཚད་ ལྷག་ཆད་གང་ཡང་མེད་པར་ལེན་ཟ་འོང་། བཞི་པ་ཡིག་ཚང་གི་སྣུམ་འཁོར་དང་གློག་རིག་ལ་སོགས་པའི་མཐུན་རྐྱེན་ཚུ་རང་དང་རང་གི་བཟའ་ཚང་འཁོར་དང་བཅས་པའི་དོན་ལུ་ ཕངས་སེམས་མེད་པར་ཕྱེ་ཐག་ཐ་སྦེ་ལོངས་སྤྱོད་འོང་། ལྔ་པ་གོ་གནས་ལུ་བརྟེན་པའི་དབང་ཚད་ཡོད་རིགས་ཡོད་ཚད་ གོ་སྐབས་འཚོལ་ཏེ་ཐབས་ཤེས་བསྒྱིར་ཡི་ར་ ལོག་སྤྱོད་འབད་འོང་། དྲུག་པ་རང་ལུ་སྒེར་དོན་བསྒྲུབས་བྱིན་མི་དང་ ཆེད་བསྟོད་འབད་མིའི་ལས་གཡོགཔ་ཚུ་ ལྕོགས་གྲུབ་མེད་རུང་ཡར་འཐེན་ནི་དང་ རང་གི་སེམས་ཁར་མ་བབས་མི་ཚུ་ ལྕོགས་གྲུབ་ཡོད་རུང་ མར་སྤུད་གཏང་ནི་ལ་སོགས་པ་ ལས་གཡོགཔ་སྤྱི་ཡོངས་ཀྱི་སེམས་ཤུགས་ལུ་ ཐོ་ཕོག་པའི་སྤྱོད་ངན་ཚད་མེདཔ་ཅིག་འབད་འོང་། མཇུག་མཐའ་མའི་མཐའན་མཇུག་ འ་ནཱི་འགོ་ཁྲིདཔ་འདི་གིས་ རྩ་བ་གསུམ་ལུ་ ཕན་ཐོགས་པའི་གྲུབ་འབྲས་དང་ཞབས་ཏོག་ གང་ཡང་མེད་པར་ གྱོང་རྒུད་རྐྱངམ་གཅིག་བཀལ་བཞག་སྦེ་ ལགཔ་གཡུགས་ཏེ་འགྱོ་འོང་། རྒྱུ་མཚན་དེ་ལས་བརྟེན་ཏེ་ ང་བཅས་ར་འབྲུག་མི་ག་ར་འབད་རུང་ དཔལ་མི་དབང་རིམ་བྱོན་རྣམས་དང་གཞུང་གི་སྐུ་དྲིན་ལས་ ཤེས་ཡོན་རིན་མེད་སྟོང་པ་སྦེ་གནང་མི་ཚུ་ སྦྱངས་ཚར་བའི་མཐའ་མར་ མང་ཤོས་ཅིག་གིས་གཞུང་དང་སྒེར་གྱི་ཡིག་ཚང་ཁག་ལས་ཕར་ ལཱ་གཡོག་གི་གོ་སྐབས་ཚུ་ཐོབ་ཞིནམ་ལས་ རིམ་པ་བཞིན་དུ་འགོ་ཁྲིད་པའི་གོ་གནས་དང་དབང་ཚད་ཅིག་འཐོབ་ནི་ཡོདཔ་ངེས་བདེན་ཨིན། དེའི་སྐབས་སུ་འགོ་ཁྲིད་པའི་ས་གོ་འདི་ རང་གི་མི་ཚེ་སྤྲོ་ཉམས་སྟོན་སྡོད་ནིའི་གོ་སྐབས་སྦེ་མེན་པར་ ཨ་རྟག་དང་མ་འདྲ་བའི་འགན་ཁུར་སྦོམ་ཤོས་ཅིག་སྦེ་ མནོ་བསམ་བཏང་ཞིནམ་ལས་ ང་ལུ་དངུལ་ཕྱོགས་དང་མཐུན་རྐྱེན་ཐོབ་ལམ་ཚུ་ གཞན་བ་ལྷགཔ་སྦེ་ཡོད། དེ་ལས་བརྟེན་ལས་གཡོགཔ་ག་བ་ལྷག་པའི་ ལཱ་གི་ཉེན་ཁ་དང་འགན་ཁག་ང་གིས་འབག་དགོ། མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཐུགས་ཀྱི་དགོངས་པ་ང་གིས་བསྒྲུབ་དགོ། གཞུང་དང་མི་སེར་ལུ་ ཞབས་ཏོག་ག་བ་དྲགཔ་སྦེ་ང་གིས་ཕུལ་དགོ། རྩ་བ་གསུམ་ལུ་ཕན་རླབས་ཆེ་བའི་ སྲིད་བྱུས་དང་འཆར་གཞི་ང་གིས་བརྩམ་དགོ། མི་དམངས་ཡོངས་ཀྱིས་ ངལ་རངས་དང་ཡིད་ཆེས་བསྐྱེད་ཚུགས་པའི་ གྲུབ་འབྲས་ང་གིས་བཏོན་དགོ། ང་གིས་མ་འོངས་པའི་འགོ་ཁྲིདཔ་ཚུ་གི་ མིག་དཔེ་བཟང་པོ་ཅིག་སྦེ་འབད་དགོ་ཟེར་བའི་ བློ་སྟོབས་དང་སེམས་ཤུགས་ སྙིང་ཁོང་རུས་པའི་གཏིང་ལས་ར་བསྐྱེད་དེ་ འགོ་ཁྲིད་པའི་འགན་དབང་ཧྲིལ་པོ་སྦེ་འབག་ཞིནམ་ལས་ རྩ་བ་གསུམ་ལུ་ཕྱག་ཕྱི་ཞུ་དགོཔ་འདི་ མི་ཚེ་ཅིག་ནང་སེམས་ཁར་བཞག་དགོ་པའི་སྙིང་གཏམ་ ཁག་ཆེ་བའི་ནང་ལས་ཆེ་ཤོས་ཅིག་ཨིན་ནོ།། །།

༡༽ འགོ་ཁྲིདཔ་ལུ་སྤུས་ཚད་དང་གནས་ཚད་ཟེརཝ་ད་ ག་ཅི་བཟུམ་ཅིག་དགོཔ་སྨོ? (སྐུགས་ ༣)', 'འགོ་ཁྲིདཔ་ལུ་ སྤུས་ཚད་དང་ གནས་ཚད་ ཟེརཝ་ད་ རྒྱབ་རྟེན་གྱི་ ཤེས་ཡོན་ གཏིང་ཟབ་དྲགས་སྦེ་ སྦྱངས་ཡོད་མི་ཅིག་དང་ འགོ་འདྲེན་འཐབ་ནིའི་ ལཱ་དེ་ལུ་ མཁས་མཆོག ཉམས་མྱོང་ སྦྱོང་བརྡར་ རིག་རྩལ་ ལྕོགས་གྲུབ་ འཇོན་ཐང་ ཚུ་ ག་དེ་མང་མང་ དགོཔ་ཨིན།', null, '[{"point": "རྒྱབ་རྟེན་གྱི་ ཤེས་ཡོན་ གཏིང་ཟབ་དྲགས་ དང་ ལཱ་དེ་ལུ་ མཁས་མཆོག ཉམས་མྱོང་ སྦྱོང་བརྡར་ རིག་རྩལ་ ལྕོགས་གྲུབ་ འཇོན་ཐང་།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2022b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ འཇིག་རྟེན་ནང་ ག་ཅི་འབད་དགོ་པའི་རིགས་ ག་ཅི་བཏོན་དགོ་པ་ཅིན་ གཙོ་བོ་ག་ལུ་རག་ལསཔ་ཨིན་ན? (སྐུགས་ ༣)', 'འཇིག་རྟེན་ནང་ ལཱ་རིགས་ ག་ཅི་ཡོད་རུང་ གྲུབ་འབྲས་ སྦོམ་སྦེ་ བཏོན་དགོ་པ་ཅིན་ གཙོ་བོ་ར་ ལཱ་དེ་ འགོ་འདྲེན་འཐབ་མི་ འགོ་ཁྲིདཔ་ལུ་ རག་ལསཔ་ཨིན།', null, '[{"point": "ལཱ་དེ་ འགོ་འདྲེན་འཐབ་མི་ འགོ་ཁྲིདཔ་ལུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2022b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ འགོ་ཁྲིདཔ་མེདཔ་འདྲཝ་ཅིག་འབད་བ་ཅིན་ མཐའན་མཇུག་ལུ་ ག་ཅི་ཕུན་སུམ་ཚོགས་ཏོག་ཏོ་ཅིག་བཏོན་ཚུགས་པར་ ལཱ་ཁག་ཡོད་ཟེརཝ་སྨོ? (སྐུགས་ ༣)', 'འགོ་ཁྲིདཔ་ མེད་པ་ཅིན་ ཡིག་ཚང་ནང་ ལས་གཡོགཔ་ ལེ་ཤ་ ཡོད་རུང་ ག་གིས་ ག་ཅི་ འབད་དགོཔ་ཨིན་ན་ མ་ཤེས་པར་ མཐའན་མཇུག་ལུ་ ནུས་པ་ གཅིག་བསྡོམས་ཀྱི་ ལཱ་ཤུལ་ གྲུབ་འབྲས་ ཕུན་སུམ་ཚོགས་ཏོག་ཏོ་ཅིག་ བཏོན་ཚུགས་པར་ ལཱ་ཁག་ཡོད་ཟེར་ཨིན།', null, '[{"point": "ནུས་པ་གཅིག་བསྡོམས་ཀྱི་ ལཱ་ཤུལ་ གྲུབ་འབྲས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2022b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ཡིག་རྒྱུགས་ནང་ འགོ་ཁྲིད་པའི་ས་གོ་འདི་ ག་ཅི་སྟོན་སྡོད་ནིའི་གོ་སྐབས་སྦེ་མེན་པར་ མནོ་བསམ་ག་ཅི་བཟུམ་བཏང་ཞིནམ་ལས་ག་ཅི་འབག་དགོ་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'འགོ་ཁྲིད་པའི་ ས་གོ་འདི་ རང་གི་ མི་ཚེ་ སྤྲོ་ཉམས་ སྟོན་སྡོད་ནིའི་ གོ་སྐབས་སྦེ་ མེན་པར་ འགན་ཁུར་ སྦོམ་ཤོས་ཅིག་སྦེ་ མནོ་བསམ་བཏང་ (ཉེན་ཁ་དང་ འགན་ཁག་ ང་གིས་ འབག་དགོ། མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཐུགས་ཀྱི་ དགོངས་པ་ བསྒྲུབ་དགོ། ཞབས་ཏོག་ ག་བ་དྲགཔ་ ཕུལ་དགོ) ཞིནམ་ལས་ འགོ་ཁྲིད་པའི་ འགན་དབང་ ཧྲིལ་པོ་སྦེ་ འབག་དགོ་ཟེར་ བཀོད་ནུག།', null, '[{"point": "རང་གི་ མི་ཚེ་ སྤྲོ་ཉམས་སྟོན་སྡོད་ནིའི་ གོ་སྐབས་མེན་པར་ འགན་ཁུར་ སྦོམ་ཤོས་ཅིག་སྦེ་ མནོ་བསམ་བཏང་སྟེ་ འགོ་ཁྲིད་པའི་ འགན་དབང་ ཧྲིལ་པོ་ འབག་དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2022b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཡོན་ཏན་དང་ཁྱད་ཆོས་ མ་ཚང་བའི་འགོ་ཁྲིདཔ་འདི་གིས་ གོ་གནས་ལུ་བརྟེན་པའི་དབང་ཚད་ཡོད་རིགས་ཡོད་ཚད་ ག་ཅི་འབད་འོང་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'ཡོན་ཏན་དང་ ཁྱད་ཆོས་ མ་ཚང་བའི་ འགོ་ཁྲིདཔ་འདི་གིས་ གོ་གནས་ལུ་ བརྟེན་པའི་ དབང་ཚད་ ཡོད་ཚད་ གོ་སྐབས་ འཚོལ་ཏེ་ ཐབས་ཤེས་ བསྒྱིར་ཡི་ར་ ལོག་སྤྱོད་ འབད་འོང་ཟེར་ བཀོད་ནུག།', null, '[{"point": "གོ་སྐབས་ འཚོལ་ཏེ་ ཐབས་ཤེས་ བསྒྱིར་ཡི་ར་ ལོག་སྤྱོད་ འབད་འོང་།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2022b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ འཕགས་པ་ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ཞེས་བྱ་བའི་ཐེག་པ་ཆེན་པོའི་མདོ་འདི་ རྫོང་ཁ་ཉག་རྐྱང་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

༄༅༅། །རྒྱ་གར་སྐད་དུ། ཨཱརྻ་ཨ་པ་རི་མི་ཏ་ཨཱ་ཡུརྫྙཱ་ན་ནཱ་མ་མ་ཧཱ་ཡ་ན་སཱུ་ཏྲ། བོད་སྐད་དུ། འཕགས་པ་ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ཞེས་བྱ་བ་ཐེག་པ་ཆེན་པོའི་མདོ། སངས་རྒྱས་དང་བྱང་ཆུབ་སེམས་དཔའ་ཐམས་ཅད་ལ་ཕྱག་འཚལ་ལོ། །འདི་སྐད་བདག་གིས་ཐོས་པ་དུས་གཅིག་ན། བཅོམ་ལྡན་འདས་མཉན་ཡོད་ན། རྒྱལ་བུ་རྒྱལ་བྱེད་ཀྱི་ཚལ་མགོན་མེད་ཟས་སྦྱིན་གྱི་ཀུན་དགའ་ར་བ་ན། དགེ་སློང་གི་དགེ་འདུན་ཆེན་པོ་དང༌། བྱང་ཆུབ་སེམས་དཔའ་སེམས་དཔའ་ཆེན་པོ་རབ་ཏུ་མང་པོ་དག་དང་ཐབས་གཅིག་ཏུ་བཞུགས་ཏེ། དེ་ནས་བཅོམ་ལྡན་འདས་ཀྱིས་འཇམ་དཔལ་གཞོན་ནུར་གྱུར་པ་ལ་བཀའ་སྩལ་པ། འཇམ་དཔལ་སྟེང་གི་ཕྱོགས་ན་འཇིག་རྟེན་གྱི་ཁམས་ཡོན་ཏན་དཔག་ཏུ་མེད་པ་ཞེས་བྱ་བ་ཞིག་ཡོད་དེ། དེ་ན་དེ་བཞིན་གཤེགས་པ་དགྲ་བཅོམ་པ་ཡང་དག་པར་རྫོགས་པའི་སངས་རྒྱས་ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ཤིན་ཏུ་རྣམ་པར་ངེས་པ་གཟི་བརྗིད་ཀྱི་རྒྱལ་པོ་ཞེས་བྱ་བ་བཞུགས་སོ། །ཚེ་འཛིན་ཅིང་ཚེ་མཐར་ཕྱིན་པར་བཞེད་དེ། སེམས་ཅན་རྣམས་ལ་ཆོས་ཀྱང་སྟོན་ཏོ།། འཇམ་དཔལ་གཞོན་ནུར་གྱུར་པ་ཉོན་ཅིག །འཛམ་བུའི་གླིང་གི་སེམས་ཅན་རྣམས་ནི་ཚེ་ཐུང་བ་ལོ་བརྒྱ་ཐུབ་པ་ཤ་སྟག་སྟེ། དེ་དག་ལས་ཀྱང་ཕལ་ཆེར་ནི་དུས་མ་ཡིན་པར་འཆི་བར་བསྟན་ཏོ། །འཇམ་དཔལ་སེམས་ཅན་གང་དག་དེ་བཞིན་གཤེགས་པ་ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་དེའི་ཡོན་ཏན་དང་བསྔགས་པར་གྱུར་པ་ཡོངས་སུ་བརྗོད་པ་ཞེས་བྱ་བའི་ཆོས་ཀྱི་རྣམ་གྲངས་འདི་ཡི་གེར་འབྲིའམ། ཡི་གེར་འབྲིར་འཇུག་གམ། མིང་ཙམ་ཉན་ཏམ། ཀློག་པ་ནས་གླེགས་བམ་ལ་བྲིས་ཏེ། ཁྱིམ་ན་འཆང་གི་བར་དུ་བྱེད་དམ། མེ་ཏོག་དང༌། སྤོས་དང༌། ཕྲེང་བ་དང༌། བྱུག་པ་དང༌། ཕྱེ་མ་རྣམས་ཀྱིས་མཆོད་པར་འགྱུར་བ་དེ་དག་གི་ཚེ་ཡོངས་སུ་ཟད་པ་ལས་སླར་ཡང་ཚེ་ལོ་བརྒྱ་ཐུབ་པར་འགྱུར་རོ། །འཇམ་དཔལ་སེམས་ཅན་གང་དག་ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ཤིན་ཏུ་རྣམ་པར་ངེས་པ་གཟི་བརྗིད་ཀྱི་རྒྱལ་པོའི་མཚན་བརྒྱ་རྩ་བརྒྱད་པ་ཐོས་པར་གྱུར་པ་དེ་དག་གི་ཚེ་ཡང་རྣམ་པར་འཕེལ་བར་འགྱུར་རོ། །སེམས་ཅན་གང་དག་ཚེ་ཡོངས་སུ་ཟད་ཀར་མཚན་འཆང་བར་གྱུར་པ་དེ་དག་གི་ཚེ་ཡང་རྣམ་པར་འཕེལ་བར་གྱུར་རོ།། །།', 'ལན་གྱི་དཔེ།
རྒྱ་གར་སྐད་ནང་ ''ཨཱརྻ་ཨ་པ་རི་མི་ཏ་ཨཱ་ཡུརྫྙཱ་ན་ནཱ་མ་མ་ཧཱ་ཡ་ན་སཱུ་ཏྲ།'' བོད་སྐད་ནང་ ''འཕགས་པ་ ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་'' ཟེར་བའི་ ཐེག་པ་ཆེན་པོའི་མདོ། སངས་རྒྱས་དང་ བྱང་ཆུབ་སེམས་དཔའ་ ག་ར་ལུ་ ཕྱག་འཚལ་ལོ།
འདི་སྐད་ ང་གིས་ ཐོས་པའི་ དུས་ཚོད་ཅིག་ལུ་ བཅོམ་ལྡན་འདས་ མཉན་ཡོད་ཀྱི་ རྒྱལ་བུ་ རྒྱལ་བྱེད་ཀྱི་ ཚལ་ མགོན་མེད་ཟས་སྦྱིན་གྱི་ ཀུན་དགའ་ར་བ་ནང་ དགེ་སློང་གི་ དགེ་འདུན་ཆེན་པོ་ དང་ བྱང་ཆུབ་སེམས་དཔའ་ སེམས་དཔའ་ཆེན་པོ་ ལེ་ཤ་དང་ མཉམ་སྦེ་ བཞུགས་ནུག། དེ་ལས་ བཅོམ་ལྡན་འདས་ཀྱིས་ འཇམ་དཔལ་གཞོན་ནུར་གྱུར་པ་ལུ་ ''འཇམ་དཔལ་ སྟེང་ཕྱོགས་ལུ་ ཡོན་ཏན་དཔག་ཏུ་མེད་པ་ ཟེར་བའི་ འཇིག་རྟེན་གྱི་ཁམས་ཅིག་ ཡོད། དེ་ནང་ དེ་བཞིན་གཤེགས་པ་ དགྲ་བཅོམ་པ་ ཡང་དག་པར་ རྫོགས་པའི་ སངས་རྒྱས་ ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ ཤིན་ཏུ་རྣམ་པར་ངེས་པ་ གཟི་བརྗིད་ཀྱི་རྒྱལ་པོ་ ཟེར་མི་ བཞུགས་ཏེ་ཡོད། ཁོ་གིས་ ཚེ་ བཟུང་སྟེ་ ཚེ་ མཐར་ཕྱིན་པར་ བཞེད་དེ་ སེམས་ཅན་ཚུ་ལུ་ ཆོས་ཡང་ གསུངས་གནངམ་ཨིན།'' ཟེར་ བཀའ་གནང་ནུག།
''འཇམ་དཔལ་གཞོན་ནུར་གྱུར་པ་ ཉོན། འཛམ་བུ་གླིང་གི་ སེམས་ཅན་ཚུ་ ཚེ་ཐུང་སྟེ་ ལོ་ བརྒྱ་ ཐུབ་མི་ རྐྱངམ་ཅིག་ཨིན། དེ་ཚུ་ནང་ལས་ཡང་ མང་ཤོས་ཅིག་ དུས་མིན་ལུ་ ཤི་ནི་ཨིན་ཟེར་ བསྟན་ཡོད། འཇམ་དཔལ་ སེམས་ཅན་ ག་གིས་ དེ་བཞིན་གཤེགས་པ་ ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པའི་ ཡོན་ཏན་དང་ བསྔགས་པ་ ཡོངས་སུ་ བརྗོད་པ་ ཟེར་བའི་ ཆོས་ཀྱི་རྣམ་གྲངས་ འདི་ ཡི་གུ་ནང་ བྲི་ནི་དང་ བྲི་བཅུག་ནི། མིང་ཙམ་ ཉན་ནི། ཀློག་ནི་ལས་ གླེགས་བམ་ནང་ བྲིས་ཏེ་ ཁྱིམ་ནང་ བཞག་ནི་ཚུན་ཚོད་ འབད་ནི་དང་ མེ་ཏོག་ སྤོས་ ཕྲེང་བ་ བྱུག་པ་ ཕྱེ་མ་ཚུ་གིས་ མཆོད་པ་ ཕུལ་བ་ཅིན་ ཁོང་གི་ ཚེ་ ཟད་འགྱོ་བའི་ཤུལ་ལས་ ལོག་སྟེ་ ལོ་ བརྒྱ་ ཐུབ་ནི་ཨིན། འཇམ་དཔལ་ སེམས་ཅན་ ག་གིས་ ཚེ་དང་ཡེ་ཤེས་དཔག་ཏུ་མེད་པ་ ཤིན་ཏུ་རྣམ་པར་ངེས་པ་ གཟི་བརྗིད་ཀྱི་རྒྱལ་པོའི་ མཚན་ བརྒྱ་རྩ་བརྒྱད་ ཐོས་པ་ཅིན་ ཁོང་གི་ ཚེ་ཡང་ འཕེལ་འགྱོ་ནི་ཨིན། སེམས་ཅན་ ག་གིས་ ཚེ་ ཟད་ཁར་ ལྷོད་ཡོད་རུང་ མཚན་འདི་ བཟུང་པ་ཅིན་ ཁོང་གི་ ཚེ་ཡང་ འཕེལ་འགྱོ་ནི་ཨིན།''', null, '[{"point": "དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ དོན་མ་འཛོལ་བར་ སྐད་སྒྱུར་ (མདོའི་མཚན། མཉན་ཡོད། ཀུན་དགའ་ར་བ། འཇམ་དཔལ་ལུ་ བཀའ་སྩལ། སྟེང་ཕྱོགས་ཀྱི་ ཞིང་ཁམས། འཛམ་བུ་གླིང་གི་ སེམས་ཅན་ ཚེ་ཐུང། མདོ་ བྲིས་ ཀློག མཆོད་པའི་ ཕན་ཡོན། མཚན་ ༡༠༨ ཐོས་པའི་ ཕན་ཡོན)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (བཅོམ་ལྡན་འདས་ བཀའ་སྩལ་པ་ དེ་བཞིན་གཤེགས་པ་ སོགས) རྫོང་ཁའི་ ཞེ་ས་ ཚིག་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ དང་ ཚིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྲིད་པ་ཁམས་གསུམ་འཁོར་བ་ཟེར་བའི་སྐབས་ཀྱི་ ཁམས་གསུམ་རྩིས། (སྐུགས་ ༢)', 'འདོད་ཁམས། གཟུགས་ཁམས། གཟུགས་མེད་ཁམས་ གསུམ་ཨིན།', null, '[{"point": "འདོད་ཁམས། གཟུགས་ཁམས། གཟུགས་མེད་ཁམས་ གསུམ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ང་བཅས་ཀྱི་ཁྱིམ་མཚེས་རྒྱ་གར་རྒྱལ་ཁབ་འདི་ སྤྱི་ལོ་དང་སྤྱི་ཟླ་ག་དེམ་ཅིག་གི་ སྤྱི་ཚེས་ག་དེ་ཅིག་ནང་ ཕྱི་གླིང་པའི་སྲིད་དབང་ལས་རང་དབང་རང་བཙན་ཐོབ་ནུག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༤༧ སྤྱི་ཟླ་ ༨ པའི་ སྤྱི་ཚེས་ ༡༥ ལུ་ (དབྱིན་ཇི་ལས་) རང་དབང་རང་བཙན་ ཐོབ་ནུག།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༤༧ སྤྱི་ཟླ་ ༨ པའི་ སྤྱི་ཚེས་ ༡༥ ལུ་ (དབྱིན་ཇི་ལས་) རང་དབང་རང་བཙན་ ཐོབ་ནུག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྔར་སྲོལ་ལམ་ལུགས་ནང་ རང་གི་ལས་འགན་ནང་ལས་ དགོངས་ཞུ་འབད་བའི་སྐབས་ལུ་ དགོངས་ཞུ་འབད་དེ་འགྱོ་མི་འདི་གིས་སྡོད་མི་ཚུ་ལུ་ བསྡུས་པ་ཅིན་གསོལ་ཇ་འབྲས་སིལ་དང་ རྒྱས་པ་ཅིན་གསོལཝ་སྦེ་དྲང་སྲོལ་ཡོད་མི་འདི་ལུ་་་་', null, 'ལས་འགན་ལས་ དགོངས་ཞུ་ འབད་དེ་ འགྱོ་མི་གིས་ སྡོད་མི་ཚུ་ལུ་ དྲང་མི་འདི་ ཁ་བྲལ་ གསོལ་ཇ་ ཟེར་སླབ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞུ་ཇ་དྲངམ་ཟེར་སླབ་ཨིན།', false, 1), ('B', 'གསོལཝ་གསོལ་ཇ་དྲངམ་ཟེར་སླབ་ཨིན།', false, 2), ('C', 'དགོངས་ཇ་དྲངམ་ཟེར་སླབ་ཨིན།', false, 3), ('D', 'ཁ་བྲལ་གསོལ་ཇ་དྲངམ་ཟེར་སླབ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དམྱལ་ཁམས་བཅོ་བརྒྱད་ཟེརཝ་ད་ ཚ་དམྱལ་བརྒྱད་དང་གྲང་དམྱལ་བརྒྱད་གུ་ལུ་་་་་་་་་་་་་་་་་་་་་་་་་་་་བརྩི་དགོཔ་ཨིན།', null, 'དམྱལ་ཁམས་ བཅོ་བརྒྱད་ - ཚ་དམྱལ་ བརྒྱད། གྲང་དམྱལ་ བརྒྱད། ཉི་ཚེ་བའི་ དམྱལ་བ་ དང་ ཉེ་འཁོར་བའི་ དམྱལ་བ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡི་དྭགས་ཀྱི་གནས་དང་དུད་འགྲོའི་གནས་གཉིས་', false, 1), ('B', 'ཉེ་ཚེ་བའི་དམྱལ་བ་དང་ཉེ་འཁོར་བའི་དམྱལ་བ་གཉིས་', true, 2), ('C', 'ལྷ་མ་ཡིན་གྱི་གྲོང་ཁྱེར་དང་ཀླུའི་གྲོང་ཁྱེར་གཉིས་', false, 3), ('D', 'ངན་སོང་གྱི་གནས་དང་མནར་མེད་གཉིས་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱན་དྲུག་མཆོག་གཉིས་ཟེར་རྩི་བའི་སྐབས་ལུ་ མཆོག་གཉིས་འདི་་་་', null, 'མཆོག་གཉིས་ - འདུལ་བའི་ མཁས་པ་ སློབ་དཔོན་ ཤཱཀྱ་འོད་ དང་ ཡོན་ཏན་འོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སློབ་དཔོན་ཤཱཀྱ་འོད་དང་ཡོན་ཏན་འོད་རྣམ་པ་གཉིས་ཨིན།', true, 1), ('B', 'སློབ་དཔོན་ཕྱོགས་གླང་དང་ཆོས་གྲགས་རྣམ་པ་གཉིས་ཨིན།', false, 2), ('C', 'སློབ་དཔོན་དབྱིག་གཉེན་དང་འཕགས་པ་ལྷ་རྣམ་པ་གཉིས་ཨིན།', false, 3), ('D', 'སློབ་དཔོན་ཀླུ་སྒྲུབ་དང་ཐོགས་མེད་རྣམ་པ་གཉིས་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱབས་མགོན་དམ་པ་ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་ ཆོས་རྗེ་གཙང་པ་རྒྱ་རས་ཀྱི་ཡང་སྲིད་སྐུ་ཕྲེང་་་་', null, 'གཙང་པ་རྒྱ་རས་ (༡) ཀུན་དགའ་དཔལ་འབྱོར་ (༢) འཇམ་དབྱངས་ཆོས་ཀྱི་གྲགས་པ་ (༣) ཀུན་མཁྱེན་པདྨ་དཀར་པོ་ (༤) ལས་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ སྐུ་ཕྲེང་ ལྔ་པ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྔ་པ་ཨིན།', true, 1), ('B', 'གསུམ་པ་ཨིན།', false, 2), ('C', 'བཞི་པ་ཨིན།', false, 3), ('D', 'གཉིས་པ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༡༦༢༡ ལུ་ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ ཐིམ་ཕུག་གདན་ས་ལྕགས་རི་དགོན་པ་ལུ་ དགེ་སློང་ཞལ་གྲངས་་་་་་་་་་་་་་་་་་་་་གསར་བཙུགས་གནང་ཐོག་ལས་ འབྲུག་ལུ་གྲྭ་ཚང་འཕགས་པའི་དགེ་འདུན་གྱི་སྡེ་ འགོ་དང་པ་གཞི་བཙུགས་གནང་ནུག།', null, 'ལྕགས་རི་དགོན་པ་ལུ་ དགེ་སློང་ སུམ་ཅུ་ཐམ་པ་ གསར་བཙུགས་གནང་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུམ་ཅུ་སོ་གསུམ་', false, 1), ('B', 'སུམ་ཅུ་སོ་ལྔ་', false, 2), ('C', 'སུམ་ཅུ་ཐམ་པ་', true, 3), ('D', 'ཉི་ཤུ་རྩ་ལྔ་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཞུང་ལྟེ་བ་ལས་ དབང་ཚད་ཕྱིར་སྤེལ་གནང་ནིའི་དོན་ལུ་ སྤྱི་ལོ་ ༡༩༨༡ ལུ་མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་གཞི་བཙུགས་གནང་སྟེ་ བཀའ་དྲིན་བསྐྱངས་ནུག།', null, 'སྤྱི་ལོ་ ༡༩༨༡ ལུ་ རྫོང་ཁག་ཡར་རྒྱས་ཚོགས་འདུ་ (DYT) གཞི་བཙུགས་གནང་ཡི། (རྒེད་འོག་ཡར་རྒྱས་ཚོགས་ཆུང་ ༡༩༩༡)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་ཡོངས་ཚོགས་འདུ་', false, 1), ('B', 'རྫོང་ཁག་ཡར་རྒྱས་ཚོགས་འདུ་', true, 2), ('C', 'ལོ་ལྔའི་འཆར་གཞི་གོང་འཕེལ་', false, 3), ('D', 'རྒེད་འོག་ཡར་རྒྱས་ཚོགས་ཆུང་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་ དགོངས་དོན་དང་འཁྲིལཔ་ད་ འབྲུག་མི་ཅིག་གིས་ བཙག་འཐུ་ཅན་གྱི་ཡིག་ཚང་ གང་རུང་ཅིག་གི་དོན་ལུ་ འདེམས་ངོ་སྦེ་འཐོན་དགོ་པ་ཅིན་ གདམ་ངོའི་ཞུ་ཡིག་བཙུགས་པའི་སྐབས་ལུ་ ལོ་ཚད་ཀྱི་ཐད་ཁར་་་་', null, 'བཙག་འཐུ་ཅན་གྱི་ ཡིག་ཚང་ལུ་ གདམ་ངོ་ - དམའ་ཤོས་ སྐྱེས་ལོ་ ཉི་ཤུ་རྩ་ལྔ་ དང་ མཐོ་ཤོས་ དྲུག་ཅུ་རེ་ལྔའི་ བར་ན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དམའ་ཤོས་སྐྱེས་ལོ་ཉི་ཤུ་རྩ་ལྔ་དང་མཐོ་ཤོས་ལྔ་བཅུ་ང་བརྒྱད་ཀྱི་བར་ན་འབད་མི་ཅིག་དགོ།', false, 1), ('B', 'དམའ་ཤོས་སྐྱེས་ལོ་ཉི་ཤུ་རྩ་ལྔ་དང་མཐོ་ཤོས་དྲུག་ཅུ་རེ་ལྔའི་བར་ན་འབད་མི་ཅིག་དགོ།', true, 2), ('C', 'དམའ་ཤོས་སྐྱེས་ལོ་བཅོ་བརྒྱད་དང་མཐོ་ཤོས་དྲུག་ཅུ་རེ་ལྔའི་བར་ན་འབད་མི་ཅིག་དགོ།', false, 3), ('D', 'དམའ་ཤོས་སྐྱེས་ལོ་བཅོ་བརྒྱད་དང་མཐོ་ཤོས་ལྔ་བཅུ་ང་བརྒྱད་ཀྱི་བར་ན་འབད་མི་ཅིག་དགོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་དཀར་གསུམ་མངར་གསུམ་ཟེར་སླབ་པའི་སྐབས་སུ་ དཀར་གསུམ་འདི་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་བརྩི་ནི་ཨིན།', null, 'ཟས་དཀར་གསུམ་ - ཨོམ། ཞོ། མར། (མངར་གསུམ་ - ཤེལ་གུ་རམ། གུ་རམ། སྦྲང་རྩི།)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper I", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤེལ་གུ་རམ། གུ་རམ། སྦྲང་རྩི་གསུམ་', false, 1), ('B', 'ཨོམ། མར། དར་ཚི་གསུམ་', false, 2), ('C', 'ཨོམ། ཞོ། དར་ཚི་གསུམ་', false, 3), ('D', 'ཨོམ། ཞོ། མར་གསུམ་', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་ཞི་གཡོག་གི་ ཕྱག་ལཱ་དང་ ཞི་གཡོག་ལྷན་ཚོགས་ལུ་ ཁྲིམས་ཀྱི་ རྨང་གཞི་ བཙུགས་མི་ ''འབྲུག་གི་ ཞི་གཡོག་ བཅའ་ཁྲིམས་'' འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ཆ་འཇོག་གྲུབ་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༡༠ ལུ་ ཆ་འཇོག་གྲུབ་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༡༠ ལུ་ ཆ་འཇོག་གྲུབ་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ གཙུག་ལག་སློབ་སྡེ་ (Royal University of Bhutan) སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ གཞི་བཙུགས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༠༣ ལུ་ གཞི་བཙུགས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༠༣ ལུ་ གཞི་བཙུགས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ གནམ་གྲུ་ལས་འཛིན་ (Drukair) གྱི་ གནམ་གྲུ་ འགོ་དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ས་གནས་ ག་ལས་ ག་ཏེ་ལུ་ འཕུར་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༣ ལུ་ སྤ་རོ་ལས་ ཀོལ་ཀ་ཏ་ལུ་ འཕུར་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༣ ལུ་ སྤ་རོ་ལས་ ཀོལ་ཀ་ཏ་ལུ་ འཕུར་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ་མཆོག་གིས་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ (ཚོགས་འདུ) སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ གཞི་བཙུགས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༥༣ ལུ་ གཞི་བཙུགས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༥༣ ལུ་ གཞི་བཙུགས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ཀྱིས་ ཀོ་ལོམ་བོ་འཆར་གཞི་ (Colombo Plan) ནང་ འཐུས་མི་སྦེ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ འཛུལ་ཞུགས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༦༢ ལུ་ འཛུལ་ཞུགས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༦༢ ལུ་ འཛུལ་ཞུགས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K15', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་ ཆོས་སྲིད་གཉིས་ལྡན་ནང་ ཆོས་ཀྱི་ འགོ་དཔོན་ དང་ སྲིད་ཀྱི་ འགོ་དཔོན་ལུ་ ག་ཅི་ཟེར་ཞུཝ་ཨིན? (སྐུགས་ ༢)', 'ཆོས་ཀྱི་ འགོ་དཔོན་ རྗེ་མཁན་པོ་ དང་ སྲིད་ཀྱི་ འགོ་དཔོན་ སྡེ་སྲིད་ (འབྲུག་སྡེ་སྲིད) ཟེར་ཞུཝ་ཨིན།', null, '[{"point": "ཆོས་ཀྱི་ འགོ་དཔོན་ རྗེ་མཁན་པོ་ དང་ སྲིད་ཀྱི་ འགོ་དཔོན་ སྡེ་སྲིད་ (འབྲུག་སྡེ་སྲིད) ཟེར་ཞུཝ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K16', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་སྲས་ འཇིགས་མེད་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ག་དེམ་ཅིག་གི་ སྤྱི་ཟླ་དང་ སྤྱི་ཚེས་ ག་ཅི་ལུ་ སྐུ་འཁྲུངས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༡༦ སྤྱི་ཟླ་ ༢ པའི་ སྤྱི་ཚེས་ ༥ ལུ་ སྐུ་འཁྲུངས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༡༦ སྤྱི་ཟླ་ ༢ པའི་ སྤྱི་ཚེས་ ༥ ལུ་ སྐུ་འཁྲུངས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K17', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ (Dzongkha Development Commission) སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ གཞི་བཙུགས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༦ ལུ་ གཞི་བཙུགས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༦ ལུ་ གཞི་བཙུགས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K18', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕོ་ཆུ་ དང་ མོ་ཆུ་ གཉིས་ ཕྲད་སའི་ མདོ་ལུ་ ཆགས་ཡོད་པའི་ རྫོང་འདི་ ...', null, 'སྤུ་ན་ཁ་རྫོང་ (སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང) ཕོ་ཆུ་ མོ་ཆུ་ གཉིས་ཀྱི་ བར་ན་ ཆགས་ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤུ་ན་ཁ་རྫོང་ཨིན།', true, 1), ('B', 'ཐིམ་ཕུག་བཀྲིས་ཆོས་རྫོང་ཨིན།', false, 2), ('C', 'སྤ་རོ་རིན་སྤུངས་རྫོང་ཨིན།', false, 3), ('D', 'དབང་འདུས་ཕོ་བྲང་རྫོང་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་སྲས་ ཨོ་རྒྱན་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ...', null, 'རྒྱལ་སྲས་ ཨོ་རྒྱན་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ༢༠༢༠ སྤྱི་ཟླ་ ༣ པའི་ ཚེས་ ༡༩ ལུ་ སྐུ་འཁྲུངས་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠༢༣ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 1), ('B', '༢༠༡༨ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 2), ('C', '༢༠༢༠ ལུ་ སྐུ་འཁྲུངས་ཡི།', true, 3), ('D', '༢༠༡༦ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
commit;

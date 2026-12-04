-- ME Paper I (Dzongkha category): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཁ༽ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ མཐུན་རྐྱེན་མཁོ་ཆས་ཚུ་ ལོ་རིམ་བཞིན་དུ་ ག་ཅི་ར་ཡར་རྒྱས་སོང་ནུག་ག? མཐུན་རྐྱེན་མཁོ་ཆས་ཡར་རྒྱས་བྱུང་མི་དང་འཁྲིལ་བའི་ གདོང་ལེན་ག་ཅི་བཟུམ་ར་འབྱུང་དོ་ག་ དེ་ཚུ་སེལ་ཐབས་ ག་དེ་སྦེ་ར་འབད་ནི་ཨིན་ན་ ཁྱོད་རའི་བསམ་འཆར་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ལོ་ལྔའི་ འཆར་གཞི་ (༡༩༦༡) ལས་ ཚུར་ འབྲུག་ནང་ མཐུན་རྐྱེན་ མཁོ་ཆས་ ཚུ་ ཤུགས་ཆེ་སུ་ ཡར་རྒྱས་ སོང་ཡོད།
ཡར་རྒྱས: ༡. འཁོར་ལམ་ རྒེད་འོག་ ཚུན་ ལྷོད། ༢. གློག་མེ་ ཁྱིམ་ ག་ར་ ལུ། ༣. སློབ་གྲྭ་ སྨན་ཁང་ (BHU) རྫོང་ཁག་ ག་ར་ ནང་། ༤. བརྒྱུད་འཕྲིན་ ཡོངས་འབྲེལ། ༥. གནམ་གྲུ་ཐང་ ནང་འཁོད་ ཡང་ ཡོད།
གདོང་ལེན: ༡. གཡུས་ཁ་ལས་ ཁྲོམ་ཁར་ མི་ འཐོན་ཏེ་ གཡུས་ཚན་ སྟོངམ་ (གུང་ སྟོང)། ༢. མཐུན་རྐྱེན་ ཉམས་སྲུང་ ལུ་ འགྲོ་སོང་ ཆེ། ༣. ཕྱི་ཁའི་ བུ་ལོན་ ཡར་སེང། ༤. ལག་ལེན་ ལོག་སྤྱོད་ དང་ མཐའ་འཁོར་ ལུ་ གནོད། ༥. ཁྲོམ་ཁར་ ལཱ་མེད།
སེལ་ཐབས: ༡. གཡུས་ཁ་ ལུ་ ལཱ་གཡོག་ དང་ མཐུན་རྐྱེན་ འདྲ་མཉམ། ༢. ཉམས་སྲུང་ གི་ འགན་ཁུར་ མི་སེར་ ལུ་ ཡང་། ༣. རང་མགོ་རང་འདྲོང་ དང་ ཡུན་བརྟན་ གོང་འཕེལ། ༤. ལག་ཤེས་ སྦྱོང་བརྡར།
མཇུག་བསྡུ: མཐུན་རྐྱེན་ འདི་ ཐབས་ལམ་ ཨིན་ ཞི་བདེ་ དང་ དགའ་སྐྱིད་ འདི་ དམིགས་ཡུལ་ ཨིན།', null, '[{"point": "ཡར་རྒྱས་ སོང་མི་ མཐུན་རྐྱེན་: འཁོར་ལམ། གློག་མེ། འཐུང་ཆུ། སློབ་གྲྭ་ སྨན་ཁང། འཕྲིན་ལམ་ ཡོངས་འབྲེལ། གནམ་གྲུ་ཐང། ཁྲོམ།", "marks": 6}, {"point": "གདོང་ལེན་ དང་ སེལ་ཐབས་: ཁྲོམ་ཁར་ མི་ བསྡུ་ (rural-urban migration) གཡུས་ཁ་ སྟོངམ། ཕྱི་ཁའི་ བུ་ལོན། ལཱ་མེད། མཐའ་འཁོར། ཡུན་བརྟན་ ཉམས་སྲུང་ - སེལ་ཐབས་ ཁ་གསལ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ སློབ་དཔོན་གྱི་ཉིནམ་ རྩིས་སྲུང་ཞུ་བའི་ཉིནམ་ལུ་ ཁྱོད་རའི་སློབ་དཔོན་གྱིས་ ཁྱོད་ལུ་བསླབ་སྟོན་དང་ ཤེས་ཡོན་ཚུ་བློ་ཕོག་ཡིད་ཕོག་སྦེ་གནངམ་ལས་ མི་ཚེ་ནང་ གོ་ཤེས་ཉན་ཤེས་དང་ འཇོན་ཐངས་ཅན་ཅིག་སྦེ་ བཟོ་གནང་མི་ལུ་ བཀའ་དྲིན་ཆེ་ལུགས་དང་ བཀྲིན་ཆེ་ལེགས་སོའི་ཞུ་ཡིག་ཅིག་ སྔར་སྲོལ་གྱི་འབྲི་ཐངས་ལམ་ལུགས་དང་འཁྲིལ་ཏེ་བྲིས། (གཏང་ཡིག་ནང་ཁྱོད་རའི་མིང་དབང་ཕྱུག་ཨིནམ་བཟོ་སྟེ་བྲིས)', 'ལན་གྱི་དཔེ་ (outline)
༄། སྐུ་མདུན།
གུས་པའི་ སློབ་དཔོན་ མཆོག་ གི་ ཞབས་དྲུང་ ལུ།
སློབ་དཔོན་གྱི་ ཉིནམ་ (སྤྱི་ཟླ་ ༥ པའི་ ཚེས་ ༢) གི་ དུས་ཆེན་ ལུ་ ང་ དབང་ཕྱུག་ གིས་ གུས་ཞབས་ ཀྱི་ སྒོ་ལས་ བཀྲིན་ཆེ་ ཞུ།
སློབ་དཔོན་ གྱིས་ ང་ ལུ་ ཤེས་ཡོན་ རྐྱངམ་ཅིག་ མེན་པར་ ཀུན་སྤྱོད་ ལེགས་པ་ དང་ གོ་ཤེས་ ཉན་ཤེས་ ཀྱི་ བསླབ་བྱ་ བློ་ཕོག་ ཡིད་ཕོག་ སྦེ་ གནང་ཡོདཔ་ལས་ ད་རེས་ ང་ མི་ཚེ་ ནང་ འཇོན་ཐངས་ ཅན་ ཅིག་ ལུ་ གྱུར་ཡོད། དཔེར་ན་ དཀའ་ངལ་ ཐོན་པའི་ སྐབས་ བློ་ སྟོབས་ མ་ཞུམ་པར་ ཐབས་ལམ་ འཚོལ་ནི་ སློབ་དཔོན་ ལས་ ལྷབ་ཡི།
སློབ་དཔོན་ གི་ བཀའ་དྲིན་ ནམ་ཡང་ མི་བརྗེད། སྐུ་ཚེ་ རིང་ སྐུ་ཁམས་ བཟང་ ཟེར་ སྨོན་ལམ་ ཞུ།
སློབ་ཕྲུག་ དབང་ཕྱུག (མཚན་རྟགས) ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ ཞུ་ཡིག་གི་ བཀོད་རྣམ་: མགོ་ཡིག ཞེ་ས་ཅན་གྱི་ ཁ་བྱང་ (སློབ་དཔོན་ མཆོག ...) ཟླ་ཚེས་ (སློབ་དཔོན་གྱི་ ཉིནམ་ སྤྱི་ཟླ་ ༥ ཚེས་ ༢)", "marks": 5}, {"point": "བཀའ་དྲིན་: བསླབ་སྟོན་ ཤེས་ཡོན་ - གོ་ཤེས་ ཉན་ཤེས་ འཇོན་ཐངས། དཔེ་ ཁ་གསལ། བཀྲིན་ཆེ་ དང་ སྨོན་ལམ།", "marks": 6}, {"point": "ཞེ་ས་ ཚིག་ ཀྲིག་ཀྲི། མཇུག་ཚིག་ (དབང་ཕྱུག) མཚན་རྟགས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་རའི་ ཆ་རོགས་འཆམ་ཏོག་ཏོ་ཅིག་ལུ་ གཏང་ཡིག་སྔར་སྲོལ་གྱི་ལམ་ལུགས་ལྟར་བྲིས། བར་གྱི་གནད་དོན་ནང་ འབྲུག་རྒྱལ་ཡོངས་དུས་ཆེན་བརྩི་སྲུང་གི་ཉིནམ་ལུ། ས་གནས་ལུ་བཅའ་སྒྲིག སློབ་གྲྭའི་སློབ་ཕྲུག་དང་ དམག་སྡེའི་གོམ་འགྲོས་ (march past) ཞུ་ཐངས། སྐུ་མགྲོན་གྱི་གསུང་བཤད། ལྟད་མོ་སྣ་ཚོགས། བཟའ་འཐུང་ལོངས་སྤྱོད་སྣ་ཚོགས། ཡ་མཚན་ཆེ་ཏོག་ཏོ་ མཐོང་སྣང་གཞན་དང་མ་འདྲཝ་ཅིག་བྱུང་བའི་བཤད་པ་ ཆ་རོགས་གིས་ལྷག་པའི་ཚེ་ སེམས་ལུ་ཚོར་ཉམས་ འབྱུང་ཚུགས་པའི་ སྙན་ཚིག་སྣ་ཚོགས་བཙུགས་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
གཅེས་པའི་ ཆ་རོགས་ ...... ལུ། ཁྱོད་ སྐུ་ཁམས་ བཟང་པོ་ ཡོདཔ་ རེ།
ད་ལོ་ སྤྱི་ཟླ་ ༡༢ པའི་ ཚེས་ ༡༧ རྒྱལ་ཡོངས་ དུས་ཆེན་ ང་བཅས་ ཀྱི་ ས་གནས་ ཁར་ བརྩི་སྲུང་ ཞུ་ཡི། ཉིནམ་ དེ་ ནམ་མཁའ་ སྔོན་ཁྱུག་ཁྱུ་ ལུ་ ཉི་མ་ ཤར་བ་ཅིག་ བཟུམ་ སྦེ་ སེམས་ ཡང་ སྤྲོ།
༡. ཧེ་མ་ལས་ ཐང་ ཁར་ རྒྱལ་དར་ དང་ དར་ཆ་ དམར་སེར་ ཚུ་ བཀྲམ་ཏེ་ བཅའ་སྒྲིག་ ལེགས་ཤོམ་ འབད་ཡི།
༢. སློབ་ཕྲུག་ དང་ དམག་སྡེ་ ཚུ་གིས་ གོམ་འགྲོས་ ཀྲིག་ཀྲི་ སྦེ་ སྟོན་ཡི།
༣. སྐུ་མགྲོན་ གྱིས་ རྒྱལ་ཁབ་ ཀྱི་ ལོ་རྒྱུས་ དང་ རྩ་བ་གསུམ་ ལུ་ དམ་ཚིག་ གི་ སྐོར་ གསུང་བཤད་ གནང་ཡི།
༤. གཞས་ བྲོ་ དང་ འཆམ་ ཚུ་གིས་ ལྟད་མོ་ བལྟ་ མ་ཚར་ཚུན་ སྤྲོ།
༥. ཞལ་ལག་ (ཤ་ དང་ དམ་ཏོག་ ཨེ་མ་) ཚུ་ ལོངས་སྤྱོད་ མཉམ་སྤྱོད་ འབད་ཡི།
༦. ཡ་མཚན་ ཆེ་ཤོས་ - ཉིནམ་ མཇུག་ ལུ་ འཇའ་ཚོན་ ཤར་ཏེ་ མི་ ག་ར་ གིས་ ལྟས་ བཟང་ ཟེར་ དགའ་ཡི།
ཁྱོད་ ཡང་ སང་ཕོད་ ང་བཅས་ ཁར་ ཡོང་ ཟེར་ རེ། ཁྱོད་ཀྱི་ ཆ་རོགས་ ...... (མཚན་རྟགས) ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ གཏང་ཡིག་ གི་ བཀོད་རྣམ་: མགོ་ཡིག ཁ་བྱང་ ཟླ་ཚེས། ཆ་རོགས་ ལུ་ འཚམས་འདྲི། མཇུག་ཚིག་ མཚན་རྟགས།", "marks": 4}, {"point": "ནང་དོན་ ཆ་ཚང་: རྒྱལ་ཡོངས་ དུས་ཆེན་ (སྤྱི་ཟླ་ ༡༢ ཚེས་ ༡༧) ས་གནས་ བཅའ་སྒྲིག སློབ་ཕྲུག་ དམག་སྡེ་ གོམ་འགྲོས། སྐུ་མགྲོན་ གསུང་བཤད། ལྟད་མོ། བཟའ་འཐུང། ཡ་མཚན་ ཅན་གྱི་ མཐོང་སྣང།", "marks": 7}, {"point": "སྙན་ཚིག་ དང་ ཚོར་ཉམས་ ཅན་གྱི་ སྐད་ཡིག", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF.", "The PDF''s ''དམག་སྡེའི་སྟི་སྭ་ཞུ་ཐངས'' could not be read with certainty; written as དམག་སྡེའི་གོམ་འགྲོས."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ ཟེར་བའི་ལྟ་བ་འདི་ མི་དབང་འཇིགས་མེད་སེངྒེ་དབང་ཕྱུག་མཆོག་ བརྒྱུད་འཛིན་རྒྱལ་རབས་བཞི་པའི་ གསེར་ཁྲི་ལུ་ཕེབས་པའི་རྗེས་སུ་ རྒྱལ་ཁབ་ཀྱི་གོང་འཕེལ་དང་ མི་སེར་གྱི་ཞི་བདེ་ལུ་ ཕན་ཐོགས་ ག་ཅི་གིས་ འབྱུང་ཚུགས་འོང་ག་ཟེར་ ཐུགས་བཞེད་གནང་པའི་སྐབས་སུ་ རྒྱལ་ཁབ་གཞན་ཁ་ལས་ཕར་ དཔལ་འབྱོར་གོང་འཕེལ་ལུ་བརྟེན་ཏེ་ རྒྱལ་ཁབ་ཀྱི་ཞི་བདེ་དང་དགའ་སྐྱིད་དེ་ཡང་ ཡར་རྒྱས་འགྱོཝ་ཨིན། ཟེར་བརྩིས་ཏེ་ གཞུང་དང་མི་སེར་ག་ར་གིས་ དཔལ་འབྱོར་གོང་འཕེལ་གཏང་ནི་ལུ་ ག་དེ་དྲག་དྲག་བརྩོན་ཤུགས་སྐྱེད་དོ་ཡོདཔ་འབད་གཟིགས་ནུག།

འདི་ལུ་ མི་དབང་མཆོག་གིས་ མ་གཞི་ རྒྱལ་ཁབ་ནང་ ཤེས་རིག་ གསོ་བ་ སོ་ནམ་དང་ མི་སྡེའི་འཚོ་སྐྱོང་གི་དོན་ལུ་ འོང་འབབ་འདི་ ཁག་ཆེཝ་དང་ འོང་འབབ་དེ་ཡང་ དཔལ་འབྱོར་གོང་འཕེལ་ལུ་བརྟེན་ཏེ་འབྱུངམ་ཨིན་མས། ཨིན་རུང་ དཔལ་འབྱོར་གོང་འཕེལ་ཁོ་ན་ལུ་ བརྩོན་ཏེ་ སྡོད་མི་དེ་གིས་ རྒྱལ་ཁབ་ནང་ལུ་ མི་སེར་མང་ཤོས་ཅིག་ དབུལ་ཕོངས་ཀྱི་ཐོག་ལུ་ གནས་དགོ་པའི་དཀའ་ངལ་དང་། མི་སྡེའི་མཐུན་འབྲེལ་མེད་པའི་དཀའ་ངལ། དམག་འཁྲུག་གི་དཀའ་ངལ། སེམས་ལུ་ཞི་བདེ་མེད་པའི་དཀའ་ངལ། ལ་ལུ་ཅིག་ མི་སྡེའི་ནང་ལས་བཟུར་ཏེ་སྡོད་དགོ་པའི་དཀའ་ངལ་དང་། རྒྱལ་ཁབ་ཀྱི་མཐའ་འཁོར་གནས་སྟངས་ཚུ་ལུ་ ཉམས་འགྲིབ་སྦོམ་འབད་ར་ཕོག་པའི་ དཀའ་ངལ་ཚུ་ཡོདཔ་གཟིགསཔ་ལས་ ཐབས་ཤེས་འདི་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་དོན་ལུ་ ལེགས་ཤོམ་ཅིག་མེནམ་འབད་མཁྱེན་ནུག།

དེ་ཡང་མི་དབང་མཆོག་གིས་ མི་སེར་ལུ་དཀའ་ངལ་ཡོད་པ་ཅིན་ རྒྱལ་ཁབ་ ག་དེམ་ཅིག་ གོང་འཕེལ་འགྱོ་སྟེ་འབད་རུང་ ཁུངས་མེདཔ་ལས་ རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་དང་ དགའ་སྐྱིད་ཀྱི་གནས་ཚད་འདི་ རྒྱལ་ཁབ་འདི་ནང་གི་ མི་སེར་རེ་རེ་བཞིན་གྱི་ སེམས་ཀྱི་ཞི་བདེ་དང་ གོང་འཕེལ་གྱི་གནས་ཚད་དང་འཁྲིལ་དགོཔ་དང་། ཕྱིའི་རྒྱལ་ཁབ་ཀྱི་ དཔལ་འབྱོར་གོང་འཕེལ་དང་། ནང་མི་སེར་ཡོངས་ཀྱི་ སེམས་ཀྱི་ཞི་བདེ་གཉིས་ འདྲ་མཉམ་ཐོག་ལས་ གོང་འཕེལ་གཏང་ཐབས་འབད་དགོཔ་འདི་ཁག་ཆེཝ་མཁྱེན་ཞིནམ་ལས་ཚུར་ དགོངས་དོན་འདི་སྒྲུབ་ཐབས་ལུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས། ཟེར་བའི་ལྟ་བ་འདི་ མི་དབང་མཆོག་གི་ཐུགས་ཀྱི་དགོངས་གཏེར་ བླ་ན་མེད་པ་ཅིག་འབད་བརྩིས་ཏེ་ ལག་ལེན་འཐབ་ནི་འགོ་བཙུགས་ཡོདཔ་ཨིན།

༡༽ དཔལ་འབྱོར་གོང་འཕེལ་ཤུགས་བཏོན་ནི་རྐྱངམ་ཅིག་གིས་ ནང་སེམས་ཀྱི་ཞི་བདེ་ ག་ཅི་སྦེ་འབྱུང་མ་ཚུགསཔ་ཨིན་ན་བྲིས། (སྐུགས་ ༣)', 'དཔལ་འབྱོར་ གོང་འཕེལ་ ཁོ་ན་ ལུ་ བརྩོན་ཏེ་ སྡོད་པ་ཅིན་ མི་སེར་ མང་ཤོས་ ཅིག་ དབུལ་ཕོངས་ ནང་ གནས་དགོཔ། མི་སྡེའི་ མཐུན་འབྲེལ་ མེདཔ། དམག་འཁྲུག སེམས་ལུ་ ཞི་བདེ་ མེདཔ། ལ་ལུ་ མི་སྡེ་ལས་ ཟུར་ཏེ་ སྡོད་དགོཔ། མཐའ་འཁོར་ ལུ་ ཉམས་འགྲིབ་ ཕོག་པའི་ དཀའ་ངལ་ ཚུ་ འབྱུངམ་ལས་ ནང་སེམས་ ཀྱི་ ཞི་བདེ་ འབྱུང་ མི་ཚུགས།', null, '[{"point": "དཔལ་འབྱོར་ ཁོ་ན་ ལུ་ བརྩོན་པ་ཅིན་ མི་སེར་ མང་ཤོས་ དབུལ་ཕོངས། མི་སྡེའི་ མཐུན་འབྲེལ་ མེདཔ། དམག་འཁྲུག སེམས་ལུ་ ཞི་བདེ་ མེདཔ། མི་སྡེ་ལས་ ཟུར་ སྡོད་ དགོཔ། མཐའ་འཁོར་ ཉམས་འགྲིབ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2018b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ནང་སེམས་ཀྱི་ཞི་བདེ་ལུ་མ་གནོདཔ་སྦེ་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་ ག་དེ་སྦེ་གོང་འཕེལ་གཏང་ནི་སྨོ? (སྐུགས་ ༣)', 'ཕྱིའི་ དཔལ་འབྱོར་ གོང་འཕེལ་ དང་ ནང་ མི་སེར་ ཡོངས་ ཀྱི་ སེམས་ཀྱི་ ཞི་བདེ་ གཉིས་ འདྲ་མཉམ་ (ཆ་སྙོམས) ཐོག་ལས་ གོང་འཕེལ་ གཏང་དགོ། དེ་ རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ ལྟ་བ་ ལྟར་ ཨིན།', null, '[{"point": "ཕྱིའི་ དཔལ་འབྱོར་ གོང་འཕེལ་ དང་ ནང་ མི་སེར་ ཀྱི་ སེམས་ཀྱི་ ཞི་བདེ་ གཉིས་ འདྲ་མཉམ་ ཐོག་ལས་ གོང་འཕེལ་ གཏང་དགོ། (རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2018b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ དཔལ་འབྱོར་གོང་འཕེལ་སོང་ཡོད་མི་ རྒྱལ་ཁབ་ཀྱི་མི་སྡེའི་ཞི་བདེ་འབྱུང་ཐབས་ལུ་ ག་ཅི་ར་འབད་དགོཔ་འདུག? (སྐུགས་ ༣)', 'རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་ དང་ དགའ་སྐྱིད་ཀྱི་ གནས་ཚད་ འདི་ རྒྱལ་ཁབ་ ནང་གི་ མི་སེར་ རེ་རེ་ བཞིན་ གྱི་ སེམས་ཀྱི་ ཞི་བདེ་ དང་ གོང་འཕེལ་ གྱི་ གནས་ཚད་ དང་ འཁྲིལ་དགོ། མི་སེར་ ལུ་ དཀའ་ངལ་ ཡོད་ པ་ཅིན་ གོང་འཕེལ་ ག་དེམ་ཅིག་ སོང་རུང་ ཁུངས་ མེད།', null, '[{"point": "རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་ དང་ དགའ་སྐྱིད་ཀྱི་ གནས་ཚད་ འདི་ མི་སེར་ རེ་རེའི་ སེམས་ཀྱི་ ཞི་བདེ་ དང་ གོང་འཕེལ་ གྱི་ གནས་ཚད་ དང་ འཁྲིལ་དགོ། ཕྱི་ནང་ གཉིས་ འདྲ་མཉམ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2018b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ མི་དབང་མཆོག་གིས་ དཔལ་འབྱོར་གོང་འཕེལ་འདི་གིས་ མི་ལུ་ཞི་བདེ་འབྱུང་མི་ཚུགས་ནི་མས་ཟེར་མི་འདི་ ག་དེ་སྦེ་མཁྱེན་ནུག་ ང་བཅས་རྒྱལ་ཁབ་ལུ་ ཐབས་ཤེས་ག་ཅི་མཛད་གནང་ནུག? (སྐུགས་ ༣)', 'རྒྱལ་ཁབ་ གཞན་ ཚུ་ནང་ དཔལ་འབྱོར་ ཁོ་ན་ ལུ་ བརྩོན་ཏེ་ སྡོད་མི་ ཚུ་ལུ་ དབུལ་ཕོངས་ མཐུན་འབྲེལ་ མེདཔ་ དམག་འཁྲུག སེམས་ ལུ་ ཞི་བདེ་ མེདཔ་ མཐའ་འཁོར་ ཉམས་འགྲིབ་ ཚུ་ ཡོདཔ་ གཟིགས་ཏེ་ མཁྱེན་ནུག། དེ་ལས་ ཐབས་ཤེས་ - རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ ལྟ་བ་ ཐུགས་ཀྱི་ དགོངས་གཏེར་ སྦེ་ ལག་ལེན་ འཐབ་ནི་ འགོ་བཙུགས་ གནང་ནུག།', null, '[{"point": "རྒྱལ་ཁབ་ གཞན་ ཚུ་ ནང་ དཔལ་འབྱོར་ ཁོ་ན་ ལུ་ བརྩོན་པའི་ དཀའ་ངལ་ (དབུལ་ཕོངས་ དམག་འཁྲུག་ ...) གཟིགས་ཏེ་ མཁྱེན། ཐབས་ཤེས་ - རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ ལྟ་བ་ ལག་ལེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2018b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཟེར་མིའི་ བཅུད་དོན་ངོ་མ་ག་ཅི་ཨིན་མས་ག་བྲིས། (སྐུགས་ ༣)', 'རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ བཅུད་དོན་ ངོ་མ་ འདི་ - རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་ གྱི་ དམིགས་ཡུལ་ མཐར་ཐུག་ འདི་ མི་སེར་ ཀྱི་ དགའ་སྐྱིད་ ཨིན་པས་ ཕྱིའི་ དཔལ་འབྱོར་ གོང་འཕེལ་ དང་ ནང་ སེམས་ཀྱི་ ཞི་བདེ་ གཉིས་ འདྲ་མཉམ་ ཐོག་ལས་ བསྒྲུབ་ནི་ ཨིན།', null, '[{"point": "དཔལ་འབྱོར་ གོང་འཕེལ་ དང་ མི་སེར་ གྱི་ སེམས་ཀྱི་ ཞི་བདེ་ (དགའ་སྐྱིད) གཉིས་ འདྲ་མཉམ་ སྦེ་ བསྒྲུབ་ནི - གོང་འཕེལ་ གྱི་ དམིགས་ཡུལ་ མི་སེར་ གྱི་ དགའ་སྐྱིད།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2018b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ སྤ་རོ་སྟག་ཚང་ བླ་མའི་ཕྱག་ཏུ་བཞེས་པའི་སྐོར་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

ཞབས་དྲུང་གི་ཐུགས་དམ་འོད་གསལ་གཟིགས་སྣང་ལ་ མི་ནག་པོ་ཞིག་བྱུང་ནས་སྟག་ཚང་གི་གནས་འདི་ཁྱོད་ལ་འབུལ། འདི་ཁྱོད་ཀྱིས་བཟུང་ན་ སུས་ཀྱང་འཕོག་པར་མི་འགྱུར་བའི་འཕྲིན་ལས་ ངེད་ཀྱིས་བསྒྲུབ་ཟེར་ནས་སོང་བ་གཟིགས། སང་སྐུ་འཁོར་ལ་དེ་རིང་ངེད་རར་འོང་མི་འབྱུང་ན་ མ་བཀག་པར་གཏོང་ཞིག་གསུངས། སྟག་ཚང་དཀོན་གཉེར་ སྒོག་སྔོན་ཆག་པ་ཞིག་ཁྱེར་ཏེ་འོངས་པ་བདག་མེད་དུ་ལུས་པ་ལ།

གོང་ས་ཞབས་དྲུང་རིན་པོ་ཆེས་མི་མ་བྱུང་ངམ་གསུངས། སང་པོ་ཞིག་སྒོ་ན་ཡོད་ཞུས་པས་ ད་ལྟ་ཐོངས་ཟེར་གསུངས་ཏེ་བཅར། ཁྱོད་ག་ནས་ཡིན་གསུངས་པས་སྟག་ཚང་ནས་ཡིན་ཞུས། དེར་ད་ལྟ་སྡོད་མཁན་སུ་ཡོད་སོགས་གསུངས་པ་ལ། ཀཿཐོག་པའི་གྲྭ་རིགས་འགའ་ཡོད་ཅེས་རྒྱུ་མཚན་རྒྱས་པར་ཞུས།

གོང་སས་རས་དཀར་གྱི་དར་ཅོག་འདོམ་གང་ཙམ་ཞིག་གནང་ནས་འདི་ཁྱེར་ལ་ གནས་ཀྱི་རྩེ་མོར་ཕྱར་ཏེ་ཁུག་དྲག་པོ་ལན་གསུམ་བརྒྱབ་ལ་ དུས་དེ་རིང་ནས་སྟག་ཚང་གནས་འདི་ངག་དབང་རྣམ་རྒྱལ་གྱིས་དབང་བ་ཡིན་པས་ དགའ་གུས་རྣམས་སྔར་བཞིན་སྡོད་ལུགས་དང་། མི་རངས་པ་རྣམས་ ད་ལྟ་རང་འགྲོ་ཆས་གྱིས་ཟེར་བ་རྣམས་མ་བརྗེད་པར་ ང་རོ་ཆེན་པོ་སྒྲོགས་ཤིག་ཅེས་བཀའ་བསྩལ་པ་བཞིན་བསྒྲུབས་པའི་སྒོ་ནས་ སྟག་ཚང་གི་གནས་འབྲུག་པས་ཐོབ།

རིན་སྤུངས་སུ་དགོངས་འདུས་སྒྲུབ་ཆེན་བཙུགས་ཏེ་རིལ་བུ་བསྒྲུབས། སྟག་ཚང་དཔལ་ཕུག་ཏུ་བྱོན་ནས་ཕུར་པའི་སྒྲུབ་ཆེན་གནང་སྟེ་ སྔོན་ཆད་ཀཿཐོག་པས་འཛིན་པ་ལས་ས་གནས་རང་དབང་དུ་འདུས། དེ་སྐབས་བསྟན་འཛིན་རབ་རྒྱས་སྐུ་ན་ཆུང་ངུ་མཉམ་དུ་ཡོད་པ་ལ་ སྟག་ཚང་དུ་གུ་རུ་མཚན་བརྒྱད་ཀྱི་ལྷ་ཁང་ཞིག་ཀྱང་བཞེངས་དགོས་ཞེས་བཀའ་བསྩལ།', 'ལན་གྱི་དཔེ།
ཞབས་དྲུང་ གི་ ཐུགས་དམ་ འོད་གསལ་ གྱི་ གཟིགས་སྣང་ ནང་ མི་ ནག་པོ་ ཅིག་ ཐོན་ཏེ་ "སྟག་ཚང་ གི་ གནས་ འདི་ ཁྱོད་ ལུ་ ཕུལ་ནི་ཨིན། འདི་ ཁྱོད་ཀྱིས་ བཟུང་ པ་ཅིན་ ག་གིས་ཡང་ འཕྲོག་ མི་ཚུགས་པའི་ འཕྲིན་ལས་ ང་གིས་ བསྒྲུབ་ནི་ཨིན" ཟེར་ སླབ་སྟེ་ འགྱོ་ཡོདཔ་ གཟིགས། ནངས་པ་ སྐུ་འཁོར་ ཚུ་ལུ་ "ད་རིས་ ང་ གི་ སར་ མི་ ཅིག་ ལྷོད་ པ་ཅིན་ མ་བཀག་པར་ གཏང་" ཟེར་ གསུངས། སྟག་ཚང་ གི་ དཀོན་གཉེར་ (སྒོག་སྔོན་ ཆག་པ་ ཅིག) འཁྱེར་ཏེ་ ཡོང་རུང་ ག་གིས་ཡང་ ངོ་མ་ཤེས་པར་ ལུས་ཡོདཔ་ད།
གོང་ས་ ཞབས་དྲུང་ རིན་པོ་ཆེ་ གིས་ "མི་ ཅིག་ མ་ལྷོད་ག" ཟེར་ གསུངས། "མི་ གཞན་ ཅིག་ སྒོ་ཁར་ ཡོད" ཟེར་ ཞུཝ་ད་ "ད་ལྟོ་ར་ གཏང་" ཟེར་ གསུངས་ཏེ་ བཅར་ཡི། "ཁྱོད་ ག་ཏེ་ལས་ ཨིན" ཟེར་ གསུངས་ པ་ལས་ "སྟག་ཚང་ ལས་ ཨིན" ཟེར་ ཞུ། "ད་ལྟོ་ དེ་ཁར་ ག་ སྡོད་ཡོད" ཟེར་ གསུངས་ པ་ལས་ "ཀཿཐོག་པའི་ གྲྭ་པ་ ལ་ལུ་ ཡོད" ཟེར་ རྒྱུ་མཚན་ ཁ་གསལ་ སྦེ་ ཞུ་ཡི།
གོང་ས་ གིས་ རས་དཀར་ གྱི་ དར་ཅོག་ འདོམ་ གཅིག་ དེ་ཅིག་ གནང་སྟེ་ "འདི་ འཁྱེར་ཏེ་ གནས་ ཀྱི་ རྩེ་ཁར་ ཕྱར་ཞིནམ་ལས་ ཁུག་ ཤུགས་ཅན་ ཐེངས་གསུམ་ རྐྱབ་སྟེ་ - ད་རིས་ལས་ སྟག་ཚང་ གནས་ འདི་ ངག་དབང་རྣམ་རྒྱལ་ གྱི་ དབང་ ལུ་ ཐོབ་ཡི། དགའ་མི་ ཚུ་ ཧེ་མ་ བཟུམ་ སྡོད། མི་དགའ་མི་ ཚུ་ ད་ལྟོ་ར་ འགྱོ་ ཟེར་ མ་བརྗེད་པར་ ང་རོ་ ཆེན་པོ་ སྒྲོགས" ཟེར་ བཀའ་ གནང་ཡི། བཀའ་ བཞིན་ འབད་ པ་ལས་ སྟག་ཚང་ གི་ གནས་ འབྲུག་པ་ གིས་ ཐོབ་ཡི།
རིན་སྤུངས་ ནང་ དགོངས་འདུས་ ཀྱི་ སྒྲུབ་ཆེན་ བཙུགས་ཏེ་ རིལ་བུ་ བསྒྲུབས་ཡི། སྟག་ཚང་ དཔལ་ཕུག་ ལུ་ བྱོན་ཏེ་ ཕུར་པའི་ སྒྲུབ་ཆེན་ གནང་ཞིནམ་ལས་ ཧེ་མ་ ཀཿཐོག་པ་ གིས་ བཟུང་ཡོད་ མི་ ས་གནས་ རང་ དབང་ ལུ་ ཚུད་ཡི། དེ་སྐབས་ སྐུ་ ན་ཆུང་ བསྟན་འཛིན་རབ་རྒྱས་ མཉམ་ ཡོདཔ་ ལུ་ "སྟག་ཚང་ ནང་ གུ་རུ་ མཚན་བརྒྱད་ ཀྱི་ ལྷ་ཁང་ ཅིག་ ཡང་ བཞེངས་དགོ" ཟེར་ བཀའ་ གནང་ཡི།', null, '[{"point": "དོན་ཚན་ ཆ་ཚང་ མ་ལུས་པར་ དོན་ མ་འཛོལ་བར་ (གཟིགས་སྣང་ ནང་ མི་ ནག་པོ་ གིས་ སྟག་ཚང་ འབུལ། དཀོན་གཉེར་ ལྷོད། ཀཿཐོག་པའི་ གྲྭ་ རིགས། དར་ཅོག་ ཕྱར་ ཁུག་ ལན་གསུམ་ - ང་རོ་ སྒྲོགས། སྟག་ཚང་ འབྲུག་པས་ ཐོབ། རིན་སྤུངས་ སྒྲུབ་ཆེན། ཕུར་པའི་ སྒྲུབ་ཆེན། བསྟན་འཛིན་རབ་རྒྱས་ ལུ་ གུ་རུ་ མཚན་བརྒྱད་ ལྷ་ཁང་ བཞེངས་ཟེར་ བཀའ)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (ཐུགས་དམ་ འོད་གསལ་ གཟིགས་སྣང་ དཀོན་གཉེར་ སྒྲུབ་ཆེན་ རིལ་བུ) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF.", "The words སང་པོ་ཞིག, སྒོག་སྔོན་ཆག་པ and ཁུག་དྲག་པོ are as printed: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིན་སྦེ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ལུ་ཆ་འཇོག་གནང་ནུག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༧༡ ལུ་ (མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པའི་ སྐབས) རྒྱལ་ཡོངས་ སྐད་ཡིག་ སྦེ་ ཆ་འཇོག་ གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༧༡ ལུ་ (མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པའི་ སྐབས) རྒྱལ་ཡོངས་ སྐད་ཡིག་ སྦེ་ ཆ་འཇོག་ གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF.", "One source dates the adoption of Dzongkha as national language to the 1960s; most give 1971: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ཡོངས་ཚོགས་སྡེ་ནང་ལུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་གནང་བའི་ ཁྱད་ལྡན་གྱི་འཐུས་མི་ ག་དེམ་ཅིག་ཡོད? (སྐུགས་ ༢)', 'ཁྱད་ལྡན་ འཐུས་མི་ (eminent members) ལྔ་ ཡོད། (བཙག་འཐུ་ ཐོག་ལས་ ཉི་ཤུ་ དང་ བསྡོམས་ ཉེར་ལྔ)', null, '[{"point": "ཁྱད་ལྡན་ འཐུས་མི་ (eminent members) ལྔ་ ཡོད། (བཙག་འཐུ་ ཐོག་ལས་ ཉི་ཤུ་ དང་ བསྡོམས་ ཉེར་ལྔ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'གོང་ས་འཇིགས་མེད་རྣམ་རྒྱལ་མཆོག་ སྡེ་སྲིད་ཀྱི་ཁྲི་གུ་ སྤྱི་ལོ་ག་དེམ་ཅིག་ལུ་ཕེབས་གནང་ནུག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༨༧༠ ལུ་ སྡེ་སྲིད་ཀྱི་ ཁྲི་ལུ་ ཕེབས་ཡི། (ཀྲོང་གསར་ དཔོན་སློབ་ ལས)', null, '[{"point": "སྤྱི་ལོ་ ༡༨༧༠ ལུ་ སྡེ་སྲིད་ཀྱི་ ཁྲི་ལུ་ ཕེབས་ཡི། (ཀྲོང་གསར་ དཔོན་སློབ་ ལས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'གྲྭ་ཚང་ལྷན་ཚོགས་ཀྱི་འཐུས་མིའི་གྲངས་སུ་ ག་དང་ག་ར་ཚུདཔ་སྨོ? (སྐུགས་ ༢)', 'རྗེ་མཁན་པོ་ (ཁྲི་འཛིན) དང་ གཞུང་གྲྭ་ཚང་ གི་ སློབ་དཔོན་ ལྔ། ལྷན་ཚོགས་ ཀྱི་ དྲུང་ཆེན་ (ཞི་གཡོག་པ) ཚུ་ ཚུདཔ་ཨིན། (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༣)', null, '[{"point": "རྗེ་མཁན་པོ་ (ཁྲི་འཛིན) དང་ གཞུང་གྲྭ་ཚང་ གི་ སློབ་དཔོན་ ལྔ། ལྷན་ཚོགས་ ཀྱི་ དྲུང་ཆེན་ (ཞི་གཡོག་པ) ཚུ་ ཚུདཔ་ཨིན། (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༣)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱ་འབྲུག་གཉིས་ཀྱི་བར་ན་ མཐུན་འབྲེལ་གྱི་ཆིངས་ཡིག་འགོ་དང་པ་ སྤྱི་ལོ་ག་དེམ་ཅིག་ལུ་མཚན་རྟགས་བཀོད་ནུག?', null, 'རྒྱ་འབྲུག་ མཐུན་འབྲེལ་ ཆིངས་ཡིག་ སྤྱི་ལོ་ ༡༩༤༩ (སྤྱི་ཟླ་ ༨ པའི་ ཚེས་ ༨) ལུ་ ཌར་ཇི་ལིང་ ལུ་ མཚན་རྟགས་ བཀོད་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ལོ་ ༡༩༥༠ ལུ།', false, 1), ('B', 'སྤྱི་ལོ་ ༡༩༥༥ ལུ།', false, 2), ('C', 'སྤྱི་ལོ་ ༡༩༤༩ ལུ།', true, 3), ('D', 'སྤྱི་ལོ་ ༡༩༦༠ ལུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་དབང་འབྲུག་རྒྱལ་ལྔ་པ་མཆོག་གིས་ རྒྱ་འབྲུག་གཉིས་ཀྱི་བར་ན་གྱི་ཆིངས་ཡིག་ སྤྱི་ལོ་ག་དེམ་ཅིག་ནང་ བསྐྱར་ཞིབ་མཛད་ཅི?', null, 'རྒྱ་འབྲུག་ མཐུན་འབྲེལ་ ཆིངས་ཡིག་ སྤྱི་ལོ་ ༢༠༠༧ (སྤྱི་ཟླ་ ༢ པ) ལུ་ བསྐྱར་ཞིབ་ འབད་དེ་ ཕྱག་རྟགས་ བཀོད་ཡི། (དེ་སྐབས་ རྒྱལ་སྲས་ ཁྲི་ལུ་ ཕེབས་ཏེ་ ཡོད)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ལོ་ ༢༠༠༩ ལུ།', false, 1), ('B', 'སྤྱི་ལོ་ ༢༠༠༧ ལུ།', true, 2), ('C', 'སྤྱི་ལོ་ ༢༠༠༦ ལུ།', false, 3), ('D', 'སྤྱི་ལོ་ ༢༠༠༨ ལུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་ཉིནམ་ནམ་བརྩི་སྲུང་ཞུཝ་སྨོ?', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ ཉིནམ་ སྤྱི་ཟླ་ ༡༡ པའི་ ཚེས་ ༡༡ (མི་དབང་ འབྲུག་རྒྱལ་ བཞི་པའི་ འཁྲུངས་སྐར) ལུ་ བརྩི་སྲུང་ ཞུཝ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ཟླ་ ༡༡ པའི་ཚེས་ ༡༡ ལུ།', true, 1), ('B', 'སྤྱི་ཟླ་ ༥ པའི་ཚེས་ ༡༥ ལུ།', false, 2), ('C', 'སྤྱི་ཟླ་ ༡༢ པའི་ཚེས་ ༡༧ ལུ།', false, 3), ('D', 'སྤྱི་ཟླ་ ༧ པའི་ཚེས་ ༡༠ ལུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་དམངས་གཙོའི་གཞུང་ལུགས་འདི་ལུ་ ག་ཅི་ཞུཝ་སྨོ?', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡ པའི་ དོན་ཚན་ ༢ པ་ ལྟར་ འབྲུག་གི་ གཞུང་ལུགས་ འདི་ དམངས་གཙོའི་ རྩ་ཁྲིམས་ཅན་གྱི་ རྒྱལ་པོའི་ གཞུང་ (Democratic Constitutional Monarchy) ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲིད་ཚོགས་རྩ་ཁྲིམས་ཅན་གྱི་གཞུང་།', false, 1), ('B', 'དམངས་གཙོའི་རྩ་ཁྲིམས་ཅན་གྱི་རྒྱལ་པོའི་གཞུང་།', true, 2), ('C', 'རྩ་ཁྲིམས་ཅན་གྱི་གཞུང་།', false, 3), ('D', 'དམངས་གཙོའི་རྩ་ཁྲིམས་ཅན་གྱི་གཞུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་ཀྱི་མངོན་པར་མཐོ་བའི་ ཁྲིམས་ (supreme law) ངོས་འཛིན་འབད།', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡ པ་ ལྟར་ རྩ་ཁྲིམས་ཆེན་མོ་ འདི་ འབྲུག་གི་ ཁྲིམས་ མངོན་མཐོ་ཤོས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲང་ཁྲིམས་ལྷན་སྡེ་ཨིན།', false, 1), ('B', 'མངོན་མཐོ་ཁྲིམས་ཀྱི་འདུན་ས་ཨིན།', false, 2), ('C', 'ཁྲིམས་ཁང་གོང་མ་ཨིན།', false, 3), ('D', 'འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོ་འདི་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞབས་དྲུང་སྐུ་མཆོད་བརྩི་སྲུང་ཞུ་ནིའི་ དུས་ཚོད་ནམ་ཕོགཔ་སྨོ?', null, 'ཞབས་དྲུང་ སྐུ་མཆོད་ རང་ཟླ་ ༣ པའི་ ཚེས་ ༡༠ ལུ་ བརྩི་སྲུང་ ཞུཝ་ཨིན། (རང་ཟླ་ ༤ པའི་ ཚེས་ ༡༥ ས་ག་ཟླ་དཀར་ དུས་ཆེན)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper I", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རང་ཟླ་ ༥ པའི་ཚེས་ ༡༥ ལུ།', false, 1), ('B', 'རང་ཟླ་ ༢ པའི་ཚེས་ ༨ ལུ།', false, 2), ('C', 'རང་ཟླ་ ༤ པའི་ཚེས་ ༡༡ ལུ།', false, 3), ('D', 'རང་ཟླ་ ༣ པའི་ཚེས་ ༡༠ ལུ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

འབྲུག་གི་ ཁྲོམ་སྡེ་ ཚུ་ནང་ གད་སྙིགས་ ལོ་ཅིག་བ་ལོ་ཅིག་ ཡར་སེང་ འགྱོ་དོ་ཡོདཔ་ལས་ དེ་གི་ རྒྱུ་རྐྱེན་ ག་ཅི་ཨིན་ན་ དང་ དཀའ་ངལ་ དེ་ སེལ་ནིའི་དོན་ལུ་ གཞུང་ དང་ མི་སེར་ རེ་རེ་ གིས་ ག་ཅི་འབད་དགོཔ་འདུག་ག་ ཁྱོད་རའི་ འཆར་སྣང་ འབྲི་རྩོམ་ ཅིག་ བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ཐིམ་ཕུག་ ཕུན་ཚོགས་གླིང་ ལ་སོགས་པའི་ ཁྲོམ་ ཚུ་ནང་ ཉིནམ་རེ་ གད་སྙིགས་ ཡར་སེང་ འགྱོཝ་ལས་ གཙང་སྦྲ་ དང་ འཕྲོད་བསྟེན་ ལུ་ གནོད།
རྒྱུ་རྐྱེན: ༡. ཁྲོམ་ཁར་ མི་འབོར་ ཡར་སེང། ༢. ཐུམ་སྒྲིལ་ དང་ པ་ལསི་ཊིཀ་ གི་ ཅ་ཆས་ ནང་འདྲེན་ མང་། ༣. ཁྱིམ་ཚང་ ཚུ་གིས་ གད་སྙིགས་ དབྱེ་འབྱེད་ མ་འབདཝ། ༤. ཁྲིམས་ ལག་ལེན་ ཞན།
གཞུང་གིས: ༡. ཁྲོམ་སྡེ་ ནང་ གད་སྙིགས་ བསྡུ་ལེན་ དང་ བསྐྱར་སྤྱོད་ ལས་ཁང་ (recycling)། ༢. གད་སྙིགས་ ཚད་འཛིན་ གྱི་ ཁྲིམས་ ལག་ལེན། ༣. པ་ལསི་ཊིཀ་ གི་ ཕད་ཁུག་ བཀག་ཆ།
མི་སེར་གྱིས: ༡. ཁྱིམ་ནང་ གད་སྙིགས་ རློག་ (བཞུར་ཚུགས) དང་ མི་ཚུགས་ དབྱེ་འབྱེད། ༢. ཉུང་སུ་ ལག་ལེན - ལོག་ ལག་ལེན - བསྐྱར་སྤྱོད། ༣. ས་ཁོངས་ ལུ་ གད་སྙིགས་ མ་བཀོ། ༤. ཕྱགས་ སྦྱོང་ ཉིནམ་ ལུ་ མཉམ་ཞུགས།
མཇུག་བསྡུ: གད་སྙིགས་ འདི་ མི་ རེ་རེའི་ འགན་ཁུར་ ཨིན། མཉམ་འབྲེལ་ འབད་བ་ཅིན་ ཁྲོམ་ གཙང་སྦྲ་ ཅན་ བཟོ་ཚུགས།', null, '[{"point": "རྒྱུ་རྐྱེན་: ཁྲོམ་ཁར་ མི་འབོར་ ཡར་སེང། ཉོ་སྤྱོད་ (ཐུམ་སྒྲིལ་ པ་ལསི་ཊིཀ) ཡར་སེང། གད་སྙིགས་ དབྱེ་འབྱེད་ མེདཔ། ས་ཁོངས་ དང་ ཐོན་སྐྱེད་ ཚད་འཛིན་ ཞན།", "marks": 6}, {"point": "སེལ་ཐབས་: གད་སྙིགས་ དབྱེ་འབྱེད (བསྐྱར་སྤྱོད་ སྲ་ཞུ) ཉུང་སུ་ ལག་ལེན (reduce reuse recycle)། ཁྲིམས་ ལག་ལེན། ཁྱིམ་ཚང་ དང་ སློབ་གྲྭ་ ནང་ གོ་བ་ སྤེལ། ཉིནམ་ ཕྱགས་ (cleaning campaign)", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཐིམ་ཕུག་ རྒྱལ་ས་ མ་འབད་ བའི་ ཧེ་མ་ འབྲུག་གི་ རྒྱལ་ས་ ག་ཏེ་ ཨིན་ན་ དང་ ཐིམ་ཕུག་ ལུ་ ག་དུས་ སྤོ་ཡི་ག? (སྐུགས་ ༢)', 'སྤུ་ན་ཁ་ (སྤུངས་ཐང) ཨིན། སྤྱི་ལོ་ ༡༩༥༥ ལུ་ རྒྱལ་ས་ ཐིམ་ཕུག་ ལུ་ སྤོ་ཡི།', null, '[{"point": "སྤུ་ན་ཁ་ (སྤུངས་ཐང) ཨིན། སྤྱི་ལོ་ ༡༩༥༥ ལུ་ རྒྱལ་ས་ ཐིམ་ཕུག་ ལུ་ སྤོ་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རང་བྱུང་ ཁར་ས་པ་ཎི་ འདི་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ མཆོག་ གིས་ འབྲུག་ ལུ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ ལུ་ བསྣམས་ཏེ་ བྱོན་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༦༡༦ ལུ་ ཞབས་དྲུང་ འབྲུག་ ལུ་ བྱོན་པའི་ སྐབས་ བསྣམས་ཏེ་ བྱོན་ཡི། (ད་ལྟོ་ སྤུ་ན་ཁ་ རྫོང་ ནང་ བཞུགས)', null, '[{"point": "སྤྱི་ལོ་ ༡༦༡༦ ལུ་ ཞབས་དྲུང་ འབྲུག་ ལུ་ བྱོན་པའི་ སྐབས་ བསྣམས་ཏེ་ བྱོན་ཡི། (ད་ལྟོ་ སྤུ་ན་ཁ་ རྫོང་ ནང་ བཞུགས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ལུ་ མི་དབང་ མངའ་བདག་ རིན་པོ་ཆེ་ དང་ ཚོགས་ཁང་ གི་ འཐུས་མི་ ཚུ་གིས་ ཕྱག་རྟགས་ སྤྱི་ཚེས་ ག་དེམ་ཅིག་ ལུ་ བཀོད་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༧ པའི་ སྤྱི་ཚེས་ ༡༨ ལུ་ ཕྱག་རྟགས་ བཀོད་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༧ པའི་ སྤྱི་ཚེས་ ༡༨ ལུ་ ཕྱག་རྟགས་ བཀོད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ བཙག་འཐུ་ ལྷན་ཚོགས་ (Election Commission) ནང་ འཐུས་མི་ ག་དེམ་ཅིག་ ཡོད་ག? (སྐུགས་ ༢)', 'གསུམ་ - བཙག་འཐུ་ ལྷན་ཚོགས་ ཀྱི་ ཁྲི་འཛིན་ (Chief Election Commissioner) ཅིག་ དང་ ལྷན་ཚོགས་ ཀྱི་ འཐུས་མི་ (Election Commissioners) གཉིས་ (རྩ་ཁྲིམས་ ཆེན་མོའི་ རྩ་ཚན་ ༢༤)།', null, '[{"point": "གསུམ་ - བཙག་འཐུ་ ལྷན་ཚོགས་ ཀྱི་ ཁྲི་འཛིན་ (Chief Election Commissioner) ཅིག་ དང་ ལྷན་ཚོགས་ ཀྱི་ འཐུས་མི་ (Election Commissioners) གཉིས་ (རྩ་ཁྲིམས་ ཆེན་མོའི་ རྩ་ཚན་ ༢༤)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་ནང་ ཟ་བྲན་ (serfdom) གྱི་ ལམ་ལུགས་ མི་དབང་ ག་གིས་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ མེདཔ་ བཟོ་ གནང་ཡི? (སྐུགས་ ༢)', 'མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་ མཆོག་ གིས་ སྤྱི་ལོ་ ༡༩༥༨ ལུ་ མེདཔ་ བཟོ་ གནང་ཡི།', null, '[{"point": "མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་ མཆོག་ གིས་ སྤྱི་ལོ་ ༡༩༥༨ ལུ་ མེདཔ་ བཟོ་ གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྒྱལ་ཡོངས་ བརྟན་བཞུགས་ (national anthem) གི་ མིང་ ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)', 'འབྲུག་ཙན་དན་ (Druk Tsendhen) ཨིན། (DDC Dzongkha-English Dictionary, p. 178: རྒྱལ་ཡོངས་བརྟན་བཞུགས = national anthem)', null, '[{"point": "འབྲུག་ཙན་དན་ (Druk Tsendhen) ཨིན། (DDC Dzongkha-English Dictionary, p. 178: རྒྱལ་ཡོངས་བརྟན་བཞུགས = national anthem)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་ མཐུན་འབྲེལ་ ཚོགས་པ་ (SAARC) གི་ དྲུང་ཡིག་ ཡིག་ཚང་ (Secretariat) འདི་ ...', null, 'SAARC གི་ དྲུང་ཡིག་ ཡིག་ཚང་ སྤྱི་ལོ་ ༡༩༨༧ ལས་ ནེ་པཱལ་ གྱི་ ཀཱཋ་མཎྜུ་ ལུ་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དི་ལི་ (རྒྱ་གར) ལུ་ ཡོད།', false, 1), ('B', 'ཀཱཋ་མཎྜུ་ (ནེ་པཱལ) ལུ་ ཡོད།', true, 2), ('C', 'ཌཱ་ཀ་ (བྷང་ལ་དེཤ) ལུ་ ཡོད།', false, 3), ('D', 'ཀོ་ལོམ་བོ་ (ཤྲི་ལང་ཀ) ལུ་ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ དང་ རྒྱ་གར་ གཉིས་ཀྱི་ བར་ན་ གཞུང་འབྲེལ་ མཐུན་ལམ་ (diplomatic relations) ཁ་ཡིག་ ཐོག་ལས་ སྤྱི་ལོ་ ...', null, 'རྒྱ་འབྲུག་ གཞུང་འབྲེལ་ མཐུན་ལམ་ སྤྱི་ལོ་ ༡༩༦༨ ལུ་ བཙུགས་ཡི། (Source: MEA India-Bhutan brief)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༩༦༨ ལུ་ བཙུགས་ཡི།', true, 1), ('B', '༡༩༧༡ ལུ་ བཙུགས་ཡི།', false, 2), ('C', '༡༩༨༥ ལུ་ བཙུགས་ཡི།', false, 3), ('D', '༡༩༤༩ ལུ་ བཙུགས་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྒྱལ་ཡོངས་ རྩེད་རིགས་ (national sport) འདི་ ...', null, 'འབྲུག་གི་ རྒྱལ་ཡོངས་ རྩེད་རིགས་ མདའ་རྩེད་ (archery) ཨིན། (DDC Dzongkha-English Dictionary, p. 444)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དོ་གཡུག་ ཨིན།', false, 1), ('B', 'སྤོ་ལོ་ ཨིན།', false, 2), ('C', 'མདའ་རྩེད་ ཨིན།', true, 3), ('D', 'ཁུ་རུ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤ་རོ་ སྟག་ཚང་ དཔལ་ཕུག་ ལུ་ ཨོ་རྒྱན་ གུ་རུ་ རིན་པོ་ཆེ་ སྟག་མོ་ གུ་ ཆིབས་ཏེ་ བྱོན་པའི་ སྐབས་ ཀྱི་ སྐུ་ སྤྲུལ་པ་ (མཚན་བརྒྱད་ ལས) འདི་ ...', null, 'གུ་རུ་ རྡོ་རྗེ་གྲོ་ལོད་ (Dorji Drolo) གི་ རྣམ་པར་ སྟག་མོ་ གུ་ ཆིབས་ཏེ་ སྟག་ཚང་ ལུ་ བྱོན་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྡོ་རྗེ་གྲོ་ལོད་ ཨིན།', true, 1), ('B', 'པདྨ་འབྱུང་གནས་ ཨིན།', false, 2), ('C', 'བློ་ལྡན་མཆོག་སྲེད་ ཨིན།', false, 3), ('D', 'སེང་གེ་སྒྲ་སྒྲོགས་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
commit;

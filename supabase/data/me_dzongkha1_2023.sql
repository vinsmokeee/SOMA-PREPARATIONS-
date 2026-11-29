-- ME Paper I (Dzongkha category): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི།

གལ་སྲིད་འབྲུག་རྒྱལ་ཁབ་ཆུང་ཀུ་ མི་རློབས་ཉུང་དྲགས་འདི་བཟུམ་ཅིག་ནང་ ཆང་ཚད་ལས་བརྒལ་ཏེ་འཐུང་མི་ལེ་ཤ་ཐོན་པ་ཅིན་དེ་གིས་མི་སྡེའི་དཔལ་འབྱོར་དང་ཤེས་ཡོན་གོང་འཕེལ་གཏང་ནི་ལུ་ གནོད་པ་ཡོད་ལུགས་དང་། དེ་བཟུམ་སྦེ་ཆང་ནད་འཐོབ་མི་ཚུ་ལུ་ གསོ་བའི་སྨན་བཅོས་དང་ཞབས་ཏོག་ རྒྱ་ཆེ་དྲགས་སྦེ་བྱིན་དགོཔ་ལས་བརྟེན་ རྒྱལ་ཁབ་ལུ་གྱོང་རྒུད་སྦོམ་སྦེ་ཕོག་ནི་ཨིན་པའི་སྐོར་ལས་ འཆར་སྣང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་ནང་ ཆང་འདི་ ལམ་སྲོལ་དང་ མཆོད་འབུལ་ནང་ ལག་ལེན་འཐབ་སྲོལ་ཡོད་རུང་ ཚད་ལས་བརྒལ་ཏེ་ འཐུང་མི་ ལེ་ཤ་ཐོན་པ་ཅིན་ མི་རློབས་ཉུང་བའི་ རྒྱལ་ཁབ་ཆུང་ཀུ་ཅིག་ལུ་ གྱོང་རྒུད་ སྦོམ་ཕོགཔ་ཨིན།
དཔལ་འབྱོར་ལུ་ གནོད་པ: ༡. ལཱ་འབད་མི་ཚུ་གི་ ནུས་ཤུགས་ མར་ཕབ་སྟེ་ ཐོན་སྐྱེད་ ཉུང་། ༢. ཁྱིམ་ཚང་གི་ ཁེ་འབབ་ ཆང་ལུ་ ཟད་དེ་ དབུལ་ཕོངས། ༣. འགྲུལ་འཁོར་ཉེན་རྐྱེན་ ཉེས་འགེལ་ ཁྱིམ་ནང་ཚ་གྱང་ ཡར་སེང་།
ཤེས་ཡོན་ལུ་ གནོད་པ: ཕམ་ཚུ་ ཆང་ལུ་ ཞེན་པ་ཅིན་ ཨ་ལོ་ཚུ་གི་ སློབ་སྦྱོང་ལུ་ ལྟ་རྟོག་ མེད། ན་གཞོན་ཚུ་ ཆང་དང་ ས་སྨན་ལུ་ ཞེན་ཏེ་ སློབ་གྲྭ་ལས་ ཐོན་ནི།
གསོ་བའི་ཞབས་ཏོག: ཆང་ནད་ (ཕོ་ཐག་གི་ ནད) འབྲུག་ནང་ ཤི་རྐྱེན་གྱི་ རྒྱུ་རྐྱེན་ གཙོ་བོ་ཅིག་ཨིན། གཞུང་གིས་ སྨན་བཅོས་ རིན་མེད་སྦེ་ བྱིན་དགོཔ་ལས་ འཆར་དངུལ་ སྦོམ་ཟད་དེ་ གཞན་ ཡར་རྒྱས་ཀྱི་ ལཱ་ལུ་ གནོད་པ་ ཕོགཔ་ཨིན།
ཐབས་ལམ: ཆང་གི་ ཁྲལ་ ཡར་སེང་། ཉོ་ཚོང་གི་ དུས་ཚོད་དང་ ཆང་ཁང་ ཚད་འཛིན། ཤེས་ཡོན་ དང་ ཁྲིམས་ལུགས་ ལག་ལེན། ཆང་ལས་ ཐར་ཐབས་ཀྱི་ སྨན་བཅོས་དང་ སྐྱབས་བསྟེན་ ལྟེ་བ། ལམ་སྲོལ་ནང་ ཆང་གི་ཚབ་ ཇ་ ཡང་ན་ ཟས་དཀར་ ལག་ལེན།
མཇུག་བསྡུ: ཆང་ཚད་ལྡན་ ལག་ལེན་ནི་ མི་རེ་རེའི་ འགན་ཁུར་ཨིན། མི་སེར་ ཕྱུགས་ལྡན་ གསོ་ལྡན་ ཤེས་ལྡན་ ཡོད་པ་ཅིན་ རྒྱལ་ཁབ་ ཡར་རྒྱས་འགྱོཝ་ཨིན།', null, '[{"point": "ནང་དོན་: ཆང་ཚད་ལས་བརྒལ་བའི་ གནོད་པ་ - ཕྱུགས་རྒྱུ་ (ལཱ་ཤུགས་ མར་ཕབ། ཁྱིམ་ཚང་ དབུལ་ཕོངས། ཉེས་འགེལ། འགྲུལ་འཁོར་ཉེན་རྐྱེན) ཤེས་ཡོན་ (སློབ་ཕྲུག་ སློབ་སྦྱོང་ ཉམས། ཁྱིམ་ཚང་གི་ ཨ་ལོ) དང་ གསོ་བའི་ཞབས་ཏོག་ (ཆང་ནད་ ཕོ་ཐག ། སྨན་བཅོས་ཀྱི་ འཐུས་ སྦོམ) - རྒྱལ་ཁབ་ཆུང་ཀུ་ མི་རློབས་ཉུང་བའི་ཐད་ཁར་ གྱོང་རྒུད།", "marks": 8}, {"point": "ཐབས་ལམ་ (ཆང་གི་ ཁྲལ་ ཡར་སེང། ཉོ་ཚོང་ དུས་ཚོད་ ཚད་འཛིན། ཤེས་ཡོན་ སྤེལ་ནི། སྨན་བཅོས་དང་ སྐྱབས་བསྟེན། ལམ་སྲོལ་ ཆང་ཕུད་ཀྱི་ ལམ་ལུགས་ ཚད་ལྡན)", "marks": 4}, {"point": "འབྲི་བཀོད་: འགོ་བཙུགས་ ནང་དོན་ མཇུག་བསྡུ། ཚིག་འབྲུ་ ༤༥༠-༥༠༠", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི།

སོ་ནམ་ཞིང་ལཱ་དང་སྒོ་ནོར་ལུ་བརྟེན་ཏེ་སྡོད་མི་ གཡུས་ཁའི་མི་སེར་མཉམ་ཆུང་ཚུ་ལུ་རྒྱབ་སྐྱོར་འབད་དེ་ འཚོ་བ་རང་མགོ་རང་འདྲོང་བཟོ་ནི་དང་། ལོགས་གཅིག་ལས་ འཛམ་གླིང་རི་དྭགས་སྲུང་སྐྱོབ་ཀྱི་ སྲིད་བྱུས་ལམ་ལུགས་དང་འཁྲིལ་ཏེ་ ལོ་ཐོག་དང་སྒོ་ནོར་སེམས་ཅན་ལུ་གནོད་པ་སྦོམ་སྦེ་སྐྱེལ་མིའི་ རི་དྭགས་སེམས་ཅན་ཚུ་སྲུང་སྐྱོབ་འབད་དགོཔ་སྦེ་ཡོད་པའི་ གནད་དོན་ཁག་གཉིས་ལུ་ གདོང་ལེན་ག་དེ་སྦེ་འབད་ནི་ཨིན་ན་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - རྩོད་གླེང)
འགོ་བཙུགས: འབྲུག་གི་ མི་སེར་ མང་ཤོས་ཅིག་ སོ་ནམ་དང་ སྒོ་ནོར་ལུ་ བརྟེན་ཏེ་ སྡོདཔ་ཨིན། རྒྱལ་ཁབ་ཀྱིས་ རི་དྭགས་ སྲུང་སྐྱོབ་ཀྱི་ སྲིད་བྱུས་ ལག་ལེན་ འཐབ་དོ་ཡོདཔ་ལས་ གཉིས་ཆ་ ཆ་སྙོམས་སྦེ་ ག་དེ་སྦེ་ འབད་ནི་ཨིན་ན་ཟེར་མི་འདི་ གདོང་ལེན་ ཁག་ཆེ་ཅིག་ཨིན།
ཞིང་པ་ཚུ་གི་ ཕྱོགས: ཕག་རྒོད་ དོམ་ སྤྲེའུ་ ཤ་བ་ཚུ་གིས་ ལོ་ཐོག་ ཟ་ཞིནམ་ལས་ ལོ་བསར་ ཐོན་སྐྱེད་ ཉུང་། སྟག་དང་ སྤྱང་ཀི་གིས་ སྒོ་ནོར་ བསད་ནི། དེ་ལུ་བརྟེན་ ཞིང་ས་ སྟོང་ཞིག་ (བཀག་ཞིང) འགྱོ་སྟེ་ མི་སེར་ ཁྲོམ་ཁར་ སྤོ་ནི་ ཡར་སེང་།
སྲུང་སྐྱོབ་ཀྱི་ ཕྱོགས: རྩ་ཁྲིམས་ཆེན་མོའི་ དོན་ཚན་ ༥ པ་དང་འཁྲིལ་ ཁོར་ཡུག་ སྲུང་སྐྱོབ་ འབྲུག་མི་ ག་རའི་ འགན་ཁུར་ཨིན། སྐྱེ་ལྡན་ རྣམ་མང་ ཉམས་པ་ཅིན་ གཞི་འགྱམ་ ཆ་སྙོམས་ ཉམས་འགྱོཝ་ཨིན། ནང་པའི་ལྟ་བ་ལུ་ སེམས་ཅན་ ག་ར་ཡང་ གསོད་མི་ཆོག
ཐབས་ལམ: ༡. གློག་ཐག་གི་ ར་བ་ (electric fencing) དང་ ཞིང་སྲུང་ ཁྱིམ། ༢. ལོ་ཐོག་ ཉེན་བཅོལ་ དང་ གུན་གསབ་ ཚད་ལྡན། ༣. རི་དྭགས་ཀྱིས་ ཟ་མ་སྲོལ་ ལོ་ཐོག་ བཏབ་ནི། ༤. གཡུས་ཚན་ མཉམ་འབྲེལ་ ཞིང་ལཱ། ༥. ནགས་ཚལ་ནང་ རི་དྭགས་ཀྱི་ བཟའ་ཆས་ མཐུན་རྐྱེན།
རང་གི་ ལྟ་བ / མཇུག་བསྡུ: ཞིང་པ་ཚུ་གི་ འཚོ་བ་ དང་ རི་དྭགས་ སྲུང་སྐྱོབ་ གཉིས་ཆ་ དགོཔ་ཨིན། གཞུང་དང་ མི་སེར་ མཉམ་འབྲེལ་ཐོག་ལས་ ཐབས་ལམ་ ཚད་ལྡན་ ལག་ལེན་ འཐབ་པ་ཅིན་ གཉིས་ཆ་ ཆ་སྙོམས་སྦེ་ བཞག་ཚུགས།', null, '[{"point": "ཞིང་པ་ཚུ་གི་ དཀའ་ངལ་ - རི་དྭགས་ (ཕག་རྒོད། དོམ། ཤ་བ། སྤྲེའུ) གིས་ ལོ་ཐོག་དང་ སྒོ་ནོར་ལུ་ གནོད་པ། ཞིང་ས་ སྟོང་ཞིག་འགྱོ། འཚོ་བ་ རང་མགོ་རང་འདྲོང་ ཐོབ་མི་ཚུགས།", "marks": 4}, {"point": "རི་དྭགས་སྲུང་སྐྱོབ་ཀྱི་ གལ་གནད་ - རྩ་ཁྲིམས་ (དོན་ཚན་ ༥) ཁོར་ཡུག་ སྐྱེ་ལྡན་ རྣམ་མང་ ནང་པའི་ལྟ་བ། ལྟ་བཤལ།", "marks": 4}, {"point": "གཉིས་ཆ་ མཐུན་སྒྲིལ་གྱི་ ཐབས་ལམ་ - གློག་ཐག་ ར་བ (electric fencing) ཞིང་སྲུང་ ཉེན་བཅོལ་ (insurance)/ གུན་གསབ། ལོ་ཐོག་ གཞན་བཏབ་ནི། མཉམ་འབྲེལ་ ཞིང་ལཱ། རི་དྭགས་ ཕྱི་ཁར་ སྤོ་ནི། རྩོད་གླེང་གི་ རང་ལྟ་བ།", "marks": 4}, {"point": "འབྲི་བཀོད་ (རྩོད་གླེང་གི་ བཀོད་པ)", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

ཁྱོད་ར་ད་རེས་ཚུན་ཚོད་ དགའ་ས་རྫོང་ཁག་འོག་གི་ མཐའ་ཟུར་གྱི་ས་གནས་ ལ་ཡག་སློབ་གྲྭ་ལྟེ་བ་ནང་ ལོ་ངོ་ལེ་ཤ་ཅིག་ཕྱག་ཞུ་ཡོདཔ་ལས་བརྟེན་ སང་ཕོད་སྤྱི་ལོ་ ༢༠༢༤ ལུ་སློབ་གྲྭ་འགོ་བཙུགས་པའི་བསྒང་ལས་ ཐིམ་ཕུག་ཁྲོམ་སྡེའི་འོག་ལུ་ཡོད་པའི་སློབ་གྲྭ་ཅིག་ནང་ གནས་སྤོར་ཞུ་ནིའི་དོན་ལུ་ གནད་དོན་ཚུ་ཁ་གསལ་སྦེ་བཀོད་ཐོག་ལས་ ཤེས་རིག་བློན་པོ་མཆོག་ལུ་ཕུལ་ནིའི་ ཞུ་ཚིག་ཡི་གུ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ཕུལ་མི: (མིང) སློབ་དཔོན། ལ་ཡག་སློབ་གྲྭ་ལྟེ་བ། དགའ་ས་རྫོང་ཁག          ཟླ་ཚེས། ......
ཕུལ་ཡུལ: སྐུ་མདུན། ཤེས་རིག་བློན་པོ་མཆོག ཤེས་རིག་དང་རིག་རྩལ་གོང་འཕེལ་ལྷན་ཁག ཐིམ་ཕུ།
དོན་ཚན: གནས་སྤོར་ཞུ་ནིའི་ ཞུ་ཚིག
ཞུ་དོན: ང་ དགའ་ས་རྫོང་ཁག་ ལ་ཡག་སློབ་གྲྭ་ལྟེ་བ་ནང་ སྤྱི་ལོ་ ...... ལས་ཚུར་ ལོ་ངོ་ ...... གི་རིང་ ཕྱག་ཞུ་ཡོདཔ་ཨིན། མཐའ་ཟུར་གྱི་ ས་གནས་ནང་ ལཱ་ཤུགས་ཡོད་ཚད་ བཏོན་ཏེ་ སློབ་ཕྲུག་ཚུ་ལུ་ ཕྱག་ཞུ་ཡོད།
༡. ང་གི་ ཨ་ལོ་ཚུ་ སློབ་སྦྱོང་ མཐོ་རིམ་ལུ་ ལྷོད་ཡོདཔ་ལས་ ཐིམ་ཕུག་ལུ་ སྡོད་དགོཔ།
༢. ཕམ་ རྒན་རྒས་ ན་ཚ་ཅན་ཚུ་ལུ་ ལྟ་རྟོག་ འབད་དགོཔ།
༣. ཐིམ་ཕུག་ནང་ ང་གི་ ཉམས་མྱོང་ ལག་ལེན་ཐོག་ལས་ སློབ་ཕྲུག་ཚུ་ལུ་ ཕན་ཐོགས་ཡོད།
ཞུ་བ: དེ་འབདཝ་ལས་ སྤྱི་ལོ་ ༢༠༢༤ ལུ་ སློབ་གྲྭ་ འགོ་བཙུགས་པའི་བསྒང་ལས་ ཐིམ་ཕུག་ཁྲོམ་སྡེའི་འོག་གི་ སློབ་གྲྭ་ཅིག་ནང་ གནས་སྤོར་ གནང་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན།
མཇུག: ཞུ་མི། (མཚན་རྟགས) མིང་། ལཱ་གཡོག་ངོ་རྟགས་ཨང་།', null, '[{"point": "ཞུ་ཚིག་གི་ བཀོད་རྣམ་: ཕུལ་མི་ (མིང་ ལཱ་གནས་ སློབ་གྲྭ) ཕུལ་ཡུལ་ (ཤེས་རིག་བློན་པོ་མཆོག ཤེས་རིག་དང་རིག་རྩལ་གོང་འཕེལ་ལྷན་ཁག) ཟླ་ཚེས་ དོན་ཚན།", "marks": 5}, {"point": "ཁུངས་དོན་ - མཐའ་ཟུར་ ལ་ཡག་ལུ་ ལོ་ངོ་ ལེ་ཤ་ ཕྱག་ཞུ་ཡོདཔ། ཁྱིམ་ཚང་གི་ དགོས་མཁོ་ (ཨ་ལོའི་ སློབ་སྦྱོང་ ཕམ་ ན་ཚ) ཐིམ་ཕུག་ཁྲོམ་སྡེའི་ སློབ་གྲྭ་ལུ་ གནས་སྤོར་ ༢༠༢༤", "marks": 6}, {"point": "ཞུ་བ་ ཞེ་ས་ མཇུག་བསྡུ་ མཚན་རྟགས་ དང་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

ལྷུན་རྩེ་རྫོང་ཁག་ མཁོ་མ་རྒེད་འོག་ གཡུས་སྤང་མཁར་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༡༣༡༥༠༠༢༤༠༤ ཅན་མ་འཆང་མི་ ཨམ་ལྷ་མོ་གིས་ སྤ་རོ་རྫོང་ཁག་ ལམ་གོང་རྒེད་འོག་ གཡུས་སྐྱིད་ཆུ་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༩༠༤༠༠༢༩༢༢ ཅན་མ་འཆང་མི་ ཨཔ་དོན་གྲུབ་ལས་ ས་གནས་སྐྱིད་ཆུ་ལྷ་ཁང་གི་རྩ་བར་ ས་ཆ་སྐམ་ཞིང་ཨེ་ཀར་གཅིག་ གོང་ཚད་དངུལ་ཀྲམ་ ༣༠༠,༠༠༠ སྦེ་ཉོ་ནི་གུར་ཁན་འཆམ་ཡོད་མི་འདི་ལུ་ ཁྱོད་ཀྱིས་ཁོང་རྩ་ཕན་གཉིས་ཀྱི་བར་ན་ སྤྱི་མཐུན་གྱི་དཔང་པོ་ ཀརྨ་རྡོ་རྗེ་བརྩུགས་ཞིནམ་ལས་ ན་ཚིག་ཚང་བའི་གན་རྒྱ་འོས་ལྡན་ལྡན་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ས་ཆ་ཉོ་བཙོང་གི་ གན་རྒྱ།
༡. བཙོང་མི: ཨཔ་དོན་གྲུབ། གཡུས་ སྐྱིད་ཆུ། ལམ་གོང་རྒེད་འོག སྤ་རོ་རྫོང་ཁག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༩༠༤༠༠༢༩༢༢།
༢. ཉོ་མི: ཨམ་ལྷ་མོ། གཡུས་ སྤང་མཁར། མཁོ་མ་རྒེད་འོག ལྷུན་རྩེ་རྫོང་ཁག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༡༣༡༥༠༠༢༤༠༤།
༣. ས་ཆ: ས་གནས་ སྐྱིད་ཆུ་ལྷ་ཁང་གི་ རྩ་བར་ཡོད་པའི་ སྐམ་ཞིང་ ཨེ་ཀར་ ༡ (ས་ཁྲམ་ཨང་ ......)།
༤. གོང་ཚད: དངུལ་ཀྲམ་ ༣༠༠,༠༠༠ (འབུམ་གསུམ) ཨིན། གན་རྒྱ་ བཟོ་བའི་ ཉིནམ་ ...... ཕྱེད་ཀ་ དང་ ས་ཁྲམ་ སྤོ་ཚར་བའི་ཤུལ་ལུ་ ལྷག་ལུས་ སྤྲོད་ནི།
༥. ཨཔ་དོན་གྲུབ་ཀྱིས་ ས་ཁྲམ་ ཨམ་ལྷ་མོའི་ མིང་ཐོག་ལུ་ སྤོ་ནིའི་ ཡིག་ཆ་ ཆ་ཚང་ བཟོ་སྟེ་ རྒྱབ་སྐྱོར་ འབད་དགོ།
༦. ས་ཆ་འདི་ཁར་ གཞན་གྱི་ བུ་ལོན་ ཡང་ན་ རྩོད་རྙོག་ ཡོད་པ་ཅིན་ བཙོང་མི་གིས་ འགན་འཁྲི་ འབག་དགོ།
༧. ར་ཕན་གཉིས་ཀྱིས་ གན་རྒྱ་ལས་ འགལ་བ་ཅིན་ ཁྲིམས་ཀྱི་ ལམ་ལུགས་དང་འཁྲིལ་ ཐག་གཅོད་ འབད་ནི།
མཇུག: བཙོང་མི་གི་ མཚན་རྟགས། ཉོ་མི་གི་ མཚན་རྟགས། དཔང་པོ་ ཀརྨ་རྡོ་རྗེ་གི་ མཚན་རྟགས། ཟླ་ཚེས། ས་གནས།', null, '[{"point": "གན་རྒྱའི་ བཀོད་རྣམ་: མགོ་ཡིག (ས་ཆ་ ཉོ་བཙོང་གི་ གན་རྒྱ) ར་ཕན་གཉིས་ཀྱི་ མིང་ ཁ་བྱང་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ (ཨམ་ལྷ་མོ་ ༡༡༣༡༥༠༠༢༤༠༤ / ཨཔ་དོན་གྲུབ་ ༡༠༩༠༤༠༠༢༩༢༢)", "marks": 5}, {"point": "ས་ཆའི་ ཁ་གསལ་ (སྐྱིད་ཆུ་ལྷ་ཁང་གི་ རྩ་བ། སྐམ་ཞིང་ ཨེ་ཀར་ ༡། ས་ཁྲམ་ཨང) གོང་ཚད་ དངུལ་ཀྲམ་ ༣༠༠,༠༠༠ དང་ སྤྲོད་ཐངས། ས་ཁྲམ་ སྤོ་ནིའི་ འགན་ཁུར།", "marks": 6}, {"point": "ཆ་རྐྱེན་ (རྩོད་རྙོག་ ཐོན་པ་ཅིན) ཁས་བླངས་ དཔང་པོ་ ཀརྨ་རྡོ་རྗེ། ར་ཕན་གཉིས་དང་ དཔང་པོའི་ མཚན་རྟགས་ ཟླ་ཚེས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་རྐྱབ། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣)

སྐད་ཡིག་རྫོང་ཨིང་ཟུང་འབྲེལ་ཤེས་དགོ་པའི་སྐོར།
༉ ད་རེས་ནངས་པ་ འཛམ་བུ་གླིང་གི་རྒྱལ་ཁབ་ག་ར་ རང་རང་སོ་སོའི་རྒྱལ་ཁབ་ཡར་རྒྱས་གོང་འཕེལ་གཏང་ནིའི་དོན་ལུ་ ཐབས་ལམ་དང་རིག་རྩལ་ གཅིག་བ་གཅིག་དྲགཔ་སྦེ་བཏོན་ཏེ་ སྲིད་བྱུས་དང་འཆར་གཞི་ལས་རིམ་ཚུ་རྣམ་པ་སྣ་ཚོགས་སྦེ་ བརྩམས་དང་རྩོམ་བཞིན་ཡོད་པའི་ཁར། ལྷག་པར་དུ་ཚན་རིག་དང་འཕྲུལ་རིག་གི་ཐད་ཁར་ རིག་པ་གསར་གཏོད་དང་རྒྱ་སྐྱེད་ཀྱི་ཐོག་ལས་ ལོ་རིམ་བཞིན་དུ་བསྒྱུར་བཅོས་དང་ལེགས་བཅོས་འགྱོ་སྟེ་ ཡར་རྒྱས་གོང་འཕེལ་ཐལ་བའི་ནམ་དུས་ལུ་ ང་བཅས་རའི་འབྲུག་རྒྱལ་ཁབ་འདི་ཡང་ ས་ཆའི་རྒྱ་ཁྱོན་ཆུང་ཀུ་དང་མི་རློབས་ཉུང་དྲགས་ཅིག་ཨིན་ཟེར་ རང་གིས་རང་དཔའ་ཞུམ་སྟེ་སྡོད་ནི་མེན་པར་ རོགས་རྒྱལ་ཁབ་གཞན་དང་འདྲན་འདྲ་ཡར་རྒྱས་གོང་འཕེལ་འགྱོ་དགོཔ་ངེས་བདེན་ཨིནམ་ལས་བརྟེན་ དེ་ལུ་ང་བཅས་ཀྱིས་ དཀའ་ངལ་དང་གདོང་ལེན་ག་ཅི་ར་ཡོད་རུང་ རྒྱབ་བཤུད་སོར་གང་ར་མ་རྐྱབ་པར་ བློ་སྟོབས་དང་སྙིང་རུས་བསྐྱེད་དེ་གདོང་གཟང་འགྱོ་དགོཔ་འདི་ ཁག་ཆེ་བའི་ནང་གི་ཆེ་ཤོས་ཅིག་ཨིན། དེ་འབདཝ་ད་ རོགས་རྒྱལ་ཁབ་གཞན་དང་འདྲན་འདྲ་ ང་བཅས་འབྲུག་མི་ཚུ་གིས་ གདོང་གཟང་སྟེ་འགྱོ་ནིའི་དོན་ལུ་ ལག་ཆ་གཙོ་བོ་འདི་ར་ ག་ཅི་དགོཔ་སྨོ་ཟེར་བ་ཅིན་ ཚན་རིག་དང་། འཕྲུལ་རིག། ཚོང་རིག། རྩིས་རིག། སྲིད་རིག། ཁྲིམས་རིག་ལ་སོགས་པའི་ཤེས་ཡོན་གཙོ་རིམ་ཅན་ཚུ་ ཨིང་ལིཤ་སྐད་ཡིག་གི་ཐོག་ལས་ སློབ་སྦྱོང་འབད་ནི་འདི་ཨིན་མས། དེ་བཟུམ་གྱི་རིག་གསར་གྱི་ རིག་རྩལ་དང་ཆོས་ཚན་ཚུ་ལུ་ སློབ་སྦྱོང་མ་འབད་བ་ཅིན་ རོགས་འཛམ་གླིང་རྒྱལ་ཁབ་གཞན་དང་གཅིག་ཁར་ དོ་འགྲན་འབད་ནི་ཕར་བཞག་ གཅིག་ཁར་འབྲེལ་བ་འཐབ་ནི་དང་ མཐུན་ལམ་བསྒྲིགས་ཏེ་མཉམ་འབྲེལ་འབད་ནི་ཅིག་ཡང་ ཚགས་ཁར་མ་ཚུད་པར་ རྒྱབ་ཁར་ལུས་ནིའི་ཉེན་ཁ་སྦོམ་ར་ཡོདཔ་ཨིན། ག་ནི་བ་ཁག་ཆེཝ་སྦེ་ ད་རེས་ནངས་པ་ཨང་ཅན་(Digital)གི་དུས་ཚོད་ཨིནམ་ལས་ བརྡ་དོན་འཕྲུལ་རིག་གི་ཁ་ཐུག་ལས་ ཡོངས་འབྲེལ་དང་གློག་རིག་ཐོག་གི་ རིམ་ལུགས་ཚད་ལྡན་ལེ་ཤ་ཅིག་གསརཔ་བཟོ་སྟེ་ ཞབས་ཏོག་དང་མཐུན་རྐྱེན་འདྲ་མིན་སྣ་ཚོགས་སྦེ་ཡོད་མི་ཚུ་ཡང་ ཨིང་ལིཤ་སྐད་ཡིག་གི་ཤེས་ཡོན་མེད་པ་ཅིན་ ང་བཅས་ཀྱིས་སྤྱོད་ཚུགས་པའི་ཐབས་ཤེས་དཀོན་དྲགས་ཨིན་པས། ཕྱོགས་གཅིག་ལས་བལྟ་བ་ཅིན་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་དང་ མི་སྡེའི་ཤེས་ཡོན་གྱི་གནས་ཚད་དང་སྤུས་ཚད་ཚུ་ ད་ལྟོ་ཡར་རྒྱས་དེ་ཅིག་ར་ འགྱོ་མ་ཚུགས་པར་ཡོད་མི་འདི་ཡང་ ང་བཅས་རའི་མི་སེར་མང་ཤོས་ཅིག་ར་ ཧེ་མ་ལས་ཕ་རྒྱུད་བུ་རྒྱུད་སྦེ་སྦྱང་བ་ཚུད་འོངས་འོངས་པའི་གོམས་གཤིས་ལས་བརྟེན་ རང་ལུགས་སྔར་སྲོལ་གྱི་ཤེས་ཡོན་དང་རིག་རྩལ་ཚུ་ལུ་ གཙོ་བོ་བཏོན་ཞིནམ་ལས་ ཨིང་ལིཤ་ཐོག་ལུ་ཡོད་པའི་རིག་གསར་ཤེས་ཡོན་ཚུ་ལུ་ ཕྱི་པའི་ཤེས་ཡོན་ཟེར་སླབ་ཐོག་ལས་ དང་འདོད་མ་བསྐྱེད་པར་སྡོད་སྡོད་པའི་ཤུལ་ཅིག་ཨིནམ་བཟུམ་སྦེ་ཚོརཝ་མས། ག་ཅི་འབད་ཟེར་བ་ཅིན་ རྒྱལ་ཁབ་གོང་འཕེལ་འགྱོ་མ་འགྱོ་འདི་ ནང་འཁོད་ཐོན་ཁུངས་དང་། བཟོ་གྲྭ་དང་ཚོང་འབྲེལ་གྱི་ནུས་ཤུགས་ལུ་རག་ལསཔ་མས། དེ་ཚུ་ནུས་ཤུགས་བཏོན་དགོ་པ་ཅིན་ ང་བཅས་ར་འབྲུག་པའི་མི་སེར་ཚུ་ ཚན་རིག་འཕྲུལ་རིག་དང་། ཚོང་རིག་རྩིས་རིག། སྲིད་རིག་ཁྲིམས་རིག་ལ་སོགས་པའི་ཤེས་ཡོན་དང་རིག་རྩལ་ཚུ་ལུ་ སྤུས་ཚད་ཅན་གྱི་མཁས་དབང་སྦྱངས་སྦྱངསམ་དང་ མིང་གཏམ་ཐོན་ཐོནམ། རིག་པ་དང་ཐབས་ཤེས་ཚུ་གསར་གཏོད་འབད་དེ་ གྲུབ་འབྲས་བཏོན་ཚུགས་མི་ ལེ་ཤ་དགོཔ་ངེས་བདེན་ཨིན་པས། དེ་འབདཝ་ད་ རང་གི་རྒྱལ་ཁབ་ཀྱི་མི་སེར་ཚུ་ རྒྱལ་ཁབ་གཞན་གྱི་མི་སྡེ་དང་གཅིག་ཁར་ ཕན་ཚུན་འབྲེལ་བ་འཐབ་སྟེ་ ཤེས་ཡོན་དང་དཔལ་འབྱོར་གོང་འཕེལ་འགྱོ་ནི་དང་། བརྡ་དོན་འཕྲུལ་རིག་དང་འབྲེལ་བའི་མཐུན་རྐྱེན་ལེ་ཤ་འཐོན་ནི། དེ་བཟུམ་སྦེ་ མི་སྡེ་བརྡ་བརྒྱུད་ཚུ་གི་ ཞབས་ཏོག་སྣ་ཚོགས་ཀྱི་ཤུགས་རྐྱེན་ལས་བརྟེན་ རང་གི་སྔར་སྲོལ་བཟང་པོ་དང་། ཆོས་དང་རིག་གཞུང་། རྒྱལ་ཡོངས་སྐད་ཡིག་རྫོང་ཁ་ལ་སོགས་པ་ རང་ལུགས་ཀྱི་ཁྱད་ཆོས་དང་ངོ་རྟགས་ཚུ་ དཔེ་གཏམ་ལས། མགུ་རུལ་བ་ཧང་གིས་མ་ཚོར།། ཟེར་སླབ་དོཝ་བཟུམ་སྦེ་འགྲོས་ཀྱིས་བཏང་ རྩ་མེད་འགྱོ་ནིའི་ཉེན་ཁ་ཡང་ཡོདཔ་ཨིན། དེ་འབད་ནི་འདི་གིས་ དཔེ་གཏམ་ལས། ཆུ་མ་འོངསམ་ལས་གཡུར་བ་དང་། །ནད་མ་འོངསམ་ལས་རིམ་གྲོ།། ཟེར་སླབ་དོཝ་བཟུམ་སྦེ་ ང་བཅས་ར་ལུ་ ནང་རང་བཙན་སྲུང་སྐྱོབ་ཀྱི་ལག་ཆ་བཏུབ་པའི་ཁར་ ཕྱི་རོགས་ལུ་དཔའ་ཉམས་སྟོན་བཏུབ་པའི་ ཁྱད་ཆོས་དང་ངོ་རྟགས་བཟང་པོ་ཚུ་གི་གཞི་རྩ་ རྒྱལ་ཡོངས་སྐད་ཡིག་རྫོང་ཁ་འདི་ ད་ལྟོ་ལས་ར་ཨིང་ལིཤ་སྐད་ཡིག་དང་གཅིག་ཁར་ ཚད་སྙོམས་ཀྱི་ཐོག་ལས་རྒྱུན་སྐྱོང་འབད་དེ་ སྲུང་སྐྱོབ་འབད་དགོཔ་འདི་ཡང་གལ་ཆེཝ་ཨིན། དེའི་དོན་ལུ་འབྲུག་མི་ག་ར་གིས་ རྫོང་ཨིང་ཟུང་འབྲེལ་ཤེས་དགོཔ་སྦེ་བཟོ་ནིའི་དོན་ལུ་ གཞུང་གི་སྲིད་བྱུས་དང་འཆར་གཞི་ཚུ་ སྔར་ཡོད་ལེགས་སྒྱུར་དང་ སྔར་མེད་གསར་རྩོམ་མཛད་དེ་ ལག་ལེན་དངོས་སུ་འཐབ་དགོཔ་ངེས་བདེན་འདུག་ཟེར་ མི་མང་ཤོས་ཅིག་གིས་བསམ་འཆར་བཀོདཔ་ཨིན་པས།། །།

༡༽ རོགས་རྒྱལ་ཁབ་གཞན་དང་འདྲན་འདྲ་ ང་བཅས་འབྲུག་མི་ཚུ་གིས་ གདོང་གཟང་སྟེ་འགྱོ་ནིའི་དོན་ལུ་ ལག་ཆ་གཙོ་བོ་འདི་ར་ ག་ཅི་འབད་ནི་འདི་ཨིན་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'ཚན་རིག་དང་ འཕྲུལ་རིག ཚོང་རིག རྩིས་རིག སྲིད་རིག ཁྲིམས་རིག་ལ་སོགས་པའི་ ཤེས་ཡོན་ གཙོ་རིམ་ཅན་ཚུ་ ཨིང་ལིཤ་སྐད་ཡིག་གི་ཐོག་ལས་ སློབ་སྦྱོང་འབད་ནི་འདི་ ལག་ཆ་གཙོ་བོ་ཨིན་ཟེར་ བཀོད་ནུག།', null, '[{"point": "ཚན་རིག འཕྲུལ་རིག ཚོང་རིག རྩིས་རིག སྲིད་རིག ཁྲིམས་རིག་ལ་སོགས་པའི་ ཤེས་ཡོན་ཚུ་ ཨིང་ལིཤ་སྐད་ཡིག་གི་ཐོག་ལས་ སློབ་སྦྱོང་འབད་ནི།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2023b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ རིག་པ་གསར་གཏོད་དང་རྒྱ་སྐྱེད་ཀྱི་ཐོག་ལས་ ལོ་རིམ་བཞིན་དུ་བསྒྱུར་བཅོས་དང་ལེགས་བཅོས་འགྱོ་སྟེ་ ཡར་རྒྱས་གོང་འཕེལ་ཐལ་མི་འདི་ ག་ཅི་ཨིནམ་སྦེ་སླབ་ནུག? (སྐུགས་ ༣)', 'ཚན་རིག་དང་ འཕྲུལ་རིག་གི་ཐད་ཁར་ རིག་པ་གསར་གཏོད་དང་ རྒྱ་སྐྱེད་ཀྱི་ཐོག་ལས་ ལོ་རིམ་བཞིན་དུ་ བསྒྱུར་བཅོས་འགྱོ་སྟེ་ ཡར་རྒྱས་ཐལ་ཡོདཔ་ཨིན་ཟེར་ སླབ་ནུག།', null, '[{"point": "ཚན་རིག་དང་ འཕྲུལ་རིག་གི་ཐད་ཁར།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2023b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ བརྡ་དོན་འཕྲུལ་རིག་གི་ཁ་ཐུག་ལས་ ཡོངས་འབྲེལ་དང་གློག་རིག་ཐོག་གི་ རིམ་ལུགས་ཚད་ལྡན་ལེ་ཤ་ཅིག་གསརཔ་བཟོ་སྟེ་ཞབས་ཏོག་དང་མཐུན་རྐྱེན་ འདྲ་མིན་སྣ་ཚོགས་སྦེ་ཡོད་མི་ཚུ་ཡང་ ག་ཅི་མེད་པ་ཅིན་ ང་བཅས་ཀྱིས་སྤྱོད་ཚུགས་པའི་ཐབས་ཤེས་དཀོན་དྲགས་ཨིན་པས་ཟེར་སླབ་སྨོ? (སྐུགས་ ༣)', 'ཨང་ཅན་ (Digital) གྱི་ དུས་ཚོད་ལུ་ ཡོངས་འབྲེལ་དང་ གློག་རིག་ཐོག་གི་ ཞབས་ཏོག་ཚུ་ཡང་ ཨིང་ལིཤ་སྐད་ཡིག་གི་ ཤེས་ཡོན་ མེད་པ་ཅིན་ སྤྱོད་ཚུགས་པའི་ ཐབས་ཤེས་ དཀོན་ཟེར་ སླབ་ནུག།', null, '[{"point": "ཨིང་ལིཤ་སྐད་ཡིག་གི་ ཤེས་ཡོན་ མེད་པ་ཅིན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2023b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ང་བཅས་ར་འབྲུག་པའི་མི་སེར་ཚུ་ ཚན་རིག་འཕྲུལ་རིག་དང་། ཚོང་རིག་རྩིས་རིག། སྲིད་རིག་ཁྲིམས་རིག་ལ་སོགས་པའི་ཤེས་ཡོན་དང་རིག་རྩལ་ཚུ་ལུ་ སྤུས་ཚད་ཅན་གྱི་མཁས་དབང་སྦྱངས་སྦྱངསམ་དང་ མིང་གཏམ་ཐོན་ཐོནམ། རིག་པ་དང་ཐབས་ཤེས་གསར་གཏོད་འབད་དེ་གྲུབ་འབྲས་བཏོན་ཚུགས་མི་ ལེ་ཤ་དགོཔ་ངེས་བདེན་ཡོད་མི་འདི་ ག་ཅི་ནུས་ཤུགས་བཏོན་དགོ་པ་ཅིན་ དགོཔ་ཨིན་ན? (སྐུགས་ ༣)', 'རྒྱལ་ཁབ་གོང་འཕེལ་ ནང་འཁོད་ཐོན་ཁུངས་ དང་ བཟོ་གྲྭ་ ཚོང་འབྲེལ་གྱི་ ནུས་ཤུགས་ལུ་ རག་ལསཔ་ལས་ དེ་ཚུ་ནུས་ཤུགས་ བཏོན་དགོ་པ་ཅིན་ ཤེས་ཡོན་དང་ རིག་རྩལ་ལུ་ མཁས་མི་ ལེ་ཤ་ དགོཔ་ཨིན།', null, '[{"point": "རྒྱལ་ཁབ་ཀྱི་ ནང་འཁོད་ཐོན་ཁུངས་ དང་ བཟོ་གྲྭ་དང་ ཚོང་འབྲེལ་གྱི་ ནུས་ཤུགས་ བཏོན་དགོ་པ་ཅིན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2023b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ང་བཅས་ར་ལུ་ ནང་རང་བཙན་སྲུང་སྐྱོབ་ཀྱི་ལག་ཆ་བཏུབ་པའི་ཁར་ ཕྱི་རོགས་ལུ་དཔའ་ཉམས་སྟོན་བཏུབ་པའི་ ཁྱད་ཆོས་དང་ངོ་རྟགས་བཟང་པོ་ཚུ་གི་གཞི་རྩ་ རྒྱལ་ཡོངས་སྐད་ཡིག་རྫོང་ཁ་འདི་ ག་དེ་སྦེ་རྒྱུན་སྐྱོང་འབད་དེ་ སྲུང་སྐྱོབ་འབད་དགོཔ་གལ་ཆེ་ཟེརཝ་སྨོ? (སྐུགས་ ༣)', 'རྒྱལ་ཡོངས་སྐད་ཡིག་ རྫོང་ཁ་འདི་ ད་ལྟོ་ལས་ར་ ཨིང་ལིཤ་སྐད་ཡིག་དང་གཅིག་ཁར་ ཚད་སྙོམས་ཀྱི་ཐོག་ལས་ རྒྱུན་སྐྱོང་འབད་དེ་ སྲུང་སྐྱོབ་འབད་དགོ། དེའི་དོན་ལུ་ གཞུང་གི་ སྲིད་བྱུས་དང་ འཆར་གཞི་ཚུ་ ལེགས་བཅོས་དང་ གསར་རྩོམ་འབད་དེ་ ལག་ལེན་འཐབ་དགོ་ཟེར་ཨིན།', null, '[{"point": "ཨིང་ལིཤ་སྐད་ཡིག་དང་གཅིག་ཁར་ ཚད་སྙོམས་ཀྱི་ཐོག་ལས་ རྒྱུན་སྐྱོང་འབད་དེ་ (རྫོང་ཨིང་ཟུང་འབྲེལ) སྲུང་སྐྱོབ་འབད་དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2023b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ འཕགས་པ་བྱམས་པས་ཞུས་པའི་ཆོས་བརྒྱད་པའི་མདོ་འདི་ རྫོང་ཁ་ཉག་རྐྱང་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

༄༅༅། །བོད་སྐད་དུ། འཕགས་པ་བྱམས་པས་ཞུས་པ་ཆོས་བརྒྱད་པ་ཞེས་བྱ་བ་ཐེག་པ་ཆེན་པོའི་མདོ། །སངས་རྒྱས་དང་བྱང་ཆུབ་སེམས་དཔའ་ཐམས་ཅད་ལ་འཚལ་ལོ། །འདི་སྐད་བདག་གིས་ཐོས་པ་དུས་གཅིག་ན། བཅོམ་ལྡན་འདས་རྒྱལ་པོའི་ཁབ་ན། བྱ་རྒོད་ཀྱི་ཕུང་པོའི་རི་ལ་དགེ་སློང་སྟོང་ཉིས་བརྒྱ་ལྔ་བཅུའི་དགེ་སློང་གི་དགེ་འདུན་ཆེན་པོ་དང༌། བྱང་ཆུབ་སེམས་དཔའ་ཁྲི་དང་ཐབས་གཅིག་ཏུ་བཞུགས་ཏེ། དེ་ནས་བཅོམ་ལྡན་འདས་འཁོར་བརྒྱ་སྟོང་དུ་མས་ཡོངས་སུ་བསྐོར་ཅིང་མདུན་གྱིས་བལྟས་ནས་ཆོས་སྟོན་ཏོ། དེའི་ཚེ་བྱང་ཆུབ་སེམས་དཔའ་སེམས་དཔའ་ཆེན་པོ་བྱམས་པ་ཞེས་བྱ་བ་འཁོར་དེ་ཉིད་དུ་འདུས་པར་གྱུར་ཏེ་འདུག་གོ།། དེ་ནས་བྱང་ཆུབ་སེམས་དཔའ་སེམས་དཔའ་ཆེན་པོ་བྱམས་པ་སྟན་ལས་ལངས་ཏེ། བླ་གོས་ཕྲག་པ་གཅིག་ཏུ་གཟར་ནས། པུས་མོ་གཡས་པའི་ལྷ་ང་ས་ལ་བཙུགས་ཏེ། བཅོམ་ལྡན་འདས་ག་ལ་བ་དེར་ལོགས་སུ་ཐལ་མོ་སྦྱར་བ་བཏུད་ནས། བཅོམ་ལྡན་འདས་ལ་འདི་སྐད་ཅེས་གསོལ་ཏོ། །གལ་ཏེ་ཞུས་ནས་ཞུ་བ་ལུང་བསྟན་པའི་སླད་དུ། བཅོམ་ལྡན་འདས་ཀྱིས་བདག་ལ་སྐབས་ཕྱེ་ན། དེ་བཞིན་གཤེགས་པ་དགྲ་བཅོམ་པ་ཡང་དག་པར་རྫོགས་པའི་སངས་རྒྱས་ལ། བདག་ཕྱོགས་འགའ་ཞིག་ཞུ་ལགས་སོ། །དེ་སྐད་ཅེས་གསོལ་བ་དང༌། བཅོམ་ལྡན་འདས་ཀྱིས་བྱང་ཆུབ་སེམས་དཔའ་སེམས་དཔའ་ཆེན་པོ་བྱམས་པ་ལ་འདི་སྐད་ཅེས་བཀའ་སྩལ་ཏོ། །བྱམས་པ་ཁྱོད་དེ་བཞིན་གཤེགས་པ་དགྲ་བཅོམ་པ་ཡང་དག་པར་རྫོགས་པའི་སངས་རྒྱས་ལ་ཅི་དང་ཅི་འདོད་པ་དྲིས་ཤིག་དང༌། དྲིས་པ་དེ་དང་དེའི་ལུང་བསྟན་ཏེ་ངས་ཁྱོད་ཀྱི་སེམས་རངས་པར་བྱའོ།། །།', 'ལན་གྱི་དཔེ།
བོད་སྐད་ནང་ ''འཕགས་པ་བྱམས་པས་ཞུས་པ་ ཆོས་བརྒྱད་པ་'' ཟེར་བའི་ ཐེག་པ་ཆེན་པོའི་མདོ། སངས་རྒྱས་དང་ བྱང་ཆུབ་སེམས་དཔའ་ ག་ར་ལུ་ ཕྱག་འཚལ་ལོ།
འདི་སྐད་ ང་གིས་ ཐོས་པའི་ དུས་ཚོད་ཅིག་ལུ་ བཅོམ་ལྡན་འདས་ རྒྱལ་པོའི་ཁབ་ཀྱི་ བྱ་རྒོད་ཕུང་པོའི་རི་ལུ་ དགེ་སློང་ སྟོང་དང་ ཉིས་བརྒྱ་ ལྔ་བཅུ་ཡོད་པའི་ དགེ་སློང་གི་ དགེ་འདུན་ཆེན་པོ་དང་ བྱང་ཆུབ་སེམས་དཔའ་ ཁྲི་དང་ མཉམ་སྦེ་ བཞུགས་ནུག། དེ་ལས་ བཅོམ་ལྡན་འདས་ཀྱིས་ འཁོར་ བརྒྱ་སྟོང་ ལེ་ཤ་གིས་ སྐོར་ཏེ་ མདུན་ལས་ གཟིགས་ཏེ་ ཆོས་གསུངས་གནང་ནུག། དེ་བསྒང་ བྱང་ཆུབ་སེམས་དཔའ་ སེམས་དཔའ་ཆེན་པོ་ བྱམས་པ་ཟེར་མི་ཡང་ འཁོར་དེ་ནང་ འཛོམས་ཏེ་ བཞུགས་ནུག།
དེ་ལས་ བྱང་ཆུབ་སེམས་དཔའ་ སེམས་དཔའ་ཆེན་པོ་ བྱམས་པ་ གདན་ལས་ ལོང་སྟེ་ བླ་གོས་ ཕྲག་པ་གཅིག་ཁར་ གཟར་ཞིནམ་ལས་ པུས་མོ་ གཡས་པ་ ས་ཁར་ བཙུགས་ཏེ་ བཅོམ་ལྡན་འདས་ བཞུགས་ས་ཁ་ཐུག་ལུ་ ཐལ་མོ་ སྦྱར་ཏེ་ ཕྱག་འཚལ་ཞིནམ་ལས་ བཅོམ་ལྡན་འདས་ལུ་ ''གལ་སྲིད་ ཞུ་བ་ ཞུ་བ་ཅིན་ ལུང་བསྟན་ གནང་ནིའི་དོན་ལུ་ བཅོམ་ལྡན་འདས་ཀྱིས་ ང་ལུ་ གོ་སྐབས་ གནང་བ་ཅིན་ དེ་བཞིན་གཤེགས་པ་ དགྲ་བཅོམ་པ་ ཡང་དག་པར་ རྫོགས་པའི་ སངས་རྒྱས་ལུ་ ང་གིས་ དོན་ཚན་ ལ་ལུ་ཅིག་ ཞུ་ནི་ཨིན་'' ཟེར་ ཞུ་ནུག།
དེ་སྦེ་ ཞུ་བའི་བསྒང་ བཅོམ་ལྡན་འདས་ཀྱིས་ བྱང་ཆུབ་སེམས་དཔའ་ སེམས་དཔའ་ཆེན་པོ་ བྱམས་པ་ལུ་ ''བྱམས་པ་ ཁྱོད་ཀྱིས་ དེ་བཞིན་གཤེགས་པ་ དགྲ་བཅོམ་པ་ ཡང་དག་པར་ རྫོགས་པའི་ སངས་རྒྱས་ལུ་ ག་ཅི་ དྲི་ནི་ཡོད་རུང་ དྲིས། དྲིས་མི་ ག་ཅི་ཨིན་རུང་ ང་གིས་ ལུང་བསྟན་ཏེ་ ཁྱོད་ཀྱི་ སེམས་ དགའ་བར་ བཟོ་ནི་ཨིན།'' ཟེར་ བཀའ་གནང་ནུག།', null, '[{"point": "དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ དོན་མ་འཛོལ་བར་ སྐད་སྒྱུར་འབད་ཡོདཔ་ (མདོའི་མཚན། ཕྱག་འཚལ། ཐོས་པ་དུས་གཅིག་ན། རྒྱལ་པོའི་ཁབ། བྱ་རྒོད་ཕུང་པོའི་རི། དགེ་སློང་ ༡༢༥༠ བྱང་སེམས་ ཁྲི། བྱམས་པའི་ ཞུ་བ། བཀའ་ལན)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (བཅོམ་ལྡན་འདས་ གསོལ་ཏོ་ བཀའ་སྩལ་ཏོ་ དེ་བཞིན་གཤེགས་པ་ སོགས) རྫོང་ཁའི་ ཞེ་ས་ ཚིག་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ དང་ ཚིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྐྱབས་མགོན་དམ་པ་ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་གིས་ འགོ་དང་པ་སྐུ་མཚམས་ལོ་གསུམ་ཕྱོགས་གསུམ་གནང་སའི་དགོན་པ་འདི་ ག་ཏེ་ཨིན་ན་དང་། སྐུ་ཚེ་མཐའ་མར་ ཐུགས་དམ་འོད་གསལ་ཆོས་སྐུའི་ཏིང་ངེ་འཛིན་ལུ་བཞུགས་ས་ ག་ཏེ་ཨིན་ན་ངོས་འཛིན་འབད། (སྐུགས་ ༢)', 'འགོ་དང་པ་ སྐུ་མཚམས་ ལོ་གསུམ་ཕྱོགས་གསུམ་ ལྕགས་རི་རྡོ་རྗེ་གདན་ (ཐིམ་ཕུ) ལུ་ གནང་ནུག། སྐུ་ཚེ་མཐའ་མར་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་ (སྤུ་ན་ཁ་རྫོང) ནང་ ཐུགས་དམ་ལུ་ བཞུགས་ནུག།', null, '[{"point": "འགོ་དང་པ་ སྐུ་མཚམས་ ལོ་གསུམ་ཕྱོགས་གསུམ་ ལྕགས་རི་རྡོ་རྗེ་གདན་ (ཐིམ་ཕུ) ལུ་ གནང་ནུག། སྐུ་ཚེ་མཐའ་མར་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་ (སྤུ་ན་ཁ་རྫོང) ནང་ ཐུགས་དམ་ལུ་ བཞུགས་ནུག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དབང་འདུས་ཕོ་བྲང་རྫོང་ཁག་འོག་ལུ་ཆགས་ཡོད་པའི་ བྱིན་རླབས་ཅན་གྱི་གནས་ཆེན་ སྒང་སྟེང་དགོན་པ་འདི་ འགོ་དང་པ་བླམ་ག་གིས་ཕྱག་བཏབ་གནང་གནངམ་ཨིན་ན་དང་། ཕྱག་བཏབ་གནང་མིའི་བླམ་འདི་ གཏེར་སྟོན་པདྨ་གླིང་པ་མཆོག་གི་ ག་ཅི་ཕོགཔ་ཨིན་ན? (སྐུགས་ ༢)', 'སྒང་སྟེང་དགོན་པ་ རྒྱལ་སྲས་ པདྨ་འཕྲིན་ལས་ (སྤྱི་ལོ་ ༡༦༡༣) གིས་ ཕྱག་བཏབ་གནང་ཡི། ཁོ་ གཏེར་སྟོན་པདྨ་གླིང་པའི་ ཚ་བོ་ (བུ་གི་བུ) ཨིན།', null, '[{"point": "སྒང་སྟེང་དགོན་པ་ རྒྱལ་སྲས་ པདྨ་འཕྲིན་ལས་ (སྤྱི་ལོ་ ༡༦༡༣) གིས་ ཕྱག་བཏབ་གནང་ཡི། ཁོ་ གཏེར་སྟོན་པདྨ་གླིང་པའི་ ཚ་བོ་ (བུ་གི་བུ) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'K3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་ནང་རྫོང་ཁག་ ཁལ་གཅིག་ཡོད་པའི་ནང་ལས་ རྒེད་འོག་མང་ཤོས་ཡོད་པའི་རྫོང་ཁག་འདི་་་', null, 'མོང་སྒར་རྫོང་ཁག་ནང་ རྒེད་འོག་ ༡༧ ཡོདཔ་ལས་ རྒེད་འོག་ མང་ཤོས་ཡོད་པའི་ རྫོང་ཁག་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབང་འདུས་ཕོ་བྲང་ཨིན།', false, 1), ('B', 'མོང་སྒར་ཨིན།', true, 2), ('C', 'བསམ་རྩེ་ཨིན།', false, 3), ('D', 'བཀྲ་ཤིས་སྒང་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ལྷན་སྡེ་རྣམ་གསུམ་འདི་་་', null, 'ལྷན་སྡེ་རྣམ་གསུམ་ - འཛིན་སྐྱོང་། ཁྲིམས་བཟོ། དྲང་ཁྲིམས།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲིམས་སྲུང་དང་། སྐུ་སྲུང་། བསྟན་སྲུང་གསུམ་ཨིན།', false, 1), ('B', 'ཚོགས་འདུ་དང་། ཚོགས་སྡེ། ས་གནས་གཞུང་གསུམ་ཨིན།', false, 2), ('C', 'འཛིན་སྐྱོང་དང་། ཁྲིམས་བཟོ། དྲང་ཁྲིམས་གསུམ་ཨིན།', true, 3), ('D', 'བཙག་འཐུ་ལྷན་ཚོགས་དང་། གྲྭ་ཚང་ལྷན་ཚོགས། རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་གསུམ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལོ་ཨ་རྟག་ར་ རང་ཟླ་ ༩ པའི་ཚེས་ ༢༢ ལུ་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་སྦེ་བརྩི་སྲུང་ཞུཝ་ཨིན།', null, 'རང་ཟླ་ ༩ པའི་ ཚེས་ ༢༢ ལུ་ སངས་རྒྱས་ ལྷ་ཡུལ་ལས་ བབས་པའི་ དུས་ཆེན་ (ལྷ་བབས་དུས་ཆེན) བརྩི་སྲུང་ཞུཝ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྷ་བབས་དུས་ཆེན་གྱི་ཉིནམ་', true, 1), ('B', 'ཁྲུས་བབས་ཀྱི་ཉིནམ་', false, 2), ('C', 'ཆོས་འཁོར་དུས་ཆེན་', false, 3), ('D', 'དགུན་གྱི་ཉི་ལོག་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་མི་ཡོངས་ལུ་བཀའ་དྲིན་ཅན་གྱི་བདག་ཉིད་ ༧ དཔལ་མི་དབང་འབྲུག་རྒྱལ་ལྔ་པ་འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་མཆོག་ སྤྱི་ལོ་ ༡༩༨༠ སྤྱི་ཟླ་ ༢ པའི་སྤྱི་ཚེས་ ༢༡ ལུ་སྐུ་འཁྲུངས་ཡོདཔ་ལས་བརྟེན་ རང་ལུགས་འབྲུག་རྩིས་ཀྱི་ཐོག་ལུ་དགུང་ལོའི་རྟགས་འདི་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་སྦེ་བརྩི་བཀུར་ཞུཝ་ཨིན།', null, 'སྤྱི་ལོ་ ༡༩༨༠ (ལྕགས་སྤྲེལ་ལོ) ལུ་ སྐུ་འཁྲུངས་ཡོདཔ་ལས་ དགུང་ལོའི་རྟགས་ ལྕགས་སྤྲེལ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་ལུག་', false, 1), ('B', 'ལྕགས་སྤྲེལ་', true, 2), ('C', 'ཆུ་ཁྱི་', false, 3), ('D', 'ལྕགས་བྱ་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ལུ་ཕྱི་རྒྱལ་གྱི་དོན་གཅོད་ཡིག་ཚང་ ༡༦ ཡོད་པའི་ཁར། གཞུང་ཚབ་ཡིག་ཚང་འདི་འབད་བ་ཅིན་ ་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་བརྩིས་ཏེ་ ༣ རྐྱངམ་གཅིག་ཡོདཔ་ཨིན།', null, 'འབྲུག་ནང་ གཞུང་ཚབ་ཡིག་ཚང་ རྒྱ་གར། བྷང་ལ་དེཤ། ཀུ་ཝེཊ་ གསུམ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱ་གར་རྒྱལ་ཁབ། ཌེན་མཱཀ། སིང་ག་པོར།', false, 1), ('B', 'རྒྱ་གར་རྒྱལ་ཁབ། བྷང་ལ་དེཤ། ཀུ་ཝེཊ།', true, 2), ('C', 'རྒྱལ་གར་རྒྱལ་ཁབ། ཐཱའི་ལེནཌ། ཤྲི་ལང་ཀ།', false, 3), ('D', 'རྒྱ་གར་རྒྱལ་ཁབ། ཡུ་ཀེ། ཀུ་ཝེཊ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་ནང་ མི་སེར་ཡོངས་ལུ་བླ་ན་མེད་པའི་དྲིན་ཅན་གྱི་ཕམ་ སྤྱི་གཙུག་གི་ནོར་བུ་ ཆོས་རྒྱལ་མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་ ༧ དཔལ་འཇིགས་མེད་སེངྒེ་དབང་ཕྱུག་མཆོག་གིས་ ་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་ འབྲུག་རྒྱལ་པོའི་གསེར་ཁྲི་གུར་བཞུགས་ཏེ་ རྒྱལ་སྲིད་བསྐྱངས་གནང་ཡོདཔ་ཨིན།', null, 'མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་ སྤྱི་ལོ་ ༡༩༧༢ ལས་ ༢༠༠༦ ཚུན་ གསེར་ཁྲི་གུ་ བཞུགས་ཏེ་ རྒྱལ་སྲིད་ བསྐྱངས་གནང་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ལོ་ ༡༩༧༢ ལས་ ༢༠༠༦ ཚུན་', true, 1), ('B', 'སྤྱི་ལོ་ ༡༩༧༣ ལས་ ༢༠༠༦ ཚུན་', false, 2), ('C', 'སྤྱི་ལོ་ ༡༩༧༢ ལས་ ༢༠༠༨ ཚུན་', false, 3), ('D', 'སྤྱི་ལོ་ ༡༩༧༡ ལས་ ༢༠༠༧ ཚུན་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་རྩ་ཚན་ ༢༡ པ་ “དྲང་ཁྲིམས་ལྷན་སྡེ།” གི་ནང་གསེས་ ༦ པ་ “གོ་གནས་ཀྱི་གནས་ཡུན་འདི་ཡང་” ཟེར་བའི་འོག་ལུ་ཡོད་པའི་ དོན་ཚན་ཀ་པ་དང་འཁྲིལཔ་ད་ འབྲུག་གི་ཁྲིམས་སྤྱི་བློན་པོ་འདི་ ་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་་ ག་ཧ་མི་དེ་ལུ་གནས་ནི་ཨིནམ་སྦེ་བཀོད་ནུག།', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༡ པ་ནང་ ཁྲིམས་ཀྱི་ གོ་གནས་འདི་ ལོ་ངོ་ ལྔའམ་ སྐྱེས་ལོ་ དྲུག་ཅུ་རེ་ལྔ་ ལོན་མི་ ག་ཧ་མི་དེ་ལུ་ གནས་ནི་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper I", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་ངོ་ལྔའམ་ སྐྱེས་ལོ་དྲུག་ཅུ་རེ་ལྔ་ལོན་མི་གཉིས་ལས་', true, 1), ('B', 'ལོ་ངོ་ལྔའམ་ སྐྱེས་ལོ་དྲུག་ཅུ་ལོན་མི་གཉིས་ལས་', false, 2), ('C', 'ལོ་ངོ་བཅུའམ་ སྐྱེས་ལོ་དྲུག་ཅུ་ལོན་མི་གཉིས་ལས་', false, 3), ('D', 'ལོ་ངོ་བཅུའམ་ སྐྱེས་ལོ་དྲུག་ཅུ་རེ་ལྔ་ལོན་མི་གཉིས་ལས་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་གིས་ སྤྱི་ལོ་ ༡༦༢༩ ལུ་ བཞེངས་གནང་མི་ འབྲུག་གི་ རྫོང་དང་པ་ འདི་ ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)', 'སྲི་མདོ་ཁ་རྫོང་ (གསང་སྔགས་ཟབ་དོན་ཕོ་བྲང) ཨིན།', null, '[{"point": "སྲི་མདོ་ཁ་རྫོང་ (གསང་སྔགས་ཟབ་དོན་ཕོ་བྲང) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ནང་ རྫོང་ཁག་ ཁལ་གཅིག་ ཡོད་ས་ལས་ རྒེད་འོག་ ཡོངས་བསྡོམས་ ག་དེམ་ཅིག་ ཡོད་ག? (སྐུགས་ ༢)', 'རྒེད་འོག་ ཡོངས་བསྡོམས་ ༢༠༥ ཡོད།', null, '[{"point": "རྒེད་འོག་ ཡོངས་བསྡོམས་ ༢༠༥ ཡོད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ གངས་རི་ མཐོ་ཤོས་ཀྱི་ མིང་ ག་ཅི་ཨིན་ན་དང་ དེ་གི་ མཐོ་ཚད་ ག་དེམ་ཅིག་ཨིན་ན? (སྐུགས་ ༢)', 'གངས་དཀར་སྤུན་གསུམ་ཨིན། མཐོ་ཚད་ མི་ཊར་ ༧,༥༧༠ དེ་ཅིག་ཨིན།', null, '[{"point": "གངས་དཀར་སྤུན་གསུམ་ཨིན། མཐོ་ཚད་ མི་ཊར་ ༧,༥༧༠ དེ་ཅིག་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ མི་དབང་ ག་གིས་ གཞི་བཙུགས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༢ ལུ་ མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ (རྒྱལ་པོའི་ བཀའ་རྒྱ་ཐོག་ལས) གཞི་བཙུགས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༢ ལུ་ མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གིས་ (རྒྱལ་པོའི་ བཀའ་རྒྱ་ཐོག་ལས) གཞི་བཙུགས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ དངུལ་ཀྲམ་ (Ngultrum) འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ འགོ་བཙུགས་ཡི་ག་དང་ རྒྱལ་ཁབ་ ག་གི་ དངུལ་དང་ མཉམ་ཚད་ཨིན་ན? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༧༤ ལུ་ འགོ་བཙུགས་ཡི། རྒྱ་གར་གྱི་ དངུལ་ (Indian Rupee) དང་ མཉམ་ཚད་ཨིན།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༧༤ ལུ་ འགོ་བཙུགས་ཡི། རྒྱ་གར་གྱི་ དངུལ་ (Indian Rupee) དང་ མཉམ་ཚད་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K15', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ ལོ་ལྔའི་འཆར་གཞི་ དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ མི་དབང་ ག་གི་ སྐབས་ལུ་ འགོ་བཙུགས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༦༡ ལུ་ མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་མཆོག་གི་ སྐབས་ལུ་ འགོ་བཙུགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༦༡ ལུ་ མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་མཆོག་གི་ སྐབས་ལུ་ འགོ་བཙུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K16', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྤ་རོ་ སྐྱེར་ཆུ་ལྷ་ཁང་ ག་གིས་ བཞེངས་གནང་ཡི་ག? (སྐུགས་ ༢)', 'བོད་ཀྱི་ ཆོས་རྒྱལ་ སྲོང་བཙན་སྒམ་པོ་གིས་ (དུས་རབས་ ༧ པ་ནང) བཞེངས་གནང་ཡི།', null, '[{"point": "བོད་ཀྱི་ ཆོས་རྒྱལ་ སྲོང་བཙན་སྒམ་པོ་གིས་ (དུས་རབས་ ༧ པ་ནང) བཞེངས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K17', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K17';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྤ་རོ་ སྟག་ཚང་ལྷ་ཁང་ (སྟག་ཚང་དཔལ་ཕུག) འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ག་གིས་ བཞེངས་གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༦༩༢ ལུ་ རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ཀྱིས་ བཞེངས་གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༦༩༢ ལུ་ རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ཀྱིས་ བཞེངས་གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K18', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K18';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚེས་བཅུའི་ དུས་ཆེན་འདི་ ག་གི་ མཛད་པ་ དྲན་སྐུལ་གྱི་དོན་ལུ་ བརྩི་སྲུང་ཞུཝ་ཨིན?', null, 'ཚེས་བཅུ་འདི་ གུ་རུ་རིན་པོ་ཆེའི་ མཛད་པ་ ཚེས་བཅུའི་ དྲན་སྐུལ་གྱི་དོན་ལུ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ།', false, 1), ('B', 'གཏེར་སྟོན་པདྨ་གླིང་པ།', false, 2), ('C', 'གུ་རུ་པདྨ་འབྱུང་གནས།', true, 3), ('D', 'ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐིམ་ཕུག་ཁྲོམ་གྱི་ བར་ན་ འབབ་མི་ གཙང་པོ་འདི་ ...', null, 'ཐིམ་ཕུག་ཁྲོམ་ནང་ ཝང་ཆུ་ འབབཝ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པ་ཆུ་ཨིན།', false, 1), ('B', 'མོ་ཆུ་ཨིན།', false, 2), ('C', 'ཕོ་ཆུ་ཨིན།', false, 3), ('D', 'ཝང་ཆུ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ནང་ རྩ་ཚན་ (Articles) ག་དེམ་ཅིག་ཡོད?', null, 'རྩ་ཁྲིམས་ཆེན་མོ་ནང་ རྩ་ཚན་ ༣༥ དང་ ཟུར་སྦྲགས་ ༤ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༣༠', false, 1), ('B', '༤༠', false, 2), ('C', '༢༥', false, 3), ('D', '༣༥', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
commit;

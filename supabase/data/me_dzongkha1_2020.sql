-- ME Paper I (Dzongkha category): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ད་རེས་འཛམ་གླིང་ཡོངས་ལུ་ ཁྱབ་ཡོད་པའི་རིམས་ནད་ཀོ་ཝིཌ་-༡༩ འདི་གིས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་ལུ་ གནོད་པ་ག་དེ་སྦེ་ར་བྱུང་ཡོད་ག་དང་། ད་ལས་ཕར་རིམས་ནད་འདི་ཞི་ཞིནམ་ལས་ དཔལ་འབྱོར་སླར་གསོའི་ཐབས་ལམ་ག་དེ་སྦེ་ར་བསྒྲིག་དགོཔ་འདུག་ག་ ཁྱོད་རའི་བསམ་ཚུལ་བཀོད་ཐོག་ལས་ འཆར་སྣང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: སྤྱི་ལོ་ ༢༠༢༠ ལས་ ཀོ་ཝིཌ་-༡༩ གི་ རིམས་ནད་ འཛམ་གླིང་ ཡོངས་ལུ་ ཁྱབ་སྟེ་ འབྲུག་གི་ དཔལ་འབྱོར་ལུ་ཡང་ གནོད་པ་ སྦོམ་ ཕོག
གནོད་པ: ༡. ལྟ་བཤལ་ ཡོངས་རྫོགས་ བཀག་སྟེ་ ཟ་ཁང་ ལམ་སྟོན་པ་ སྣུམ་འཁོར་ ལག་ཤེས་ ཚོང་པ་ ཚུ་ ལཱ་མེད་ འགྱོ། ༢. ཕྱི་རྒྱལ་ལས་ ལོག་ཡོང་མི་ ཚུ་གིས་ ལཱ་མེད་ ཡར་སེང་། ༣. ཚོང་ལམ་ བཀག་སྟེ་ ནང་འདྲེན་ ཅ་ཆས་ དཀའ་ངལ་ དང་ གོང་ཚད་ ཡར་སེང་། ༤. བཟོ་སྐྲུན་ ལས་འགུལ་ ཕྱི་འགྱངས། ༥. གཞུང་གིས་ ཀི་དུ་ དང་ གསོ་བའི་ ཞབས་ཏོག་ལུ་ འཆར་དངུལ་ སྦོམ་ ཟད།
སླར་གསོ་: ༡. ནང་འཁོད་ ཐོན་སྐྱེད་ (སོ་ནམ་ སྒོ་ནོར) ཡར་དྲག་ གཏང་སྟེ་ ནང་འདྲེན་ མར་ཕབ། ༢. བཟོ་གྲྭ་ ཆུང་ཀུ་ (CSI) དང་ ཚོང་པ་ ཆུང་ཀུ་ལུ་ བུ་ལོན་ ལཱ་སླ། ༣. ལཱ་མེད་ཚུ་ལུ་ ལག་ཤེས་ སྦྱོང་བརྡར་ (བཟོ་སྐྲུན་ ད་སུང) ༤. ཨང་ཅན་ ཞབས་ཏོག་ དང་ ཚོང་འབྲེལ། ༥. ལྟ་བཤལ་ སྤུས་ཚད་ མཐོ་བ་ ཁེ་འབབ་ མཐོ་བ་ (High value, low volume) ཐོག་ ལོག་ ཁ་ཕྱེ།
མཇུག་བསྡུ: རིམས་ནད་ཀྱིས་ རང་མགོ་རང་འདྲོང་ གི་ གལ་གནད་ སྟོན་ཡོདཔ་ལས་ དཔལ་འབྱོར་ སྣ་མང་ བཟོ་དགོ།', null, '[{"point": "ཀོ་ཝིཌ་-༡༩ གི་ གནོད་པ་: ལྟ་བཤལ་ ཡོངས་རྫོགས་ བཀག ལཱ་མེད་ ཡར་སེང་ (ལྟ་བཤལ་ ཟ་ཁང་ ལས་མི་ ཕྱི་རྒྱལ་ལས་ ལོག) ཚོང་འབྲེལ་ དང་ ནང་འདྲེན་ དཀའ་ངལ། ཁེ་འབབ་ མར་ཕབ། གཞུང་གི་ འཆར་དངུལ་ ཁུར་ཚད (ཀི་དུ་ ལ་སོགས)", "marks": 4}, {"point": "སླར་གསོའི་ ཐབས་ལམ་: དཔལ་འབྱོར་ སྣ་མང་ (སོ་ནམ་ CSI ཨང་ཅན་ ཞབས་ཏོག) ནང་འཁོད་ ཐོན་སྐྱེད། ལཱ་གཡོག་ གསར་བཙུགས་ (བཟོ་སྐྲུན་ ལག་ཤེས)། ལྟ་བཤལ་ སྤུས་ཚད་ མཐོ་བ། མ་དངུལ་ བུ་ལོན་ ལཱ་སླ། རང་མགོ་རང་འདྲོང", "marks": 4}, {"point": "འབྲི་བཀོད་", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར་", "marks": 4}, {"point": "རང་གི་ བསམ་ཚུལ་ དང་ དཔེ་ ཁ་གསལ", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི་དགོ།

མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་པད་གསེར་ཁྲིའི་དྲུང་ལས་ རྒྱལ་ཁབ་ནང་ག་ནི་བ་ཁག་ཆེ་བའི་ བདེ་སྲུང་གི་ལས་རིམ་གཞི་བཙུགས་གནང་ཡོད་མི་འདི་གིས་ དང་པ་རྒྱལ་ཁབ་ཀྱི་རང་བཙན་སྲུང་སྐྱོབ་དང་ མི་སྡེ་ནང་ཞི་བདེ་རྒྱུན་སྐྱོང་གི་ལས་སྣ་ཚུ་ལུ་ ཕན་ཐོགས་ཡོད་ལུགས་དང་། དེའི་ཞོར་ཁར་ ན་གཞོན་ལཱ་གཡོག་མེད་མི་ཚུ་ལུ་ ཁེ་ཕན་འབྱུང་ཚུལ་གྱི་སྐོར་ལས་ རྒྱས་བཤད་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ སྤྱི་ལོ་ ༢༠༡༡ ལས་ རྒྱལ་ཡོངས་ བདེ་སྲུང་ (ད་སུང) གི་ ལས་རིམ་ གཞི་བཙུགས་ གནང་སྟེ་ ན་གཞོན་ ཚུ་ ཞབས་ཏོག་གི་ སེམས་ཤུགས་ ཐོག་ སྦྱོང་བརྡར་ གནང་ཡོད།
རང་བཙན་ སྲུང་སྐྱོབ་ དང་ ཞི་བདེ: ༡. ཀོ་ཝིཌ་-༡༩ གི་ སྐབས་ ས་མཐའ་ ལུ་ ཉིན་མཚན་ མེད་པར་ ལྟ་རྟོག་ འབད་ཡི། ༢. མེ་རྐྱེན་ ཆུ་ལོག་ ས་རུད་ ལ་སོགས་པའི་ ཉེན་རྐྱེན་ སྐབས་ རྒྱབ་སྐྱོར། ༣. ཁྲིམས་སྲུང་ དང་ ཚོགས་ཆེན་ (དུས་ཆེན) ཚུ་ནང་ ཞབས་ཏོག ༤. མི་སྡེ་ ནང་ མཐུན་སྒྲིལ་ དང་ རྩ་བ་གསུམ་ལུ་ དམ་ཚིག་ བརྟན།
ན་གཞོན་ ལཱ་མེད་ ཚུ་ལུ་ ཁེ་ཕན: ༡. སྒྲིག་ལམ་ དང་ ཡ་རབས་ སྤྱོད་ལམ། ༢. ལག་ཤེས་ (བཟོ་སྐྲུན་ གློག་ཐག་ ཞིང་ལཱ་ སྐྱོབ་གསོ) སྦྱོང་བརྡར། ༣. ལཱ་གཡོག་ དང་ རང་ལཱ་ གི་ གོ་སྐབས། ༤. ཞབས་ཏོག་ ཞུ་ནིའི་ སེམས་ཤུགས་ དང་ རང་ལུ་ཡིད་ཆེས།
མཇུག་བསྡུ: ལས་རིམ་འདི་ རྒྱལ་ཁབ་ཀྱི་ ཉེན་སྲུང་ དང་ ན་གཞོན་ ཚུ་གི་ མ་འོངས་ གཉིས་ཀར་ ཕན་པའི་ མཛད་པ་ ཅིག་ཨིན།', null, '[{"point": "བདེ་སྲུང་ (ད་སུང) གི་ ལས་རིམ་ ངོ་སྤྲོད་ (སྤྱི་ལོ་ ༢༠༡༡ ལས) - རང་བཙན་ སྲུང་སྐྱོབ་ དང་ ཞི་བདེ་ (རིམས་ནད་ སོ་ཁ་ སྲུང་བ། མེ་རྐྱེན་ ཆུ་ལོག་ ལ་སོགས་པའི་ ཉེན་རྐྱེན་ ཞབས་ཏོག ཁྲིམས་སྲུང་ ལུ་ རྒྱབ་སྐྱོར)", "marks": 4}, {"point": "ན་གཞོན་ ལཱ་མེད་ ཚུ་ལུ་ ཁེ་ཕན་: སྦྱོང་བརྡར་ ཡ་རབས་ སྒྲིག་ལམ། ལག་ཤེས་ (བཟོ་སྐྲུན་ ཞིང་ལཱ་ སྐྱོབ་གསོ) ལཱ་གཡོག་ གོ་སྐབས། རྩ་བ་གསུམ་ལུ་ ཞབས་ཏོག་ཞུ་ནིའི་ སེམས་ཤུགས", "marks": 4}, {"point": "འབྲི་བཀོད་", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར་", "marks": 4}, {"point": "དཔེ་ (ཀོ་ཝིཌ་ སྐབས་ ད་སུ་པ་ཚུ་གི་ ཞབས་ཏོག) ཁ་གསལ", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

སྤུ་ན་ཁ་ཁུ་རུ་ཐང་ཁྲོམ་ཁ་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༡༠༠༥༠༠༡༥༢༥ ཅན་མ་འཆང་མི་ཨཔ་རྒྱལ་མཚན་གྱིས་ ས་ཆ་སྐམ་ཞིང་ཌིས་༡༥ འབད་མི་ཅིག་ ལྷུན་རྩེ་སྐུར་སྟོད་རྒེད་འོག་ གཡུས་དུང་དཀར་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༦༠༡༠༢༠༣༤༥ ཅན་མ་འཆང་མི་ ཨམ་པདྨ་ལུ་ ས་ཆ་ཌིས་རེ་ལུ་ གོང་ཚད་དངུལ་ཀྲམ་སྟོང་ཕྲག་བཅུ་ཐམ་རེ་སྦེ་བཙོང་ཡོད་པའི་ཁར་ རིན་དངུལ་ཡོངས་བསྡོམས་ལས་ ཕྱེད་ཀ་སྔོན་བྱིན་སྦེ་སྤྲོད་ནི་དང་ ལྷག་ལུས་ཕྱེད་ཀ་འདི་ ས་ཁྲམ་སྤོ་ཚར་བའི་ཤུལ་མར་སྤྲོད་ནི་སྦེ་མོས་མཐུན་བྱུང་ཡོད་མི་གུ་ དཔང་པོ་བཙུགས་ཐོག་ལས་ ཉོ་བཙོང་གི་གན་རྒྱ་ན་རི་རི་ཅིག་བཟོ།', 'ལན་གྱི་དཔེ་ (outline)
ས་ཆ་ ཉོ་བཙོང་གི་ གན་རྒྱ།
༡. བཙོང་མི: ཨཔ་རྒྱལ་མཚན། སྤུ་ན་ཁ་ ཁུ་རུ་ཐང་ ཁྲོམ་ཁ། ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༡༠༠༥༠༠༡༥༢༥།
༢. ཉོ་མི: ཨམ་པདྨ། གཡུས་ དུང་དཀར། སྐུར་སྟོད་རྒེད་འོག ལྷུན་རྩེ། ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༦༠༡༠༢༠༣༤༥།
༣. ས་ཆ: སྐམ་ཞིང་ ཌེ་སི་མཱལ་ ༡༥ (ས་ཁྲམ་ཨང་ ......)།
༤. གོང་ཚད: ཌེ་སི་མཱལ་ རེ་ལུ་ དངུལ་ཀྲམ་ ༡༠,༠༠༠ - ཡོངས་བསྡོམས་ དངུལ་ཀྲམ་ ༡༥༠,༠༠༠ (འབུམ་ གཅིག་ དང་ ཁྲི་ ལྔ)།
༥. སྤྲོད་ཐངས: ཕྱེད་ཀ་ དངུལ་ཀྲམ་ ༧༥,༠༠༠ གན་རྒྱ་ བཟོ་བའི་ ཉིནམ་ སྔོན་བྱིན་ སྦེ་ སྤྲོད། ལྷག་ལུས་ ༧༥,༠༠༠ ས་ཁྲམ་ ཉོ་མི་གི་ མིང་ཐོག་ལུ་ སྤོ་ཚར་བའི་ ཤུལ་ལུ་ སྤྲོད།
༦. བཙོང་མི་གིས་ ས་ཁྲམ་ སྤོ་ནིའི་ ཡིག་ཆ་ ཆ་ཚང་ བཟོ་སྟེ་ རྒྱབ་སྐྱོར་ འབད་དགོ། རྩོད་རྙོག་ ཐོན་པ་ཅིན་ ཁྲིམས་ཐོག་ ཐག་གཅོད།
མཇུག: བཙོང་མི་ ཉོ་མི་ དང་ དཔང་པོའི་ མཚན་རྟགས། ཟླ་ཚེས།', null, '[{"point": "གན་རྒྱའི་ བཀོད་རྣམ་: མགོ་ཡིག ར་ཕན་གཉིས་ (བཙོང་མི་ ཨཔ་རྒྱལ་མཚན་ ༡༡༠༠༥༠༠༡༥༢༥། ཉོ་མི་ ཨམ་པདྨ་ ༡༠༦༠༡༠༢༠༣༤༥) ཁ་བྱང་", "marks": 5}, {"point": "ས་ཆ་ སྐམ་ཞིང་ ཌེ་སི་མཱལ་ ༡༥ ཌེ་སི་རེ་ལུ་ དངུལ་ཀྲམ་ ༡༠,༠༠༠ - ཡོངས་བསྡོམས་ ༡༥༠,༠༠༠། ཕྱེད་ཀ་ ༧༥,༠༠༠ སྔོན་བྱིན་ ལྷག་མ་ ༧༥,༠༠༠ ས་ཁྲམ་ སྤོ་ཚར་བའི་ ཤུལ་ལུ། ཆ་རྐྱེན།", "marks": 6}, {"point": "དཔང་པོ་ དང་ ར་ཕན་གཉིས་ཀྱི་ མཚན་རྟགས་ ཟླ་ཚེས་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

རྒྱལ་ཁབ་ནང་ ནད་མུག་འཁྲུག་རྩོད་ཞི་ནི་དང་ འབྱུང་བཞིའི་འཇིགས་པ་ཟོག་ཐབས་ལུ་དམིགས་ཏེ་ གནམ་ལོ་ལྕགས་གླང་ཟླ་༡ པའི་ཚེས་ ༡༥ ལུ་ ཐིམ་ཕུག་ཀུན་གསལ་ཕོ་བྲང་སྟོན་པ་རྡོར་གདན་མའི་སྐུ་མདུན་ལུ་ རྒྱལ་ཁབ་ཀྱི་སྐུ་རིམ་སྦོམ་ཅིག་ འགོ་འདྲེན་འཐབ་ནི་ཨིནམ་ལས་ དེ་ནང་གཞུང་དགེ་འདུན་གྲྭ་ཚང་གི་ རྡོ་རྗེ་སློབ་དཔོན་རིན་པོ་ཆེ་ ཚོགས་འགོཔ་སྦེ་ གདན་འདྲེན་ཞུ་ནིའི་དོན་ལུ་ ཁྱོད་ཀྱིས་ སློབ་དཔོན་རིན་པོ་ཆེའི་ཞབས་སར་ཕུལ་ནིའི་ སྔར་སྲོལ་ཞུ་ཡིག་ཚུལ་མཐུན་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
སྐུ་མདུན།
གཞུང་དགེ་འདུན་གྲྭ་ཚང་གི་ རྡོ་རྗེ་སློབ་དཔོན་ རིན་པོ་ཆེ་ མཆོག་གི་ ཞབས་དྲུང་ལུ།
ཞུ་དོན། རྒྱལ་ཁབ་ཀྱི་ སྐུ་རིམ་ལུ་ ཚོགས་འགོ་ སྦེ་ གདན་འདྲེན་ ཞུ་ནིའི་ ཞུ་ཡིག
རྒྱལ་ཁབ་ནང་ ནད་མུག་ འཁྲུག་རྩོད་ ཞི་ནི་ དང་ འབྱུང་བ་ བཞིའི་ འཇིགས་པ་ ཟློག་ཐབས་ལུ་ དམིགས་ཏེ་ གནམ་ལོ་ ལྕགས་གླང་ ཟླ་ ༡ པའི་ ཚེས་ ༡༥ ལུ་ ཐིམ་ཕུག་ ཀུན་གསལ་ཕོ་བྲང་ སྟོན་པ་རྡོར་གདན་མའི་ སྐུ་མདུན་ལུ་ རྒྱལ་ཁབ་ཀྱི་ སྐུ་རིམ་ སྦོམ་ཅིག་ འགོ་འདྲེན་ འཐབ་ནི་ ཨིནམ་ལས་ སློབ་དཔོན་ རིན་པོ་ཆེ་ མཆོག་ ཚོགས་འགོ་ སྦེ་ ཞབས་ཕེབས་ གནང་ ཟེར་ ཞུ་བ་ ཕུལ་ཨིན།
ཞབས་ཕེབས་ ཀྱི་ མཐུན་རྐྱེན་ ཡོད་ཚད་ ང་བཅས་ཀྱིས་ བཅའ་སྒྲིག་ ཞུ་ནི་ཨིན།
ཞུ་མི། (མིང་ ལས་ཁུངས) མཚན་རྟགས། ཟླ་ཚེས། ......', null, '[{"point": "སྔར་སྲོལ་ ཞུ་ཡིག་གི་ བཀོད་རྣམ་: སྐུ་མདུན། རྡོ་རྗེ་སློབ་དཔོན་ རིན་པོ་ཆེ་ མཆོག ཞེ་ས་ཅན་གྱི་ མགོ་བརྗོད་ (ཕྱག་འཚལ)", "marks": 5}, {"point": "ཞུ་དོན་ - ནད་མུག་ འཁྲུག་རྩོད་ ཞི་ནི་ དང་ འབྱུང་བཞིའི་ འཇིགས་པ་ ཟློག་ནིའི་ སྐུ་རིམ། ཚེས་ (ལྕགས་གླང་ ཟླ་ ༡ ཚེས་ ༡༥) ས་གནས་ (ཀུན་གསལ་ཕོ་བྲང་ སྟོན་པ་རྡོར་གདན་མ) ཚོགས་འགོ་ སྦེ་ གདན་འདྲེན།", "marks": 6}, {"point": "ཞེ་ས་ ཚིག་ ཀྲིག་ཀྲི་ མཇུག་ ཞུ་མི་ མཚན་རྟགས་ ཟླ་ཚེས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་རྐྱབ། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣)

ཡི་གུའི་སྐྱེ་གནས་དང་སྒྲ་གདངས་ཀྱི་ལོ་རྒྱུས།
༉ དང་པ་ཡི་གུའི་སྐྱེ་གནས་ཟེར་མི་འདི་ འཛམ་བུ་གླིང་གི་སྐད་ཡིག་ག་ཅི་ར་ཨིན་རུང་ དེའི་དབངས་དང་གསལ་བྱེད་ཀྱི་ཡི་གུ་རང་རང་སོ་སོའི་ སྐྱེ་སའི་གནས་དང་། ཡང་ན་འཐོན་ས་དང་འབྱུང་སའི་ས་གོ་འདི་ལུ་སླབ་ཨིན། དེ་འབད་ནི་འདི་གིས་འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་རྫོང་ཁ་ལུ་ཡང་ དབངས་གསལ་གྱི་ཡི་གུ་རེ་རེ་བཞིན་དུ་ལུ་ སྐྱེ་གནས་བྱེད་རྩོལ་རེ་རེ་ཡོདཔ་ཨིན། རྫོང་ཁའི་ཡི་གུའི་སྐྱེ་གནས་ལུ་ ཁོག་པ་དང། མགྲིན་པ། རྐན། ལྕེ། སྣ། སྤྱི་བོ། སོ། མཆུ་བརྩིས་ཏེ་སྐྱེས་གནས་བརྒྱད་ཡོད། དེ་ཡང་ དག་ཡིག་སྨྲ་སྒོ་མཚོན་ཆ་ལས། ཁོག་པ་མགྲིན་པ་རྐན་དང་ལྕེ། །སྣ་དང་སྤྱི་བོ་སོ་དང་མཆུ། །ཟེར་གསུངས་བཞག་ནུག དབངས་གསལ་གྱི་ཡི་གུ་ཚུའི་སྐྱེ་གནས་ རེ་རེ་བཞིན་དུ་བཤདཔ་ད་ ཁོག་པ་འདི་ཐད་ཀར་དུ་ཡི་གུ་དེ་དང་དེའི་སྐྱེ་གནས་ཨིན་ཟེར་ དམིགས་བསལ་སྦེ་བཤད་ནི་མེད་རུང་ སྐྱེ་གནས་ཀྱི་གྲངས་སུ་བརྩི་དགོ་པའི་དོན་དག་འདི་ མགྲིན་པ་ལས་བྱུང་མིའི་ཡི་གུ་ཚུ་ག་ར་ ཁོག་པ་ལུ་ལྟོས་དགོ་པའི་ཁར་སྐྱེ་གནས་གཞན་ཚུ་ལས་བྱུང་མིའི་ཡི་གུ་ཚུ་ཡང་ མགྲིན་པ་ལུ་ལྟོས་དགོཔ་ད་ མཐར་ཐུག་ལུ་ཡི་གུ་ག་ར་ དངོས་དང་བརྒྱུད་པའི་སྒོ་ལས་ ཁོག་པ་ལུ་ལྟོས་དགོཔ་ལས་ ཁོག་པ་འདི་སྐྱེ་གནས་ཀྱི་གྲངས་སུ་རྩིཝ་ཨིན། ཡི་གུའི་སྐྱེ་གནས་བཤད་པའི་སྐབས་ལུ་ གཙོ་ཆེ་བའི་སྒོ་ལས་སྦེ་ ཡི་གུ་དེའི་སྐྱེ་གནས་དེ་ཨིན་ཟེར་བཤདཔ་མ་གཏོགས་ སྤྱིར་བཏང་ཡི་གུ་གཅིག་སྐྱེ་བ་ལུ་ སྐྱེ་གནས་ག་ར་དང་འབྲེལ་བ་དུམ་གྲ་རེ་ཡོད་ར་ཡོད། དེ་འབད་ནི་འདི་གིས་ ཡི་གུ་གཅིག་ལེགས་ཤོམ་སྦེ་སྐྱེ་ནི་ལུ་སྐྱེ་གནས་གཙོ་བོ་ཅིག་ངོས་འཛིན་འབད་དགོ་པའི་ཁར་ སྐྱེ་གནས་གཞན་མི་ཚུ་ཡང་ངེས་པར་དུ་ཆ་ཚངམ་སྦེ་དགོ། ཡི་གུ་རེ་རེ་བཞིན་དུའི་སྐྱེ་གནས་མ་ཤེས་པ་ཅིན་ ཁ་ལས་ཡི་གུའི་རྗོད་སྒྲ་ཚུ་ཕྱི་འགྱུར་སྦེ་འཐོནམ་ཨིན། རྗོད་སྒྲ་ཕྱི་འགྱུར་སྦེ་སླབ་པའི་བསྒང་ལས་ མིང་ཚིག་ བ་ཚིག་ ཁྱད་ཚིག་ དབྱེ་ཚིག་ལ་སོགས་པའི་ཚིག་ཚུ་ཕྱི་འགྱུར་སྦེ་འཐོན། དེ་ཚུ་ཕྱི་འགྱུར་སྦེ་འཐོན་པའི་བསྒང་ལས་ རྗོད་ཚིག་ཕྱི་འགྱུར་སྦེ་འགྱོ། རྗོད་ཚིག་ཕྱི་འགྱུར་འགྱོ་བའི་བསྒང་ལས་ གོ་བ་བར་ལོག་ཞུགས་ཏེ་ གཅིག་གིས་གཅིག་ལུ་གོ་བར་འཕྲོད་མ་ཚུགས་པའི་དཀའ་ངལ་ཚུ་བྱུངམ་ཨིན། ས་སྐྱ་བསོད་ནམས་རྩེ་མོའི་ཞལ་ལས། གང་གིས་ཡི་གེའི་བྱེ་བྲག་དང་། །དབྱེ་བསྡུ་འབྱུང་གནས་མི་ཤེས་པར། །སྒྲ་ཀློག་རྗོད་པ་མཁས་མ་ཡིན། །དོན་ཀྱང་རྣམ་པར་འཁྲུལ་བར་འགྱུར། །ཞེས་དང་། གང་གིས་འབྱུང་གནས་མི་ཤེས་པས། །ལོག་པར་སྨྲ་བ་དུ་མ་མཐོང་། །ཟེར་གསུངས་གནང་ནུགགཉིས་པ་ཡི་གུའི་སྒྲ་གདངས་ཟེར་མི་འདི་ ཁ་ལས་དབངས་གསལ་གྱི་ཡི་གུ་རྗོད་པའི་སྐབས་སུ་ ཡི་གུ་རང་སོའི་སྐྱེས་གནས་དང་བསྟུན་ཏེ་འཐོན་པའི་ སྒྲའི་དྲག་ཞན་དང་གདངས་ཀྱི་འགྱུར་ཁུག་ཚུ་ལུ་སླབ་ཨིན། རྫོང་ཁའི་རྗོད་སྒྲ་སླབ་ཐངས་ངོ་མ་ཤེས་དགོ་པ་ཅིན་ རྫོང་ཡིག་དབངས་དང་གསལ་བྱེད་རེ་རེ་བཞིན་དུའི་ སྐྱེས་གནས་དང་མཐུན་པའི་སྒྲ་གདངས་ཤེས་དགོཔ་འདི་ ག་ནི་བ་ཁག་ཆེཝ་ཨིན། རྫོང་ཁ་འདི་འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་ཅིག་ཨིནམ་ལས་ དེའི་རྗོད་སྒྲ་སླབ་ཐངས་ཚུ་ དང་ཕུ་ལས་ང་བཅས་རའི་ཕམ་བཟངཔོ་ཚུ་གི་སླབ་སྲོལ་ག་ཡོད་མི་འདི་ ད་ལྟོ་ང་བཅས་ཀྱིས་ དེ་ཚུ་ཐུན་མོང་མ་ཡིན་པའི་ཁྱད་ཆོས་ཅིག་སྦེ་བརྩིས་ཏེ་ བདག་འཛིན་འཐབ་སྟེ་རྒྱུན་སྐྱོང་འབད་དགོཔ་ཨིན། ཨིན་རུང་ འབྲུག་མི་ལ་ལུ་ཅིག་གིས་ རྫོང་ཁའི་ཡི་གུ་ལྷག་ཐངས་དང་སླབ་ཐངས་ཀྱི་རྗོད་སྒྲ་ཚུ་ རང་གི་སླབ་ཐངས་ངོ་མ་རྒྱབ་ཁར་བསྐྱུར་ཏེ་ རོགས་རྒྱལ་ཁབ་གཞན་དང་མི་རིགས་གཞན་གྱི་སླབ་ཐངས་ ལད་སྲོལ་རྐྱབ་སྟེ་སླབ་ནི་དང་ ཡང་ན་རང་གི་ཡུལ་སྐད་སླབ་ཐངས་ཀྱི་རྗོད་སྒྲ་གུ་སར་ཏེ་སླབ་ནི་འདི་ འཛོལ་བ་སྦོམ་ཅིག་སྦེ་མཐོངམ་མས། དེ་འབད་ནི་འདི་གིས་ དུས་ནམ་ར་འབད་རུང་ ཡི་གུའི་སྐྱེས་གནས་དང་མཐུན་པའི་སྒྲ་གདངས། སྒྲ་གདངས་དང་མཐུན་པའི་རྗོད་སྒྲ་སླབ་ཐངས་ཚུ་ ལྷབ་སྦྱང་མ་འབད་བར་ རང་གི་མནོ་ཐངས་གུ་བཀལ་ཏེ་ ག་ཚུད་གུ་ཚུད་སྦེ་སླབ་པ་ཅིན་ རྒྱལ་ཡོངས་སྐད་ཡིག་རྫོང་ཁ་མ་དགཔ་སྦེ་འགྱོཝ་ཨིན། དེ་བཟུམ་སྦེ་ མིང་གཞི་རྐྱང་པའི་རྗོད་སྒྲ་སླབ་ཐངས་དང་། སྔོན་འཇུག་རྗེས་འཇུག་ཞུགས་པའི་རྗོད་སྒྲ་སླབ་ཐངས། མགོ་ཅན་འདོགས་ཅན་སར་བའི་རྗོད་སྒྲ་སླབ་ཐངས། དབངས་གསལ་གཅིག་ཏུ་འདུས་པའི་རྗོད་སྒྲ་སླབ་ཐངས་ཚུ་ཡང་ ཁྱད་པར་ཕྱེ་སྟེ་སླབ་དགོཔ་ལེ་ཤ་ར་ཡོདཔ་ཨིན། ནམ་ར་འབད་རུང་ རང་གིས་ལེགས་ཤོམ་སྦེ་དབྱེ་བ་དཔྱད་དེ་ མ་ལྷབ་དང་མ་ཤེས་པའི་རྒྱུ་མཚན་ཚུ་ལུ་ ཁ་ནང་ན་ལོག་སྟེ་ མནོ་བསམ་མ་བཏང་པར་ ཡི་གུའི་སྐྱེ་གནས་བྱེད་རྩོལ་གྱི་ལམ་ལུགས་དང་འགལ་བའི་ ཁུངས་མེད་ལུང་མེད་ཀྱི་ཉག་ཉོག་ལེ་ཤ་བཀོད་ཐོག་ལས་ མི་འབོར་ཉུང་བའི་རྒྱལ་ཁབ་ཆུང་ཀུ་ཅིག་ནང་ རེ་རེ་གིས་རྫོང་ཁ་སླབ་སྲོལ་མ་འདྲཝ་རེ་བཟོ་སྟེ་སྡོད་པ་ཅིན་ ང་བཅས་རའི་རྒྱལ་ཡོངས་སྐད་ཡིག་འདི་ལུ་ རྗོད་སྒྲ་དང་ཚིག་གཞི་ལག་ལེན་འཐབ་ཐངས་ཚུ་ གཅིག་མཚུངས་གང་ཡང་མེདཔ་སྦེ་ཐལ་ཞིནམ་ལས་ མཐར་ཐུག་ལུ་དང་ཕུ་ལས་ཡོད་པའི་ སྒྲ་རིག་པའི་གཞུང་དང་མཐུན་པའི་ ཁྱད་ཆོས་ཅན་གྱི་ངག་གཤིས་ངོ་མ་འདི་ རྩ་ཡལ་ཏེ་ ག་མེད་གུ་མེད་ཀྱི་སྐད་ཡིག་ཟུར་ཆག་གསརཔ་ཅིག་ ལོགས་སུ་སྦེ་དར་ཁྱབ་འགྱོ་ནིའི་ཉེན་ཁ་སྦོམ་ཡོད། དེ་ཡང་རྗེ་བཙུན་བསོད་ནམས་རྩེ་མོས། དེ་ལ་རང་གི་ཡུལ་གྱི་སྐད། །མ་དག་པ་ཡི་ནོར་བ་མཐོང། །ཞེས་དང་། མདོར་ན་སྒྲ་ཡི་འབྱུང་གནས་ལས། །འགལ་འདུའི་ཡི་གེ་བཀླག་པར་དཀའ། །ཟེར་གསུངས་ཡོདཔ་ཨིན་ནོ།།

༡༽ ཡི་གུ་གཅིག་ལེགས་ཤོམ་སྦེ་སྐྱེ་ནི་ལུ་ སྐྱེ་གནས་ག་དེ་སྦེ་དགོ་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'ཡི་གུ་ གཅིག་ ལེགས་ཤོམ་སྦེ་ སྐྱེ་ནི་ལུ་ སྐྱེ་གནས་ གཙོ་བོ་ ཅིག་ ངོས་འཛིན་ འབད་དགོ་པའི་ཁར་ སྐྱེ་གནས་ གཞན་མི་ཚུ་ཡང་ ངེས་པར་དུ་ ཆ་ཚངམ་སྦེ་ དགོ་ཟེར་ བཀོད་ནུག།', null, '[{"point": "སྐྱེ་གནས་ གཙོ་བོ་ཅིག་ ངོས་འཛིན་ འབད་དགོ་པའི་ཁར་ སྐྱེ་གནས་ གཞན་མི་ཚུ་ཡང་ ངེས་པར་དུ་ ཆ་ཚང་མ་སྦེ་ དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2020b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ རྫོང་ཁའི་རྗོད་སྒྲ་སླབ་ཐངས་ངོ་མ་ཧ་གོ་དགོ་པ་ཅིན་ ག་ཅི་ཤེས་དགོཔ་གལ་ཆེཝ་ཨིན་ན་དང་། ག་གིས་ག་ཅི་སླབ་སྲོལ་ཡོད་མི་འདི་ རྒྱུན་སྐྱོང་འབད་དགོཔ་སྨོ? (སྐུགས་ ༣)', 'རྫོང་ཁའི་ རྗོད་སྒྲ་ སླབ་ཐངས་ ངོ་མ་ ཧ་གོ་ནི་ལུ་ དབྱངས་དང་ གསལ་བྱེད་ རེ་རེའི་ སྐྱེ་གནས་ དང་ མཐུན་པའི་ སྒྲ་གདངས་ ཤེས་དགོཔ་ གལ་ཆེ། དང་ཕུ་ལས་ ང་བཅས་རའི་ ཕམ་བཟངཔོ་ ཚུ་གི་ སླབ་སྲོལ་ ཡོད་མི་འདི་ ཐུན་མོང་མ་ཡིན་པའི་ ཁྱད་ཆོས་ སྦེ་ བདག་འཛིན་ འཐབ་སྟེ་ རྒྱུན་སྐྱོང་ འབད་དགོཔ་ཨིན།', null, '[{"point": "ཡི་གུ་ (དབྱངས་གསལ) རེ་རེའི་ སྐྱེ་གནས་ དང་ མཐུན་པའི་ སྒྲ་གདངས་ ཤེས་དགོ། ཕམ་བཟངཔོ་ཚུ་གི་ སླབ་སྲོལ་ རྒྱུན་སྐྱོང་ འབད་དགོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2020b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ རྫོང་ཁའི་ཡི་གུ་ལུ་ སྐྱེ་གནས་ག་དེམ་ཅིག་ཡོད་ག་དང་། ཁོག་པ་འདི་སྐྱེ་གནས་ཀྱི་གྲངས་སུ་ བརྩི་དགོ་པའི་གནད་དོན་ག་ཅི་སྨོ? (སྐུགས་ ༣)', 'སྐྱེ་གནས་ བརྒྱད་ ཡོད་ - ཁོག་པ། མགྲིན་པ། རྐན། ལྕེ། སྣ། སྤྱི་བོ། སོ། མཆུ། ཁོག་པ་ སྐྱེ་གནས་ཀྱི་ གྲངས་སུ་ བརྩིཝ་ཨིན་ ཟེར་ཟེར་བ་ཅིན་ མགྲིན་པ་ལས་ བྱུང་མི་ ཡི་གུ་ ཚུ་ ཁོག་པ་ལུ་ ལྟོས་ཡོདཔ་ དང་ སྐྱེ་གནས་ གཞན་ལས་ བྱུང་མི་ཚུ་ཡང་ མགྲིན་པ་ལུ་ ལྟོས་ཏེ་ མཐར་ཐུག་ ཡི་གུ་ ག་ར་ དངོས་དང་ བརྒྱུད་པའི་ སྒོ་ལས་ ཁོག་པ་ལུ་ ལྟོས་དགོཔ་ལས་ ཨིན།', null, '[{"point": "སྐྱེ་གནས་ བརྒྱད་ (ཁོག་པ་ མགྲིན་པ་ རྐན་ ལྕེ་ སྣ་ སྤྱི་བོ་ སོ་ མཆུ) - མགྲིན་པ་ལས་ བྱུང་མི་ ཁོག་པ་ལུ་ ལྟོས་ ཡི་གུ་ ག་ར་ དངོས་བརྒྱུད་ ཁོག་པ་ལུ་ ལྟོས་དགོཔ་ལས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2020b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ རེ་རེ་གིས་རྫོང་ཁ་སླབ་སྲོལ་མ་འདྲཝ་རེ་བཟོ་སྟེ་སྡོད་པ་ཅིན་ མཐར་ཐུག་ལུ་ག་ཅི་ རྩ་ཡལ་ཏེ་ག་ཅི་དར་ཁྱབ་འགྱོ་ནིའི་ ཉེན་ཁ་སྦོམ་ཡོད་ཟེར་བཀོད་ནུག? (སྐུགས་ ༣)', 'རེ་རེ་གིས་ སླབ་སྲོལ་ མ་འདྲཝ་ བཟོ་སྟེ་ སྡོད་པ་ཅིན་ མཐར་ཐུག་ལུ་ དང་ཕུ་ལས་ ཡོད་པའི་ སྒྲ་རིག་པའི་ གཞུང་ དང་ མཐུན་པའི་ ཁྱད་ཆོས་ཅན་གྱི་ ངག་གཤིས་ ངོ་མ་ རྩ་ཡལ་ཏེ་ ག་མེད་གུ་མེད་ཀྱི་ སྐད་ཡིག་ ཟུར་ཆག་ གསརཔ་ཅིག་ ལོགས་སུ་ དར་ཁྱབ་ འགྱོ་ནིའི་ ཉེན་ཁ་ ཡོད།', null, '[{"point": "སྒྲ་རིག་པའི་ གཞུང་ དང་ མཐུན་པའི་ ཁྱད་ཆོས་ཅན་གྱི་ ངག་གཤིས་ ངོ་མ་ རྩ་ཡལ་ཏེ་ ག་མེད་གུ་མེད་ཀྱི་ སྐད་ཡིག་ ཟུར་ཆག་ གསརཔ་ ཅིག་ དར་ཁྱབ་ འགྱོ་ནི།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2020b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཡི་གུ་རེ་རེ་བཞིན་དུའི་ སྐྱེ་གནས་མ་ཤེས་པའི་ཉེས་སྐྱོན་ཡོད་ལུགས་ ལུང་དྲང་གི་ཐོག་ལས་གསུངས་ཡོད་མི་འདི་ ག་འདི་ཨིན་ན་བཀོད་ཞིནམ་ལས་ དེ་ལུ་གོ་དོན་དང་མཐུན་པའི་འགྲེལ་བཤད་ཐུང་ཀུ་ཅིག་བྲིས། (སྐུགས་ ༣)', 'ས་སྐྱ་ བསོད་ནམས་རྩེ་མོའི་ ཞལ་ལས་ ''གང་གིས་ཡི་གེའི་བྱེ་བྲག་དང་། །དབྱེ་བསྡུ་འབྱུང་གནས་མི་ཤེས་པར། །སྒྲ་ཀློག་རྗོད་པ་མཁས་མ་ཡིན། །དོན་ཀྱང་རྣམ་པར་འཁྲུལ་བར་འགྱུར།'' ཟེར་ གསུངས། འགྲེལ་བཤད - ཡི་གུའི་ ཁྱད་པར་ དབྱེ་བསྡུ་ དང་ སྐྱེ་གནས་ མ་ཤེས་པ་ཅིན་ ཀློག་ནི་ དང་ སླབ་ནི་ ལུ་ མཁས་མི་ཚུགས་པའི་ཁར་ ཚིག་གི་ དོན་ཡང་ འཛོལ་ཏེ་ གོ་བ་ ལོག་འགྱོཝ་ཨིན། (ཡང་ན་ ''གང་གིས་འབྱུང་གནས་མི་ཤེས་པས། །ལོག་པར་སྨྲ་བ་དུ་མ་མཐོང་།'')', null, '[{"point": "ས་སྐྱ་ བསོད་ནམས་རྩེ་མོའི་ ཞལ་ལས་ ''གང་གིས་ཡི་གེའི་བྱེ་བྲག་དང་། །དབྱེ་བསྡུ་འབྱུང་གནས་མི་ཤེས་པར། །སྒྲ་ཀློག་རྗོད་པ་མཁས་མ་ཡིན། །དོན་ཀྱང་རྣམ་པར་འཁྲུལ་བར་འགྱུར།'' + གོ་དོན་ ཐུང་ཀུ་ ཚུལ་མཐུན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2020b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ ཕམ་དང་སེམས་ཅན་ལུ་བྱམས་སྙིང་རྗེ་སྒོམ་ཐངས་འདི་ རྫོང་ཁ་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

༆བྱམས་སྙིང་རྗེ་བསྒོམ་དགོས་ཏེ། དེའང་ཐོག་མར་རང་གི་རྩ་བའི་མ་མདུན་དུ་མཆིས་པར་དམིགས། འདིས་བདག་ལྟོ་ན་གནས་པ་ནས་བཟུང་སྟེ་འབད་རྩོལ་ཆེན་པོས་བསྐྱངས། མོ་རང་ན་ཚ་འཁྱག་ལྟོགས་ཐམས་ཅད་བསྟན། ཟས་གོས་སྟེར། མི་གཙང་བ་ཕྱིས། བཟང་པོ་བསླབ། ངན་པ་ལས་བཟློག་པས་ད་ལྟ་སངས་རྒྱས་ཀྱི་བསྟན་པ་དང་མཇལ་ཞིང་ཆོས་སྒྲུབ་ཏུ་ཡོད་པས་ཤིན་ཏུ་དྲིན་ཆེ། ཚེ་འདིར་ཁོ་ནར་མ་ཟད་ཚེ་རབས་དཔག་ཏུ་མེད་པ་རྣམས་སུའང་དེ་ཁོ་ན་ལྟར་བྱས་ནས། བདག་གི་དོན་བྱས་པས་འདི་རང་འཁོར་བར་འཁྱམས་ཤིང་སྡུག་བསྔལ་སྣ་ཚོགས་མྱོང་བ་སྙིང་རྗེ་སྙམ་པ་དྲག་ཏུ་བསྒོམ། དེ་ནས་ཁ་ཙམ་མིན་པའི་སྙིང་རྗེ་སྐྱེས་ཤིང་འབྱོངས་ནས་རིམ་པར་རྒྱ་ཇེ་ཆེ་ལ་བསླབ་སྟེ། སེམས་ཅན་ཐམས་ཅད་རྩ་བའི་མ་དེ་ཇི་ལྟ་བ་བཞིན་ཏུ་ཐོག་མ་མེད་པ་ནས་མར་མ་གྱུར་པ་གཅིག་ཀྱང་མེད་ཕན་མ་བཏགས་པ་མེད་སྙམས་པས། ཐོག་མར་སྐྱེ་སླ་བ་མཛའ་བཤེས་གཉེན་འདུན། སྡུག་བསྔལ་ཤིན་ཏུ་ཆེ་བའི་ངན་སོང་གསུམ། ཉམ་ཐག་པའི་མི། ཚེ་འདིར་སྐྱིད་ཀྱང་ཤི་མ་ཐག་དམྱལ་བར་ཆས་པའི་སྡིག་པོ་ཆེ་རྣམས་ལ་བསྒོམ། དེ་འབྱོངས་ནས་སྐྱེ་དཀའ་བ་གནོད་བྱེད་དགྲ་དང་གདོན་སོགས་ལ་བསྒོམ། དེ་ནས་སེམས་ཅན་ཡོད་དོ་ཅོག་ལ་བསྒོམ། བདག་གི་ཕ་མ་མི་འདོད་བཞིན་ཏུ་སྡུག་བསྔལ་སྣ་ཚོགས་མྱོང་བ་མ་ཟད་སྡུག་བསྔལ་གྱི་རྒྱུ་ཁམ་པོ་ཆེ་ལ་ལོངས་སྤྱོད་པ་འདི་རྣམས་སྙིང་རེ་རྗེ། ཅི་ཚུག་བྱ། ད་ནི་ངས་ཀྱང་འདི་རྣམས་ཀྱི་དྲིན་ལན་བསབ་པའི་ཕྱིར་དུ་གནོད་པ་བསལ། ཁོང་རྣམས་ག་ན་བ་དེར་ལྷགས་ནས་སྲི་ཞུའི་སྒོ་ནས་བདེ་བ་དང་སྐྱིད་པ་བྱས་ནས་ཕན་གདགས་པར་བྱའོ་སྙམ་པའི་བློ་བསྟན་མི་བཟོད་པ་ཙམ་དུ་སྦྱོང་ངོ༌།།', 'ལན་གྱི་དཔེ།
བྱམས་པ་ དང་ སྙིང་རྗེ་ སྒོམ་དགོ། དེ་ཡང་ དང་པ་ རང་གི་ ཨམ་ ཁོ་ར་ མདུན་ལུ་ ཡོདཔ་སྦེ་ དམིགས། ཨམ་འདི་གིས་ ང་ ལྟོ་ནང་ ཡོད་པའི་ བསྒང་ལས་ འབད་རྩོལ་ ཆེ་ཏོག་ཏོ་གིས་ གསོ་སྐྱོང་ འབད་ཡི། མོ་རང་ ན་ཚ་ དང་ གྲང་ ལྟོགས་ ག་ར་ བཟོད་དེ་ བཟའ་ཆས་ དང་ གྱོན་ཆས་ བྱིན། མི་གཙང་བ་ ཕྱིས། ལེགས་པ་ བསླབ། ངན་པ་ལས་ བཀག་པ་ལས་བརྟེན་ ད་ལྟ་ སངས་རྒྱས་ཀྱི་ བསྟན་པ་ དང་ མཇལ་ཏེ་ ཆོས་ བསྒྲུབ་ཚུགས་པར་ ཡོདཔ་ལས་ དྲིན་ ཆེ་ཏོག་ཏོ་ཨིན། ཚེ་འདི་ རྐྱངམ་ཅིག་ མེན་པར་ ཚེ་རབས་ གྱངས་ཁ་ མེད་པ་ ཚུ་ནང་ཡང་ དེ་བཟུམ་སྦེ་ ང་གི་ དོན་ འབད་དེ་ ཨམ་ ཁོ་ར་ འཁོར་བ་ནང་ འཁྱམས་ཏེ་ སྡུག་བསྔལ་ སྣ་ཚོགས་ མྱོང་དོ་ཡོདཔ་ སྙིང་རྗེ་ ཟེར་ དྲག་ཏུ་ སྒོམ།
དེ་ལས་ ཁ་ཙམ་ མེན་པའི་ སྙིང་རྗེ་ སྐྱེས་ཏེ་ འབྱོངས་ཞིནམ་ལས་ རིམ་བཞིན་ རྒྱ་ ཆེར་ བཏང་སྟེ་ སྒོམ། སེམས་ཅན་ ག་ར་ ཡང་ རང་གི་ ཨམ་ བཟུམ་སྦེ་ ཐོག་མ་ མེད་པ་ལས་ ང་གི་ ཨམ་ མ་འབད་མི་ གཅིག་ཡང་ མེད། ཕན་ མ་བཏགས་མི་ ཡང་ མེད་ ཟེར་ བསམས་ཏེ་ - དང་པ་ སྐྱེ་ སླ་བ་ ཆ་རོགས་ ཉེ་ཚན། སྡུག་བསྔལ་ ཆེ་ཏོག་ཏོ་ ཡོད་པའི་ ངན་སོང་ གསུམ། ཉམ་ཐག་པའི་ མི། ཚེ་འདི་ལུ་ སྐྱིད་རུང་ ཤི་ཞིནམ་ལས་ དམྱལ་བར་ འགྱོ་ནི་ཡོད་པའི་ སྡིག་ཅན་ ཚུ་ལུ་ སྒོམ། དེ་ འབྱོངས་ཞིནམ་ལས་ སྐྱེ་ དཀའ་བའི་ གནོད་བྱེད་ དགྲ་ དང་ གདོན་ ཚུ་ལུ་ སྒོམ།
དེ་ལས་ སེམས་ཅན་ ཡོད་ཚད་ ག་ར་ལུ་ སྒོམ། ང་གི་ ཕམ་ ཚུ་ མི་འདོད་བཞིན་དུ་ སྡུག་བསྔལ་ སྣ་ཚོགས་ མྱོང་དོ་ཡོདཔ་ མ་ཚད་ སྡུག་བསྔལ་གྱི་ རྒྱུ་ ཁ་ན་མ་ཐོ་བ་ (མི་དགེ་བ) ལུ་ ལོངས་སྤྱོད་ འབད་དོ་ཡོདཔ་ སྙིང་རྗེ་ ཆེ། ག་ཅི་ འབད་ཚུགས་ག ད་ ང་གིས་ཡང་ ཁོང་ཚུ་གི་ དྲིན་ལན་ འཇལ་ནིའི་དོན་ལུ་ གནོད་པ་ སེལ་ཏེ་ ཁོང་ ག་ཏེ་ ཡོད་སར་ འགྱོ་སྟེ་ གུས་ཞབས་ཀྱི་ སྒོ་ལས་ བདེ་སྐྱིད་ བྱིན་ཏེ་ ཕན་ཐོགས་ སྒྲུབ་ནི་ཨིན་ ཟེར་ བསམ་པའི་ བློ་ བཟོད་མ་ཚུགས་ཚུན་ཚོད་ སྦྱོང་ནི་ཨིན།', null, '[{"point": "དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ དོན་མ་འཛོལ་བར་ (ཨམ་གྱི་ དྲིན་ - སྐྱངས། སྡུག་བསྔལ་ བསྟན། ཟས་གོས། བསླབ་བྱ། སྙིང་རྗེ་ བསྒོམ། རིམ་པར་ རྒྱ་ཆེ་ - མཛའ་བཤེས། ངན་སོང། ཉམ་ཐག སྡིག་ཅན། དགྲ་གདོན། སེམས་ཅན་ ཡོད་ཚད། དྲིན་ལན་ བསབ་པ)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (བྱམས་སྙིང་རྗེ་ ངན་སོང་ སྡིག་པོ་ཆེ་ ལ་སོགས) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Font repaired using the page image (last word read as སྦྱོང་ངོ): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་འདི་ ཧེ་མ་ཁ་འཐོར་གྱི་མོན་ཡུལ་ དུས་རྒྱུན་ཟིང་འཁྲུག་གི་རྦ་ལང་འཁྲུགས་ཏེ་ མི་སེར་དཀའ་སྡུག་གི་ངང་ལུ་སྡོདཔ་ད་ ཆོས་སྲིད་གཅིག་སྒྲིལ་གྱི་འཛིན་སྐྱོང་ལམ་ལུགས་བཙུགས་ཞིནམ་ལས་ རྒྱལ་ཁབ་རང་བཙན་གྱི་རྨང་གཞི་འགོ་དང་པ་བཙུགས་གནང་མི་འདི་ ག་ཨིན་ན་དང་དེའི་ཡབ་དང་ཡུམ་གྱི་མཚན་བཀོད། (སྐུགས་ ༢)', 'ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ ཨིན། ཡབ་ མི་ཕམ་ བསྟན་པའི་ཉི་མ་ དང་ ཡུམ་ བསོད་ནམས་དཔལ་གྱི་བུ་ཁྲིད་ (ཡང་ན་ བསོད་ནམས་དཔལ་འཛོམས)།', null, '[{"point": "ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ ཨིན། ཡབ་ མི་ཕམ་ བསྟན་པའི་ཉི་མ་ དང་ ཡུམ་ བསོད་ནམས་དཔལ་གྱི་བུ་ཁྲིད་ (ཡང་ན་ བསོད་ནམས་དཔལ་འཛོམས)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྤྱི་ལོ་ ༡༩༡༠ ལུ་ཨིང་གཞུང་གི་སྐུ་ཚབ་ སཱར་ཅཱར་ལིས་བྷེལ་ཟེར་མི་འདི་ འབྲུག་རྒྱལ་ཁབ་ནང་བྱོན་ཞིནམ་ལས་ འབྲུག་གིས་ཕྱི་རྒྱལ་ཁབ་དང་གཅིག་ཁར་ གཞུང་འབྲེལ་གྱི་ཆིངས་ཡིག་འགོ་དང་པ་བཞེངས་ཏེ་ ཕྱག་རྟགས་བཀོད་གནང་སའི་ས་གོ་འདི་ག་ཏེ་ཨིན་ན? (སྐུགས་ ༢)', 'སྤུ་ན་ཁ་ (སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང) ལུ་ - སྤུ་ན་ཁ་ ཆིངས་ཡིག (Treaty of Punakha) སྤྱི་ལོ་ ༡༩༡༠ ལུ་ ཕྱག་རྟགས་ བཀོད་ཡི།', null, '[{"point": "སྤུ་ན་ཁ་ (སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང) ལུ་ - སྤུ་ན་ཁ་ ཆིངས་ཡིག (Treaty of Punakha) སྤྱི་ལོ་ ༡༩༡༠ ལུ་ ཕྱག་རྟགས་ བཀོད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཚེ་ལྷ་རྣམ་གསུམ་ཟེར་བའི་སྐབས་ལུ་ ལྷ་ཚོགས་གསུམ་འདི་ ག་དང་ག་ལུ་ངོས་འཛིན་ནི་ཨིན་ན? (སྐུགས་ ༢)', 'ཚེ་དཔག་མེད། སྒྲོལ་མ་དཀར་མོ། རྣམ་རྒྱལ་མ་ གསུམ་ཨིན།', null, '[{"point": "ཚེ་དཔག་མེད། སྒྲོལ་མ་དཀར་མོ། རྣམ་རྒྱལ་མ་ གསུམ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ནད་གཞི་ཀོ་ཝིཌ་-༡༩ འདི་རྒྱ་ནག་འུ་ཧཱན་མངའ་སྡེ་ནང་ལུ་ སྤྱི་ལོ་ ༢༠༡༩ གི་སྤྱི་ཟླ་ག་ཅི་ནང་ངོས་འཛིན་བྱུང་ཡི་ག་དང་། དེ་ལུ་འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་གིས་ ནད་གཞི་འདི་ ཡོངས་ཁྱབྱ་རིམས་ནད་ཨིན་མས་ཟེར་ སྤྱི་ལོ་ ༢༠༢༠ གི་ སྤྱི་ཟླ་ག་ཅི་ནང་གསལ་བསྒྲགས་འབད་ཡི་ག? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༡༩ སྤྱི་ཟླ་ ༡༢ པ་ ནང་ ངོས་འཛིན་བྱུང་ཡི། འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་གིས་ སྤྱི་ལོ་ ༢༠༢༠ སྤྱི་ཟླ་ ༣ པ་ (ཚེས་ ༡༡) ལུ་ ཡོངས་ཁྱབ་ རིམས་ནད་ ཨིན་ ཟེར་ གསལ་བསྒྲགས་འབད་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༡༩ སྤྱི་ཟླ་ ༡༢ པ་ ནང་ ངོས་འཛིན་བྱུང་ཡི། འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་གིས་ སྤྱི་ལོ་ ༢༠༢༠ སྤྱི་ཟླ་ ༣ པ་ (ཚེས་ ༡༡) ལུ་ ཡོངས་ཁྱབ་ རིམས་ནད་ ཨིན་ ཟེར་ གསལ་བསྒྲགས་འབད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ནང་ མི་རྗེ་བློན་ཆེན་གྱིས་དབུ་འཁྲིད་པའི་བློན་པོ་བཅུ་ཐམ་གཅིག་ཁར་འཚོགས་ཏེ་ གལ་གནད་ཆེ་བའི་གསུང་གྲོས་གནང་ས་དང་ གྲོས་ཐག་གཅད་སའི་ཡིག་ཚང་འདི་ལུ་ ག་ཅི་སླབ་སྨོ? (སྐུགས་ ༢)', 'ལྷན་རྒྱས་གཞུང་ཚོགས་ (Cabinet) ཟེར་ སླབ་ཨིན།', null, '[{"point": "ལྷན་རྒྱས་གཞུང་ཚོགས་ (Cabinet) ཟེར་ སླབ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྲིད་དོན་ཚོགས་པ་ཚུ་གིས་ འབད་ཆོགཔ་མ་ཆོག་པའི་བྱ་རིམ་དང་ ངེས་པར་དུ་འབག་དགོ་པའི་འགན་ཁུར་ཚུ་ འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་རྩ་ཚན་ག་ཅི་ནང་འཁོད་དེ་ཡོད་ག? (སྐུགས་ ༢)', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༥ པ་ (སྲིད་དོན་ཚོགས་པ) ནང་ བཀོད་ཡོད།', null, '[{"point": "འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༥ པ་ (སྲིད་དོན་ཚོགས་པ) ནང་ བཀོད་ཡོད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་དྲང་ཁྲིམས་ཀྱི་ཐོབ་ལམ་དང་བསྟུནམ་ད་ གལ་སྲིད་མི་ངོ་ཅིག་གིས་ རྫོང་ཁག་ཁྲིམས་ཀྱི་འདུན་ས་ལས་ རྩོད་གཞི་ཕམ་སོང་རུང་ བློ་ཁ་མ་རྫོགས་པ་ཅིན་ རིམ་པ་བཞིན་དུ་མཐོ་གཏུགས་འབད་སའི་ས་གོ་གཉིས་ཡོད་མི་འདི་ གོ་རིམ་དང་འཁྲིལ་ངོས་འཛིན་འབད། (སྐུགས་ ༢)', 'དང་པ་ མཐོ་གཏུགས་ཁྲིམས་ཀྱི་འདུན་ས་ (High Court) དེ་ལས་ མཐོ་ཤོས་ཁྲིམས་ཀྱི་འདུན་ས་ (Supreme Court) ཨིན།', null, '[{"point": "དང་པ་ མཐོ་གཏུགས་ཁྲིམས་ཀྱི་འདུན་ས་ (High Court) དེ་ལས་ མཐོ་ཤོས་ཁྲིམས་ཀྱི་འདུན་ས་ (Supreme Court) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་ཀྱི་ས་ཆའི་རྒྱ་ཁྱོན་འདི་་་', null, 'འབྲུག་གི་ ས་ཆའི་ རྒྱ་ཁྱོན་ ཀི་ལོ་མི་ཊར་ གྲུ་བཞི་ ༣༨,༣༩༤ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀི་ལོ་མི་ཊར་ ༣༦,༣༩༥ གྲུ་བཞི་ཁར་ཡོད།', false, 1), ('B', 'ཀི་ལོ་མི་ཊར་ ༢༨,༣༩༤ གྲུ་བཞི་ཀྲིག་ཀྲི་ཡོད།', false, 2), ('C', 'ཀི་ལོ་མི་ཊར་ ༣༨,༣༩༤ གྲུ་བཞི་ཁར་ཡོད།', true, 3), ('D', 'ཀི་ལོ་མི་ཊར་ ༣༨,༡༩༤ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་གཞུང་རྩིས་ཞིབ་དབང་འཛིན་འདི་་་', null, 'རྒྱལ་གཞུང་ རྩིས་ཞིབ་ དབང་འཛིན་ ནི་ རྩ་ཁྲིམས་ཀྱི་ རྩ་ཚན་ ༢༥ པ་ ལྟར་ རྩ་ཁྲིམས་ཅན་གྱི་ འདུས་ཚོགས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཞུང་མིན་ལས་ཚོགས་ཅིག་ཨིན།', false, 1), ('B', 'རྩ་ཁྲིམས་ཅན་གྱི་འདུས་ཚོགས་ཅིག་ཨིན།', true, 2), ('C', 'དངུལ་འབྲེལ་གཙུག་སྡེ་ཅིག་ཨིན།', false, 3), ('D', 'རང་སྐྱོང་ལྷན་སྡེ་ཅིག་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྔོན་དང་ཕུ་ལས་ ཁ་སྐད་རྫོང་ཁ་སླབ་སའི་གཡུས་སྒོ་ཚུ་ ད་རེས་ནངས་པ་ནུབ་ཕྱོགས་རྫོང་ཁག་་་', null, 'ནུབ་ཕྱོགས་ རྫོང་ཁག་ བརྒྱད་ (ཐིམ་ཕུ་ སྤ་རོ་ སྤུ་ན་ཁ་ དབང་འདུས་ མགར་ས་ ཧཱ་ དར་དཀར་ནང་ ཆུ་ཁ་) ནང་ ཁ་སྐད་ རྫོང་ཁ་ སླབཔ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བརྒྱད་ནང་ཡོད།', true, 1), ('B', 'བཞི་ནང་ཡོད།', false, 2), ('C', 'ལྔ་ནང་ཡོད།', false, 3), ('D', 'དྲུག་ནང་ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ལྟོ་འཛམ་གླིང་ནང་ རྒྱལ་ཁབ་མི་འབོར་མཐོ་ཤོས་ར་ ་་་་་་་་་་་་་་་་་་་་་་ ཨིན།', null, 'སྤྱི་ལོ་ ༢༠༢༠ སྐབས་ མི་འབོར་ མཐོ་ཤོས་ རྒྱ་ནག་ ཨིན་ (༢༠༢༣ ལས་ རྒྱ་གར)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Dzongkha category, Paper I", "year": 2020, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱ་གར་', false, 1), ('B', 'རྒྱ་ནག་', true, 2), ('C', 'ཨ་ཕི་རི་ཀ་', false, 3), ('D', 'ཨ་མི་རི་ཀ་', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ཡོངས་ བདེ་སྲུང་ (ད་སུང) གི་ ལས་རིམ་ འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ གཞི་བཙུགས་ གནང་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༡༡ ལུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ གཞི་བཙུགས་ གནང་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༡༡ ལུ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ གཞི་བཙུགས་ གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ དངུལ་འབྲེལ་ དབང་འཛིན་ (Royal Monetary Authority) སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ གཞི་བཙུགས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༢ ལུ་ གཞི་བཙུགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༢ ལུ་ གཞི་བཙུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ (GNH) ཀྱི་ ལྟ་བ་ ག་གིས་ གསུངས་ཡི? (སྐུགས་ ༢)', 'མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་ འཇིགས་མེད་སེངྒེ་དབང་ཕྱུག་མཆོག་གིས་ (དུས་རབས་ ༢༠ པའི་ ལོ་ ༡༩༧༠ ཚུ་ནང) གསུངས་ཡི།', null, '[{"point": "མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་ འཇིགས་མེད་སེངྒེ་དབང་ཕྱུག་མཆོག་གིས་ (དུས་རབས་ ༢༠ པའི་ ལོ་ ༡༩༧༠ ཚུ་ནང) གསུངས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ གཙང་པོ་ ཆེ་ཤོས་ ...', null, 'མ་ན་ས་ (དྲང་མེ་ཆུ་ དང་ ཀུ་རི་ཆུ་ སོགས་ ཚོགས་པ) འབྲུག་གི་ གཙང་པོ་ ཆེ་ཤོས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཝང་ཆུ་ ཨིན།', false, 1), ('B', 'མ་ན་ས་ (དྲང་མེ་ཆུ) ཨིན།', true, 2), ('C', 'ཨ་མོ་ཆུ་ ཨིན།', false, 3), ('D', 'སྤུ་ན་གཙང་ཆུ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རང་ལུགས་ སྒྲིག་ལམ་རྣམ་གཞག་ (ཌིག་ལམ་ནམ་ཞག) གི་ ལམ་ལུགས་ འགོ་དང་པ་ ...', null, 'སྒྲིག་ལམ་རྣམ་གཞག་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱིས་ གཞི་བཙུགས་ གནང་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོ་ གིས་ གཞི་བཙུགས་ གནང་ཡི།', false, 1), ('B', 'འབྲུག་རྒྱལ་ དང་པ་ གིས་ གཞི་བཙུགས་ གནང་ཡི།', false, 2), ('C', 'གཏེར་སྟོན་ པདྨ་གླིང་པ་ གིས་ གཞི་བཙུགས་ གནང་ཡི།', false, 3), ('D', 'ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱིས་ གཞི་བཙུགས་ གནང་ཡི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྒྱལ་དར་ གྱི་ ཚོས་གཞི་ ...', null, 'རྒྱལ་དར་ ཕྱེད་ཀ་ སེརཔོ་ (རྒྱལ་པོའི་ དབང) དང་ ཕྱེད་ཀ་ ལི་ཝང་ (ཆོས) ཨིན། བར་ན་ འབྲུག་ དཀརཔོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སེརཔོ་ དང་ ལི་ཝང་ (ཚལ་ཁ) ཨིན།', true, 1), ('B', 'སྔོནམ་ དང་ སེརཔོ་ ཨིན།', false, 2), ('C', 'ལྗང་ཁུ་ དང་ དཀརཔོ་ ཨིན།', false, 3), ('D', 'དམརཔོ་ དང་ དཀརཔོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ལྟོའི་ སྐྱབས་རྗེ་ རྗེ་མཁན་པོ་ ཁྲི་རབས་ ...', null, 'ད་ལྟོའི་ རྗེ་མཁན་པོ་ ཁྲི་རབས་ ༧༠ པ་ སྤྲུལ་སྐུ་ འཇིགས་མེད་ཆོས་གྲགས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧༠ པ་ ཨིན།', true, 1), ('B', '༦༨ པ་ ཨིན།', false, 2), ('C', '༦༩ པ་ ཨིན།', false, 3), ('D', '༧༢ པ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་སྲས་མོ་ ཨ་ཞེ་ བསོད་ནམས་དབྱངས་ལྡན་ དབང་ཕྱུག་ མཆོག་ སྤྱི་ལོ་ ...', null, 'སྤྱི་ལོ་ ༢༠༢༣ སྤྱི་ཟླ་ ༩ པའི་ ཚེས་ ༩ ལུ་ སྐུ་འཁྲུངས་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠༢༠ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 1), ('B', '༢༠༢༤ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 2), ('C', '༢༠༡༦ ལུ་ སྐུ་འཁྲུངས་ཡི།', false, 3), ('D', '༢༠༢༣ ལུ་ སྐུ་འཁྲུངས་ཡི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ལུ་ རྫོང་ཁག་ ...', null, 'འབྲུག་ལུ་ རྫོང་ཁག་ ཉི་ཤུ་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉེར་ལྔ་ ཡོད།', false, 1), ('B', 'ཉེར་གཉིས་ ཡོད།', false, 2), ('C', 'ཉི་ཤུ་ ཡོད།', true, 3), ('D', 'བཅོ་བརྒྱད་ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
commit;

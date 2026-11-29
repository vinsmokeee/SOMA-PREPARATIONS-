-- ME Paper I (Dzongkha category): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དཔལ་མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ཞབས་ལས་ རྒྱལ་ཁབ་ནང་ རྒྱལ་ཡོངས་བདེ་སྲུང་ཞབས་ཏོག་ཆུའི་ལས་འགུལ་ འགོ་བཙུགས་གནང་མི་འདི་གིས་ འབྲུག་རྒྱལ་ཁབ་དང་མི་སེར་ཡོངས་ལུ་ ཕན་ཐོགས་ཡོད་ལུགས་དང་། གལ་སྲིད་དེ་བཟུམ་གྱི་ལས་འགུལ་ཅིག་ གཞི་བཙུགས་མ་གནང་མ་ཅིན་ མི་སེར་གྱི་གཟུགས་ཁམས་འཕོད་བསྟེན་ལུ་དཀའ་ངལ་དང་ རྒྱལ་ཁབ་ལུ་སྟབས་མ་བདེཝ་ཚུ་ ག་དེ་སྦེ་ར་འཐོན་ནི་ཨིན་ན་ འབྲེལ་བཤད་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཞབས་ལས་ རྒྱལ་ཡོངས་བདེ་སྲུང་ཞབས་ཏོག་ (ད་སུང) ཀྱི་ ཆུའི་ལས་འགུལ་ (ཐིམ་ཕུ་ སྤ་རོ་ སྤུ་ན་ཁ་ སྐྱིད་མཁར་ལ་སོགས་པའི་ ཆུ་ཡུར་) འགོ་བཙུགས་གནང་མི་འདི་ མི་སེར་གྱི་ འཚོ་བ་ལུ་ ཕན་ཐོགས་ ཆེ་ཤོས་ཅིག་ཨིན།
ཕན་ཐོགས: ༡. ཁྲོམ་དང་ གཡུས་ཚུ་ལུ་ ཉིན་བསར་ ཆུ་ དྭངས་གཙང་ ཐོབ། ༢. ཆུ་ལས་ འབྱུང་བའི་ ནད་ (ཕོ་ཁོག་ ཁྲག་འཁྲུ) མར་ཕབ་སྟེ་ གཟུགས་ཁམས་ འཕྲོད་བསྟེན་ ཡར་དྲག ༣. སོ་ནམ་ ཞིང་ལཱ་ལུ་ ཆུ་ ལངམ་སྦེ་ ཐོབ་ཏེ་ ཐོན་སྐྱེད་ ཡར་སེང་། ༤. ཞིང་ཁང་ ཚོང་ཁང་ ཚུ་ལུ་ ཕན་ཏེ་ དཔལ་འབྱོར་ ཡར་རྒྱས། ༥. ད་སུ་པ་ཚུ་གིས་ རང་དབང་ཐོག་ ཞབས་ཏོག་ཞུ་ནི་གི་ དཔེ་ ཆགས།
མ་བཙུགས་པ་ཅིན: ཆུ་ མ་ལངམ་སྦེ་ མི་སེར་ཚུ་ ཉིན་བསར་ དཀའ་ངལ་ ཕོག ཆུ་ ཉོ་དགོཔ་ལས་ དངུལ་ ཟད། ནད་ཡམས་ ཁྱབ་སྤེལ་ འགྱོ་སྟེ་ གསོ་བའི་ ཞབས་ཏོག་ལུ་ ཁུར་ཚད་ ཡར་སེང་། སོ་ནམ་ ཉམས་ཏེ་ གཡུས་ཁ་ལས་ ཁྲོམ་ཁར་ སྤོ་མི་ ཡར་སེང་།
མཇུག་བསྡུ: ལས་འགུལ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཐུགས་རྗེ་ ཆེ་བའི་ མཛད་པ་ ཅིག་ཨིནམ་ལས་ མི་སེར་ཚུ་གིས་ ཆུ་ཡུར་ཚུ་ རང་གི་ རྒྱུ་དངོས་ བཟུམ་སྦེ་ བདག་འཛིན་ འཐབ་དགོ།', null, '[{"point": "ཕན་ཐོགས་: ཆུ་ཚུ་ ཉིན་བསར་ དྭངས་གཙང་ ཐོབ་ (ཐིམ་ཕུ་ སྤ་རོ་ སྤུ་ན་ཁ་ སྐྱིད་མཁར་ སོགས)། གཟུགས་ཁམས་ འཕྲོད་བསྟེན་ (ཆུའི་ ནད་ མར་ཕབ)། སོ་ནམ་ ཆུ་མཐུན་རྐྱེན། ད་སུ་པ་ཚུ་གི་ རང་ཁོང་ ཞབས་ཏོག ཞིང་ཁང་ ཚོང་ཁང་ལུ་ ཕན།", "marks": 8}, {"point": "མ་བཙུགས་པ་ཅིན་ གྱོང་རྒུད་: ཆུ་ མ་ལངམ། ནད་ཡམས་ (ཕོ་ཁོག་ཁྲག་འཁྲུ) ཁྲོམ་ཁར་ ཆུ་ ཉོ་དགོཔ་ དཔལ་འབྱོར་ ཆུད་ཟོས། སོ་ནམ་ ཉམས།", "marks": 4}, {"point": "འབྲི་བཀོད་: འགོ་བཙུགས་ ནང་དོན་ མཇུག་བསྡུ། ཚིག་འབྲུ་ ༤༥༠-༥༠༠", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི་དགོ།

གཞུང་གི་དམིགས་ཡུལ་དང་འཁྲིལ་ཏེ་ ནང་འཁོད་སོ་ནམ་གྱི་ཐོན་ཁུངས་ ཡར་དྲག་བཏང་ཞིནམ་ལས་ འཚོ་བ་རང་འགོ་རང་འདྲོངས་བཟོ་དགོཔ་ཨིན་རུང་ གཡུས་ཁ་ལས་ཕར་ སོ་ནམ་ཞིང་ལཱ་འབད་མི་ཚུ་ ལོ་ཅིག་བ་ལོ་ཅིག་ སོ་ནམ་གྱི་ལཱ་འབད་ནི་ལུ་ སྤྲོ་བ་མེདཔ་སྦེ་འགྱོཝ་ཨིན་མས། ཁོང་དེ་སྦེ་འགྱོ་དགོ་པའི་གནད་དོན་ཚུ་ ག་ཅི་ར་ཨིན་ན་ ངོས་འཛིན་འབད་ཞིནམ་ལས་ དེ་ཚུ་སེལ་ཐབས་ཀྱི་ཐབས་ལམ་ ཧེ་མ་ལས་ལག་ལེན་འཐབ་ཡོད་མི་ཚུ་ མ་བཏུབ་པའི་ཁུངས་དང་། ད་ལས་ཕར་གསར་གཏོད་རིག་པའི་ཐོག་ལས་ ཐབས་ལམ་མ་འདྲཝ་སྟོན་ཐོག་ལས་ རྒྱབ་སྐྱོར་འབད་དགོ་པའི་སྐོར་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - རྩོད་གླེང)
འགོ་བཙུགས: གཞུང་གིས་ ནང་འཁོད་ སོ་ནམ་ཐོན་ཁུངས་ ཡར་དྲག་གཏང་སྟེ་ རང་མགོ་རང་འདྲོང་ ཐོབ་ནི་ ཨིན་རུང་ ཞིང་པ་ཚུ་ ལོ་བསར་ སོ་ནམ་ལུ་ སྤྲོ་བ་ མེད་པར་ འགྱོ་དོ་ཡོད།
རྒྱུ་རྐྱེན: ༡. རི་དྭགས་ཀྱིས་ ལོ་ཐོག་ ཟ་ནི། ༢. ཆུ་ མ་ལངམ། ༣. ན་གཞོན་ཚུ་ ཁྲོམ་དང་ ཕྱི་རྒྱལ་ལུ་ སོང་སྟེ་ ལཱ་ཤུགས་ ཉུང་། ༤. ཐོན་སྐྱེད་ བཙོང་སའི་ ཚོང་ཁྲོམ་ དང་ གོང་ཚད་ ཚད་ལྡན་ མེད། ༥. ཞིང་ལཱ་ ལཱ་ཁག་ཅན་ ཁེ་ཕན་ ཉུང་།
ཧེ་མའི་ ཐབས་ལམ་ མ་བཏུབ་པའི་ ཁུངས: ཞིང་ལམ་ ཆུ་ཡུར་ ཚུ་ བཟོ་རུང་ བདག་འཛིན་ མེདཔ་ལས་ མེདཔ་ཐལ། ས་བོན་ དང་ ཞིང་སྲུང་ གློག་ཐག་ ཚུ་ ལ་ལུ་ལུ་ རྐྱངམ་ཅིག་ ཐོབ། ཐོན་སྐྱེད་ བསྡུ་ལེན་ དང་ ཚོང་ཁྲོམ་ དང་ མ་འབྲེལ།
གསར་གཏོད་ ཐབས་ལམ: ༡. མཉམ་འབྲེལ་ ཚོགས་པ་ (cooperatives) བཟོ་སྟེ་ ཚོང་འབྲེལ་ སོ་ནམ། ༢. འཕྲུལ་ཆས་ གླ་ཁང་ དང་ ཆུ་ ཐིགས་ཆར་ ལམ་ལུགས། ༣. ཨང་ཅན་ ཚོང་ཁྲོམ་ (online) བརྒྱུད་དེ་ བཙོང་ནི། ༤. ཐོན་སྐྱེད་ བཟོ་བཅོས་ བཟོ་གྲྭ་ ཆུང་ཀུ། ༥. ལོ་ཐོག་ ཉེན་བཅོལ་ དང་ བུ་ལོན་ ལཱ་སླ། ༦. ན་གཞོན་ཚུ་ལུ་ ས་ཆ་ གླར་ བྱིན་ནི་ དང་ སྐུལ་མ།
མཇུག་བསྡུ: ཐབས་ལམ་ གསརཔ་ ཚུ་ ཞིང་པའི་ ཁེ་ཕན་ དང་ འབྲེལ་ཏེ་ ལག་ལེན་ འཐབ་པ་ཅིན་ སོ་ནམ་ལུ་ སྤྲོ་བ་ ལོག་སྟེ་ སྐྱེ་ནི།', null, '[{"point": "སོ་ནམ་ལུ་ སྤྲོ་བ་ མེད་པའི་ རྒྱུ་རྐྱེན་: རི་དྭགས་ཀྱི་ གནོད་པ། ཆུ་ མ་ལངམ། ལཱ་ཤུགས་ (ན་གཞོན་ ཁྲོམ་ཁར) ཉུང་། ཚོང་ཁྲོམ་ དང་ གོང་ཚད་ མེད། འཕྲུལ་ཆས་ ཉུང་། ཐོན་སྐྱེད་ ཉུང་། གྲོང་གསེབ་ ཁ་བཀག་ (གུང་སྟོང)", "marks": 4}, {"point": "ཧེ་མ་ལས་ ལག་ལེན་ ཐབས་ལམ་ (ཞིང་ལམ། ཆུ་ཡུར། ས་བོན་ རིན་མེད། ཞིང་སྲུང་ གློག་ཐག) མ་བཏུབ་པའི་ ཁུངས་ (ལག་ལེན་ ཞན། ཡུན་བརྟན་ མེད། ཚོང་ཁྲོམ་ དང་ མ་འབྲེལ)", "marks": 4}, {"point": "གསར་གཏོད་ ཐབས་ལམ་ (ཚོང་འབྲེལ་ སོ་ནམ། མཉམ་འབྲེལ་ ཚོགས་པ། ཨང་ཅན་ ཚོང་ཁྲོམ། འཕྲུལ་ཆས་ གླ་ཁང། ན་གཞོན་ སྐུལ་མ། ཉེན་བཅོལ། བཟོ་བཅོས་ བཟོ་གྲྭ)", "marks": 4}, {"point": "འབྲི་བཀོད་ (རྩོད་གླེང)", "marks": 4}, {"point": "སྐད་ཡིག་དང་ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་ དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

སྤྱི་ལོ་ ༢༠༢༡ གི་སྤྱི་ཟླ་ ༣ པའི་སྤྱི་ཚེས་ ༡༠ ལུ་ ཆུ་ཁ་རྫོང་ཁག་སོང་སྒོར་རྒེད་འོག་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་༡༠༢༠༣༥༨༧༠༠༡ ཅན་མ་འཆང་མི་ ཨམ་སྒྲོལ་མ་གིས་ ཧཱ་རྫོང་ཁག་དབུས་སུ་རྒེད་འོག་ནང་ལས་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་༡༠༥༠༠༦༧༣༣༡༧ ཅན་མ་འཆང་མི་ ཨཔ་དབང་འདུས་ལས་ དངུལ་ཀྲམ་ ༥༠,༠༠༠ ༼སྟོང་ཕྲག་ལྔ་བཅུ་ཐམ་པ་༽ ཟླ་ངོ་གསུམ་གྱི་དོན་ལུ་ སྐྱེད་མེདཔ་སྦེ་སྐྱི་བར་ལེན་ཏེ་ཡོདཔ་ལས་ ཁོང་གཉིས་ཀྱི་བར་ན་ གཏའམ་དང་རྒྱབ་མི་མ་བཙུགས་པར་ སྤྱི་མཐུན་གྱི་དཔང་པོ་ཅིག་བཙུགས་ཐོག་ལས་ ནང་འཁོད་སྐྱི་ལེན་གྱི་གན་རྒྱ་ཁྲིམས་དང་མཐུནམ་ཅིག་བཟོ།', 'ལན་གྱི་དཔེ་ (outline)
སྐྱི་ལེན་གྱི་ གན་རྒྱ།
༡. སྐྱི་ལེན་མི: ཨམ་སྒྲོལ་མ། ཆུ་ཁ་རྫོང་ཁག ...... རྒེད་འོག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༢༠༣༥༨༧༠༠༡།
༢. སྐྱི་སྤྲོད་མི: ཨཔ་དབང་འདུས། ཧཱ་རྫོང་ཁག དབུས་སུ་རྒེད་འོག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ༡༠༥༠༠༦༧༣༣༡༧།
༣. སྐྱི་ཚད: དངུལ་ཀྲམ་ ༥༠,༠༠༠ (སྟོང་ཕྲག་ ལྔ་བཅུ་ ཐམ་པ) སྐྱེད་ མེདཔ་སྦེ།
༤. དུས་ཚོད: སྤྱི་ལོ་ ༢༠༢༡ སྤྱི་ཟླ་ ༣ པའི་ ཚེས་ ༡༠ ལས་ ཟླ་ངོ་ གསུམ་ - སྤྱི་ཟླ་ ༦ པའི་ ཚེས་ ༡༠ ཚུན་ ལོག་སྤྲོད་དགོ།
༥. གཏའམ་ དང་ རྒྱབ་མི་ མེད། དུས་ཚོད་ཁར་ མ་སྤྲོད་པ་ཅིན་ ཁྲིམས་ཀྱི་ ལམ་ལུགས་ དང་འཁྲིལ་ ཐག་གཅོད་ འབད་ནི།
༦. གན་རྒྱ་འདི་ ར་ཕན་གཉིས་ཀྱི་ རང་མོས་ཐོག་ བཟོ་ཡོདཔ་ཨིན།
མཇུག: སྐྱི་ལེན་མི་གི་ མཚན་རྟགས། སྐྱི་སྤྲོད་མི་གི་ མཚན་རྟགས། དཔང་པོ་ (མིང་ ངོ་སྤྲོད་ཨང་ མཚན་རྟགས)། ཟླ་ཚེས། ས་གནས།', null, '[{"point": "གན་རྒྱའི་ བཀོད་རྣམ་: མགོ་ཡིག (སྐྱི་ལེན་གྱི་ གན་རྒྱ) ར་ཕན་གཉིས་ཀྱི་ མིང་ ཁ་བྱང་ ངོ་སྤྲོད་ཨང་ (ཨམ་སྒྲོལ་མ་ / ཨཔ་དབང་འདུས)", "marks": 5}, {"point": "དངུལ་ཀྲམ་ ༥༠,༠༠༠ སྐྱེད་མེད་ ཟླ་ངོ་ ༣ - ལེན་པའི་ ཚེས་ (༡༠/༣/༢༠༢༡) ལོག་སྤྲོད་ཚེས་ (༡༠/༦/༢༠༢༡) གཏའམ་ དང་ རྒྱབ་མི་ མེད། ཆ་རྐྱེན་ (དུས་ཚོད་ཁར་ མ་སྤྲོད་ན)", "marks": 6}, {"point": "དཔང་པོ་ སྤྱི་མཐུན། ར་ཕན་གཉིས་ དང་ དཔང་པོའི་ མཚན་རྟགས་ ཟླ་ཚེས་ ཁྲིམས་མཐུན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Place name ''སོང་སྒོར'' (Chhukha gewog) could not be confirmed from the PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་ ཁ་ སྦེ་གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་ དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ།

ཁྱོད་རའི་གཡུས་ཁ་ལུ་ སོ་ནམ་ཞིང་ལམ་ཅིག་ཡོད་མི་འདི་ ཨ་རྟག་ར་ལྟག་ལས་བོག་ འོག་ལས་ཆད་དེ་ སྣུམ་འཁོར་ར་ལས་མ་ཐལ་བར་ཡོདཔ་ལས་བརྟེན་ གཞུང་གི་ཁས་བླངས་གསལ་བསྒྲགས་དང་འཁྲིལ་ཏེ་ ལོ་ལྔ་འཆར་གཞི་ ༡༢ པའི་ནང་འཁོད་ལུ་ར་སོ་ནམ་ཞིང་ལམ་འདི་ གཡུས་ཁའི་མི་སེར་ཚུ་གིས་ལག་ལེན་འཐབ་བཏུབ་ཅིག་ ངེས་པར་དུ་བཟོ་གནང་དགོ་པའི་སྐོར་ལས་ མི་རྗེ་བློན་ཆེན་མཆོག་ལུ་ སྔར་སྲོལ་ཞུ་ཡིག་ཚད་ལྡན་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
སྐུ་མདུན།
མི་རྗེ་བློན་ཆེན་མཆོག བཀྲིས་ཆོས་རྫོང་། ཐིམ་ཕུ།
ཞུ་དོན། ང་བཅས་ ...... གཡུས་ཀྱི་ མི་སེར་ཚུ་གི་ ཞིང་ལམ་ ཉམས་བཅོས་ ཞུ་ནིའི་ ཞུ་ཡིག
༡. ང་བཅས་ཀྱི་ གཡུས་ཁ་ལུ་ ཡོད་པའི་ སོ་ནམ་ ཞིང་ལམ་འདི་ ཨ་རྟག་ར་ ལྟག་ལས་ བོག་སྟེ་ འོག་ལས་ ཆད་དེ་ སྣུམ་འཁོར་ ཐལ་མ་ཚུགས་པར་ ཡོད།
༢. དེ་ལུ་བརྟེན་ ཞིང་པ་ཚུ་གིས་ ཐོན་སྐྱེད་ ཚོང་ཁྲོམ་ལུ་ འབག་མ་ཚུགས་པར་ རུལ་ཏེ་ ཆུད་ཟོས་ འགྱོཝ་ཨིན། ན་ཚ་ཅན་ཚུ་ སྨན་ཁང་ལུ་ འབག་ནི་ལུ་ཡང་ དཀའ་ངལ་ ཕོག
༣. གཞུང་གི་ ཁས་བླངས་ གསལ་བསྒྲགས་ དང་འཁྲིལ་ཏེ་ ལོ་ལྔའི་འཆར་གཞི་ ༡༢ པའི་ ནང་འཁོད་ལུ་ ཞིང་ལམ་འདི་ ལག་ལེན་ འཐབ་བཏུབ་ (ས་སྒྲིག་ ཆུ་བཏོན་ རྡོ་གཅལ) སྦེ་ བཟོ་གནང་ ཟེར་ ཞུ་བ་ཕུལ་ཨིན།
ཞུ་མི། གཡུས་ ...... གི་ མི་སེར་ཚུ་ (མཚན་རྟགས) ཚོགས་པ་ (ཡང་ན་ ཚོགས་པ་ ལས་ ཞུ་མི) ཟླ་ཚེས། ......', null, '[{"point": "སྔར་སྲོལ་ ཞུ་ཡིག་གི་ བཀོད་རྣམ་: སྐུ་མདུན། མི་རྗེ་བློན་ཆེན་མཆོག ཞེ་ས་ཅན་གྱི་ མགོ་བརྗོད། ཞུ་དོན།", "marks": 5}, {"point": "ཞུ་དོན་ - ཞིང་ལམ་གྱི་ གནས་སྟངས་ (ལྟག་ལས་ བོག འོག་ལས་ ཆད། སྣུམ་འཁོར་ མ་ཐལ) དཀའ་ངལ་ (ཐོན་སྐྱེད་ འབག་ མ་ཚུགས། ན་ཚ) གཞུང་གི་ ཁས་བླངས་ འཆར་གཞི་ ༡༢ པ།", "marks": 6}, {"point": "ཞུ་བ་ ཞེ་ས་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ལུ་ལན་རྐྱབ། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣)

སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་བཞེངས་ཚུལ་གྱི་ལོ་རྒྱུས།
༆དེ་ཡང་དཔལ་ཡེ་ཤེས་ཀྱི་མགོན་པོ་རྣམས་དང་། ལས་ཀྱི་མགོན་པོ་དྲེགས་པ་སྡེ་བརྒྱད་ཀྱི་ཚོགས་དང་བཅས་པའི་གནས་གཞི་ཆེན་པོ་སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་ནི། ཨོ་རྒྱན་ཐམས་ཅན་མཁྱེན་པའི་ཞལ་ལས། རི་བོ་གླང་ཆེན་འགྱིང་འདྲའི་སྣ་སྟེང་ན༔ སྐྱེས་བུ་རྣམ་རྒྱལ་ཞེས་བྱའི་མཚན་ཅན་འབྱོན༔ ཟེར་ལུང་བསྟན་གནང་མི་དང་འཁྲིལ་ཏེ་ དཔལ་ལྡན་འབྲུག་པ་ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་གིས་ ཐེད་ཀྱི་ལུང་ཕྱོགས་ལྟེ་བ་ སྤུངས་ཐང་ཁའི་ཕྱོགས་སུ་ རི་བོ་གླང་ཆེན་འགྱིངས་པ་དང་འདྲ་བའི་ལྷ་པ་མགུ་ལུ། དྭངས་ཤིང་བསིལ་བའི་གཙང་ཆབ་སྔོན་མོ་ ཕོ་ཆུ་མོ་ཆུ་གཉིས་འཛོམས་ཀྱི་ ས་ཚིགས་ལྟེ་བར་བཞུགས་སྒར་ཕབ་སྟེ། འཕགས་པ་འཇིག་རྟེན་དབང་ཕྱུག་ཆོས་ཀྱི་རྒྱལ་པོའི་འཁོར་ལོ་གཉིས་པ། ལས་ཀྱི་འཁོར་ལོ་ལུ་སྤྱོད་པའི་ཚུལ་གྱིས་ ཞབས་དྲུང་རིན་པོ་ཆེ་ཁོ་ར་དགུང་ལོ་ ༤༤ བཞེས་པ་དང༌། གནམ་ལོ་དབང་ཕྱུག་མེ་གླང་གི་ལོ། རབ་བྱུང་བཅུ་གཅིག་པ། སྤྱི་ལོ་ ༡༦༣༧ ལུ་གཟའ་སྐར་འཕྲོད་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཉིན་མར། དང་པ་དཔལ་འཁོར་ལོ་སྦོམ་པ་དང་ ཡེ་ཤེས་མགོན་པོ་ཟུང་དུ་འབྲེལ་བའི་དཀྱིལ་འཁོར་གྱི་ ཆོ་ག་གནང་ཐོག་ལས་སྟ་གོན། ས་བརྟག། བསླང་བ། སྦྱང་བ་དང༌། ས་གཞི་བྱིན་གྱིས་བརླབས་པ། ནམ་མཁའི་ངོ་བོ་དང་འདྲ་བའི་རྡོ་རྗེའི་རང་བཞིན་དུ་བཀོད་པའི་ ཏིང་ངེ་འཛིན་གྱིས་བྱིན་གྱིས་བརླབས་པར་མཛད་དེ། རོ ང་གི་རྨང་གཞི་ཐིང༌ཞིནམ་ལས་ སྤྲུལ་པའི་བཟོ་ཆེན་བ་ལིང་པ་གིས་ བཟོ་བཀོད་ཀྱི་ལས་སྣ་ཚུ་འགོ་འཁྲིད་འབད་ཐོག་ལས་ ཞབས་ཏོག་ཞུ་མི་ཁས་བླངས་པ་ དད་མོས་ཅན་གྱི་ལས་མི་ འཁོར་སློབ་མ་ཕོ་མོ་ཡོངས་དང་ དགེ་འདུན་པ་རྣམས་ཀྱིས་རིམ་པ་བཞིན་དུ་ ལས་ཀྱི་འཁོར་ལོ་ལུ་ཞུགས་ཏེ་ རྫོང་བཞེངས་ནི་འགོ་བཙུགས་ནུག། དེའི་སྐབས་ དེ་ཁའི་གཞི་བདག་དགོན་བྲག་པ་གིས་ བླ་མའི་བཀའ་སྲུང་སྦེ་ཕྱག་ཞུ་སྟེ་ ཅི་གསུང་བཀའ་བཞིན་བསྒྲུབས་ཏེ་ཕུལ་བའི་ཁར་ལྷག་པར་དུ་ རང་བྱུང་གི་རྩི་ས་ཨར་ག་ཐོགས་ཆགས་མེད་པར་ཕུལཝ་ལས་བརྟེན་ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ ཁོ་ལུ་དུས་དང་དུས་སུ་གཏོརམ་ཡང་གནང་ནུག། དེ་ལས་གཙང་ཆུ་ཕོ་མོ་འཛོམས་སའི་ གཞི་བདག་མཚོ་སྨནམོ་དེ་གིས་ཡང་ རྗེ་བླ་མའི་མནལ་ལམ་འོད་གསལ་གྱི་གཟིགས་སྣང་ལུ་བཅར་ཏེ་ གཙུག་ལག་ཁང་གི་ཤིང་ཆ་ཕུལ་ནི་ཟེར་ཁས་བླངས་ཞུ་ཞིནམ་ལས་ སྔོན་བསྐལ་པ་དང་པོའི་ཤིང་ཆེན་ རྟེན་འབྲེལ་གྱི་དབང་ལས་མ་རུལ་བར་ གཙང་ཆུའི་མཐའ་མར་བྱེ་མའི་འོག་ལུ་ཚུད་ཡོད་མི་འདི་ རྗེ་བླ་མ་ལུ་གཟིགས་འབུལ་ཕུལཝ་བཞིན་དུ་ནངས་པར་ས་ཕྱོགས་དེ་ཁར་ བྱེམ་བརྐོ་སྟེ་ལྟཝ་ད་ མནལ་ལམ་ནང་ཕུལ་དོཝ་བཟུམ་སྦེ་ར་ ཤིང་སྡོང་གནམ་མེད་ས་མེད་སྦོམ་ ཕང་ཏང་ཏ་ལྗིད་ཅན་སྤུས་ཚད་ཅན་ལེ་ཤ་ཐོན་ཏེ་ འདུ་ཁང་གི་ཀཝ་ལ་སོགས་པ་ གཙུག་ལག་ཁང་གི་ཀ་རིགས་གཙོ་ཅན་ཚུ་ དེ་ལས་བཟོ་སྟེ་བཙུགས་ནུག། གཞན་ཡང་ཕོ་ཆུ་ཁ་ཐུག་ལུ་གནས་པའི་ གཞི་བདག་འཁར་ཆེན་པ་གིས་ ཅན་དན་དང་། ཤུགཔ། འཁར་ཤིང་ལ་སོགས་པའི་ཤིང་སྡོང་སྦོམ་ཚུ་དྲངས་ཏེ་ ཕོ་ཆུ་ནང་སྐྱེལ་ཐོག་ལས་ གཙང་ཆུའི་རླབས་ཀྱིས་འཕུལ་བའི་ཚུལ་གྱིས་ རྫོང་བཞེངས་སའི་ས་ཁོངས་ནང་ ཡང་ལས་ཡང་དུ་བསྐྱལ་གནང་ཡོདཔ་མ་ཚད། ད་རུང་གཞི་བདག་དགོན་བྲག་པའི་སྲིངམོ་དང་ རི་བཙན་རྡོ་རྗེ་ཐོད་རྒོད་རྩལ་གྱིས་ རྡོའི་རིགས་སུ་གྱུར་པ་ག་ར་ ཁོང་གིས་ཕུལ་ནིའི་ཁས་བླངས་ཞུ་ཞིནམ་ལས་ ནུབ་ཅིག་ཆར་རླུང་དྲག་པོའི་ཐོག་ལས་ རྫིང་བཅས་ཟེར་སའི་རིའི་ལོགས་ཁ་ཐུག་ལས་མར་ རྡོ་རུད་ཐོན་པའི་ཚུལ་གྱིས་ རྡོའི་གཏེར་ཁ་སྒོ་ཕྱེས་ཏེ་ རྡོ་མ་ལངས་ལངསམ་སྦེ་ཕུལ་ནུག། དེའི་སྐབས་སུ་ ཞབས་དྲུང་རིན་པོ་ཆེ་ཁོ་ར་གིས་ རྫོང་གི་འདུ་ཁང་ཆེན་པོའི་རྒྱ་ཁྱོན་གྱི་ཚད་གཞི་འདི་ དགེ་འདུན་དྲུག་བརྒྱ་ལྷག་ཙམ་ཤོང་པའི་ཐིག་ཚད་བཀལ་གནངམ་ད་ དེ་ལུ་སྤྲུལ་པའི་བཟོ་བོ་བ་ལིང་ལ་སོགས་པའི་ ཕྱག་ཞུཔ་ལས་མི་ཚུ་ ཧ་ལས་ཏེ་ཚད་གཞི་ནེ་ཅིག་དྲག་པས་ཟེར་ཞུ་ནུག། དེ་ལུ་ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ མ་འོངས་པ་ན་ཚད་གཞི་ནེ་ཅིག་ ངེས་པར་དུ་དགོཔ་ལས་ ཤུལ་ལས་བློ་འགྱོད་འབྱུང་འོང་ཟེར་གསུངས་ཏེ་ ཚད་གཞི་མར་ཕབ་མ་གནང་པར་ འཕགས་པ་སྤྱན་རས་གཟིགས་ཀྱི་གཞལ་མེད་ཁང་། ཡེ་ཤེས་ཀྱི་མགོན་པོ་འཁོར་དང་བཅས་པ་ མངོན་སྤྱོད་དྲག་པོའི་འཕྲིན་ལས་ལུ་ རོལ་པའི་ཕོ་བྲང་ཆེན་པོ་འདི་ ལོ་ངོ་ཕྱེད་དང་གཉིས་ཀྱི་རིང་ལུ་ལེགས་པར་གྲུབ་ནུག། དེ་ལུ་མཚན་གནས་དེ་ཡང་ སྔོན་ཐོག་གདོད་མའི་དུས་ལས་ དཔལ་འཁོར་ལོ་སྦོམ་པའི་གནས་ཆེན་སྦེ་གྲུབ་པའི་རྟེན་འབྲེལ་ལས་བརམས་ཏེ་སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་ཞེས་དང་། ཡང་ན་ འཕགས་མཆོག་སྤྱན་རས་གཟིགས་ཀྱི་རྣམ་འཕྲུལ་ པཎ་ཆེན་ནཱ་རོ་ཏ་པའི་གདན་སའི་མཚན་ལས་གྲས་ཏེ་ གྲུ་འཛིན་གཉིས་པ་དཔལ་མེ་ཏོག་མདངས་འཕྲོག་གི་གཙུག་ལག་ཁང་ཟེར་གསོལ་གནང་། ནང་གི་ནང་རྟེན་ཚུ་ཡང་བྱིན་ཅན་གཙོ་བོ་རང་བྱུང་ཁརྶ་པ་ཎིས་གཙོས་པའི་ རྟེན་གསུམ་ཁྱད་པར་ཅན་ལེ་ཤ་བཙུགས་གནང་མའི་ཁར། ཐུགས་དམ་ང་བཅུ་དྲུག་མ་ནང་ལུ། ལུགས་གཉིས་འཁོར་ལོས་བསྒྱུར་བ་ང་། །ང་ནི་ཀུན་གྱི་སྐྱབས་སུ་བཟང་། །ཟེར་གསུངས་གནང་མ་ལྟར་དུ་ སྲོག་རྫོང་དེ་ནང་ ནང་ན་བསྟན་ར་དགེ་འདུན་གྱི་སྡེ་ཆེན་པོ་བཙུགས་ཏེ་ ཆོས་ཁྲིམས་དར་གྱི་མདུད་པ་བཞིན་དུ་བསམས་པའི་སྲོལ་བཏོད། ཕྱི་ཁར་སྡེ་སྲིད་དང་རྫོང་དཔོན་སྤྱི་བླ་སོགས་རིམ་པར་བསྐོས་ཏེ་ མངའ་འབངས་བདེ་བར་སྐྱོང་བའི་ རྒྱལ་ཁྲིམས་གསེར་གྱི་གཉའ་ཤིང་ལྟ་བུའི་ལྗིད་ཀྱིས་གནོན་པའི་བཀའ་སྲོལ་བཏོད་དེ་ ལྷོ ་ཁྲིམས་མེད་ལུ་ཁྲིམས་དང་ ར་ལུང་མེད་ལུ་ལུང་བཏགས་ཐོག་ལས་ ཧེ་མ་ཡུལ་ལུ་ལྷོ་མོན་དང་མི་ལུ་མོན་པ་ཟེར་ས་ལས་ ཤུལ་མར་འབྲུག་ཡུལ་དང་འབྲུག་པ་ཟེར་བའི་མིང་བཏགས་མཚན་གསོལ་གྱི་སྒོ་ལས་ དཔལ་ལྡན་འབྲུག་པའི་ཆོས་སྲིད་ལུགས་གཉིས་ཀྱི་བསྟན་པ་ཡོངས་རྫོགས་དབུག་བཙུགས་གནང་ནུག། །།

༡༽ གཞི་བདག་མཚོ་སྨནམོ་གིས་ཕུལ་མིའི་ཤིང་ཆ་འདི་ རྫོང་བཞེངས་མིའི་བཟོ་བོ་ཚུ་གིས་ ག་ཅི་བཟོ་ནུག? (སྐུགས་ ༣)', 'གཞི་བདག་ མཚོ་སྨནམོ་གིས་ ཕུལ་མིའི་ ཤིང་ཆེན་ (བྱེ་མའི་ འོག་ལས་ ཐོན་པའི་ ཤིང་སྡོང་ སྦོམ) ཚུ་ལས་ བཟོ་བོ་ཚུ་གིས་ འདུ་ཁང་གི་ ཀཝ་ ལ་སོགས་པའི་ གཙུག་ལག་ཁང་གི་ ཀ་རིགས་ གཙོ་བོ་ཚུ་ བཟོ་ནུག།', null, '[{"point": "འདུ་ཁང་གི་ ཀཝ་ ལ་སོགས་པའི་ གཙུག་ལག་ཁང་གི་ ཀ་རིགས་ གཙོ་བོ་ཚུ་ བཟོ་ནུག།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2021b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་གི་ རྨང་གཞི་ཐིང་ནིའི་དོན་ལུ་ འགོ་དང་པ་ར་ག་ཅིའི་གསུང་ཆོག་གནང་ཐོག་ལས་ དམིགས་པ་ག་ཅི་གིས་བྱིན་གྱིས་བརླབས་ནུག? (སྐུགས་ ༣)', 'འགོ་དང་པ་ དཔལ་འཁོར་ལོ་སྡོམ་པ་ དང་ ཡེ་ཤེས་མགོན་པོ་ ཟུང་དུ་འབྲེལ་བའི་ དཀྱིལ་འཁོར་གྱི་ ཆོ་ག་ (སྟ་གོན་ ས་བརྟག་ བསླང་བ་ སྦྱང་བ) གནང་ཞིནམ་ལས་ ས་གཞི་ ནམ་མཁའི་ ངོ་བོ་ དང་འདྲ་བའི་ རྡོ་རྗེའི་ རང་བཞིན་དུ་ བཀོད་པའི་ ཏིང་ངེ་འཛིན་གྱིས་ བྱིན་གྱིས་ བརླབས་ནུག།', null, '[{"point": "དཔལ་འཁོར་ལོ་སྡོམ་པ་ དང་ ཡེ་ཤེས་མགོན་པོ་ ཟུང་འབྲེལ་གྱི་ དཀྱིལ་འཁོར་གྱི་ ཆོ་ག (སྟ་གོན་ ས་བརྟག་ བསླང་བ་ སྦྱང་བ) - ས་གཞི་ ནམ་མཁའ་ དང་འདྲ་བའི་ རྡོ་རྗེའི་ རང་བཞིན་དུ་ དམིགས་པའི་ ཏིང་ངེ་འཛིན་གྱིས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2021b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ སྤྲུལ་པའི་བཟོ་བོ་བ་ལིང་ལ་སོགས་པའི་ ཕྱག་ཞུཔ་ལས་མི་ཚུ་ ག་ཅི་སྦེ་ཧ་ལས་ཏེ་ ག་ཅི་ཞུ་ནུག? (སྐུགས་ ༣)', 'ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ འདུ་ཁང་ཆེན་པོའི་ ཚད་གཞི་ དགེ་འདུན་ དྲུག་བརྒྱ་ ལྷག་ཙམ་ ཤོང་པའི་ ཐིག་ཚད་ བཀལ་གནངམ་ད་ བཟོ་བོ་ བ་ལིང་ ལ་སོགས་པའི་ ལས་མི་ཚུ་ ཧ་ལས་ཏེ་ ''ཚད་གཞི་ ནེ་ཅིག་ དྲག་པས'' ཟེར་ ཞུ་ནུག།', null, '[{"point": "འདུ་ཁང་གི་ ཚད་གཞི་ (དགེ་འདུན་ ༦༠༠ ལྷག་ ཤོང་བ) ལུ་ ཧ་ལས་ཏེ་ ''ཚད་གཞི་ ནེ་ཅིག་ དྲག་པས'' ཟེར་ ཞུ་ནུག།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2021b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་ རྟེན་དང་བརྟེན་པ་ཡོངས་སུ་གྲུབ་པའི་ཤུལ་ལུ་ ཁག་ཆེ་ཤོས་ཅིག་ག་ཅིའི་སྲོལ་བཏོད་དེ་ ག་ཅི་གཞི་བཙུགས་གནང་ནུག? (སྐུགས་ ༣)', 'སྲོག་རྫོང་ དེ་ནང་ ནང་དུ་ བསྟན་པ་ དགེ་འདུན་གྱི་ སྡེ་ཆེན་པོ་ བཙུགས་ཏེ་ ཆོས་ཁྲིམས་ཀྱི་ སྲོལ་བཏོད་ཅིང་ ཕྱི་ཁར་ སྡེ་སྲིད་ དང་ རྫོང་དཔོན་ སྤྱི་བླ་ ཚུ་ བསྐོས་ཏེ་ རྒྱལ་ཁྲིམས་ཀྱི་ བཀའ་སྲོལ་ བཏོད་དེ་ དཔལ་ལྡན་འབྲུག་པའི་ ཆོས་སྲིད་ ལུགས་གཉིས་ཀྱི་ བསྟན་པ་ གཞི་བཙུགས་ གནང་ནུག།', null, '[{"point": "ནང་དུ་ དགེ་འདུན་གྱི་ སྡེ་ (གཞུང་གྲྭ་ཚང) བཙུགས་ཏེ་ ཆོས་ཁྲིམས་ཀྱི་ སྲོལ་བཏོད། ཕྱི་ཁར་ སྡེ་སྲིད་ རྫོང་དཔོན་ སྤྱི་བླ་ བསྐོས་ཏེ་ རྒྱལ་ཁྲིམས་ཀྱི་ བཀའ་སྲོལ་ - ཆོས་སྲིད་ལུགས་གཉིས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2021b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ གཞི་བདག་དགོན་བྲག་པ་ལུ་ དུས་དང་དུས་སུ་གཏོརམ་གནང་དགོ་པའི་རྒྱུ་མཚན་ག་ཅི་ཨིན་ན? (སྐུགས་ ༣)', 'གཞི་བདག་ དགོན་བྲག་པ་གིས་ བླ་མའི་ བཀའ་སྲུང་ སྦེ་ ཕྱག་ཞུ་སྟེ་ ཅི་གསུང་ བཀའ་བཞིན་ བསྒྲུབས་ཏེ་ ཕུལ་བའི་ཁར་ ལྷག་པར་དུ་ རང་བྱུང་གི་ རྩི་ས་ ཨར་ག་ ཐོགས་ཆགས་ མེད་པར་ ཕུལཝ་ལས་བརྟེན་ ཞབས་དྲུང་གིས་ ཁོ་ལུ་ དུས་དང་དུས་སུ་ གཏོརམ་ གནང་ནུག།', null, '[{"point": "གཞི་བདག་ དགོན་བྲག་པ་གིས་ བླ་མའི་ བཀའ་སྲུང་སྦེ་ ཅི་གསུང་ བཀའ་བཞིན་ བསྒྲུབས་པ་ དང་ རང་བྱུང་གི་ རྩི་ས་ (ཨར་ག) ཐོགས་ཆགས་ མེད་པར་ ཕུལཝ་ལས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2021b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་ཡོད་པའི་ ཆོས་རྒྱལ་ཨ་ཤོ་ཀ་དང་ཁོ་གི་བློན་པོའི་གཏམ་རྒྱུད་འདི་ རྫོང་ཁ་ཉག་རྐྱང་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

༄༅། །འདི་སྐད་བདག་གིས་ཐོས་པའི་དུས་གཅིག་ན། བཅོམ་ལྡན་འདས་རྒྱལ་བུ་རྒྱལ་བྱེད་ཀྱི་ཚལ་མགོན་མེད་ཟས་སྦྱིན་གྱི་ཀུན་དགའ་ར་བ་ན་བཞུགས་སོ། །དེའི་ཚེ་ན་བཅོམ་ལྡན་འདས་ཀུན་དགའ་བོ་དང་བསོད་སྙོམས་ལ་གཤེགས་པ་ལས། ལམ་ཁ་ན་བྱིས་པ་དག་ཅིག་ས་ལ་ཁང་བུ་དང་། བང་མཛོད་དང་། རིན་པོ་ཆེར་བསྔོས་ནས་རྩེ་ཞིང་འཁོད་དོ། །དེ་ལ་ཁྱེའུ་ཞིག་གིས། སངས་རྒྱས་རྒྱང་མ་ནས་གཤེགས་པ་མཐོང་ནས་རབ་ཏུ་དགའ་སྟེ། སྦྱིན་པ་བྱ་བར་བསམས་ནས། བང་བར་བསྔོས་པའི་ས་ལས་སྙིམ་པ་གང་བླངས་ཏེ། སངས་རྒྱས་ལ་འབུལ་བར་གཟས་པ་ན། ཁྱེའུ་ཆུང་ཆེས་པས་མ་སླེབས་ནས། གྲོགས་ཁྱེའུ་ཞིག་ལ་ཁྱོད་ས་ལ་སྒུར་ཤིག །ཁོ་བོ་ཁྱོད་ཀྱི་སྟེང་དུ་འགྲེངས་ཏེ་ལྷུང་བཟེད་དུ་བླུགས་སོ་ཞེས་སྨྲས་ནས། གྲོགས་པོས་ཀྱང་དེ་བཞིན་དུ་བྱའོ་ཞེས་སྨྲས་ཏེ། ཁྱེའུ་དེ་གྲོགས་པོའི་ཕྲག་པ་ལ་འཛེགས་ནས། ས་སྙིམ་པ་གང་སངས་རྒྱས་ལ་ཕུལ་ལོ།། སངས་རྒྱས་ཀྱིས་ཀྱང་ལྷུང་བཟེད་སྨད་ནས་ས་ཕུལ་བ་བཞེས་སོ། །བཞེས་ནས་ཀུན་དགའ་བོ་ལ་གཏད་དོ། །ས་འདི་འཇིམ་པ་གྱིས་ལ་གཙུག་ལག་ཁང་ལ་སྐུས་ཤིག་ཅེས་བཀའ་སྩལ་ཏོ། །ཀུན་དགའ་བོ་བྱིས་པ་ཆུང་ངུས་དགའ་བའི་སེམས་ཀྱིས་ད་ལྟ་ང་ལ་ས་ཕུལ་བ་བཞེས་ནས། ལྷ་ཁང་ལ་བསྐུས་པས། དེའི་བསོད་ནམས་ཀྱིས་ང་མྱ་ངན་ལས་འདས་ཏེ་ལོ་བརྒྱ་ལོན་པའི་འོག་ཏུ་རྒྱལ་པོ་ཨ་ཤོ་ཀ་ཞེས་བྱ་བར་འགྱུར་རོ། །ཁྱེའུ་ཅིག་ཤོས་ནི་དེའི་བློན་པོར་གྱུར་ཏེ། འཛམ་བུའི་གླིང་ལ་དབང་བྱེད་ཅིང་དཀོན་མཆོག་གསུམ་གྱི་ཡོན་ཏན་ཡང་། ཡུལ་ཐམས་ཅད་དུ་བསྒྲགས་ནས་རིང་བསྲེལ་ལ་ཡང་རྒྱས་པར་མཆོད་པར་བྱེད་དོ། །འཛམ་བུའི་གླིང་དུ་མཆོད་རྟེན་བརྒྱད་ཁྲི་བཞི་སྟོང་ཅིག་ཆར་བྱེད་པར་འགྱུར་རོ །། །།', 'ལན་གྱི་དཔེ།
འདི་སྐད་ ང་གིས་ ཐོས་པའི་ དུས་ཚོད་ཅིག་ལུ་ བཅོམ་ལྡན་འདས་ མཉན་ཡོད་ཀྱི་ རྒྱལ་བུ་ རྒྱལ་བྱེད་ཀྱི་ ཚལ་ མགོན་མེད་ཟས་སྦྱིན་གྱི་ ཀུན་དགའ་ར་བ་ནང་ བཞུགས་ནུག། དེ་བསྒང་ བཅོམ་ལྡན་འདས་ ཀུན་དགའ་བོ་ དང་ མཉམ་སྦེ་ བསོད་སྙོམས་ལུ་ བྱོནམ་ད་ ལམ་ཁ་ལུ་ བྱིས་པ་ ལ་ལུ་གིས་ ས་ལས་ ཁང་བུ་ དང་ བང་མཛོད་ བཟོ་སྟེ་ རིན་པོ་ཆེ་ཨིན་ ཟེར་ བསམས་ཏེ་ རྩེདམོ་ རྩེ་སྡོད་ནུག། དེ་ནང་ལས་ ཁྱེའུ་ཅིག་གིས་ སངས་རྒྱས་ རྒྱང་མ་ལས་ བྱོན་པ་ མཐོང་སྟེ་ དགའ་དྲགས་ཏེ་ སྦྱིན་པ་ འབད་ནི་ཟེར་ བསམས་ནས་ བང་མཛོད་ཨིན་ ཟེར་ བསམས་པའི་ ས་ལས་ སྙིམ་པ་ གང་ བླངས་ཏེ་ སངས་རྒྱས་ལུ་ ཕུལ་བར་ གཟས་པ་ད་ ཁྱེའུ་ ཆུང་དྲགས་ཏེ་ མ་ལྷོད་པར་ གྲོགས་ཁྱེའུ་ཅིག་ལུ་ ''ཁྱོད་ ས་ཁར་ སྒུར་ ང་ ཁྱོད་ཀྱི་ གུ་ལུ་ ལོང་སྟེ་ ལྷུང་བཟེད་ནང་ བླུགས་གེ'' ཟེར་ སླབ་ནུག། གྲོགས་པོ་གིས་ཡང་ ''དེ་སྦེ་ འབད་གེ'' ཟེར་ ཁྱེའུ་དེ་ གྲོགས་པོའི་ ཕྲག་པ་ཁར་ འཛེགས་ཏེ་ ས་ སྙིམ་པ་ གང་ སངས་རྒྱས་ལུ་ ཕུལ་ནུག།
སངས་རྒྱས་ཀྱིས་ཡང་ ལྷུང་བཟེད་ མར་ ཕབ་སྟེ་ ཕུལ་བའི་ ས་འདི་ བཞེས་ནུག། བཞེས་ཞིནམ་ལས་ ཀུན་དགའ་བོ་ལུ་ གནང་སྟེ་ ''ས་འདི་ འཇིམ་པ་ བཟོ་སྟེ་ གཙུག་ལག་ཁང་ལུ་ སྐུས'' ཟེར་ བཀའ་གནང་ནུག། ''ཀུན་དགའ་བོ་ བྱིས་པ་ ཆུང་ཀུ་ འདི་གིས་ དགའ་བའི་ སེམས་ཀྱིས་ ད་ལྟ་ ང་ལུ་ ས་ ཕུལ་མི་འདི་ བཞེས་ཏེ་ ལྷ་ཁང་ལུ་ སྐུས་པའི་ བསོད་ནམས་ཀྱིས་ ང་ མྱ་ངན་ལས་ འདས་ཏེ་ ལོ་ བརྒྱ་ ལོན་པའི་ ཤུལ་ལུ་ ཁོ་ རྒྱལ་པོ་ ཨ་ཤོ་ཀ་ ཟེར་མི་ཅིག་ འགྱུར་འོང་། ཁྱེའུ་ གཞན་མི་འདི་ ཁོ་གི་ བློན་པོ་ འགྱུར་ཏེ་ འཛམ་བུ་གླིང་ལུ་ དབང་བསྒྱུར་ཞིནམ་ལས་ དཀོན་མཆོག་གསུམ་གྱི་ ཡོན་ཏན་ཡང་ ཡུལ་ ག་ར་ལུ་ བསྒྲགས་ཏེ་ རིང་བསྲེལ་ལུ་ཡང་ རྒྱས་པར་ མཆོད་པ་ འབུལ་འོང་། འཛམ་བུ་གླིང་ནང་ མཆོད་རྟེན་ བརྒྱད་ཁྲི་ བཞི་སྟོང་ ཅིག་ཆར་ བཞེངས་འོང་།'' ཟེར་ གསུངས་ནུག།', null, '[{"point": "དོན་ཚན་ཆ་ཚང་ མ་ལུས་པར་ དོན་མ་འཛོལ་བར་ (མཉན་ཡོད། བསོད་སྙོམས། བྱིས་པ་ཚུ་གིས་ ས་ལས་ ཁང་བུ་ བང་མཛོད། ཁྱེའུ་ཅིག་གིས་ ས་སྙིམ་པ་ཕུལ། གྲོགས་པོའི་ ཕྲག་པ་ལུ་ འཛེགས། ཀུན་དགའ་བོ་ལུ་ ས་ གཙུག་ལག་ཁང་ལུ་ སྐུས། ལུང་བསྟན་ - ཨ་ཤོ་ཀ། བློན་པོ། མཆོད་རྟེན་ ༨༤,༠༠༠)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ རྫོང་ཁའི་ ཞེ་ས་ ཚིག་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་ ཀྲིག་ཀྲི།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Font repaired: compare the passage with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་ལུ་རྒྱལ་བརྒྱུད་ཀྱི་རིང་ལུགས་དབུ་མ་བརྙེས་པའི་ཧེ་མར་ སྡེ་སྲིད་ལེ་ཤ་བྱོན་ཡོད་ས་ལས་ སྡེ་སྲིད་ཁྲི་རབས་མཇུག་ར་ག་གིས་མཛད་ནུག? (སྐུགས་ ༢)', 'སྡེ་སྲིད་ ཁྲི་རབས་ མཇུག་མ་ ཆོས་ལེགས་ ཡེ་ཤེས་དངོས་གྲུབ་ (སྤྱི་ལོ་ ༡༩༠༣-༡༩༠༥ དེ་ཅིག) གིས་ མཛད་ནུག།', null, '[{"point": "སྡེ་སྲིད་ ཁྲི་རབས་ མཇུག་མ་ ཆོས་ལེགས་ ཡེ་ཤེས་དངོས་གྲུབ་ (སྤྱི་ལོ་ ༡༩༠༣-༡༩༠༥ དེ་ཅིག) གིས་ མཛད་ནུག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་འདི་ འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་ནང་ འཐུས་མི་རྒྱལ་ཁབ་ཅིག་སྦེ་ ནམ་འཛུལ་ཞུགས་འབད་འབདཝ་ཨིན་ན་དང་། དུས་ཅི་སྤྱི་ལོ་ ༢༠༢༡ གི་སྤྱི་ཟླ་ ༥ པ་ནང་ སུ་ཝིཊ་ཛར་ལེནཌ་རྒྱལ་ཁབ་ཀྱི་ ཇེ་ནི་བཱ་ཁྲོམ་སྡེ་ནང་ལུ་ འཛམ་གླིང་གསོ་བའི་ཚོགས་པའི་ ལོ་བསྟར་འཛམ་གླིང་གསོ་བའི་ཚོགས་འདུ་ཐེངས་ ༧༤ པ་ནང་ འབྲུག་གི་གསོ་བའི་བློན་པོ་བདེ་ཆེན་དབང་མོ་འདི་ ཚོགས་འདུའི་གཙོ་འཛིན་སྦེ་ གནས་ཡུན་ལོ་ངོ་ག་དེམ་ཅིག་གི་དོན་ལུ་ བཙག་འཐུ་འབད་འབདཝ་ཨིན་ན་བཀོད། (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༢ ལུ་ འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་ (WHO) ནང་ འཛུལ་ཞུགས་འབད་ཡི། བློན་པོ་ བདེ་ཆེན་དབང་མོ་ ཚོགས་འདུ་ ཐེངས་ ༧༤ པའི་ གཙོ་འཛིན་སྦེ་ ལོ་ངོ་ གཅིག་གི་དོན་ལུ་ བཙག་འཐུ་འབད་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༢ ལུ་ འཛམ་གླིང་གསོ་བའི་ཚོགས་པ་ (WHO) ནང་ འཛུལ་ཞུགས་འབད་ཡི། བློན་པོ་ བདེ་ཆེན་དབང་མོ་ ཚོགས་འདུ་ ཐེངས་ ༧༤ པའི་ གཙོ་འཛིན་སྦེ་ ལོ་ངོ་ གཅིག་གི་དོན་ལུ་ བཙག་འཐུ་འབད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དམངས་གཙོའི་རིང་ལུགས་ནང་ ལྡོག་ཕྱོགས་ཚོགས་པའི་འགན་དབང་དང་ བ་སྒོའི་ལམ་ལུགས་ཚུ་ འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་རྩ་ཚན་ག་ཅི་ནང་བཀོད་ཡོདཔ་སྨོ ? (སྐུགས་ ༢)', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༨ པ་ (ལྡོག་ཕྱོགས་ཚོགས་པ) ནང་ བཀོད་ཡོདཔ་ཨིན།', null, '[{"point": "འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༨ པ་ (ལྡོག་ཕྱོགས་ཚོགས་པ) ནང་ བཀོད་ཡོདཔ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ཀྱི་དམངས་གཙོའི་ལམ་ལུགས་ནང་ འབྲུག་གི་སྤྱི་ཚོགས་འདི་ལུ་ ཁག་ཆེ་བའི་གཙུག་སྡེ་གསུམ་ཡོད་མི་ཚུ་ ག་དང་ག་ར་སྨོ? (སྐུགས་ ༢)', 'འབྲུག་རྒྱལ་པོ། རྒྱལ་ཡོངས་ཚོགས་སྡེ། རྒྱལ་ཡོངས་ཚོགས་འདུ་ (རྩ་ཁྲིམས་ཀྱི་ རྩ་ཚན་ ༡༠ པ) ཨིན།', null, '[{"point": "འབྲུག་རྒྱལ་པོ། རྒྱལ་ཡོངས་ཚོགས་སྡེ། རྒྱལ་ཡོངས་ཚོགས་འདུ་ (རྩ་ཁྲིམས་ཀྱི་ རྩ་ཚན་ ༡༠ པ) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་རྒྱལ་ཡོངས་ཚོགས་སྡེའི་ ཕྱག་འགན་གཙོ་བོ་ར་ ག་ཅི་གནངམ་སྨོ་ཟེར་བ་ཅིན་་་', null, 'རྒྱལ་ཡོངས་ཚོགས་སྡེ་ ནི་ བསྐྱར་ཞིབ་ཀྱི་ ཚོགས་ཁང་ ཨིནམ་ལས་ སྲིད་བྱུས་དང་ ཁྲིམས་ལུགས་ཚུ་ བསྐྱར་ཞིབ་འབདཝ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྡོག་ཕྱོགས་ཀྱི་རྒྱབ་སྐྱོར་སྦེ་གཞུང་སྐྱོང་ལུ་འགག་པ་རྐྱབ་ཨིན།', false, 1), ('B', 'སྲིད་བྱུས་དང་ཁྲིམས་ལུགས་ཚུ་གསར་རྩོམ་འབདཝ་ཨིན།', false, 2), ('C', 'སྲིད་བྱུས་དང་ཁྲིམས་ལུགས་ཚུ་བསྐྱར་ཞིབ་འབདཝ་ཨིན།', true, 3), ('D', 'གཞུང་སྐྱོང་གི་ཁས་བླངས་འགྲུབ་ནི་ལུ་རྒྱབ་སྐྱོར་ཕུལཝ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་སྐུ་མྱ་ངན་ལས་འདས་ས་འདི་ ་་་་་་་་་་་་་་་་་་་ ཨིན།', null, 'སངས་རྒྱས་ རྩྭ་མཆོག་གྲོང་ (Kushinagar) ལུ་ མྱ་ངན་ལས་ འདས་ནུག།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲོང་ཁྱེར་མཉན་ཡོད་ལུ་', false, 1), ('B', 'རྡོ་རྗེ་གདན་ལུ་', false, 2), ('C', 'ལུམྦ་ནི་ལུ་', false, 3), ('D', 'རྩྭ་མཆོག་གྲོང་ལུ་', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་གིས་འབད་བ་ཅིན་ ནང་པའི་ཆོས་སྒོར་ཞུགས་ཏེ་ ཆོས་སྒྲུབ་པའི་སྐབས་སུ་ བླམ་དང་སློབ་དཔོན་ཚུ་གིས་ ཞལ་ལས་གསུངས་རིགས་གསུངས་ཚད་དང་ ཡིག་ཐོག་བཀོད་རིགས་བཀོད་ཚད་ག་ར་ལུ་་་་་་', null, '''བསྲེག་བཅད་བདར་བའི་གསེར་བཞིན་དུ། །ལེགས་པར་བརྟགས་ལ་ང་ཡི་བཀའ། །བླང་བྱ་'' - ལེགས་ཤོམ་སྦེ་ བརྟགས་དཔྱད་ འབད་དེ་ བསྒྲུབ་དགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper I", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བསྲེགས་བཅད་བདར་བའི་གསེར་བཞིན་དུ་ ལེགས་ཤོམ་སྦེ་བརྟགས་ཤིང་དཔྱད་དེ་བསྒྲུབ་དགོ་ཟེར་གསུངས་ནུག།', true, 1), ('B', 'གོ་དོན་དབྱེ་བ་མ་དཔྱད་པར་ རང་གི་སེམས་ཀྱིས་ ཁོང་ལུ་དགའ་མི་དགའ་བལྟ་སྟེ་བསྒྲུབ་དགོ་ཟེར་གསུངས་ནུག', false, 2), ('C', 'བརྟགས་ཤིང་དཔྱད་ནིའི་རྩིས་མ་རྐྱབ་པར་ གཙོ་བོ་དད་པ་དང་མོས་གུས་བསྐྱེད་དེ་བསྒྲུབ་དགོ་ཟེར་གསུངས་ནུག།', false, 3), ('D', 'བརྟགས་ཤིང་གང་ཡང་མ་དཔྱད་པར་ ཕང་ཕང་ར་གུས་ཞབས་བསྐྱེད་དེ་བསྒྲུབ་དགོ་ཟེར་གསུངས་ནུག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྒྱལ་ཡོངས་ གཞས་ཚིག་ (national anthem) གི་ མིང་ ག་ཅི་ཨིན་ན་དང་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ བརྩམས་ཡི? (སྐུགས་ ༢)', 'འབྲུག་ཙན་དན་ ཨིན། ཚིག་ སྤྱི་ལོ་ ༡༩༥༣ ལུ་ དྲག་ཤོས་ རྒྱལ་མདུན་ འཕྲིན་ལས་ (Dasho Gyaldun Thinley) གིས་ བརྩམས་ཡི།', null, '[{"point": "འབྲུག་ཙན་དན་ ཨིན། ཚིག་ སྤྱི་ལོ་ ༡༩༥༣ ལུ་ དྲག་ཤོས་ རྒྱལ་མདུན་ འཕྲིན་ལས་ (Dasho Gyaldun Thinley) གིས་ བརྩམས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྒྱལ་ཡོངས་ རྩེད་མོ་ ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)', 'མདའ་རྩེད་ (archery) ཨིན།', null, '[{"point": "མདའ་རྩེད་ (archery) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ ཆུ་གློག་ ལས་འགུལ་ ཆེན་པོ་ དང་པ་ ཆུ་ཁ་ ཆུ་གློག་ གི་ གློག་ཤུགས་ མེ་ག་ཝཱཊ་ ག་དེམ་ཅིག་ཨིན་ན? (སྐུགས་ ༢)', 'མེ་ག་ཝཱཊ་ ༣༣༦ ཨིན། (སྤྱི་ལོ་ ༡༩༨༦-༨༨ ལུ་ ལག་ལེན་ འགོ་བཙུགས)', null, '[{"point": "མེ་ག་ཝཱཊ་ ༣༣༦ ཨིན། (སྤྱི་ལོ་ ༡༩༨༦-༨༨ ལུ་ ལག་ལེན་ འགོ་བཙུགས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་ལུ་ རྒྱང་མཐོང་ དང་ ཡོངས་འབྲེལ་ (internet) སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ འགོ་བཙུགས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༩༩ ལུ་ (མི་དབང་འབྲུག་རྒྱལ་བཞི་པའི་ རྒྱལ་སྲིད་ ལོ་ ༢༥ འཁོར་བའི་ དུས་སྟོན་ ཟླ་ ༦ ཚེས་ ༢) འགོ་བཙུགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༩༩ ལུ་ (མི་དབང་འབྲུག་རྒྱལ་བཞི་པའི་ རྒྱལ་སྲིད་ ལོ་ ༢༥ འཁོར་བའི་ དུས་སྟོན་ ཟླ་ ༦ ཚེས་ ༢) འགོ་བཙུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་དང་ རྒྱལ་མོ་ རྗེ་བཙུན་པདྨ་ གཉིས་ཀྱི་ ཆུང་སྟོན་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ས་གནས་ ག་ཏེ་ལུ་ མཛད་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༢༠༡༡ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༡༣ ལུ་ སྤུ་ན་ཁ་ རྫོང་ནང་ མཛད་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༡༡ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༡༣ ལུ་ སྤུ་ན་ཁ་ རྫོང་ནང་ མཛད་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K15', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K15';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གིས་ འཛམ་གླིང་ ཨོ་ལིམ་པིཀ་ རྩེད་འགྲན་ནང་ འགོ་དང་པ་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ རྩེད་མོ་ ག་ཅི་ཐོག་ལས་ བཅའ་མར་གཏོགས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༤ ལུ་ (ལོས་ ཨེན་ཇེ་ལིས) མདའ་རྩེད་ ཐོག་ལས་ བཅའ་མར་གཏོགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༤ ལུ་ (ལོས་ ཨེན་ཇེ་ལིས) མདའ་རྩེད་ ཐོག་ལས་ བཅའ་མར་གཏོགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K16', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K16';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐ་ལ་ ཆུ་གློག་ ལས་འགུལ་ གྱི་ གློག་ཤུགས་ ...', null, 'ཐ་ལ་ ཆུ་གློག་ མེ་ག་ཝཱཊ་ ༡༠༢༠ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་ག་ཝཱཊ་ ༣༣༦ ཨིན།', false, 1), ('B', 'མེ་ག་ཝཱཊ་ ༡༠༢༠ ཨིན།', true, 2), ('C', 'མེ་ག་ཝཱཊ་ ༡༢༠༠ ཨིན།', false, 3), ('D', 'མེ་ག་ཝཱཊ་ ༧༢༠ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་ལུ་ བཱི་མོ་བཱའིལ་ (mobile phone) ཞབས་ཏོག་ འགོ་དང་པ་ སྤྱི་ལོ་ ...', null, 'འབྲུག་གློག་འཕྲིན་ (B-Mobile) སྤྱི་ལོ་ ༢༠༠༣ ལུ་ འགོ་བཙུགས་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༠༠༣ ལུ་ འགོ་བཙུགས་ཡི།', true, 1), ('B', '༢༠༡༠ ལུ་ འགོ་བཙུགས་ཡི།', false, 2), ('C', '༢༠༠༨ ལུ་ འགོ་བཙུགས་ཡི།', false, 3), ('D', '༡༩༩༩ ལུ་ འགོ་བཙུགས་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ གསར་ཤོག་ དང་པ་ ཀུན་གསལ་ སྤྱི་ལོ་ ...', null, 'ཀུན་གསལ་ སྤྱི་ལོ་ ༡༩༦༧ ལུ་ གཞུང་གི་ ཡིག་ཆ་ སྦེ་ འགོ་བཙུགས་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༩༨༦ ལུ་ འགོ་བཙུགས་ཡི།', false, 1), ('B', '༡༩༩༩ ལུ་ འགོ་བཙུགས་ཡི།', false, 2), ('C', '༡༩༦༧ ལུ་ འགོ་བཙུགས་ཡི།', true, 3), ('D', '༡༩༧༤ ལུ་ འགོ་བཙུགས་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲུང་ཁྲུང་ དཀར་མོ་ (black-necked crane) དགུན་ཁ་ ཡོང་སྡོད་སའི་ ལུང་པ་ མཐོང་བ་ ཆེ་ཤོས་ ...', null, 'དབང་འདུས་ཕོ་བྲང་ ཕོབ་རྗེ་ཁ་ ལུང་པ་ལུ་ ཁྲུང་ཁྲུང་ མང་ཤོས་ ཡོངམ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕོབ་རྗེ་ཁ་ ཨིན།', true, 1), ('B', 'སྤ་རོ་ ཨིན།', false, 2), ('C', 'ཧཱ་ ཨིན།', false, 3), ('D', 'བུམ་ཐང་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ དང་འཁྲིལ་ འབྲུག་རྒྱལ་པོ་ མཆོག་ དགུང་ལོ་ ...', null, 'རྩ་ཁྲིམས་ཀྱི་ རྩ་ཚན་ ༢ པ་ ལྟར་ དགུང་ལོ་ ༦༥ ལོན་པ་ཅིན་ དགོངས་ཞུ་ གནང་དགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧༠ ལུ་ རྒྱལ་སྲིད་ཀྱི་ ཕྱག་འགན་ ལས་ དགོངས་ཞུ་ གནང་དགོ།', false, 1), ('B', '༦༥ ལུ་ རྒྱལ་སྲིད་ཀྱི་ ཕྱག་འགན་ ལས་ དགོངས་ཞུ་ གནང་དགོ།', true, 2), ('C', '༧༥ ལུ་ རྒྱལ་སྲིད་ཀྱི་ ཕྱག་འགན་ ལས་ དགོངས་ཞུ་ གནང་དགོ།', false, 3), ('D', '༦༠ ལུ་ རྒྱལ་སྲིད་ཀྱི་ ཕྱག་འགན་ ལས་ དགོངས་ཞུ་ གནང་དགོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ དངུལ་ཁང་ དང་པ་ འབྲུག་རྒྱལ་གཞུང་ དངུལ་ཁང་ (Bank of Bhutan) སྤྱི་ལོ་ ...', null, 'འབྲུག་རྒྱལ་གཞུང་ དངུལ་ཁང་ སྤྱི་ལོ་ ༡༩༦༨ ལུ་ གཞི་བཙུགས་ཡི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༩༩༦ ལུ་ གཞི་བཙུགས་ཡི།', false, 1), ('B', '༡༩༨༢ ལུ་ གཞི་བཙུགས་ཡི།', false, 2), ('C', '༡༩༧༤ ལུ་ གཞི་བཙུགས་ཡི།', false, 3), ('D', '༡༩༦༨ ལུ་ གཞི་བཙུགས་ཡི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༡༧ ལོའི་ མི་རློབས་ དང་ ཁྱིམ་གཞིས་ ཐོ་བཀོད་ ལྟར་ འབྲུག་གི་ མི་རློབས་ ...', null, 'PHCB 2017 ལྟར་ མི་རློབས་ ༧༣༥,༥༥༣ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one whose answer could not be confirmed (or a repeat): check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧༦༣,༢༤༩ ཨིན།', false, 1), ('B', '༧༣༥,༥༥༣ ཨིན།', true, 2), ('C', '༦༩༥,༨༢༢ ཨིན།', false, 3), ('D', '༨༠༠,༡༢༩ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
commit;

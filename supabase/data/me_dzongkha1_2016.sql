-- ME Paper I (Dzongkha category): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཀ༽ འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་འདི་ ངོས་བཟུང་སྟེ་ སྐད་ཡིག་འདི་ སྔར་ལས་ད་ལྟོའི་བར་ ཡར་རྒྱས་ཀྱི་འགྱུར་བ་ག་དེ་སྦེ་འོངས་ཡི་ག་དང་ རྒྱལ་ཡོངས་སྐད་ཡིག་འདི་ ཡར་རྒྱས་གཏང་དགོ་པ་ཅིན་ ད་ལྟོ་གོང་འཕེལ་དང་ དར་ཁྱབ་གཏང་བཞིན་པ་འདི་ལས་ལྷག་སྟེ་ ག་དེ་སྦེ་ར་གཏང་དགོཔ་འདུག་གོ་ ཁུངས་དང་སྦྲགས་ཏེ་བཀོད་ཅིག', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: རྫོང་ཁ་ འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་ སྐད་ཡིག་ དང་ ངོ་རྐྱང་ ཨིནམ་ རྩ་ཁྲིམས་ ཆེན་མོའི་ རྩ་ཚན་ ༡ པ་ ནང་ བཀོད་ཡོད།
ཡར་རྒྱས་ ཀྱི་ འགྱུར་བ: ༡. ཧེ་མ་ རྫོང་ ཚུ་ནང་ ཆོས་སྐད་ དང་ ཁ་སྐད་ ཐོག་ ལཱ་ འབད་སྲོལ་ ཡོདཔ་ལས་ "རྫོང་ཁ" ཟེར་ མིང་ ཐོན། ༢. སྤྱི་ལོ་ ༡༩༧༡ ལུ་ རྒྱལ་ཡོངས་ སྐད་ཡིག་ སྦེ་ ཆ་འཇོག ༣. ༡༩༨༦ ལུ་ རྫོང་ཁ་ གོང་འཕེལ་ ལྷན་ཚོགས་ གཞི་བཙུགས་ ཏེ་ ཡིག་སྦྱོར་ ཚིག་མཛོད་ བརྡ་སྤྲོད་ ཚུ་ ཚད་ལྡན་ བཟོ། ༤. གློག་རིག་ ནང་ རྫོང་ཁའི་ ཡིག་གཟུགས་ (Unicode) དང་ ཡིག་སྒྲོམ།
ད་ལས་ཕར: ༡. གཞུང་ དང་ ཚོང་ཁང་ གི་ ཡིག་ཆ་ ཁག་ རྫོང་ཁ་ ཐོག་ ལག་ལེན། ༢. ན་གཞོན་ ཚུ་ལུ་ གློག་རིག་ (app, game, ཚིག་མཛོད) ཐོག་ རྫོང་ཁ་ ལྷབ་ནི། ༣. སློབ་དཔོན་ ཚུ་ལུ་ སྦྱོང་བརྡར་ དང་ སྤྲོ་བའི་ སློབ་སྟོན་ ཐབས་ལམ། ༤. རྩོམ་རིག་ དཔེ་དེབ་ བརྙན་འཕྲིན་ གཞས་ ཚུ་ ཡར་སེང། ༥. ཁྱིམ་ནང་ ཕམ་ ཚུ་གིས་ བུ་ཚ་ ལུ་ རྫོང་ཁ་ སླབ།
མཇུག་བསྡུ: སྐད་ཡིག་ འདི་ རྒྱལ་ཁབ་ ཀྱི་ ངོ་རྐྱང་ ཨིནམ་ལས་ མི་ རེ་རེ་ གིས་ འགན་ཁུར་ བཞེས་དགོ།', null, '[{"point": "ཡར་རྒྱས་ཀྱི་ འགྱུར་བ་: ཆོས་སྐད་ ལས་ རྫོང་ཁ་ - རྫོང་ཁག་ ཚུ་ནང་ སྐད་ (རྫོང་ཁ་ ཟེར་ མིང) ། ༡༩༧༡ རྒྱལ་ཡོངས་ སྐད་ཡིག། རྫོང་ཁ་ གོང་འཕེལ་ ལྷན་ཚོགས་ (༡༩༨༦)། ཡིག་སྦྱོར་ ཚིག་མཛོད་ བརྡ་སྤྲོད། གློག་རིག (Unicode, ཡིག་གཟུགས)། རྩ་ཁྲིམས་ ཆེན་མོ།", "marks": 6}, {"point": "ད་ལས་ཕར་ ཐབས་ལམ་: གཞུང་གི་ ཡིག་ཆ་ ག་ར་ རྫོང་ཁ། འཕྲུལ་རིག་ (app, ཚིག་མཛོད) བརྙན་འཕྲིན། ན་གཞོན་ ཚུ་ལུ་ སྤྲོ་བ། སློབ་དཔོན་ སྦྱོང་བརྡར། དཔེ་དེབ་ དང་ རྩོམ་རིག། ཁྱིམ་ནང་ སླབ། ཁུངས་ ཁ་གསལ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ ཁྱོད་ར་ ཞི་གཡོག་ཆོས་རྒྱུགས་ནང་ལས་ བཙག་འཐུ་གྲུབ་པ་ཅིན་ གཞུང་རྩ་བ་གསུམ་ལུ་ཕྱག་ཕྱིད་ ག་དེ་སྦེ་ཞུ་ནི་ཨིན་ན་ ཞུ་ཐངས་ཀྱི་རིམ་པ་ རང་སོའི་བསམ་འཆར་དང་འཁྲིལ་ཏེ་ རྒྱས་བསྡུས་རན་ཏོག་ཏོ་ཅིག་བཀོད།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ཞི་གཡོག་ ལུ་ བཙག་འཐུ་ གྲུབ་ནི་ འདི་ རྩ་བ་གསུམ་ (མི་དབང་ མངའ་བདག་ རིན་པོ་ཆེ། རྒྱལ་ཁབ། མི་སེར) ལུ་ ཕྱག་ཕྱིད་ ཞུ་ནིའི་ གོ་སྐབས་ ཨིན།
ཞུ་ཐངས་ ཀྱི་ རིམ་པ: ༡. ཞི་གཡོག་ གི་ བཅའ་ཡིག་ དང་ སྤྱོད་ལམ་ (Civil Service Code) ལུ་ གནས། ༢. ཁ་ཙམ་ མེན་པར་ དྲང་བདེན་ དང་ ལོག་སྤྱོད་ མེདཔ་ སྦེ་ ལཱ་ འབད། ༣. མི་སེར་ ལུ་ ཞབས་ཏོག་ མགྱོགས་དྲགས་ དང་ གུས་ཞབས་ ཀྱི་ སྒོ་ལས་ ཞུ། ༤. གཞུང་ གི་ ཅ་ཆས་ དང་ དུས་ཚོད་ ལུ་ ཁེ་ཕན་ ཅན་ སྦེ་ ལག་ལེན། ༥. ལཱ་ནང་ ལྷབ་སྦྱོང་ མཐུད་དེ་ འཇོན་ཐངས་ ཡར་སེང། ༦. སྐད་ཡིག་ དང་ སྲོལ་རྒྱུན་ (སྒྲིག་ལམ་རྣམ་གཞག) བདག་འཛིན།
མཇུག་བསྡུ: ཞི་གཡོག་པ་ ཅིག་ གི་ ཕྱག་ཕྱིད་ འདི་ རྒྱལ་ཁབ་ ཀྱི་ དགའ་སྐྱིད་ དང་ ཉེན་སྲུང་ ལུ་ ཕན་པའི་ ལཱ་ ཨིན།', null, '[{"point": "རྩ་བ་གསུམ་ (མི་དབང་ མངའ་བདག། རྒྱལ་ཁབ། མི་སེར) ངོས་འཛིན་ དང་ ཞི་གཡོག་པའི་ འགན་ཁུར་ (ཞི་གཡོག་ སྤྱོད་ལམ་ - ཁ་ཙམ་ མེན་པར་ ལག་ལེན)", "marks": 6}, {"point": "ཕྱག་ཕྱིད་ ཞུ་ཐངས་: དྲང་བདེན། ཁྲིམས་ ལུ་ གནས་ ཞབས་ཏོག་ མགྱོགས་དྲགས། མི་སེར་ ལུ་ གུས་ཞབས། ལོག་སྤྱོད་ མེདཔ། འཇོན་ཐངས་ དང་ ལྷབ་སྦྱོང་ མཐུད་དེ། དཔེ་ ཁ་གསལ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ གཏང་ཡིག་གི་སྐབས་ སྔར་སྲོལ་གྱི་འབྲི་ཐངས་ནང་ལུ་ ཁྱད་ཆོས་ཚང་དགོཔ་ག་ཅི་ར་འདུག་ག་ ཁུངས་དུམ་གྲ་ཅིག་གཟང་ཞིན་ན་ རང་གི་ཨའི་ལུ་བཀའ་དྲིན་ཆེ་ལུགས་ཀྱི་སྐོར་ལས་ བསྟོད་པ་རྐྱབ་སྟེ་ གཏང་ཡིག་འབྲི་ཐངས་ཀྱི་དཔེ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ཁྱད་ཆོས: སྔར་སྲོལ་ གཏང་ཡིག་ ནང་ ༡. མགོ་ཡིག་ (༄། བཀྲ་ཤིས་བདེ་ལེགས་ ཡང་ན་ ཕྱག་འཚལ) ༢. ཡིག་སྐུར་ས་ ཀྱི་ ཁ་བྱང་ ལུ་ ཞེ་ས་ དང་ བསྟོད་ཚིག ༣. བར་དོན་ (ཞུ་དོན) ཀྲིག་ཀྲི ༤. མཇུག་ཚིག་ དང་ སྨོན་ལམ ༥. ཟླ་ཚེས་ དང་ མཚན་རྟགས་ ཚུ་ དགོ། ཁུངས - ཡིག་སྐུར་ ས་ གི་ གོ་གནས་ དང་ འཁྲིལ་ཏེ་ ཞེ་ས་ མཐུན་པ་ ཅིག་ དགོཔ་ལས།
དཔེ:
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
བཀའ་དྲིན་ ཟླ་མེད་ ཕ་ཡུལ་ ཀྱི་ ཁང་ཁྱིམ་ ནང་ ཞུགས་པའི་ བྱམས་བརྩེ་ ཡོན་ཏན་ ཀུན་ལྡན་ གཅེས་པའི་ ཨའི་ མཆོག་ ལུ།
ཨའི་ གིས་ ང་ ལྟོ་ནང་ ཡོད་པའི་ བསྒང་ལས་ དཀའ་སྡུག་ ཁུར་ཏེ་ གསོ་སྐྱོང་ འབད་ཡི། ང་ ན་ཚ་ ཕོག་པའི་ སྐབས་ ཉིན་མཚན་ མེད་པར་ སྐྱོང་ཡི། ཤེས་ཡོན་ གྱི་ མཐུན་རྐྱེན་ དང་ ཀུན་སྤྱོད་ བཟང་པོ་ གི་ བསླབ་བྱ་ གནང་ཡི། ཨའི་ གི་ བཀའ་དྲིན་ འདི་ རི་རྒྱལ་ ལྷུན་པོ་ ལས་ མཐོ་ མཚོ་ ལས་ གཏིང་ཟབ།
ཨའི་ ཡུན་རིང་ སྐུ་ཁམས་ བཟང་ སྟེ་ བཞུགས་ ཟེར་ སྨོན་ལམ་ ཞུ། བུ་ ...... ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ གཏང་ཡིག་ གི་ ཁྱད་ཆོས་: མགོ་ཡིག (༄། བཀྲ་ཤིས་བདེ་ལེགས) ཞེ་ས་ཅན་གྱི་ ཁ་བྱང་ སྤེལ་ཚིག་ (བསྟོད་ཚིག) བར་གྱི་ ཞུ་དོན། མཇུག་ཚིག སྨོན་ལམ་ ཟླ་ཚེས་ མཚན་རྟགས་ - ཁུངས་ དང་བཅས།", "marks": 6}, {"point": "ཨའི་ གི་ བཀའ་དྲིན་ བསྟོད་པ་: ལྟོ་ནང་ ལས་ གསོ་སྐྱོང། ན་ཚ་ ཁུར། ཤེས་ཡོན་ གྱི་ མཐུན་རྐྱེན། བསླབ་བྱ - དཔེ་ ཁ་གསལ།", "marks": 6}, {"point": "སྙན་ཚིག་ དང་ ཞེ་ས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF.", "The bracketed note at the end of this item could not be read in the PDF and was left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ གཏང་ཡིག་གི་སྐབས་ རང་གི་མཛའ་གྲོགས་ལུ་བྱམས་པའི་བརྩེ་བ་ཡོད་ལུགས་ཀྱི་སྐོར་ལས་ སྙན་ངག་གི་ཚིག་ཚོགས་བཙུགས་ཐོག་ལས་ བསྟོད་པ་རྐྱབ་སྟེ་ སྔར་སྲོལ་གྱི་འབྲི་ཐངས་ནང་ལུ་ མཛའ་ཡིག་ (love letter) འབྲི་ཐངས་ཀྱི་དཔེ་ཅིག་བྲིས། (ཕོ་མོའི་མིང་ངོ་མ་མ་བཙུགས།)', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
ཡིད་ ལུ་ ཟླ་བ་ ཤར་ བཟུམ་ གྱི་ འོད་ སྟོན་ མི་ སྙིང་ གི་ གཏམ་ ཉན་ས་ གཅེས་པའི་ མཛའ་གྲོགས་ ...... ལུ།
ཁྱོད་ ཀྱི་ བཞིན་ འདི་ དཔྱིད་ཀྱི་ པདྨ་ བཞིན་ དུ་ མཛེས། ཁྱོད་ ཀྱི་ སེམས་ འདི་ ཆུ་ གཙང་མ་ བཞིན་ དྭངས། ཁྱོད་ ཀྱི་ ཀུན་སྤྱོད་ དྲང་པོ་ དང་ ཡོན་ཏན་ ཅན་ ཨིནམ་ལས་ ང་གི་ སེམས་ ཁྱོད་ ལུ་ བྱམས་བརྩེ་ ཆེ་བ་ ཅིག་ སྐྱེས།
རི་ མཐོ་ ལུ་ ན་བུན་ འཁྱིལ་ བཞིན་ དུ་ ང་གི་ བསམ་པ་ ཉིན་ཚན་ ཁྱོད་ ཀྱི་ ཁར་ འཁྱིལ། ཁྱོད་ དང་ ང་ ཉིམ་ ཟླ་ བཟུམ་ སྦེ་ ནམ་ཡང་ མི་ འབྲལ་བར་ སྡོད་ ཚུགས་པ་ སྨོན།
ཁྱོད་ ཀྱི་ ལན་ ཉི་མ་ བཟུམ་ སྦེ་ རེ་ སྒུག་ ཡོད།
ཁྱོད་ ཀྱི་ མཛའ་གྲོགས་ ...... ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ གཏང་ཡིག་ གི་ བཀོད་རྣམ་ (མགོ་ཡིག ཁ་བྱང་ སྤེལ་ཚིག་ མཇུག་ཚིག་ ཟླ་ཚེས) - མིང་ ངོ་མ་ མ་བཙུགས།", "marks": 5}, {"point": "བྱམས་བརྩེ་ ཡོད་ལུགས་ དང་ བསྟོད་པ་ (ཡོན་ཏན་ ཀུན་སྤྱོད་ ཞལ་ལྷ)", "marks": 5}, {"point": "སྙན་ངག་ གི་ ཚིག་ཚོགས་ (དཔེ་ ཟླ་བ་ མེ་ཏོག་ ...)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

རྫོང་ཁའི་ཡི་གུ་ལུ་ ལྷོ་ཡིག་ཟེར་མགྱོགས་ཡིག་དང་ དབུ་ཅན་ཟེར་ཚུགས་ཡིག་ཅིག་དང་ལྷམ་པ་མ་འདྲཝ་གཉིས་ཡོད། མགྱོགས་ཡིག་འདི་ དུས་རབས་བརྒྱད་པའི་ནང་ འབྲུག་བུམ་ཐང་གི་རྒྱལ་པོ་སིན་དྷུ་རཱ་ཛ་གི་སྐབས་ལུ་ གུ་རུ་རིན་པོ་ཆེ་བུམ་ཐང་སྐུ་རྗེས་ལུ་བྱོན་ཐེངས་གཉིས་པའི་སྐབས་ ཕྱག་ཞུ་མི་ལོ་ཙཱ་བ་ལྡན་མ་རྩེ་མང་གིས་བརྩམས་གནང་ནུག། དེ་ཡང་བཀའ་ཐང་གསེར་ཕྲེང་ལེའུ་བརྒྱད་ཅུ་པའི་ནང་། རྒྱ་ཆོས་བོད་ལུ་སྒྱུརཝ་ད་ འབྲུག་ལས་ཤོག་ཀུ་ལེན་ཡོད་ཚུལ་ཐོནམ་བཞིན་དུ་ ཤུལ་མར་དེའི་དྲིན་གསོ་ལུ་ ལྡན་མ་རྩེ་མང་ཡི་གུའི་སྲོལ་བཙུགས་པར་བཏང་སྟེ་ བུམ་ཐང་སྐུ་རྗེས་ལུ་བརྩམས་ནུག།

མགྱོགས་ཡིག་འདི་ འབྲུག་རྒྱལ་ཁབ་ནང་ཡི་གུ་དར་བའི་ཧ་ཤོས་ཅིག་ཨིནམ་མ་ཚད་ ཡི་གུ་འདི་འབྲུག་རྒྱལ་ཁབ་རྐྱངམ་གཅིག་ནང་མ་གཏོགས་ རྒྱལ་ཁབ་གཞན་ག་ཏེ་ལུ་ཡང་འབྲི་སྲོལ་མེདཔ་ལས་ འདི་ལུ་ ལྷོ་ཡིག་ཟེར་བའི་མིང་ཡང་དར་ཁྱབ་སོང་ནུག། མགྱོགས་ཡིག་དར་ཏེ་ལོ་ངོ་བརྒྱ་ཕྲག་ ༣ དེ་ཅིག་སོང་བའི་ཤུལ་ལས་ ཚུགས་ཡིག་འདི་དར་ནུག།

ཚུགས་ཡིག་འདི་ལུ་ དབུ་ཅན་ཟེར་ཡང་བབཔ་ཨིན། ཚུགས་ཡིག་འདི་འབྲུག་རྒྱལ་ཁབ་ནང་དར་ཞིནམ་ལས་ འབྲུག་མི་ལག་རྩལ་མཁས་པ་ཚུ་གིས་ གསར་གཏོད་འབད་དེ་ འབྲུག་པའི་ཚུགས་ཡིག་ཟེར་ བོད་ཀྱི་ཚུགས་ཡིག་དང་ཡིག་བཟོ་དུམ་གྲ་རེ་མ་འདྲ་བའི་ཁྱད་པར་ཡང་ཆགས་ཏེ་ཡོད། འབྲུག་ལུ་ཚུགས་ཡིག་དང་མགྱོགས་ཡིག་གཉིས་ཀྱི་བར་ན་ལས་ མགྱོགས་ཚུགསམ་ཟེར་མི་ཅིག་ཡང་ དར་ཁྱབ་བྱུང་སྟེ་ཡོད་རུང་ ད་རེས་ནངས་པར་ལག་ལེན་འཐབ་སྲོལ་མེད།

༡༽ འབྲུག་གི་མགྱོགས་ཡིག་འདི་ མཁས་པ་ག་གིས་བརྩམས་ཡི། དུས་རབས་ནམ་བརྩམས་ཡི། བརྩམས་ས་ག་ཏེ་ཨིན་པས། (སྐུགས་ ༣)', 'མགྱོགས་ཡིག་ འདི་ ལོ་ཙཱ་བ་ ལྡན་མ་རྩེ་མང་ གིས་ དུས་རབས་ བརྒྱད་པ་ ནང་ (གུ་རུ་ རིན་པོ་ཆེ་ བུམ་ཐང་ ལུ་ བྱོན་ ཐེངས་ གཉིས་པའི་ སྐབས) བུམ་ཐང་ སྐུ་རྗེས་ ལུ་ བརྩམས་ཡི།', null, '[{"point": "ལོ་ཙཱ་བ་ ལྡན་མ་རྩེ་མང་ གིས། དུས་རབས་ བརྒྱད་པ་ (གུ་རུ་ བུམ་ཐང་ ལུ་ བྱོན་ ཐེངས་ གཉིས་པའི་ སྐབས)། བུམ་ཐང་ སྐུ་རྗེས་ ལུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2016b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ རྒྱ་ཆོས་བོད་ལུ་བསྒྱུར་བའི་སྐབས་ འབྲུག་ལས་གྲོགས་རམ་ག་ཅི་ཟེར་མི་ཕུལ་ཕུལཝ་ཨིན་ན། (སྐུགས་ ༣)', 'རྒྱ་ཆོས་ བོད་ ལུ་ བསྒྱུར་བའི་ སྐབས་ འབྲུག་ ལས་ ཤོག་ཀུ་ ཕུལ་ཡི། (བཀའ་ཐང་ གསེར་ཕྲེང་ ལེའུ་ ༨༠ པ་ ལྟར)', null, '[{"point": "ཤོག་ཀུ་ (ཤོག་བུ) ཕུལ་ཡི།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2016b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ མགྱོགས་ཡིག་གི་མིང་གཞན་ ག་ཅི་ཟེར་མི་འདི་ འཐོན་ནི་འདུག་གོ། (སྐུགས་ ༣)', 'མགྱོགས་ཡིག་ འདི་ འབྲུག་ རྐྱངམ་ཅིག་ ནང་ འབྲི་སྲོལ་ ཡོདཔ་ལས་ ལྷོ་ཡིག་ ཟེར་ མིང་ ཐོན་ཡི།', null, '[{"point": "ལྷོ་ཡིག", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2016b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ འབྲུག་པའི་ཚུགས་ཡིག་འདི་ བརྩམས་པའི་དུས་རབས་ནམ་ལས་ཕོག་ནི་ཨིན་པས་གོ། (སྐུགས་ ༣)', 'མགྱོགས་ཡིག་ དུས་རབས་ ༨ པ་ ནང་ དར་ཞིནམ་ལས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ༣ དེ་ཅིག་ སོང་བའི་ ཤུལ་ལས་ ཚུགས་ཡིག་ དར་ཡོདཔ་ལས་ དུས་རབས་ ༡༡ པ་ དེ་ཅིག་ ལས་ ཕོགཔ་ཨིན།', null, '[{"point": "མགྱོགས་ཡིག་ དར་ཏེ་ ལོ་ངོ་ ༣༠༠ དེ་ཅིག་ ཤུལ་ལས་ - དུས་རབས་ ༡༡ པ་ དེ་ཅིག་ ལས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2016b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཚུགས་ཡིག་གི་མིང་གཞན་ག་ཅི་ཨིན་པས། (སྐུགས་ ༣)', 'ཚུགས་ཡིག་ ལུ་ དབུ་ཅན་ ཟེར་ཡང་ སླབ། (འབྲུག་པའི་ ཚུགས་ཡིག)', null, '[{"point": "དབུ་ཅན", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2016b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ ཆོས་སྐད་ནང་ཡོད་པའི་ དཔལ་ཕག་མོ་གྲུ་པའི་རྣམ་ཐར་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

༈ དཔལ་ཕག་མོ་གྲུ་པ་རྡོ་རྗེ་རྒྱལ་པོ་ནི། ཁམས་འབྲི་རྒྱུད་རྨེ་ཤོད་དུ། ཡབ་ཨ་དར་དང༌། ཡུམ་བཙུན་ནེ་བྱ་བའི་སྲས་སུ་རབ་བྱུང་གཉིས་པའི་ལྕགས་སྟག་༼༡༡༡༠༽ ལོར་འཁྲུངས། དགུང་ལོ་དགུ་ན་བྱ་ཁྱི་ལྷ་ཁང་དུ་མཁན་པོ་ཚུལ་ཁྲིམས་མིང་ཅན་དང༌། སློབ་དཔོན་འོད་ཟེར་རྒྱལ་མཚན་གཉིས་ལ་རབ་ཏུ་བྱུང༌། སྤྱིར་བླ་མ་མང་དུ་བསྟེན། ཁྱད་པར་ས་ཆེན་ཀུན་དགའ་སྙིང་པོ་ལ་ལམ་འབྲས་ཞུས་ནས་བསྒོམས་པས་ཉམས་བཟང་པོ་བྱུང་བ་ལ་ས་ཆེན་གྱིས་མཐོང་ལམ་དུ་ངོ་སྤྲད།

དེ་ནས་སྒམ་པོར་བྱོན་ནས། སྒམ་པོ་བ་ལ་མངའ་བའི་དབང་ཁྲིད་མན་ངག་ཐམས་ཅད་ཞུས་ནས། སྐུ་མ་གཤེགས་བར་དྲུང་དུ་བཞུགས། དེ་རྗེས་ཀྱང་སྒོམ་ཚུལ་གྱི་ཞབས་ཕྱིར་ལོ་གཅིག་བཞུགས་ནས་ཕག་མོ་གྲུར་བྱོན་ཏེ་འཇག་སྤྱིལ་ཙམ་གྱི་བཞུགས་གནས་ལ་བརྟེན་ནས་གདན་ཆགས་པས། མཚན་དངོས་རྡོ་རྗེ་རྒྱལ་པོ་ཡིན་ཡང༌། ཕག་མོ་གྲུ་པ་དང༌། མཐའ་ར་པར་གྲགས། ཞེ་དགུ་ནས་རེ་གཅིག་གི་བར་འགྲོ་དོན་མཛད་པས། འཁོར་བསམ་གྱིས་མི་ཁྱབ་པ་འདུས་ཏེ། ཚོགས་པ་བརྒྱད་བརྒྱ་ལ་གདུགས་ཐོགས་ལྔ་བརྒྱ་ཟེར་བ་བྱུང་ཞིང༌། བཞུགས་གནས་ལའང་མཐའ་ར་ཀུན་བཟང་ནགས་ཚལ་ཞེས་གྲགས་ལ། མི་རྣམས་ཀྱིས་འོག་མིན་གྱི་ཞིང་བྱས་ཀྱང་ནགས་ཚལ་འདི་ཁ་དང༌། སྟོན་པ་རྡོ་རྗེ་འཆང་བྱས་ཀྱང་བདེ་གཤེགས་ཕག་གྲུ། ས་བཅུའི་བྱང་སེམས་ཀྱི་འཁོར་བྱས་ཀྱང་ད་ལྟའི་རབ་བྱུང་གི་འདུས་འཁོར་འདི་རྣམས་ལས་ལོགས་སུ་ཅི་ཡོད་ཅེས་གྲགས་སོ། །

དེ་ནས་དྲུག་ཅུ་བཞེས་པ་ན། སྐུའི་བཀོད་པ་བཅུ་གཉིས་སྤྲུལ་ནས་གཅིག་གིས་སྟག་ལུང་ཐང་པའི་བཞུགས་ཡུལ་བྱིན་གྱིས་བརླབས་པ་སོགས་མཛད། དེ་ནས་སྐུ་འདའ་ཁར་ཉིད་དུས་གསུམ་གྱི་སངས་རྒྱས་ཐམས་ཅད་ཡིན་པ་དང༌། ངའི་ཁ་གདོང་སྔོན་པོ་འདི་ལ་ལྟོས་དང་ཁྱེད་རྣམས་ངན་སོང་དུ་མི་འགྲོ་བ་ཁག་ཐེག་གསུངས་ནས། རེ་གཅིག་པ་ལྕགས་སྟག་༼༡༡༧༠༽ ལོའི་དབྱུག་པ་ཟླ་བའི་ཉེར་ལྔ་ལ་དགོངས་པ་ཆོས་ཀྱི་དབྱིངས་སུ་ཐིམ་པའི་ཚེ། སྐུ་གདུང་གིས་ཞབས་རྗེས་དང༌། སྤུར་ཁང་གི་ཕྱོགས་བཞི་དབུས་དང་ལྔར་རྒྱལ་བ་རིགས་ལྔ་བཞུགས་པར་སྣང་བ་སོགས་ངོ་མཚར་བའི་ལྟས་དཔག་ཏུ་མེད་པ་བྱུང་ངོ༌།།', 'ལན་གྱི་དཔེ།
དཔལ་ ཕག་མོ་གྲུ་པ་ རྡོ་རྗེ་རྒྱལ་པོ་ འདི་ ཁམས་ ཀྱི་ འབྲི་རྒྱུད་ རྨེ་ཤོད་ ལུ་ ཡབ་ ཨ་དར་ དང་ ཡུམ་ བཙུན་ནེ་ ཟེར་མི་ གི་ སྲས་ སྦེ་ རབ་བྱུང་ གཉིས་པའི་ ལྕགས་སྟག་ ལོ་ (སྤྱི་ལོ་ ༡༡༡༠) ལུ་ སྐུ་འཁྲུངས་ཡི། དགུང་ལོ་ ༩ ལུ་ བྱ་ཁྱི་ ལྷ་ཁང་ ནང་ མཁན་པོ་ ཚུལ་ཁྲིམས་ ཟེར་མི་ དང་ སློབ་དཔོན་ འོད་ཟེར་རྒྱལ་མཚན་ གཉིས་ ལས་ རབ་བྱུང་ (གྲྭ་ཚུལ) བཞེས་ཡི། སྤྱིར་ བླམ་ ལེ་ཤ་ ལུ་ བསྟེན་ཡི། ལྷག་པར་ ས་ཆེན་ ཀུན་དགའ་སྙིང་པོ་ ལས་ ལམ་འབྲས་ ཞུ་སྟེ་ སྒོམ་ གནང་ པ་ལས་ ཉམས་ བཟང་པོ་ བྱུང་ཡོདཔ་ལུ་ ས་ཆེན་ གྱིས་ མཐོང་ལམ་ ཨིན་ ཟེར་ ངོ་སྤྲོད་ གནང་ཡི།
དེ་ལས་ སྒམ་པོ་ ལུ་ བྱོན་ཏེ་ སྒམ་པོ་བ་ ལུ་ ཡོད་པའི་ དབང་ ཁྲིད་ མན་ངག་ ག་ར་ ཞུ་སྟེ་ སྒམ་པོ་བ་ སྐུ་ མ་ གཤེགས་ ཚུན་ ཁོང་ གི་ སར་ བཞུགས་ཡི། དེ་ཤུལ་ ལོ་ གཅིག་ སྒོམ་ཚུལ་ གྱི་ ཞབས་ཏོག་ ཞུ་ཞིནམ་ལས་ ཕག་མོ་གྲུ་ ལུ་ བྱོན་ཏེ་ འཇག་ (རྩྭ) གི་ སྤྱིལ་བུ་ ཆུང་ཀུ་ ཅིག་ ནང་ གདན་ཆགས་ གནང་ཡི། དེ་ལས་ མཚན་ ངོ་མ་ རྡོ་རྗེ་རྒྱལ་པོ་ ཨིན་རུང་ ཕག་མོ་གྲུ་པ་ དང་ མཐའ་ར་བ་ ཟེར་ གྲགས་ཡི། དགུང་ལོ་ ༤༩ ལས་ ༦༡ ཚུན་ འགྲོ་བའི་ དོན་ མཛད་ པ་ལས་ འཁོར་ ཚད་མེད་ འཛོམས་ཏེ་ "ཚོགས་པ་ བརྒྱད་བརྒྱ་ ལུ་ གདུགས་ཐོགས་ ལྔ་བརྒྱ" ཟེར་ གྲགས། བཞུགས་ས་ ལུ་ ཡང་ མཐའ་ར་ ཀུན་བཟང་ ནགས་ཚལ་ ཟེར་ གྲགས་ཏེ་ མི་ ཚུ་གིས་ "འོག་མིན་ གྱི་ ཞིང་ ཟེར་རུང་ ནགས་ཚལ་ འདི་ ཨིན། སྟོན་པ་ རྡོ་རྗེ་འཆང་ ཟེར་རུང་ བདེ་གཤེགས་ ཕག་གྲུ་ ཨིན། ས་བཅུའི་ བྱང་སེམས་ ཀྱི་ འཁོར་ ཟེར་རུང་ ད་ལྟོ་ གི་ གྲྭ་པ་ ཚུ་ ལས་ ལོགས་སུ་ ག་ཅི་ ཡོད" ཟེར་ སླབ་ཨིན།
དེ་ལས་ དགུང་ལོ་ ༦༠ ལུ་ སྐུ་ སྤྲུལ་པ་ བཅུ་གཉིས་ སྟོན་ཏེ་ གཅིག་ གིས་ སྟག་ལུང་ཐང་པ་ གི་ བཞུགས་ས་ ལུ་ བྱིན་ རླབས་ གནང་ཡི། སྐུ་ འདས་ཁར་ "ང་ དུས་གསུམ་ གྱི་ སངས་རྒྱས་ ཡོངས་ ཨིན། ང་གི་ ཞལ་ སྔོནམ་ འདི་ ལུ་ བལྟ། ཁྱོད་ཚུ་ ངན་སོང་ ལུ་ མི་འགྱོ་ ནི་ ང་གིས་ ཁག་ཐེག་ ཨིན" ཟེར་ གསུངས་ཏེ་ དགུང་ལོ་ ༦༡ ལུ་ ལྕགས་སྟག་ ལོ་ (སྤྱི་ལོ་ ༡༡༧༠) གི་ ཟླ་ ༧ པ་ (དབྱུག་པ་ ཟླ་བ) ཚེས་ ༢༥ ལུ་ དགོངས་པ་ ཆོས་ཀྱི་ དབྱིངས་ ལུ་ ཐིམ་ཡི། དེ་སྐབས་ སྐུ་གདུང་ ལུ་ ཞབས་རྗེས་ དང་ སྤུར་ཁང་ གི་ ཕྱོགས་ བཞི་ དང་ དབུས་ ལྔ་ ལུ་ རྒྱལ་བ་ རིགས་ལྔ་ བཞུགས་ ཡོདཔ་ སྦེ་ མཐོང་ནི་ ལ་སོགས་པའི་ ངོ་མཚར་ ཅན་ གྱི་ ལྟས་ ཚད་མེད་ བྱུང་ཡི།', null, '[{"point": "དོན་ཚན་ ཆ་ཚང་ མ་ལུས་པར་ དོན་ མ་འཛོལ་བར་ (ཁམས་ ལུ་ ༡༡༡༠ འཁྲུངས། ལོ་ ༩ ལུ་ རབ་བྱུང། ས་ཆེན་ ལས་ ལམ་འབྲས། སྒམ་པོ་བ་ ལས་ མན་ངག་ ཆ་ཚང། ཕག་མོ་གྲུ་ ལུ་ འཇག་སྤྱིལ - མཐའ་ར་བ། འཁོར་ བརྒྱད་བརྒྱ་ གདུགས་ཐོགས་ ལྔ་བརྒྱ། ལོ་ ༦༠ ལུ་ སྤྲུལ་པ་ ༡༢། ༡༡༧༠ ལུ་ འདས། ལྟས་ ངོ་མཚར)", "marks": 10}, {"point": "ཆོས་སྐད་ཀྱི་ ཚིག་ (རབ་ཏུ་བྱུང་ མཐོང་ལམ་ ངོ་སྤྲད་ འགྲོ་དོན་ དགོངས་པ་ ཆོས་དབྱིངས་ སུ་ ཐིམ) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF.", "Last line read from the page image (བཞུགས་པར་སྣང་བ་སོགས): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལོ་བསྟར་སློབ་དཔོན་གྱི་ཉིནམ་ དུས་ཚོད་ནམ་བརྩི་སྲུང་འབདཝ་སྨོ? (སྐུགས་ ༢)', 'སྤྱི་ཟླ་ ༥ པའི་ སྤྱི་ཚེས་ ༢ (མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པའི་ འཁྲུངས་སྐར) ལུ་ བརྩི་སྲུང་ འབདཝ་ཨིན།', null, '[{"point": "སྤྱི་ཟླ་ ༥ པའི་ སྤྱི་ཚེས་ ༢ (མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པའི་ འཁྲུངས་སྐར) ལུ་ བརྩི་སྲུང་ འབདཝ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'K3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'གཞུང་རྩ་བ་གསུམ་གྱི་མིང་རེ་རེ་བཞིན་བྲིས། (སྐུགས་ ༢)', 'མི་དབང་ མངའ་བདག་ རིན་པོ་ཆེ (རྒྱལ་པོ)། རྒྱལ་ཁབ། མི་སེར།', null, '[{"point": "མི་དབང་ མངའ་བདག་ རིན་པོ་ཆེ (རྒྱལ་པོ)། རྒྱལ་ཁབ། མི་སེར།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཐིམ་ཕུག་བདེ་ཆེན་ཕུག་གི་གནས་བདག་གི་མཚན་ག་ཅི་ཞུཝ་སྨོ? (སྐུགས་ ༢)', 'དགེ་བསྙེན་ ཇག་པ་མེ་ལེན་ ཨིན།', null, '[{"point": "དགེ་བསྙེན་ ཇག་པ་མེ་ལེན་ ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མངའ་བདག་རྒྱལ་པོའི་དབུ་ཞྭའི་མཚན་ག་ཅི་སྨོ? (སྐུགས་ ༢)', 'བྱ་རོག་ (ཕོ་རོག) གི་ དབུ་ཞྭ་ (Raven Crown) ཨིན། (བྱ་རོག = raven, DDC p. 609; དབུ་ཞྭ, p. 631) - ལེགས་སྐྱེས་ མགོན་པོ་ བྱ་རོག་གདོང་ཅན་ གི་ རྟགས།', null, '[{"point": "བྱ་རོག་ (ཕོ་རོག) གི་ དབུ་ཞྭ་ (Raven Crown) ཨིན། (བྱ་རོག = raven, DDC p. 609; དབུ་ཞྭ, p. 631) - ལེགས་སྐྱེས་ མགོན་པོ་ བྱ་རོག་གདོང་ཅན་ གི་ རྟགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'K10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤེས་རབ་ཀྱི་ལྷ་འདི་ག་སྨོ?', null, 'འཇམ་དཔལ་དབྱངས་ (Manjushri) ཤེས་རབ་ཀྱི་ ལྷ། སྤྱན་རས་གཟིགས་ - ཐུགས་རྗེ། ཕྱག་ན་རྡོ་རྗེ་ - ནུས་མཐུ། ཚེ་དཔག་མེད་ - ཚེ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱན་རས་གཟིགས་ཨིན།', false, 1), ('B', 'འཇམ་དཔལ་དབྱངས་ཨིན།', true, 2), ('C', 'ཕྱག་ན་རྡོ་རྗེ་ཨིན།', false, 3), ('D', 'ཚེ་དཔག་མེད་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཛམ་གླིང་ གསོ་བའི་ ཚོགས་པ་ (WHO) གི་ ཡིག་ཚང་ ལྟེ་བ་ ག་ཏེ་ ཨིན་ན?', null, 'WHO གི་ ཡིག་ཚང་ ལྟེ་བ་ སུ་ཝིཊ་ཛར་ལེནཌ་ གི་ ཇི་ནི་བ་ ལུ་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཇི་ནི་བ་ ལུ།', true, 1), ('B', 'ནིའུ་ཡོཀ་ ལུ།', false, 2), ('C', 'པེ་རིས་ ལུ།', false, 3), ('D', 'དྲེན་མག་ ལུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ཚོགས་ལྷན་བཞུགས་ཀྱི་སྐབས་ འཐུས་མིའི་གྱངས་ཁ་ ག་དེམ་ཅིག་འཛོམ་ནི་ཨིན་པས་གམ?', null, 'སྤྱི་ཚོགས་ ལྷན་བཞུགས་ ནང་ ཚོགས་འདུ་ གི་ འཐུས་མི་ ༤༧ དང་ ཚོགས་སྡེ་ གི་ འཐུས་མི་ ༢༥ - བསྡོམས་ ༧༢ འཛོམ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (pages 2 and 4 read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Dzongkha category, Paper I", "year": 2016, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦༥ འཛོམ་ནི་ཨིན་པས་གོ།', false, 1), ('B', '༧༢ འཛོམ་ནི་ཨིན་པས་གོ།', true, 2), ('C', '༦༧ འཛོམ་ནི་ཨིན་པས་གོ།', false, 3), ('D', '༧༠ འཛོམ་ནི་ཨིན་པས་གོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ ལྷན་རྒྱས་ གཞུང་ཚོགས་ (Cabinet) གི་ དབུ་འཁྲིད་ ག་སྨོ? (སྐུགས་ ༢)', 'བློན་ཆེན་ (Prime Minister) ཨིན། (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༧)', null, '[{"point": "བློན་ཆེན་ (Prime Minister) ཨིན། (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༡༧)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ལྟར་ ཡོད་པའི་ རྩ་ཁྲིམས་ཅན་གྱི་ འདུས་ཚོགས་ བཞི་ ཚུ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'བཙག་འཐུ་ ལྷན་ཚོགས (Election Commission)། རྒྱལ་གཞུང་ རྩིས་ཞིབ་ དབང་འཛིན (Royal Audit Authority)། རྒྱལ་གཞུང་ ཞི་གཡོག་ ལྷན་ཚོགས (RCSC)། ངན་ལྷད་ བཀག་སྡོམ་ ལྷན་ཚོགས (ACC)། (རྩ་ཚན་ ༢༤-༢༧)', null, '[{"point": "བཙག་འཐུ་ ལྷན་ཚོགས (Election Commission)། རྒྱལ་གཞུང་ རྩིས་ཞིབ་ དབང་འཛིན (Royal Audit Authority)། རྒྱལ་གཞུང་ ཞི་གཡོག་ ལྷན་ཚོགས (RCSC)། ངན་ལྷད་ བཀག་སྡོམ་ ལྷན་ཚོགས (ACC)། (རྩ་ཚན་ ༢༤-༢༧)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་ མཐུན་འབྲེལ་ ཚོགས་པ་ (SAARC) འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ནང་ ཁྲོམ་སྡེ་ ག་ཏེ་ལུ་ གཞི་བཙུགས་ ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༨༥ (སྤྱི་ཟླ་ ༡༢ པའི་ ཚེས་ ༨) ལུ་ བྷང་ལ་དེཤ་ གི་ ཌཱ་ཀ་ ལུ་ གཞི་བཙུགས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༨༥ (སྤྱི་ཟླ་ ༡༢ པའི་ ཚེས་ ༨) ལུ་ བྷང་ལ་དེཤ་ གི་ ཌཱ་ཀ་ ལུ་ གཞི་བཙུགས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཚོགས་འདུ་ དང་ ཚོགས་སྡེ་ གཉིས་ ཀྱི་ སྤྱི་ཚོགས་ ལྷན་བཞུགས་ (joint sitting) ནང་ ཁྲི་འཛིན་ ག་གིས་ འབདཝ་སྨོ? (སྐུགས་ ༢)', 'རྒྱལ་ཡོངས་ ཚོགས་འདུའི་ ཚོགས་དཔོན་ (Speaker) གྱིས་ འབདཝ་ཨིན། (མེད་པ་ཅིན་ ཚོགས་དཔོན་ འོགམ)', null, '[{"point": "རྒྱལ་ཡོངས་ ཚོགས་འདུའི་ ཚོགས་དཔོན་ (Speaker) གྱིས་ འབདཝ་ཨིན། (མེད་པ་ཅིན་ ཚོགས་དཔོན་ འོགམ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ནང་ མཐའ་འཁོར་ (Environment) གི་ སྐོར་ རྩ་ཚན་ ག་དེམ་ཅིག་ པ་ ནང་ བཀོད་ཡོད? (སྐུགས་ ༢)', 'རྩ་ཚན་ ༥ པ་ (མཐའ་འཁོར) ནང་ བཀོད་ཡོད།', null, '[{"point": "རྩ་ཚན་ ༥ པ་ (མཐའ་འཁོར) ནང་ བཀོད་ཡོད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ སྐྱབས་རྗེ་ རྗེ་མཁན་པོ་ ག་གིས་ ཆ་འཇོག་ གནང་ནི་ཨིན་ན? (རྩ་ཁྲིམས་ཆེན་མོ་ ལྟར) (སྐུགས་ ༢)', 'མི་དབང་ འབྲུག་རྒྱལ་ མཆོག་ གིས་ གཞུང་ གྲྭ་ཚང་ གི་ སློབ་དཔོན་ ལྔ་ གི་ བསམ་འཆར་ ལྟར་ ཆ་འཇོག་ གནང་ནི་ཨིན། (རྩ་ཚན་ ༣)', null, '[{"point": "མི་དབང་ འབྲུག་རྒྱལ་ མཆོག་ གིས་ གཞུང་ གྲྭ་ཚང་ གི་ སློབ་དཔོན་ ལྔ་ གི་ བསམ་འཆར་ ལྟར་ ཆ་འཇོག་ གནང་ནི་ཨིན། (རྩ་ཚན་ ༣)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ སྲོལ་ལུགས་ ལྟར་ མི་དབང་ བརྒྱུད་འཛིན་ རྒྱལ་སྲས་ ཀྱིས་ གསེར་ཁྲི་ ལུ་ མ་ཕེབས་ པའི་ ཧེ་མ་ བཞེས་ སྲོལ་ ཡོད་པའི་ གོ་གནས་ འདི་ ...', null, 'རྒྱལ་སྲས་ ཀྱིས་ ཀྲོང་གསར་ དཔོན་སློབ་ (ཆོས་རྩེ་ དཔོན་སློབ) གི་ གོ་གནས་ བཞེས་ སྲོལ་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀྲོང་གསར་ དཔོན་སློབ་ ཨིན།', true, 1), ('B', 'དབང་འདུས་ རྫོང་དཔོན་ ཨིན།', false, 2), ('C', 'ཐིམ་ཕུག་ རྫོང་དཔོན་ ཨིན།', false, 3), ('D', 'སྤ་རོ་ དཔོན་སློབ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷོ་ཨེ་ཤི་ཡ་ ལུང་ཕྱོགས་ མཐུན་འབྲེལ་ ཚོགས་པའི་ ཞལ་འཛོམས་ ཐེངས་ ༡༨ པ་ (སྤྱི་ལོ་ ༢༠༡༤) འདི་ ...', null, 'ཞལ་འཛོམས་ ཐེངས་ ༡༨ པ་ སྤྱི་ལོ་ ༢༠༡༤ སྤྱི་ཟླ་ ༡༡ པ་ ལུ་ ཀཱཋ་མཎྜུ་ ལུ་ འཚོགས་ཡི། (ཐེངས་ ༡༩ པ་ སྤྱི་ལོ་ ༢༠༡༦ ལུ་ པ་ཀིས་ཏཱན་ ལུ་ འཚོགས་ནི་ ཨིན་རུང་ མ་འཚོགས)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པ་ཀིས་ཏཱན་ ལུ་ འཚོགས་ཡི།', false, 1), ('B', 'རྒྱ་གར་ ལུ་ འཚོགས་ཡི།', false, 2), ('C', 'ནེ་པཱལ་ (ཀཱཋ་མཎྜུ) ལུ་ འཚོགས་ཡི།', true, 3), ('D', 'བྷང་ལ་དེཤ་ ལུ་ འཚོགས་ཡི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༧ པ་ འདི་ ...', null, 'རྩ་ཚན་ ༢ རྒྱལ་པོའི་ ལམ་ལུགས། རྩ་ཚན་ ༣ ཆོས་ཀྱི་ རྒྱུད་འཛིན། རྩ་ཚན་ ༧ ཐོབ་དབང་ གཞི་རྩ། རྩ་ཚན་ ༨ གཞི་རྩའི་ འགན་ཁུར།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐོབ་དབང་ གཞི་རྩ་ (Fundamental Rights) ཨིན།', true, 1), ('B', 'ཆོས་ཀྱི་ རྒྱུད་འཛིན་ ཨིན།', false, 2), ('C', 'རྒྱལ་པོའི་ ལམ་ལུགས་ ཨིན།', false, 3), ('D', 'གཞི་རྩའི་ འགན་ཁུར་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚེས་བཅུའི་ དུས་ཆེན་ གྱི་ ཉིནམ་ མཇུག་ ནམ་ མ་ལངས་ པའི་ ཧེ་མ་ སྟོན་ སྲོལ་ ཡོད་པའི་ སྐུ་ཐང་ ཆེན་མོ་ འདི་ ལུ་ ...', null, 'ཚེས་བཅུའི་ མཇུག་ ཉིནམ་ ནམ་ མ་ལངས་ ཧེ་མ་ སྟོན་མི་ སྐུ་ཐང་ ཆེན་མོ་ ལུ་ ཐོང་གྲོལ་ (མཐོང་གྲོལ) ཟེར། མཐོང་ཙམ་གྱིས་ གྲོལ་བ་ ཐོབ་ ཟེར་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རས་བྲིས་ ཟེར་ སླབ།', false, 1), ('B', 'དར་ལྕོག་ ཟེར་ སླབ།', false, 2), ('C', 'ཐོང་གྲོལ་ ཟེར་ སླབ།', true, 3), ('D', 'ཐང་ཀ་ ཆུང་ཀུ་ ཟེར་ སླབ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤེས་རབ་རྩེ་ མཐོ་རིམ་ སློབ་གྲྭ་ (Sherubtse College) འདི་ རྫོང་ཁག་ ...', null, 'ཤེས་རབ་རྩེ་ མཐོ་རིམ་ སློབ་གྲྭ་ བཀྲ་ཤིས་སྒང་ རྫོང་ཁག་ ཀང་ལུང་ ལུ་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བུམ་ཐང་ ལུ་ ཡོད།', false, 1), ('B', 'བཀྲ་ཤིས་སྒང་ (ཀང་ལུང) ལུ་ ཡོད།', true, 2), ('C', 'ཐིམ་ཕུག་ ལུ་ ཡོད།', false, 3), ('D', 'སྤ་རོ་ ལུ་ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷོ་ཨེ་ཤི་ཡ་ ནང་ ས་ཁོངས་ རྒྱ་ཁྱོན་ ཆེ་ཤོས་ ཡོད་པའི་ རྒྱལ་ཁབ་ འདི་ ...', null, 'རྒྱ་གར་ (ཀི་ལོ་མི་ཊར་ གྲུ་བཞི་ ས་ཡ་ ༣.༢ དེ་ཅིག) ལྷོ་ཨེ་ཤི་ཡ་ ནང་ ས་ཁོངས་ ཆེ་ཤོས་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨཕ་གྷ་ནིསི་ཏཱན་ ཨིན།', false, 1), ('B', 'པ་ཀིས་ཏཱན་ ཨིན།', false, 2), ('C', 'བྷང་ལ་དེཤ་ ཨིན།', false, 3), ('D', 'རྒྱ་གར་ ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ (GNH) ཀྱི་ ས་ཁོངས་ (domains) ...', null, 'GNH ལུ་ ཀ་ཆེན་ བཞི་ དང་ ས་ཁོངས་ དགུ་ (domains) ཡོད། (Source: GNH Centre Bhutan)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཞི་ ཡོད།', false, 1), ('B', 'དྲུག་ ཡོད།', false, 2), ('C', 'བཅུ་གཉིས་ ཡོད།', false, 3), ('D', 'དགུ་ ཡོད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
commit;

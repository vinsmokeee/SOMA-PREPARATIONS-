-- ME Paper I (General, Dzongkha): BCSE 2013, round 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'formal-writing', 'Formal writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'language-and-spelling', 'Language and spelling' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'pr-cis', 'Précis' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས། (འབྲི་རྩོམ་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཡིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་བལྟ་ནི་ཨིན།)

ཀ- རྒྱལ་ཁབ་ནང་ལུ་ གློ་འབུར་གྱི་རྐྱེན་ངན་ ག་ཅི་ར་བྱུང་ཡོདཔ་ཨིན་ན་དང་ དེ་ཚུ་ཞི་ཐབས་ལུ་ ཐབས་ལམ་ག་ཅི་ར་འབད་བ་ཅིན་དྲག་འོང་ག་ ཁྱོད་རའི་བསམ་འཆར་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། གློ་འབུར་གྱི་ རྐྱེན་ངན་ཟེར་མི་འདི་ སྔ་གོང་ལས་ མ་ཤེས་པར་ བྱུང་སྟེ་ མི་གི་ ཚེ་སྲོག་དང་ རྒྱུ་དངོས་ལུ་ གནོད་པ་ སྦོམ་ བཟོ་མི་ རྐྱེན་ངན་ཚུ་ཨིན།

འབྲུག་ནང་ བྱུང་མི་ རྐྱེན་ངན།
༡. ས་ཡོམ་ - ས་ཡོམ་ དྲག་ཏོ་ བྱུང་སྟེ་ ཁྱིམ་དང་ རྫོང་ ལྷ་ཁང་ ལེ་ཤ་ལུ་ གནོད་པ་ བྱུང་ཡོད།
༢. ཆུ་ལོག་དང་ ས་རུད་ - ཆར་པའི་ དུས་ཚོད་ནང་ ལམ་ ཟམ་ ཞིང་ ཚུ་ ཆུད་ཟད་ འགྱོཝ་ཨིན།
༣. རླུང་འཚུབས་ - ཁྱིམ་གྱི་ ཐོག་ཁ་ ཕྱེ་སྟེ་ འཕུར་ནི། ལོ་ཐོག་ ཉལ་ནི།
༤. ནགས་མེ་དང་ མེ་ཤོར་ - དགུན་ཁ་ ནགས་ཚལ་ ཆུད་ཟད། ཁྲོམ་དང་ རྫོང་ ཚུ་ མེ་གིས་ ཚིག་ནི།
༥. གངས་མཚོ་ རྡོལ་བའི་ ཉེན་ཁ་དང་ ནད་ཡམས།

ཐབས་ལམ།
༡. ཧེ་མ་ལས་ གྲ་སྒྲིག - རྫོང་ཁག་དང་ རྒེད་འོག་ རེ་རེ་ནང་ རྐྱེན་ངན་ འཛིན་སྐྱོང་ འཆར་གཞི་ བཟོ་ནི།
༢. ཁང་བཟོ་ - ས་ཡོམ་ བཟོད་ཚུགས་པའི་ ཚད་གཞི་དང་འཁྲིལ་ ཁང་ བཟོ་ནི། ཆུ་ཁ་ ས་རུད་ཅན་གྱི་ ས་ཁར་ ཁྱིམ་ མ་བཟོ་ནི།
༣. ཤེས་ཡོན་ - སློབ་གྲྭ་དང་ གཡུས་ཚན་ནང་ ལག་ལེན་ སྦྱོང་བརྡར་ (mock drill)། ཉེན་བརྡ་ ལམ་ལུགས།
༤. འཕྲལ་མགྱོགས་ རོགས་རམ་ - ཉེན་སྲུང་ སྡེ་ཚན་ (De-suung ལ་སོགས་པ)། ཟ་ཆས་ སྨན་ སྐྱབས་ཁང་ ཚུ་ གྲ་སྒྲིག
༥. སླར་གསོ་ - གནོད་པ་ ཐོབ་མི་ཚུ་ལུ་ གཞུང་གི་ རྒྱབ་སྐྱོར། མི་སེར་ ཕན་ཚུན་ རོགས་རམ།

མཇུག་བསྡུ། རྐྱེན་ངན་ བཀག་ མི་ཚུགས་རུང་ ཧེ་མ་ལས་ གྲ་སྒྲིག་ཡོད་པ་ཅིན་ གནོད་པ་ ཉུང་སུ་ བཟོ་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། གློ་འབུར་གྱི་ རྐྱེན་ངན་ (རང་བྱུང་ཁམས་ཀྱི་ རྐྱེན་ངན) ཟེར་མི་གི་ ངོ་སྤྲོད།", "marks": 5}, {"point": "འབྲུག་ནང་ བྱུང་མི་ རྐྱེན་ངན་གྱི་ དཔེ་ - ས་ཡོམ། ཆུ་ལོག / ས་རུད། རླུང་འཚུབས། ནགས་མེ། མེ་ཤོར། གངས་མཚོ་རྡོལ་བའི་ཉེན་ཁ། ནད་ཡམས། དེ་གི་ གནོད་པ།", "marks": 9}, {"point": "ཐབས་ལམ་ - ཧེ་མ་ལས་ གྲ་སྒྲིག (ཉེན་སྲུང་ འཆར་གཞི། ཤེས་ཡོན་ སྦྱོང་བརྡར) ཁང་བཟོ་ ཚད་གཞི། ཉེན་བརྡ་ ལམ་ལུགས། འཕྲལ་མགྱོགས་ རོགས་རམ། གཞུང་དང་ མི་སེར་ ཕན་ཚུན་ མཉམ་འབྲེལ། སླར་གསོ།", "marks": 10}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས། (འབྲི་རྩོམ་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཡིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་བལྟ་ནི་ཨིན།)

ཁ- རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་དེ་ ག་ཅི་བཟུམ་ཅིག་ཨིན་ན་དང་ དེ་གིས་ རྒྱལ་ཁབ་ཀྱི་རང་བཙན་དང་ ཞི་བདེ་ གོང་འཕེལ་ཚུ་གི་དོན་ལུ་ ཕན་ཐོགས་ག་དེ་འབད་ར་ཡོདཔ་ཨིན་ན་ བཤད་པ་རྐྱབ།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་འདི་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ སྐུ་བཞི་པ་མཆོག་གིས་ གནང་མི་ཨིན། གོང་འཕེལ་གྱི་ དམིགས་ཡུལ་ མཐའ་མ་འདི་ དངུལ་ཕྱུགས་ རྐྱངམ་ཅིག་ མེན་པར་ མི་སེར་གྱི་ དགའ་སྐྱིད་ཨིན་ཟེར་ ལུས་སེམས་ ཆ་སྙོམས་ཀྱི་ གོང་འཕེལ་ལུ་ གཙོ་བོར་ བལྟཝ་ཨིན།

ལྟ་བའི་ ཀ་བ་བཞི།
༡. གཞུང་སྐྱོང་ ལེགས་ལྡན།
༢. རྒྱུན་བརྟན་དང་ འདྲ་མཉམ་གྱི་ དཔལ་འབྱོར་ ཡར་འཕེལ།
༣. ལམ་སྲོལ་ ཉམས་སྲུང་དང་ ཡར་འཕེལ།
༤. རང་བྱུང་ ཁོར་ཡུག་ ཉམས་སྲུང་།

ཕན་ཐོགས།
༡. རང་བཙན་ - རྒྱལ་ཁབ་ཆུང་ཀུ་ཅིག་ཨིན་རུང་ ལམ་སྲོལ་ སྐད་ཡིག་ གོ་ལ་ ཚུ་ ཉམས་སྲུང་འབད་དེ་ རང་གི་ ངོ་རྟགས་ མ་སྟོར་བར་ བཞག་ཚུགསཔ་ཨིན། དཔལ་འབྱོར་ རང་ལངམ་ཡོད་པ་ཅིན་ རང་བཙན་ བརྟན་ཏོག་ཏོ་འགྱོཝ་ཨིན།
༢. ཞི་བདེ་ - མི་སེར་ ཆོག་ཤེས་དང་ མཐུན་ལམ་ཡོད་པ་ཅིན་ སྤྱི་ཚོགས་ ཞི་བདེ་ཡོདཔ་ཨིན། འདྲ་མཉམ་གྱི་ ཡར་འཕེལ་གྱིས་ མི་སེར་ བར་ན་ ཁྱད་པར་ ཉུང་སུ་བཟོཝ་ཨིན།
༣. གོང་འཕེལ་ - ཁོར་ཡུག་ མ་སྟོར་བར་ རྒྱུན་བརྟན་གྱི་ ཡར་འཕེལ་ (ནགས་ཚལ་ ཉམས་སྲུང་། ཆུ་གློག)། ཤེས་རིག་དང་ གསོ་བ་ རིན་མེད།

མཇུག་བསྡུ། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་འདི་ འབྲུག་གི་ རང་བཙན་ ཞི་བདེ་ གོང་འཕེལ་ ག་རའི་ གཞི་རྟེན་ཨིན།', null, '[{"point": "མགོ་བཙུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ - མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ སྐུ་བཞི་པ་མཆོག་གི་ ལྟ་བ། དངོས་པོའི་ ཡར་འཕེལ་དང་ སེམས་ཀྱི་ བདེ་སྐྱིད་ ཆ་སྙོམས།", "marks": 6}, {"point": "ཀ་བ་བཞི་ - གཞུང་སྐྱོང་ལེགས་ལྡན། རྒྱུན་བརྟན་ དཔལ་འབྱོར་ ཡར་འཕེལ། ལམ་སྲོལ་ ཉམས་སྲུང་དང་ ཡར་འཕེལ། ཁོར་ཡུག་ ཉམས་སྲུང་། (དབྱེ་ཁག་ ༩ ཡང་ བཀོད་ཆོག)", "marks": 8}, {"point": "ཕན་ཐོགས་ - རང་བཙན་ (ལམ་སྲོལ་དང་ ངོ་རྟགས་ སོ་སོ་ ཉམས་སྲུང་། རང་ལངམ་ དཔལ་འབྱོར)། ཞི་བདེ་ (མི་སེར་ ཆོག་ཤེས་ མཐུན་ལམ)། གོང་འཕེལ་ (རྒྱུན་བརྟན་ ཁོར་ཡུག་ མ་སྟོར་བར)།", "marks": 10}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་གི་ གཏང་ཡིག་དྲི་བ་༢ ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་བྲིས། (གཏང་ཡིག་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཡིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་བལྟ་ནི་ཨིན།)

ཁ- ཁྱོད་ མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་མི་ ན་གཞོན་སྡེ་ཚན་ཅིག་གི་ འགོ་འཁྲིདཔ་ ཤེས་རབ་ཨིནམ་བཟོ་སྟེ་ རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ཀྱི་དྲུང་ཆེན་མཆོག་ལུ་ རྫོང་ཁ་གོང་འཕེལ་གཏང་ཐབས་ཀྱི་ ལས་རིམ་ཅིག་ འགོ་འདྲེན་འཐབ་ནིའི་དོན་ལུ་ མ་དངུལ་རྒྱབ་སྐྱོར་དགོ་པའི་སྐོར་ལས་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ ལས་རིམ་གྱི་ངོ་སྤྲོད་ཁ་གསལ་དང་། མ་དངུལ་དགོས་མཁོ་ག་དེམ་ཅིག་ཡོད་ག། ག་ཅི་གི་དོན་ལུ་ དགོཔ་ཨིན་ན་ཚུ་ ཁ་གསལ་བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ།

ཤེས་རབ།
འགོ་འཁྲིདཔ། ན་གཞོན་སྡེ་ཚན ......                    སྤྱི་ཚེས། ......

སྐུ་མདུན།
དྲུང་ཆེན་མཆོག
རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས། ཐིམ་ཕུ།

དོན་ཚན། རྫོང་ཁ་གོང་འཕེལ་གྱི་ ལས་རིམ་ཅིག་གི་དོན་ལུ་ མ་དངུལ་ རྒྱབ་སྐྱོར་ ཞུ་བ།

ཞུ་དོན།
ང་བཅས་ ན་གཞོན་སྡེ་ཚན་གྱིས་ ན་གཞོན་ཚུ་ནང་ རྫོང་ཁ་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ "རྫོང་ཁ་ ང་བཅས་རའི་ ངོ་རྟགས" ཟེར་བའི་ ལས་རིམ་ ཉིན་ ༥ གི་རིང་ (སྤྱི་ཚེས་ ...... ལས་ ...... ཚུན) ...... ལུ་ འགོ་འདྲེན་འཐབ་ནི་ཨིན། ལས་རིམ་ནང་ ན་གཞོན་ ༡༠༠ དེ་ཅིག་ བཅའ་མར་གཏོགས་ནི་དང་ ཀ༽ རྫོང་ཁ་ འབྲི་རྩོམ་དང་ རྩོད་བསྡུར་ འགྲན་བསྡུར། ཁ༽ ཡིག་སྦྱོར་དང་ ཞེ་ས་གི་ སློབ་སྟོན། ག༽ ལྷག་ནིའི་ ལས་རིམ་ ཚུ་ ཚུད་ཡོད།

མ་དངུལ་ དགོས་མཁོ། (དཔེ)
༡. དཔེ་དེབ་དང་ སློབ་སྦྱོང་ ཅ་ཆས་ - ཏི་རུ ......
༢. སློབ་སྟོན་པའི་ ཕོགས་ / སྐུ་ཡོན་ - ཏི་རུ ......
༣. ཞལ་ལག་དང་ ཇ་ - ཏི་རུ ......
༤. འགྲན་བསྡུར་གྱི་ བྱ་དགའ་ - ཏི་རུ ......
བསྡོམས། ཏི་རུ ......

དེ་འབདཝ་ལས་ ལས་རིམ་འདི་ གྲུབ་ཚུགསཔ་སྦེ་ མ་དངུལ་ རྒྱབ་སྐྱོར་ གནང་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན། ལས་རིམ་ མཇུག་བསྡུ་བའི་ ཤུལ་ལུ་ སྙན་ཞུ་དང་ རྩིས་ཐོ་ ཕུལ་ནི་ཨིན།

ཞུ་མི།
(མཚན་རྟགས)
ཤེས་རབ།', null, '[{"point": "ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མི་ (ཤེས་རབ། ན་གཞོན་སྡེ་ཚན་གྱི་ འགོ་འཁྲིདཔ) སྤྱི་ཚེས་ ལེན་མི་ (དྲུང་ཆེན་མཆོག རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས) དོན་ཚན།", "marks": 5}, {"point": "ལས་རིམ་གྱི་ ངོ་སྤྲོད་ - དཔེར་ན་ ན་གཞོན་ཚུ་ལུ་ རྫོང་ཁ་ འབྲི་རྩོམ་ / སྐད་ཡིག་ འགྲན་བསྡུར་ / ལྷག་ནིའི་ ལས་རིམ། ཉིན་གྲངས། ས་གནས། བཅའ་མར་གཏོགས་མི།", "marks": 6}, {"point": "མ་དངུལ་ - བསྡོམས་ (དཔེ ཏི་རུ ......) དང་ ག་ཅི་གི་ དོན་ལུ་ (དཔེ་དེབ། ལས་རིམ་ ཅ་ཆས། ཞལ་ལག། བྱ་དགའ། སློབ་སྟོན་པའི་ ཕོགས) ཁ་གསལ།", "marks": 6}, {"point": "ཞུ་བ་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་སྒྲུང་འདི་ལྷག་ཞིནམ་ལས་ སྒྲུང་དེ་ནང་གི་ ས་གནས་དང་ སྒྲུང་རྩེདཔ་ རྙོགས་གཞི་ ཞི་ཐབས་ བརྗོད་དོན་ཚུ་ ག་དེ་སྦེ་ར་ཡོདཔ་ཨིན་ན་ བཅུད་དོན་ ཚིག་འབྲུ་༢༠༠ལས་ མ་མངམ་ཅིག་ནང་བསྡུས་ཏེ་བྲིས།

༉ སྔོན་མར་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་འདི་ གྲོང་གཡུས་ལས་ ཉིན་ལམ་དྲུག་བདུན་གྱིས་ ཐག་རིང་པའི་ ཆུ་མེད་པའི་ བྱེ་མའི་ཐང་སྦོམ་ཅིག་གི་ནང་ལུ་ གླངམོ་ཆེ་གི་སྐུ་སྐྱེས་བཞེས་ཏེ་བཞུགས་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ གླངམོ་ཆེ་འདི་ བཤལ་འགྱོཝ་ད་ བྱེལ་སྐད་གནམ་མེད་ས་མེད་ཤོར་བའི་ སྒྲ་ཤུགས་ཅན་ཅིག་གོཝ་ལས་ སྙིང་རྗེ་སྦོམ་བསྐྱེད་དེ་བལྟ་བར་འགྱོཝ་ད་ རྩྭ་དང་ལྗོན་ཤིང་ལ་སོགས་པའི་གྱིབ་མ་ ག་ནི་ཡང་མེད་པའི་ ཆུ་མེད་པའི་ བྱེ་མའི་ཐང་སྟོངམ་དེ་ལུ་ མི་སྦྱེགས་ཁོག་ཉམ་ཐག་སྟེ་ སྟོབས་མེདཔ་ལེ་ཤ་ཅིག་མཐོང་ནུག།

མི་དེ་ཚུ་གིས་ཡང་ གླངམོ་ཆེ་གཟུགས་སྦོམ་ དཔྱེ་འབདན་ གངས་རི་ལམ་འགྱོ་ཤེསཔ་བཟུམ་སྦེ་མཐོང་སྟེ་ འདྲོག་རུང་ལྟོཝ་བཀྱེས་ཏེ་ ཉམ་ཐགཔ་ལས་ འགྱོ་མ་ཚུགས་པར་ཡོད་པའི་བསྒང་ གླངམོ་ཆེ་དེ་གིས་ ང་ལུ་འདྲོག་མི་དགོ། ཟེར་སེམས་གསོ་སྟེ་ སྦོ་ལོགས་སོང་ཞིནམ་ལས་དྲི་བ་དཔྱད་ནུག། ཁོང་ ག་ར་ གླངམོ་ཆེ་གིས་ མི་སྐད་སླབ་ཤེས་མི་དེ་ལུ་བལྟ་སྟེ་ སེམས་དགའ་ ཡ་མཚན་ཆེས་ཏེ་དེ་སྦེ་སླབ་ནུག། ང་བཅས་ཆ་ཁྱབ་ རྒྱལཔོ་ཐུགས་གཏུམ་དྲགཔ་ལས་ ཐུགས་དང་མ་ལྡན་པའི་ལཱ་ དུམ་གྲ་ཅིག་འཐུས་ཤོར་སོ་པའི་རྐྱེན་གྱིས་ ནཱ་ལུ་ མཐའ་ལུ་བཤུད་བཏང་བཏངམ་ཨིན། ང་བཅས་ར་ག་ར་ སྡུག་བསྔལ་འདི་ལས་འགྲོལ་ཚུགསཔ་ཅིག་ ཁྱོད་ཀྱིས་སྐྱབས་མཛད་གནང་པ་ཅིན་ བཀའ་དྲིན་ཆེ་ནི་ཨིན་པས། ང་བཅས་མི་སྟོང་ཕྲག་གཅིག་ཡོད་ས་ལས་ ལྷག་མཇུག་བདུན་བརྒྱ་དེ་ཅིག་ལུས་ཏེ་ ཡོད་ཟེར་ཞུ་ནུག།

གླངམོ་ཆེ་ཡང་ ཁོང་ལུ་བལྟ་སྟེ་ སེམས་ཀྱི་བཟོད་མ་ཚུགས་པར་ སྙིང་རྗེ་སྦོམ་འཁྲུངས་ཏེ་ ད་ འདི་ཚུ་ཐར་ཚུགས་པའི་ ཐབས་གཞན་ག་ནི་ཡང་མིན་འདུག། ངེའི་ལུས་འདི་སྦྱིན་པ་གཏང་པ་ཅིན་ དྲག་ནི་ཨིན་མས་མནོ་སྟེ་ ལྷ་པ་སྦྲུལ་གྱི་མགུ་ཏོ་བཟུམ་གནམ་ཁར་འཕྱར་ཏེ་ རིའི་རྩ་བར་ ཆུ་གཙང་ཏོག་ཏོ་གིས་གང་གང་མའི་ མཚོ་སྦོམ་ཅིག་ཡོདཔ་ཨིན། དེ་དང་ཐག་ཉེ་ས་ཅིག་ལུ་ རི་ཁ་ལས་རྦབ་འགྲིལ་འོང་སྟེ་ ཤི་སོ་པའི་གླངམོ་ཆེ་དང་ ཅོག་འཐད་པའི་རོ་ཅིག་ཡོདཔ་ལས། ཤ་གིས་ལམ་རྒྱགས་དང་ རྒྱུ་མ་གིས་ཆུ་འདེགས་འབག་ནིའི་ ཧོད་བཟོ་སྟེ་ལམ་ནཱ་ལས་ ཕར་བལྟ་སྟེ་འགྱོ་བ་ཅིན་ ཁྱེད་ག་ར་ཐར་ཚུགས། ཟེར་སླབ་ཞིནམ་ལས་ ལམ་གཞན་ཁ་ལས་སྐོར་སོང་སྟེ་ རིའི་གུ་འཛེགས་སྟེ་ ང་གིས་ལྟོཝ་བཀྱེས་ཏེ་ སྡུག་བསྔལ་གྱིས་ཉམ་ཐག་པའི་མི་ཚུ་ག་ར་ སྡུག་བསྔལ་ལས་གྲོལ་བའི་བསོད་ནམས་འདི་གིས་ སྲིད་པ་ཁམས་གསུམ་འཁོར་བ་ལུ་ འཁྱམས་པའི་མི་ཅིག་ཡང་མ་ལུས་པར་ སྡུག་བསྔལ་ག་ར་ལས་འགྲོལ་ཚུགས་མི་ཅིག་ལུ་སྐྱེ་བཅུག་ཅིག། ཟེར་སྨོན་ལམ་བཏབ་ཞིནམ་ལས་ རང་གི་སྡུག་བསྔལ་མ་བལྟ་བར་ མི་དེ་ཚུ་གི་ ལྟོཝ་བཀྱེས་ ཁ་སྐོམ་ལ་སོགས་པའི་ སྡུག་བསྔལ་ལས་བསྐྱབ་པའི་དོན་ལུ་ བྲག་ལས་མར་ མཆོངས་ཏེ་ཤི་སོ་ནུག།

དེ་ལས་ མི་དེ་ཚུ་ག་ར་ གླངམོ་ཆེ་གིས་སླབ་དོ་བཟུམ་ རིའི་རྩ་བར་ མཚོ་དེ་གི་མཐའ་མར་སོང་བལྟཝ་ད་ གླངམོ་ཆེ་གི་རོ་དེ་ མཐོངམ་ལས་ འདི་ཧེ་མ་གི་གླངམོ་ཆེ་ དེ་དང་ཅོག་ར་འཐད་པས་ ཕྲུག་གུ་ཅིག་ཨིན་ན? སྤུན་ཆ་ཅིག་ཨིན་ན? ཉེཝ་ཅིག་འོང་ནི་འདྲས་ཟེར་སླབ་འབདཝ་ད་ མི་ཅིག་གིས་ ས་ཡོམ་རྐྱབ་ ལྷའི་རོལ་མོ་གི་སྒྲ་གྲགས་མི་ལུ་བལྟ་བ་ཅིན་ ང་བཅས་ཆ་ཁྱབ་ཀྱི་དོན་ལུ་ གླངམོ་ཆེ་འདི་ར་བྲག་ལས་མར་མཆོངས་ཏེ་ ཤི་སོཔ་འོང་ནི་ཨིན་པས་ ཟེར་སླབ་ནུག།

ལ་ལུ་ཅིག་གིས་ གླངམོ་ཆེ་དེ་གི་ཤ་བཟའ་མི་ནུམ། མེ་མཆོད་ཕུལ་ཏེ་ སྦྱིན་སྲེག་གཏངམ་དྲག་ཟེར་སླབ་ནུག། ལ་ལུ་ཅིག་གིས་ ང་བཅས་ལུ་གཅེས་ཏེ་ འབད་འབདཝ་ཨིན་པ་ཅིན་ དྲིན་ལན་ལེགས་ཤོམ་འབད་ འཇལ་དགོ་ཟེར་སླབ་སྟེ་ ག་ར་ལུ་གཅེས་མི་ཕམ་ ཤི་སོ་པའི་བུཚ་བཟུམ་ སྡུག་བསྔལ་གནམ་མེད་ས་མེད་འབད་ནུག། དེ་ལས་ ཁོང་ག་ར་ བསྟུན་གྲོས་རྐྱབ་སྟེ་ ཤ་འདི་བཟའ་ རྒྱུ་མ་འདི་ ཆུ་འདེགས་འབག་ནི་གི་ ཧོད་འབད་བཟོ་སྟེ་ མྱ་ངམ་གྱི་ཐང་ (ཆུ་མེད་པའི་ཐང་སྟོང་) འདི་ལས་ཐར་ཏེ་ གླངམོ་ཆེ་གི་ རུ་ཏོ་ སྐུ་གདུང་གི་མཆོད་རྟེན་བཞེངས་ བླམ་བཟུམ་སྦེ་ དུས་མཆོད་འབད་ ཕྱག་འཚལ་སྐོར་ར་བསྐོར་ནི་ལ་སོགས་པ་དགེ་བའི་ལཱ་ འབད་ནི་ལུ་བརྩོན་འགྲུས་བསྐྱེད་དེ་སྡོད་ནུག་གོ། །།', 'ལན་གྱི་དཔེ།

སྔོན་མར་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ གླངམོ་ཆེའི་ སྐུ་སྐྱེས་བཞེས་ཏེ་ གྲོང་གཡུས་ལས་ ཉིན་ལམ་ དྲུག་བདུན་ ཐག་རིང་པའི་ ཆུ་མེད་པའི་ བྱེ་མའི་ཐང་ཅིག་ནང་ བཞུགས་ཡོདཔ་ཨིན། ཉིནམ་ཅིག་ གླངམོ་ཆེ་གིས་ ངུ་སྐད་ གོཝ་ལས་ བལྟ་བར་འགྱོཝ་ད་ རྒྱལཔོ་གིས་ བཤུད་བཏང་མི་ མི་ སྟོང་ཕྲག་གཅིག་ལས་ ལུས་པའི་ ༧༠༠ དེ་ཅིག་ ལྟོཝ་བཀྱེས་ ཁ་སྐོམ་སྟེ་ ཉམ་ཐག་ཏེ་ཡོད་མི་ མཐོང་ནུག། ཁོང་གིས་ སྐྱབས་ཞུཝ་ད་ གླངམོ་ཆེ་ལུ་ སྙིང་རྗེ་སྦོམ་ འཁྲུངས་ཏེ་ རི་གི་རྩ་བར་ མཚོ་ཅིག་དང་ གླངམོ་ཆེའི་ རོ་ཅིག་ཡོདཔ་ལས་ ཤ་ ལམ་རྒྱགས་དང་ རྒྱུ་མ་ ཆུ་ཧོད་ བཟོ་སྟེ་ ཐར་ཚུགས་ཟེར་ སླབ་ནུག། དེ་ལས་ རི་གུ་ འཛེགས་ཏེ་ སེམས་ཅན་ག་ར་ སྡུག་བསྔལ་ལས་ གྲོལ་ཚུགས་པའི་ སྨོན་ལམ་བཏབ་སྟེ་ བྲག་ལས་ མཆོངས་ཏེ་ ཤི་སོ་ནུག། མི་ཚུ་གིས་ རོ་དེ་ མཐོང་སྟེ་ གླངམོ་ཆེ་ ཁོ་ར་ཨིནམ་ ཤེས་ཏེ་ སྡུག་བསྔལ་ཆེ་ནུག། ཤ་ཟ་སྟེ་ རྒྱུ་མ་ ཆུ་ཧོད་ བཟོ་སྟེ་ ཐང་ལས་ ཐར་ཞིནམ་ལས་ གླངམོ་ཆེའི་ རུས་པ་ མཆོད་རྟེན་ནང་ བཞེངས་ཏེ་ དགེ་བའི་ལཱ་ལུ་ བརྩོན་ནུག། སྒྲུང་འདི་གིས་ སྙིང་རྗེ་དང་ གཞན་ཕན་གྱི་ ཁག་ཆེ་བ་ སྟོནམ་ཨིན།', null, '[{"point": "ས་གནས་ - གྲོང་གཡུས་ལས་ ཐག་རིང་པའི་ ཆུ་མེད་པའི་ བྱེ་མའི་ཐང་ (མྱ་ངམ་གྱི་ཐང)། སྒྲུང་རྩེདཔ་ - སངས་རྒྱས་ (གླངམོ་ཆེའི་ སྐུ་སྐྱེས) དང་ རྒྱལཔོ་གིས་ བཤུད་བཏང་མི་ མི་ ༧༠༠ དེ་ཅིག", "marks": 3}, {"point": "རྙོགས་གཞི་ - མི་ཚུ་ ལྟོཝ་བཀྱེས་ ཁ་སྐོམ་སྟེ་ ཤི་ནི་ཉེ། སྐྱབས་ཞུ།", "marks": 2}, {"point": "ཞི་ཐབས་ - གླངམོ་ཆེ་གིས་ མཚོ་དང་ རོ་ཡོད་ས་ སྟོན། སྨོན་ལམ་བཏབ་སྟེ་ བྲག་ལས་ མཆོངས། ཤ་ ལམ་རྒྱགས། རྒྱུ་མ་ ཆུ་ཧོད། མི་ཚུ་ ཐར། མཆོད་རྟེན་བཞེངས་ དགེ་བའི་ལཱ།", "marks": 3}, {"point": "བརྗོད་དོན་ - སྙིང་རྗེ་དང་ རང་གི་ ལུས་ སྦྱིན་པ་ གཏང་ནི། གཞན་ཕན། བཅུད་དོན་ ཚིག་འབྲུ་ ༢༠༠ ནང་ རང་གི་ ཚིག་ཐོག་ལས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "The text layer prints this story out of order; the order and spelling were restored from the page images (སྦྲུལ, བྲག, ཕྲུག་གུ). Words a Dzongkha reader should confirm: དཔྱེ་འབདན, ལྷ་པ་སྦྲུལ, མི་ནུམ."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'P1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ ཀ་དང་ཁ་ གཉིས་ཆ་རའི་ ལན་བྲིས།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ རྗོད་ཚིག་རེ་ནང་ རྫོང་ཁ་མ་དགཔ་༢ རེ་ཡོད་མི་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ རྗོད་ཚིག་དག་ཏོག་ཏོ་འབད་བྲིས། (སྐུགས་ ༥)
༡- སློབ་དཔོན་གྱི་ མིང་ ག་ཅི་ཨིན་ན? ཁོང་ ག་ཏེ་ལས་ འོང་ཡི?
༢- ང་དུས་ཅི་གི་ ཨེག་ཛམ་ནང་ལས་ པཱསི་འཐོན་འོང་ག་སྨོ?
༣- ང་གིས་ སློབ་དཔོན་ལུ་ དཔེ་དེབ་ཅིག་ བྱིན་ཡི། ཁོང་གིས་ དཔེ་དེབ་འདི་ ལྷག་ཡི།
༤- ང་གི་ ཕྱག་ ན་སྟེ་ ན་ཚ་ཁང་ལུ་ བྱོན་ཡི།
༥- ང་གིས་ ཨ་ཕྱི་ལུ་ གསོལ་ཇ་ཅིག་ བྱིན་ཡི། ཨ་ཕྱི་གིས་ གསོལ་ཇ་ འཐུང་ཡི།
ཁ༽ འོག་ལུ་ ཨང་གྲངས་བཀོད་ཡོད་པའི་ ས་སྟོང་ནང་ ཕྲད་དང་རྣམ་དབྱེ་ཚུ་ ག་འདི་འོས་འབབ་འདུག་ག་ ཐིག་སྒྲོམ་ནང་ལས་ གདམ་ཁ་རྐྱབ་སྟེ་ ས་སྟོང་སུབས། (སྐུགས་ ༥)
[ གྱི་   ཀྱི་   དང་   གུ་   སྟེ་   ལས་   གྱིས་   ཡང་   འདི་   ཏེ་ ]
ཤེས་རིག་ཡོན་ཏན་ (༡) འཛམ་གླིང་རྒྱལ་ཁབ་ཆ་མཉམ་ནང་ ཅོག་འཐདཔ་འབད་མིན་པར་ རང་སོའི་རྒྱལ་ཁབ་ (༢) གནས་སྟངས་དང་བསྟུན་ (༣) ཤེས་རིག་ཡོན་ཏན་ (༤) སོ་སོ་འབད་དགོཔ་ཨིན། ལྷག་པར་དུ་ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ ཤེས་རིག་ཡོན་ཏན་ (༥) འབྱོར་པ་འདི་ ག་དེ་སྦེ་ དགོཔ་ཨིན་ན་ མནོ་བ་ཅིན་ སྔོན་མ་ལས་ ཕ་མེས་བཟང་པོ་ མི་རབས་ (༦) མི་རབས་བརྒྱུད་དེ་ མ་ཉམས་པར་ཡོད་པའི་གོམས་གཤིས་ སྐད། ཆོས། ལུགས་སྲོལ། དེ་ཚུ་དང་ ཐ་ན་གོ་གྱོན་ཐངས་ཅིག་ལས་ཡང་ ཁུངས་དང་རྒྱུ་མཚན་ཚུ་ ལེགས་ཤོམ་འབད་ལྷབ་ (༧) ཤེས་དགོ་ནི་དང་། དེ་ (༨) ད་རིས་ནངས་པར་ འཛམ་གླིང་རྒྱལ་ཁབ་སྤྱི་མཚུངས་ཀྱི་ལམ་ལུགས་ཚུ་དང་། ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ མ་བཅོས་རང་བཞིན་ (༩) ཡོད་པའི་རྒྱུ་ནོར་ ནགས་ཚལ་ (༡༠) སོ་ནམ་ལ་སོགས་པ་ ལེ་ཤ་ཅིག་ཡོད་མི་ཚུ་ ལག་ལེན་འཐབ་ཚུགས་པའི་ ཤེས་ཡོན་ཚུལ་དང་ལྡན་ཏོག་ཏོ་ཅིག་ དགོཔ་ཨིན།', 'ལན།

ཀ༽
༡- སློབ་དཔོན་གྱི་ མཚན་ ག་ཅི་ཨིན་ན? ཁོང་ ག་ཏེ་ལས་ བྱོན་ཡི?
༢- ང་ ད་རེས་ཀྱི་ ཆོས་རྒྱུགས་ནང་ལས་ ཐོན་འོང་ག་སྨོ?
༣- ང་གིས་ སློབ་དཔོན་ལུ་ དཔེ་དེབ་ཅིག་ ཕུལ་ཡི། ཁོང་གིས་ དཔེ་དེབ་འདི་ གཟིགས་ཡི།
༤- ང་གི་ ལག་པ་ ན་སྟེ་ ན་ཚ་ཁང་ལུ་ འགྱོ་ཡི།
༥- ང་གིས་ ཨ་ཕྱི་ལུ་ གསོལ་ཇ་ཅིག་ ཕུལ་ཡི། ཨ་ཕྱི་གིས་ གསོལ་ཇ་ བཞེས་ཡི།

ཁ༽ (༡) འདི (༢) ཀྱི (༣) ཏེ (༤) ཡང (༥) གྱི (༦) ལས (༧) སྟེ (༨) གུ (༩) གྱིས (༡༠) དང
(རྒྱུ་མཚན - ༢ རྒྱལ་ཁབ་ - བ་ཡིག་མཐའ་ལུ་ ཀྱི། ༣ བསྟུན་ - ན་ཡིག་མཐའ་ལུ་ ཏེ། ༥ ཡོན་ཏན་ - ན་ཡིག་མཐའ་ལུ་ གྱི། ༦ མི་རབས་ལས་མི་རབས། ༧ ལྷབ་ - བ་ཡིག་མཐའ་ལུ་ སྟེ། ༨ དེ་གུ་ - དེ་གི་ཁར། ༩ རང་བཞིན་གྱིས་ ཡོད་པའི། ༡༠ ནགས་ཚལ་དང་ སོ་ནམ།)', null, '[{"point": "ཀ༽ ༡ - མིང → མཚན (སློབ་དཔོན་ལུ་ ཞེ་ས)། འོང་ཡི → བྱོན་ཡི (ཞེ་ས)", "marks": 1}, {"point": "ཀ༽ ༢ - ཨེག་ཛམ → ཆོས་རྒྱུགས། པཱསི་འཐོན → ཐོན / མཐར་འཁྱོལ (ཕྱི་སྐད་ཀྱི་ ཚིག་ མ་བཙུགས)", "marks": 1}, {"point": "ཀ༽ ༣ - བྱིན་ཡི → ཕུལ་ཡི (དམའ་བའི་ ཚིག)། ལྷག་ཡི → གཟིགས་ཡི / ལྷག་གནང་ཡི (ཞེ་ས)", "marks": 1}, {"point": "ཀ༽ ༤ - ཕྱག → ལག་པ། བྱོན་ཡི → འགྱོ་ཡི (རང་ལུ་ ཞེ་ས་ མི་ལག་ལེན)", "marks": 1}, {"point": "ཀ༽ ༥ - བྱིན་ཡི → ཕུལ་ཡི། འཐུང་ཡི → བཞེས་ཡི / མཆོད་ཡི (ཞེ་ས)", "marks": 1}, {"point": "ཁ༽ (༡) འདི (༢) ཀྱི (༣) ཏེ (༤) ཡང (༥) གྱི (༦) ལས (༧) སྟེ (༨) གུ (༩) གྱིས (༡༠) དང - ༠.༥ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "(a) sentences ༡, ༣, ༤ and ༥ are NEW (the printed ones had no single clear pair of errors); (a) ༢ and (b) are real. (b) keys fixed by the particle rules and by elimination from the box (each word used once): a Dzongkha teacher should confirm ༤ ཡང, ༨ གུ and ༩ གྱིས. Honorifics: ལག་པ → ཕྱག (DDC Dictionary p. 944), ཇ → གསོལ་ཇ (p. 267); honorific speech, The Grammar of Dzongkha p. 399."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ཁྱིམ་བདག་བཟའ་ཚང་བཞིའི་ལོ་རྒྱུས།

༉ སྔོན་མར་ གཡུས་ ཡངས་པ་ཅན་ལུ་ ཕམ་གཉིས་ བུ་གཅིག་ བུམོ་གཅིག་དང་འབད་ བཟའ་ཚང་བཞི་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ བསོད་སྙོམས་ལུ་བྱོནམ་ལས་ བཟའ་ཚང་འདི་གི་ སངས་རྒྱས་ལུ་ བསོད་སྙོམས་ཕུལ་མི་འདི་ བཞེས་ནུག། དེ་ལས་ སངས་རྒྱས་ཀྱིས་ བཟའ་ཚང་དེ་ཚུ་ལུ་ མི་རྟག་པའི་ཆོས་ཅིག་ གསུངས་གནངམ་ད་ ཁྱིམ་བདག་དེ་ཚུ་གིས་ མི་རྟག་པའི་ཆོས་འདི་གོ་སྟེ་ ཁྱིམ་པའི་བྱང་ཆུབ་སེམས་དཔའ་ ཟེར་མི་འབད་དེ་ བཟའ་ཚང་བཞིཔོ་ རང་རང་སོ་སོའི་ལཱ་འབད་ཡི་ར། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ཡང་ སྐྱེས་པ་ག་ར་འཆི། འདུས་པ་ག་ར་སོ་སོར་འབྲལ། བསགས་པ་ག་ར་ཟད། བརྩིགས་པ་ག་ར་ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ལས་ མ་འདས་པ་ཨིན། ཟེར་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་དག་ར་ མནོ་བསམ་བཏང་སྡོད་ནུག།

དེའི་བསྒང་ སྒྱུ་མ་མཁན་ ཟེར་མིག་འཕྲུལ་སྟོན་མི་ བཟང་པོ་ཟེར་མི་ཅིག་ཡོད་མི་དེ་གི་ བསམ་པ་ལུ། བཟའ་ཚང་འདི་ཚུ་ག་ར་གིས་ དངོས་པོའི་ཆོས་ཚུནི་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སྐད་གཅིག་ལས་བཙར་ཏེ་སླབ་མས། འདི་ཚུ་གི་རྒྱུད་ལུ་ མི་རྟག་པ་ བརྟནམ་དང་མ་བརྟན་ བརྟགས་ཤིང་དཔྱད་བལྟ་དགོ་པས། ཟེར་མནོ་བསམ་བཏང་སྟེ་ བཟའ་ཚང་ནང་གི་བུཚ་དེ་ ཆ་རོགས་གཞན་དང་གཅིག་ཁར་ ནགས་ཚལ་ནང་ ཤིང་འཐུ་བར་འགྱོཝ་ད་ སྒྱུ་མ་མཁན་ བཟང་པོ་དེ་གིས་ བུཚ་དེ་དང་ཅོག་འཐད་པའི་ ཨ་ལོའི་རོ་གཅིག་གི་གདོང་ཁར་ ཤིང་ཁུར་ཆ་གཅིག་བཞག་སྟེ་ བུཚ་དེ་ སྦྲུལ་གྱིས་ བཟའ་སྡོད་མི་ཅིག་ལུ་ སྤྲུལ་ཏེ་བཞག་ཞིནམ་ལས་ བུཚ་ངོ་མ་དེ་ ནགས་ཚལ་ནང་ མི་གཞན་གྱིས་ མ་མཐོངམ་འབད་ སྦ་བཞག་ནུག།

དེ་ལས་ བུཚ་ཆ་རོགས་ཚུ་ ཤིང་ཐོབ་སྟེ་ ལོག་འོངམ་ད་ བཟའ་ཚང་དེ་ནང་གི་བུ་དེ་ ཤི་སྟེ་སྦྲུལ་གྱིས་བཟའཝ་ མཐོང་ཞིནམ་ལས། ཆ་རོགས་དེ་ཚུ་གིས་ གཡུས་ཁར་སོང་སྟེ་ བུཚ་དེ་ཤི་སོ་པའི་ལོ་རྒྱུས་སླབ་འབདཝ་ད། ཁྱིམ་ན་ཡོད་པའི་ ཕམ་གཉིས་དང་ སྤུན་ཆ་དེ་ཚུ་གིས་ གཏམ་གཞན་ག་ནི་ཡང་མ་སླབ་པར་ འདུས་པ་སོ་སོར་ཁ་འབྱལཝ། སྐྱེས་པ་འཆིཝ། བསགས་པ་ཟདཔ། བརྩིགས་པ་འཇིགཔ། དངོས་པོ་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སླབ་སྟེ། སྣང་དག་ག་ནི་ཡང་མེད་པར་ རང་རང་སོ་སོའི་ལཱ་ག་ཨིནམ་དེ་ར་འབད་སྡོད་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་གིས་ ཨཔ་དེ་གི་གདོང་ཁར་སོང་ཞིནམ་ལས་ ཁྱོད་ཀྱི་བུཚ་དེ་ ནགས་ཚལ་ནང་ལུ་ཤི་སོ་རུང་། མྱ་ངན་མི་འབད་བར་ ག་ཅི་སྨོ? ཟེར་འདྲིཝ་ད། ཨཔ་དེ་གིས་ ལུས་ལས་སྐྱེས་པའི་བུ་ཚ་ནི།། དང་པོ་སྦྲོན་པ་མེད་པར་འོང་།། མཐའ་མར་བདས་མཁན་མེད་པར་སོང་།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག། དོ་རུང་ ཨའི་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ སླབ་ད། ཨའི་དེ་གིས་ དཔེར་ན་ལྗོན་ཤིང་ཕུང་པོ་ལ།། བྱ་བྱེའུ་མང་པོ་གནས་བཅས་ཏེ།། སྲོད་ལ་ཚོགས་ཤིང་ཐོ་རངས་གྱེས།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དོ་རུང་ བུམོ་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ ཧེ་མ་བཟུམ་སྦེ་འདྲིཝ་ད། བུམོ་དེ་གིས་ཡང་། དཔེར་ན་ཚོང་འདུས་མགྲོན་ཁང་དུ།། མགྲོན་པོ་མང་པོ་ཚོགས་ཤིང་གྱེས།། མཇུག་ཏུ་གཅིག་ཀྱང་སྡོད་པ་མེད།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་འདི་གིས་ ཧེ་མ་ལས་བུཚ་སྦ་བཞག་མི་དེ་ ཁྲིད་འོང་སྟེ་ སྟོནམ་ད་ཡང་ སེམས་དགའ་ཚོར་ཟེརཝ་མེད་པར་ གདོང་གུ་ཚར་རེ་བལྟ་ཞིནམ་ལས། རང་རང་སོ་སོའི་གདོང་ཁར་ ཡོད་པའི་ལཱ་ བལ་འཁལ་ནི་ལ་སོགས་པ་ འདི་ར་འབད་དེ་སྡོདཔ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་དེ་གི་བསམ་པ་ལུ། འདི་ཚུ་གི་རྒྱུད་ལུ་ འཆི་བ་མི་རྟག་པ་འདི་ ཐད་རི་བ་རི་སྐྱེས་ཚར་ནུག། མནོ་སྟེ་ གནམ་མེད་ས་མེད་ ཡ་མཚན་ཆེ་དགོཔ་ར་བྱུང་ནུག།
(ཤེས་རིག་སྲུང་དེབ་ཕྱོགས་སྒྲིག་ལས)

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༣x༥=༡༥།
༡- ཁོང་བཟའ་ཚང་བཞིཔོ་གིས་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་ ག་ཅི་བཟུམ་ མནོ་བསམ་བཏང་སྡོདཔ་ཨིན་ན?', 'ཁོང་གིས་ སྐྱེས་པ་ག་ར་ འཆི། འདུས་པ་ག་ར་ སོ་སོར་ འབྲལ། བསགས་པ་ག་ར་ ཟད། བརྩིགས་པ་ག་ར་ ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་ རང་བཞིན་ལས་ མ་འདས་ ཟེར་ མནོ་བསམ་ བཏང་སྡོདཔ་ཨིན།', null, '[{"point": "སྐྱེས་པ་ག་ར་ འཆི། འདུས་པ་ག་ར་ འབྲལ། བསགས་པ་ག་ར་ ཟད། བརྩིགས་པ་ག་ར་ ཞིག། དངོས་པོ་ག་ར་ མི་རྟག་པ - གང་རུང་ ༣ (༡ རེ)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2013r2-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ཁྱིམ་བདག་བཟའ་ཚང་བཞིའི་ལོ་རྒྱུས།

༉ སྔོན་མར་ གཡུས་ ཡངས་པ་ཅན་ལུ་ ཕམ་གཉིས་ བུ་གཅིག་ བུམོ་གཅིག་དང་འབད་ བཟའ་ཚང་བཞི་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ བསོད་སྙོམས་ལུ་བྱོནམ་ལས་ བཟའ་ཚང་འདི་གི་ སངས་རྒྱས་ལུ་ བསོད་སྙོམས་ཕུལ་མི་འདི་ བཞེས་ནུག། དེ་ལས་ སངས་རྒྱས་ཀྱིས་ བཟའ་ཚང་དེ་ཚུ་ལུ་ མི་རྟག་པའི་ཆོས་ཅིག་ གསུངས་གནངམ་ད་ ཁྱིམ་བདག་དེ་ཚུ་གིས་ མི་རྟག་པའི་ཆོས་འདི་གོ་སྟེ་ ཁྱིམ་པའི་བྱང་ཆུབ་སེམས་དཔའ་ ཟེར་མི་འབད་དེ་ བཟའ་ཚང་བཞིཔོ་ རང་རང་སོ་སོའི་ལཱ་འབད་ཡི་ར། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ཡང་ སྐྱེས་པ་ག་ར་འཆི། འདུས་པ་ག་ར་སོ་སོར་འབྲལ། བསགས་པ་ག་ར་ཟད། བརྩིགས་པ་ག་ར་ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ལས་ མ་འདས་པ་ཨིན། ཟེར་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་དག་ར་ མནོ་བསམ་བཏང་སྡོད་ནུག།

དེའི་བསྒང་ སྒྱུ་མ་མཁན་ ཟེར་མིག་འཕྲུལ་སྟོན་མི་ བཟང་པོ་ཟེར་མི་ཅིག་ཡོད་མི་དེ་གི་ བསམ་པ་ལུ། བཟའ་ཚང་འདི་ཚུ་ག་ར་གིས་ དངོས་པོའི་ཆོས་ཚུནི་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སྐད་གཅིག་ལས་བཙར་ཏེ་སླབ་མས། འདི་ཚུ་གི་རྒྱུད་ལུ་ མི་རྟག་པ་ བརྟནམ་དང་མ་བརྟན་ བརྟགས་ཤིང་དཔྱད་བལྟ་དགོ་པས། ཟེར་མནོ་བསམ་བཏང་སྟེ་ བཟའ་ཚང་ནང་གི་བུཚ་དེ་ ཆ་རོགས་གཞན་དང་གཅིག་ཁར་ ནགས་ཚལ་ནང་ ཤིང་འཐུ་བར་འགྱོཝ་ད་ སྒྱུ་མ་མཁན་ བཟང་པོ་དེ་གིས་ བུཚ་དེ་དང་ཅོག་འཐད་པའི་ ཨ་ལོའི་རོ་གཅིག་གི་གདོང་ཁར་ ཤིང་ཁུར་ཆ་གཅིག་བཞག་སྟེ་ བུཚ་དེ་ སྦྲུལ་གྱིས་ བཟའ་སྡོད་མི་ཅིག་ལུ་ སྤྲུལ་ཏེ་བཞག་ཞིནམ་ལས་ བུཚ་ངོ་མ་དེ་ ནགས་ཚལ་ནང་ མི་གཞན་གྱིས་ མ་མཐོངམ་འབད་ སྦ་བཞག་ནུག།

དེ་ལས་ བུཚ་ཆ་རོགས་ཚུ་ ཤིང་ཐོབ་སྟེ་ ལོག་འོངམ་ད་ བཟའ་ཚང་དེ་ནང་གི་བུ་དེ་ ཤི་སྟེ་སྦྲུལ་གྱིས་བཟའཝ་ མཐོང་ཞིནམ་ལས། ཆ་རོགས་དེ་ཚུ་གིས་ གཡུས་ཁར་སོང་སྟེ་ བུཚ་དེ་ཤི་སོ་པའི་ལོ་རྒྱུས་སླབ་འབདཝ་ད། ཁྱིམ་ན་ཡོད་པའི་ ཕམ་གཉིས་དང་ སྤུན་ཆ་དེ་ཚུ་གིས་ གཏམ་གཞན་ག་ནི་ཡང་མ་སླབ་པར་ འདུས་པ་སོ་སོར་ཁ་འབྱལཝ། སྐྱེས་པ་འཆིཝ། བསགས་པ་ཟདཔ། བརྩིགས་པ་འཇིགཔ། དངོས་པོ་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སླབ་སྟེ། སྣང་དག་ག་ནི་ཡང་མེད་པར་ རང་རང་སོ་སོའི་ལཱ་ག་ཨིནམ་དེ་ར་འབད་སྡོད་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་གིས་ ཨཔ་དེ་གི་གདོང་ཁར་སོང་ཞིནམ་ལས་ ཁྱོད་ཀྱི་བུཚ་དེ་ ནགས་ཚལ་ནང་ལུ་ཤི་སོ་རུང་། མྱ་ངན་མི་འབད་བར་ ག་ཅི་སྨོ? ཟེར་འདྲིཝ་ད། ཨཔ་དེ་གིས་ ལུས་ལས་སྐྱེས་པའི་བུ་ཚ་ནི།། དང་པོ་སྦྲོན་པ་མེད་པར་འོང་།། མཐའ་མར་བདས་མཁན་མེད་པར་སོང་།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག། དོ་རུང་ ཨའི་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ སླབ་ད། ཨའི་དེ་གིས་ དཔེར་ན་ལྗོན་ཤིང་ཕུང་པོ་ལ།། བྱ་བྱེའུ་མང་པོ་གནས་བཅས་ཏེ།། སྲོད་ལ་ཚོགས་ཤིང་ཐོ་རངས་གྱེས།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དོ་རུང་ བུམོ་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ ཧེ་མ་བཟུམ་སྦེ་འདྲིཝ་ད། བུམོ་དེ་གིས་ཡང་། དཔེར་ན་ཚོང་འདུས་མགྲོན་ཁང་དུ།། མགྲོན་པོ་མང་པོ་ཚོགས་ཤིང་གྱེས།། མཇུག་ཏུ་གཅིག་ཀྱང་སྡོད་པ་མེད།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་འདི་གིས་ ཧེ་མ་ལས་བུཚ་སྦ་བཞག་མི་དེ་ ཁྲིད་འོང་སྟེ་ སྟོནམ་ད་ཡང་ སེམས་དགའ་ཚོར་ཟེརཝ་མེད་པར་ གདོང་གུ་ཚར་རེ་བལྟ་ཞིནམ་ལས། རང་རང་སོ་སོའི་གདོང་ཁར་ ཡོད་པའི་ལཱ་ བལ་འཁལ་ནི་ལ་སོགས་པ་ འདི་ར་འབད་དེ་སྡོདཔ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་དེ་གི་བསམ་པ་ལུ། འདི་ཚུ་གི་རྒྱུད་ལུ་ འཆི་བ་མི་རྟག་པ་འདི་ ཐད་རི་བ་རི་སྐྱེས་ཚར་ནུག། མནོ་སྟེ་ གནམ་མེད་ས་མེད་ ཡ་མཚན་ཆེ་དགོཔ་ར་བྱུང་ནུག།
(ཤེས་རིག་སྲུང་དེབ་ཕྱོགས་སྒྲིག་ལས)

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༣x༥=༡༥།
༢- ཨའི་དང་བུམོ་གཉིས་ཀྱིས་ མི་རྟག་པའི་དཔེ་ ག་ཅི་ལུ་ར་བཞག་སྟེ་ སྣང་དག་མེད་པར་སྡོད་ནུག་གོ?', 'ཨའི་གིས་ ལྗོན་ཤིང་ཅིག་གུ་ བྱ་བྱེའུ་ ལེ་ཤ་ ནུབ་མོ་ འཛོམས་ཏེ་ ཐོ་རངས་ སོ་སོར་ གྱེས་ནི་ལུ་ དཔེ་བཞག་ནུག། བུམོ་གིས་ ཚོང་འདུས་ཀྱི་ མགྲོན་ཁང་ནང་ མགྲོན་པོ་ ལེ་ཤ་ འཛོམས་ཏེ་ གྱེས་ཞིནམ་ལས་ མཇུག་ལུ་ གཅིག་ཡང་ མི་སྡོད་ནི་ལུ་ དཔེ་བཞག་ནུག།', null, '[{"point": "ཨའི - ལྗོན་ཤིང་གུ་ བྱ་བྱེའུ་ ནུབ་མོ་ འཛོམས་ཏེ་ ཐོ་རངས་ གྱེས་ནི (༡.༥)། བུམོ - ཚོང་འདུས་ཀྱི་ མགྲོན་ཁང་ནང་ མགྲོན་པོ་ འཛོམས་ཏེ་ གྱེས་ མཇུག་ལུ་ གཅིག་ཡང་ མི་སྡོད་ནི (༡.༥)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2013r2-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ཁྱིམ་བདག་བཟའ་ཚང་བཞིའི་ལོ་རྒྱུས།

༉ སྔོན་མར་ གཡུས་ ཡངས་པ་ཅན་ལུ་ ཕམ་གཉིས་ བུ་གཅིག་ བུམོ་གཅིག་དང་འབད་ བཟའ་ཚང་བཞི་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ བསོད་སྙོམས་ལུ་བྱོནམ་ལས་ བཟའ་ཚང་འདི་གི་ སངས་རྒྱས་ལུ་ བསོད་སྙོམས་ཕུལ་མི་འདི་ བཞེས་ནུག། དེ་ལས་ སངས་རྒྱས་ཀྱིས་ བཟའ་ཚང་དེ་ཚུ་ལུ་ མི་རྟག་པའི་ཆོས་ཅིག་ གསུངས་གནངམ་ད་ ཁྱིམ་བདག་དེ་ཚུ་གིས་ མི་རྟག་པའི་ཆོས་འདི་གོ་སྟེ་ ཁྱིམ་པའི་བྱང་ཆུབ་སེམས་དཔའ་ ཟེར་མི་འབད་དེ་ བཟའ་ཚང་བཞིཔོ་ རང་རང་སོ་སོའི་ལཱ་འབད་ཡི་ར། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ཡང་ སྐྱེས་པ་ག་ར་འཆི། འདུས་པ་ག་ར་སོ་སོར་འབྲལ། བསགས་པ་ག་ར་ཟད། བརྩིགས་པ་ག་ར་ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ལས་ མ་འདས་པ་ཨིན། ཟེར་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་དག་ར་ མནོ་བསམ་བཏང་སྡོད་ནུག།

དེའི་བསྒང་ སྒྱུ་མ་མཁན་ ཟེར་མིག་འཕྲུལ་སྟོན་མི་ བཟང་པོ་ཟེར་མི་ཅིག་ཡོད་མི་དེ་གི་ བསམ་པ་ལུ། བཟའ་ཚང་འདི་ཚུ་ག་ར་གིས་ དངོས་པོའི་ཆོས་ཚུནི་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སྐད་གཅིག་ལས་བཙར་ཏེ་སླབ་མས། འདི་ཚུ་གི་རྒྱུད་ལུ་ མི་རྟག་པ་ བརྟནམ་དང་མ་བརྟན་ བརྟགས་ཤིང་དཔྱད་བལྟ་དགོ་པས། ཟེར་མནོ་བསམ་བཏང་སྟེ་ བཟའ་ཚང་ནང་གི་བུཚ་དེ་ ཆ་རོགས་གཞན་དང་གཅིག་ཁར་ ནགས་ཚལ་ནང་ ཤིང་འཐུ་བར་འགྱོཝ་ད་ སྒྱུ་མ་མཁན་ བཟང་པོ་དེ་གིས་ བུཚ་དེ་དང་ཅོག་འཐད་པའི་ ཨ་ལོའི་རོ་གཅིག་གི་གདོང་ཁར་ ཤིང་ཁུར་ཆ་གཅིག་བཞག་སྟེ་ བུཚ་དེ་ སྦྲུལ་གྱིས་ བཟའ་སྡོད་མི་ཅིག་ལུ་ སྤྲུལ་ཏེ་བཞག་ཞིནམ་ལས་ བུཚ་ངོ་མ་དེ་ ནགས་ཚལ་ནང་ མི་གཞན་གྱིས་ མ་མཐོངམ་འབད་ སྦ་བཞག་ནུག།

དེ་ལས་ བུཚ་ཆ་རོགས་ཚུ་ ཤིང་ཐོབ་སྟེ་ ལོག་འོངམ་ད་ བཟའ་ཚང་དེ་ནང་གི་བུ་དེ་ ཤི་སྟེ་སྦྲུལ་གྱིས་བཟའཝ་ མཐོང་ཞིནམ་ལས། ཆ་རོགས་དེ་ཚུ་གིས་ གཡུས་ཁར་སོང་སྟེ་ བུཚ་དེ་ཤི་སོ་པའི་ལོ་རྒྱུས་སླབ་འབདཝ་ད། ཁྱིམ་ན་ཡོད་པའི་ ཕམ་གཉིས་དང་ སྤུན་ཆ་དེ་ཚུ་གིས་ གཏམ་གཞན་ག་ནི་ཡང་མ་སླབ་པར་ འདུས་པ་སོ་སོར་ཁ་འབྱལཝ། སྐྱེས་པ་འཆིཝ། བསགས་པ་ཟདཔ། བརྩིགས་པ་འཇིགཔ། དངོས་པོ་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སླབ་སྟེ། སྣང་དག་ག་ནི་ཡང་མེད་པར་ རང་རང་སོ་སོའི་ལཱ་ག་ཨིནམ་དེ་ར་འབད་སྡོད་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་གིས་ ཨཔ་དེ་གི་གདོང་ཁར་སོང་ཞིནམ་ལས་ ཁྱོད་ཀྱི་བུཚ་དེ་ ནགས་ཚལ་ནང་ལུ་ཤི་སོ་རུང་། མྱ་ངན་མི་འབད་བར་ ག་ཅི་སྨོ? ཟེར་འདྲིཝ་ད། ཨཔ་དེ་གིས་ ལུས་ལས་སྐྱེས་པའི་བུ་ཚ་ནི།། དང་པོ་སྦྲོན་པ་མེད་པར་འོང་།། མཐའ་མར་བདས་མཁན་མེད་པར་སོང་།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག། དོ་རུང་ ཨའི་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ སླབ་ད། ཨའི་དེ་གིས་ དཔེར་ན་ལྗོན་ཤིང་ཕུང་པོ་ལ།། བྱ་བྱེའུ་མང་པོ་གནས་བཅས་ཏེ།། སྲོད་ལ་ཚོགས་ཤིང་ཐོ་རངས་གྱེས།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དོ་རུང་ བུམོ་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ ཧེ་མ་བཟུམ་སྦེ་འདྲིཝ་ད། བུམོ་དེ་གིས་ཡང་། དཔེར་ན་ཚོང་འདུས་མགྲོན་ཁང་དུ།། མགྲོན་པོ་མང་པོ་ཚོགས་ཤིང་གྱེས།། མཇུག་ཏུ་གཅིག་ཀྱང་སྡོད་པ་མེད།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་འདི་གིས་ ཧེ་མ་ལས་བུཚ་སྦ་བཞག་མི་དེ་ ཁྲིད་འོང་སྟེ་ སྟོནམ་ད་ཡང་ སེམས་དགའ་ཚོར་ཟེརཝ་མེད་པར་ གདོང་གུ་ཚར་རེ་བལྟ་ཞིནམ་ལས། རང་རང་སོ་སོའི་གདོང་ཁར་ ཡོད་པའི་ལཱ་ བལ་འཁལ་ནི་ལ་སོགས་པ་ འདི་ར་འབད་དེ་སྡོདཔ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་དེ་གི་བསམ་པ་ལུ། འདི་ཚུ་གི་རྒྱུད་ལུ་ འཆི་བ་མི་རྟག་པ་འདི་ ཐད་རི་བ་རི་སྐྱེས་ཚར་ནུག། མནོ་སྟེ་ གནམ་མེད་ས་མེད་ ཡ་མཚན་ཆེ་དགོཔ་ར་བྱུང་ནུག།
(ཤེས་རིག་སྲུང་དེབ་ཕྱོགས་སྒྲིག་ལས)

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༣x༥=༡༥།
༣- མྱ་ངན། ཡ་མཚན་ཆེ། སྒྱུ་མ། ཟེར་བའི་ཚིག་༣ གྱི་ གོ་དོན་བྲིས།', 'མྱ་ངན - མི་ཤི་བའི་ སྐབས་ སེམས་སྡུག་སྟེ་ ངུ་ནི། ཡ་མཚན་ཆེ - ངོ་མཚར་ ཆེཝ། སྒྱུ་མ - མིག་འཕྲུལ། ངོ་མ་མེན་པར་ ངོ་མ་བཟུམ་སྦེ་ སྟོན་མི་ སྣང་བ།', null, '[{"point": "མྱ་ངན - སེམས་སྡུག་ / ཤི་མི་ལུ་ ངུ་ནི། ཡ་མཚན་ཆེ - ངོ་མཚར་ ཆེ། སྒྱུ་མ - མིག་འཕྲུལ་ / ངོ་མ་མེན་པའི་ སྣང་བ། (༡ རེ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2013r2-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ཁྱིམ་བདག་བཟའ་ཚང་བཞིའི་ལོ་རྒྱུས།

༉ སྔོན་མར་ གཡུས་ ཡངས་པ་ཅན་ལུ་ ཕམ་གཉིས་ བུ་གཅིག་ བུམོ་གཅིག་དང་འབད་ བཟའ་ཚང་བཞི་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ བསོད་སྙོམས་ལུ་བྱོནམ་ལས་ བཟའ་ཚང་འདི་གི་ སངས་རྒྱས་ལུ་ བསོད་སྙོམས་ཕུལ་མི་འདི་ བཞེས་ནུག། དེ་ལས་ སངས་རྒྱས་ཀྱིས་ བཟའ་ཚང་དེ་ཚུ་ལུ་ མི་རྟག་པའི་ཆོས་ཅིག་ གསུངས་གནངམ་ད་ ཁྱིམ་བདག་དེ་ཚུ་གིས་ མི་རྟག་པའི་ཆོས་འདི་གོ་སྟེ་ ཁྱིམ་པའི་བྱང་ཆུབ་སེམས་དཔའ་ ཟེར་མི་འབད་དེ་ བཟའ་ཚང་བཞིཔོ་ རང་རང་སོ་སོའི་ལཱ་འབད་ཡི་ར། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ཡང་ སྐྱེས་པ་ག་ར་འཆི། འདུས་པ་ག་ར་སོ་སོར་འབྲལ། བསགས་པ་ག་ར་ཟད། བརྩིགས་པ་ག་ར་ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ལས་ མ་འདས་པ་ཨིན། ཟེར་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་དག་ར་ མནོ་བསམ་བཏང་སྡོད་ནུག།

དེའི་བསྒང་ སྒྱུ་མ་མཁན་ ཟེར་མིག་འཕྲུལ་སྟོན་མི་ བཟང་པོ་ཟེར་མི་ཅིག་ཡོད་མི་དེ་གི་ བསམ་པ་ལུ། བཟའ་ཚང་འདི་ཚུ་ག་ར་གིས་ དངོས་པོའི་ཆོས་ཚུནི་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སྐད་གཅིག་ལས་བཙར་ཏེ་སླབ་མས། འདི་ཚུ་གི་རྒྱུད་ལུ་ མི་རྟག་པ་ བརྟནམ་དང་མ་བརྟན་ བརྟགས་ཤིང་དཔྱད་བལྟ་དགོ་པས། ཟེར་མནོ་བསམ་བཏང་སྟེ་ བཟའ་ཚང་ནང་གི་བུཚ་དེ་ ཆ་རོགས་གཞན་དང་གཅིག་ཁར་ ནགས་ཚལ་ནང་ ཤིང་འཐུ་བར་འགྱོཝ་ད་ སྒྱུ་མ་མཁན་ བཟང་པོ་དེ་གིས་ བུཚ་དེ་དང་ཅོག་འཐད་པའི་ ཨ་ལོའི་རོ་གཅིག་གི་གདོང་ཁར་ ཤིང་ཁུར་ཆ་གཅིག་བཞག་སྟེ་ བུཚ་དེ་ སྦྲུལ་གྱིས་ བཟའ་སྡོད་མི་ཅིག་ལུ་ སྤྲུལ་ཏེ་བཞག་ཞིནམ་ལས་ བུཚ་ངོ་མ་དེ་ ནགས་ཚལ་ནང་ མི་གཞན་གྱིས་ མ་མཐོངམ་འབད་ སྦ་བཞག་ནུག།

དེ་ལས་ བུཚ་ཆ་རོགས་ཚུ་ ཤིང་ཐོབ་སྟེ་ ལོག་འོངམ་ད་ བཟའ་ཚང་དེ་ནང་གི་བུ་དེ་ ཤི་སྟེ་སྦྲུལ་གྱིས་བཟའཝ་ མཐོང་ཞིནམ་ལས། ཆ་རོགས་དེ་ཚུ་གིས་ གཡུས་ཁར་སོང་སྟེ་ བུཚ་དེ་ཤི་སོ་པའི་ལོ་རྒྱུས་སླབ་འབདཝ་ད། ཁྱིམ་ན་ཡོད་པའི་ ཕམ་གཉིས་དང་ སྤུན་ཆ་དེ་ཚུ་གིས་ གཏམ་གཞན་ག་ནི་ཡང་མ་སླབ་པར་ འདུས་པ་སོ་སོར་ཁ་འབྱལཝ། སྐྱེས་པ་འཆིཝ། བསགས་པ་ཟདཔ། བརྩིགས་པ་འཇིགཔ། དངོས་པོ་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སླབ་སྟེ། སྣང་དག་ག་ནི་ཡང་མེད་པར་ རང་རང་སོ་སོའི་ལཱ་ག་ཨིནམ་དེ་ར་འབད་སྡོད་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་གིས་ ཨཔ་དེ་གི་གདོང་ཁར་སོང་ཞིནམ་ལས་ ཁྱོད་ཀྱི་བུཚ་དེ་ ནགས་ཚལ་ནང་ལུ་ཤི་སོ་རུང་། མྱ་ངན་མི་འབད་བར་ ག་ཅི་སྨོ? ཟེར་འདྲིཝ་ད། ཨཔ་དེ་གིས་ ལུས་ལས་སྐྱེས་པའི་བུ་ཚ་ནི།། དང་པོ་སྦྲོན་པ་མེད་པར་འོང་།། མཐའ་མར་བདས་མཁན་མེད་པར་སོང་།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག། དོ་རུང་ ཨའི་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ སླབ་ད། ཨའི་དེ་གིས་ དཔེར་ན་ལྗོན་ཤིང་ཕུང་པོ་ལ།། བྱ་བྱེའུ་མང་པོ་གནས་བཅས་ཏེ།། སྲོད་ལ་ཚོགས་ཤིང་ཐོ་རངས་གྱེས།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དོ་རུང་ བུམོ་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ ཧེ་མ་བཟུམ་སྦེ་འདྲིཝ་ད། བུམོ་དེ་གིས་ཡང་། དཔེར་ན་ཚོང་འདུས་མགྲོན་ཁང་དུ།། མགྲོན་པོ་མང་པོ་ཚོགས་ཤིང་གྱེས།། མཇུག་ཏུ་གཅིག་ཀྱང་སྡོད་པ་མེད།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་འདི་གིས་ ཧེ་མ་ལས་བུཚ་སྦ་བཞག་མི་དེ་ ཁྲིད་འོང་སྟེ་ སྟོནམ་ད་ཡང་ སེམས་དགའ་ཚོར་ཟེརཝ་མེད་པར་ གདོང་གུ་ཚར་རེ་བལྟ་ཞིནམ་ལས། རང་རང་སོ་སོའི་གདོང་ཁར་ ཡོད་པའི་ལཱ་ བལ་འཁལ་ནི་ལ་སོགས་པ་ འདི་ར་འབད་དེ་སྡོདཔ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་དེ་གི་བསམ་པ་ལུ། འདི་ཚུ་གི་རྒྱུད་ལུ་ འཆི་བ་མི་རྟག་པ་འདི་ ཐད་རི་བ་རི་སྐྱེས་ཚར་ནུག། མནོ་སྟེ་ གནམ་མེད་ས་མེད་ ཡ་མཚན་ཆེ་དགོཔ་ར་བྱུང་ནུག།
(ཤེས་རིག་སྲུང་དེབ་ཕྱོགས་སྒྲིག་ལས)

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༣x༥=༡༥།
༤- ཁོང་བཟའ་ཚང་༣ གྱིས་བཤད་མི་ ཚིགས་བཅད་འདི་ རྩོམ་ ཚིག་འབྲུ་ ག་དེ་རེ་འབད་མི་ཨིན་ན་དང་ ཁོང་གསུམ་བསྡོམས་ཏེ་ རྩོམ་ ཚིག་རྐང་ ག་དེམ་ཅིག་བཤད་ནུག་གོ?', 'ཚིགས་བཅད་ རེ་རེའི་ ཚིག་རྐང་ རེ་ལུ་ ཚིག་འབྲུ་ ༧ རེ་ཡོད། ཁོང་ ༣ གིས་ ཚིགས་བཅད་ རེ་ (ཚིག་རྐང་ ༤ རེ) བཤད་དེ་ བསྡོམས་ ཚིག་རྐང་ ༡༢ བཤད་ནུག།', null, '[{"point": "ཚིག་རྐང་ རེ་ལུ་ ཚིག་འབྲུ་ ༧ རེ (༡.༥)། ཚིགས་བཅད་ ༣ ལུ་ ཚིག་རྐང་ ༤ རེ - བསྡོམས་ ཚིག་རྐང་ ༡༢ (༡.༥)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2013r2-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ཁྱིམ་བདག་བཟའ་ཚང་བཞིའི་ལོ་རྒྱུས།

༉ སྔོན་མར་ གཡུས་ ཡངས་པ་ཅན་ལུ་ ཕམ་གཉིས་ བུ་གཅིག་ བུམོ་གཅིག་དང་འབད་ བཟའ་ཚང་བཞི་ཡོདཔ་མས། དུས་ནམ་ཅིག་གི་ཚེ་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ བསོད་སྙོམས་ལུ་བྱོནམ་ལས་ བཟའ་ཚང་འདི་གི་ སངས་རྒྱས་ལུ་ བསོད་སྙོམས་ཕུལ་མི་འདི་ བཞེས་ནུག། དེ་ལས་ སངས་རྒྱས་ཀྱིས་ བཟའ་ཚང་དེ་ཚུ་ལུ་ མི་རྟག་པའི་ཆོས་ཅིག་ གསུངས་གནངམ་ད་ ཁྱིམ་བདག་དེ་ཚུ་གིས་ མི་རྟག་པའི་ཆོས་འདི་གོ་སྟེ་ ཁྱིམ་པའི་བྱང་ཆུབ་སེམས་དཔའ་ ཟེར་མི་འབད་དེ་ བཟའ་ཚང་བཞིཔོ་ རང་རང་སོ་སོའི་ལཱ་འབད་ཡི་ར། འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ཡང་ སྐྱེས་པ་ག་ར་འཆི། འདུས་པ་ག་ར་སོ་སོར་འབྲལ། བསགས་པ་ག་ར་ཟད། བརྩིགས་པ་ག་ར་ཞིག། དངོས་པོའི་ཆོས་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ལས་ མ་འདས་པ་ཨིན། ཟེར་ མི་རྟག་པའི་ཆོས་ཀྱི་དོན་དག་ར་ མནོ་བསམ་བཏང་སྡོད་ནུག།

དེའི་བསྒང་ སྒྱུ་མ་མཁན་ ཟེར་མིག་འཕྲུལ་སྟོན་མི་ བཟང་པོ་ཟེར་མི་ཅིག་ཡོད་མི་དེ་གི་ བསམ་པ་ལུ། བཟའ་ཚང་འདི་ཚུ་ག་ར་གིས་ དངོས་པོའི་ཆོས་ཚུནི་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སྐད་གཅིག་ལས་བཙར་ཏེ་སླབ་མས། འདི་ཚུ་གི་རྒྱུད་ལུ་ མི་རྟག་པ་ བརྟནམ་དང་མ་བརྟན་ བརྟགས་ཤིང་དཔྱད་བལྟ་དགོ་པས། ཟེར་མནོ་བསམ་བཏང་སྟེ་ བཟའ་ཚང་ནང་གི་བུཚ་དེ་ ཆ་རོགས་གཞན་དང་གཅིག་ཁར་ ནགས་ཚལ་ནང་ ཤིང་འཐུ་བར་འགྱོཝ་ད་ སྒྱུ་མ་མཁན་ བཟང་པོ་དེ་གིས་ བུཚ་དེ་དང་ཅོག་འཐད་པའི་ ཨ་ལོའི་རོ་གཅིག་གི་གདོང་ཁར་ ཤིང་ཁུར་ཆ་གཅིག་བཞག་སྟེ་ བུཚ་དེ་ སྦྲུལ་གྱིས་ བཟའ་སྡོད་མི་ཅིག་ལུ་ སྤྲུལ་ཏེ་བཞག་ཞིནམ་ལས་ བུཚ་ངོ་མ་དེ་ ནགས་ཚལ་ནང་ མི་གཞན་གྱིས་ མ་མཐོངམ་འབད་ སྦ་བཞག་ནུག།

དེ་ལས་ བུཚ་ཆ་རོགས་ཚུ་ ཤིང་ཐོབ་སྟེ་ ལོག་འོངམ་ད་ བཟའ་ཚང་དེ་ནང་གི་བུ་དེ་ ཤི་སྟེ་སྦྲུལ་གྱིས་བཟའཝ་ མཐོང་ཞིནམ་ལས། ཆ་རོགས་དེ་ཚུ་གིས་ གཡུས་ཁར་སོང་སྟེ་ བུཚ་དེ་ཤི་སོ་པའི་ལོ་རྒྱུས་སླབ་འབདཝ་ད། ཁྱིམ་ན་ཡོད་པའི་ ཕམ་གཉིས་དང་ སྤུན་ཆ་དེ་ཚུ་གིས་ གཏམ་གཞན་ག་ནི་ཡང་མ་སླབ་པར་ འདུས་པ་སོ་སོར་ཁ་འབྱལཝ། སྐྱེས་པ་འཆིཝ། བསགས་པ་ཟདཔ། བརྩིགས་པ་འཇིགཔ། དངོས་པོ་ག་ར་ མི་རྟག་པའི་རང་བཞིན་ཨིན་ཟེར་ སླབ་སྟེ། སྣང་དག་ག་ནི་ཡང་མེད་པར་ རང་རང་སོ་སོའི་ལཱ་ག་ཨིནམ་དེ་ར་འབད་སྡོད་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་གིས་ ཨཔ་དེ་གི་གདོང་ཁར་སོང་ཞིནམ་ལས་ ཁྱོད་ཀྱི་བུཚ་དེ་ ནགས་ཚལ་ནང་ལུ་ཤི་སོ་རུང་། མྱ་ངན་མི་འབད་བར་ ག་ཅི་སྨོ? ཟེར་འདྲིཝ་ད། ཨཔ་དེ་གིས་ ལུས་ལས་སྐྱེས་པའི་བུ་ཚ་ནི།། དང་པོ་སྦྲོན་པ་མེད་པར་འོང་།། མཐའ་མར་བདས་མཁན་མེད་པར་སོང་།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག། དོ་རུང་ ཨའི་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ སླབ་ད། ཨའི་དེ་གིས་ དཔེར་ན་ལྗོན་ཤིང་ཕུང་པོ་ལ།། བྱ་བྱེའུ་མང་པོ་གནས་བཅས་ཏེ།། སྲོད་ལ་ཚོགས་ཤིང་ཐོ་རངས་གྱེས།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དོ་རུང་ བུམོ་དེ་གི་སྦོ་ལོགས་ཁར་སོང་སྟེ་ ཧེ་མ་བཟུམ་སྦེ་འདྲིཝ་ད། བུམོ་དེ་གིས་ཡང་། དཔེར་ན་ཚོང་འདུས་མགྲོན་ཁང་དུ།། མགྲོན་པོ་མང་པོ་ཚོགས་ཤིང་གྱེས།། མཇུག་ཏུ་གཅིག་ཀྱང་སྡོད་པ་མེད།། ཆོས་རྣམས་མི་རྟག་དེ་དང་འདྲ།། ཟེར་སླབ་ནུག།

དེ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་འདི་གིས་ ཧེ་མ་ལས་བུཚ་སྦ་བཞག་མི་དེ་ ཁྲིད་འོང་སྟེ་ སྟོནམ་ད་ཡང་ སེམས་དགའ་ཚོར་ཟེརཝ་མེད་པར་ གདོང་གུ་ཚར་རེ་བལྟ་ཞིནམ་ལས། རང་རང་སོ་སོའི་གདོང་ཁར་ ཡོད་པའི་ལཱ་ བལ་འཁལ་ནི་ལ་སོགས་པ་ འདི་ར་འབད་དེ་སྡོདཔ་ལས་ སྒྱུ་མ་མཁན་བཟང་པོ་དེ་གི་བསམ་པ་ལུ། འདི་ཚུ་གི་རྒྱུད་ལུ་ འཆི་བ་མི་རྟག་པ་འདི་ ཐད་རི་བ་རི་སྐྱེས་ཚར་ནུག། མནོ་སྟེ་ གནམ་མེད་ས་མེད་ ཡ་མཚན་ཆེ་དགོཔ་ར་བྱུང་ནུག།
(ཤེས་རིག་སྲུང་དེབ་ཕྱོགས་སྒྲིག་ལས)

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༣x༥=༡༥།
༥- ད་རིས་ནངས་པ་ ང་བཅས་ཆ་ཁྱབ་ བླམ་ཆོསཔ་ཚུ་ལས་ ཆོས་ག་དེམ་ཅིག་ཉན་རུང་ ཁོང་བཟའ་ཚང་ཚུ་བཟུམ་ ཉམས་སུ་བླངས་མ་ཚུགས་མི་དེ་ ག་ཅི་འབད་ཨིན་ན་ བསམ་འཆར་བྲིས།', 'ང་བཅས་ཀྱིས་ ཆོས་ ཉན་རུང་ ཚེ་འདི་གི་ རྒྱུ་དངོས་དང་ ཉེ་འབྲེལ་ལུ་ ཞེན་ཆགས་ ཆེཝ་ལས་ མི་རྟག་པ་ ཧ་གོ་རུང་ སེམས་ཁར་ མ་ཚུད། ཉིན་བསར་ ལག་ལེན་དང་ མནོ་བསམ་ མ་བཏང་བར་ ལཱ་ལུ་ བྲེལ་བ་ཡོདཔ་ལས་ ཁོང་བཟའ་ཚང་བཟུམ་ ཉམས་སུ་ བླངས་ མ་ཚུགས་ནི་ཨིན།', null, '[{"point": "རང་གི་ བསམ་འཆར་ རྒྱུ་མཚན་ ༢-༣ - འདོད་ཆགས་དང་ ཞེན་ཆགས། ཆོས་ ཉན་རུང་ ལག་ལེན་ མ་འཐབ། ཉིན་བསར་ མནོ་བསམ་ མ་བཏང་། བྲེལ་བ། (༣)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2013r2-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ དབྱིན་སྐད་ནང་ཡོད་པའི་ ཀུན་གསལ་གསར་ཤོག་གི་ གནས་ཚུལ་འདི་ དོན་དག་ཚངམ་འབད་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

Trainees of the National Institute of Traditional Medicine (NITM) have identified more than 230 new medicinal herbs during their trip to Lingzhi last month.

According to their curriculum, the trainees of NITM have to travel to both low and high altitude places in the country every year to identify medicinal herbs. The trainees identify at least 200 new medicinal herbs annually, of which some 130 herbs are used to produce traditional medicines at the Menjong Sorig Pharmaceutical, under the Department of Medical Services in Thimphu.

The 22 trainees, 10 Menpas and 12 Traditional Physicians, and their lecturer were in Lingzhi, some 5,000m above sea level from August 13 to September 2. During their stay there, they cover Cheula and Gangbula areas, places where medicinal herbs grow in wild.', 'ལན་གྱི་དཔེ།

སྔར་སྲོལ་གསོ་བ་རིག་པའི་ རྒྱལ་ཡོངས་སློབ་སྡེ་ (NITM) གི་ ལཱ་སློབ་པ་ཚུ་གིས་ ཟླཝ་ཧེ་མ་ གླིང་བཞི་ལུ་ འགྲུལ་བཞུད་འབད་བའི་ སྐབས་ སྨན་རྩི་ཤིང་ གསརཔ་ ༢༣༠ ལས་ལྷག་སྟེ་ ངོས་འཛིན་འབད་ཡི།

ཁོང་རའི་ སློབ་ཚན་དང་འཁྲིལ་ཏེ་ NITM གི་ ལཱ་སློབ་པ་ཚུ་ ལོ་བསར་ སྨན་རྩི་ཤིང་ ངོས་འཛིན་འབད་ནིའི་དོན་ལུ་ རྒྱལ་ཁབ་ནང་གི་ ས་དམའ་ས་དང་ ས་མཐོ་ས་ གཉིས་ཆ་ར་ལུ་ འགྲུལ་དགོཔ་ཨིན། ལཱ་སློབ་པ་ཚུ་གིས་ ལོ་རེ་ལུ་ སྨན་རྩི་ཤིང་ གསརཔ་ ༢༠༠ ལས་ མ་ཉུངམ་ཅིག་ ངོས་འཛིན་འབདཝ་ཨིན་ནི་དང་ དེ་གི་ནང་ལས་ ༡༣༠ དེ་ཅིག་ ཐིམ་ཕུག་ལུ་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ཡོད་པའི་ སྨན་ལྗོངས་གསོ་རིག་ སྨན་བཟོ་ཁང་ནང་ སྔར་སྲོལ་སྨན་ བཟོ་ནི་ལུ་ ལག་ལེན་འཐབ་ཨིན།

ལཱ་སློབ་པ་ ༢༢ (སྨན་པ་ ༡༠ དང་ སྔར་སྲོལ་ དྲུང་འཚོ་ ༡༢) དང་ ཁོང་རའི་ སློབ་དཔོན་ཚུ་ སྤྱི་ཚེས་ ༡༣/༨ ལས་ ༢/༩ ཚུན་ ཆུ་ངོས་ལས་ མི་ཊར་ ༥,༠༠༠ དེ་ཅིག་ མཐོ་བའི་ གླིང་བཞི་ལུ་ སྡོད་ཡི། ཁོང་ དེ་ཁར་ སྡོད་པའི་ སྐབས་ སྨན་རྩི་ཤིང་ རང་བཞིན་གྱིས་ སྐྱེ་ས་ ཆུ་ལ་དང་ གངས་བུ་ལ་ ས་ཁོངས་ཚུ་ནང་ འགྲུལ་ཡི།', null, '[{"point": "དོན་ཚན་ ༡ - NITM གི་ ལཱ་སློབ་པ་ཚུ་གིས་ ཟླཝ་ཧེ་མ་ གླིང་བཞི་ལུ་ འགྲུལ་བཞུད་ སྐབས་ སྨན་རྩི་ཤིང་ གསརཔ་ ༢༣༠ ལས་ལྷག་ ངོས་འཛིན།", "marks": 3}, {"point": "དོན་ཚན་ ༢ - སློབ་ཚན་དང་འཁྲིལ་ ལོ་བསར་ ས་དམའ་ས་མཐོ་ལུ་ འགྲུལ། ལོ་རེ་ལུ་ སྨན་ ༢༠༠ ལས་ མ་ཉུང་བ་ ངོས་འཛིན། དེ་ལས་ ༡༣༠ དེ་ཅིག་ སྨན་ལྗོངས་གསོ་རིག་ སྨན་བཟོ་ཁང་ (སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ འོག) ནང་ ལག་ལེན།", "marks": 6}, {"point": "དོན་ཚན་ ༣ - ལཱ་སློབ་པ་ ༢༢ (སྨན་པ་ ༡༠ དང་ དྲུང་འཚོ་ ༡༢) དང་ སློབ་དཔོན། ཆུ་ངོས་ལས་ མི་ཊར་ ༥,༠༠༠ མཐོ། ཟླ་ ༨ ཚེས་ ༡༣ ལས་ ཟླ་ ༩ ཚེས་ ༢། ཆུ་ལ་དང་ གངས་བུ་ལ་ - སྨན་ རང་བཞིན་གྱིས་ སྐྱེ་ས།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (text layer repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "English typo ''places were'' corrected to ''places where''. A past Kuensel report used as a translation text; NITM is now the Faculty of Traditional Medicine."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "source": {"title": "BCSE 2013 Main Examination, General category, Paper I (Dzongkha)", "year": 2013, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་གི་ གཏང་ཡིག་དྲི་བ་༢ ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་བྲིས། (གཏང་ཡིག་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཡིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་བལྟ་ནི་ཨིན།)

ཀ- ཁྱོད་ མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་མི་ ཤེས་རབ་ཨིནམ་བཟོ་སྟེ་ བཟོ་གྲྭ་ཚོང་འབྲེལ་དང་ལཱ་གཡོག་ལྷན་ཁག་གི་ དྲུང་ཆེན་མཆོག་ལུ་ ལཱ་གཡོག་འཚོལ་མི་ཚུ་གི་དོན་ལུ་ རྒྱལ་ཡོངས་ལཱ་གཡོག་འགྲེམ་སྟོན་ཅིག་ འགོ་འདྲེན་འཐབ་གནང་དགོ་པའི་ སྐོར་ལས་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ ལཱ་གཡོག་འགྲེམ་སྟོན་ འགོ་འདྲེན་འཐབ་གནང་དགོ་པའི་གནད་དོན་དང་། ས་གནས་ག་ཏེ་དྲག་ག། དུས་ཚོད་ནམ་དྲག་ག་ཚུ་ ཁུངས་དང་བཅས་ཚུདཔ་འབད་བྲིས།', 'ལན་གྱི་དཔེ།

ཤེས་རབ།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

སྐུ་མདུན།
དྲུང་ཆེན་མཆོག
བཟོ་གྲྭ་ཚོང་འབྲེལ་དང་ལཱ་གཡོག་ལྷན་ཁག ཐིམ་ཕུ།

དོན་ཚན། རྒྱལ་ཡོངས་ལཱ་གཡོག་འགྲེམ་སྟོན་ཅིག་ འགོ་འདྲེན་འཐབ་གནང་ཟེར་ ཞུ་བ།

ཞུ་དོན།
ད་ལྟོ་ མཐོ་རིམ་ཤེས་ཡོན་ མཐར་འཁྱོལ་མི་ ན་གཞོན་ ལེ་ཤ་ཅིག་ ལཱ་གཡོག་ མ་ཐོབ་པར་ སྡོད་དོ་ཡོད། ལཱ་གཡོག་ ས་སྟོང་ཡོད་མི་ སྒེར་སྡེ་དང་ ལས་ཚོགས་ ཚུ་ ག་ཏེ་ཡོད་ག་ ཤེས་ནིའི་ ལམ་ཡང་ ཉུང་སུ་ཡོད།

དེ་འབདཝ་ལས་
༡. ལཱ་གཡོག་བྱིན་མི་དང་ ལཱ་གཡོག་འཚོལ་མི་ ཐད་ཀར་ འཕྱད་ནིའི་ གོ་སྐབས་ཐོབ་ནི།
༢. ལཱ་གཡོག་ ས་སྟོང་དང་ དགོས་མཁོ་ཡོད་པའི་ རིག་རྩལ་ཚུ་ ཤེས་ནི།
༣. ལཱ་གཡོག་ ལམ་སྟོན་དང་ བློ་སླབ་ (career guidance) ཐོབ་ནི།

ས་གནས། ཐིམ་ཕུག་ (ལས་སྡེ་ མང་ཤོས་ཡོད། ལམ་འགྲུལ་ སྟབས་བདེ) དང་ དེ་ལས་ ས་ཁོངས་ ལྷོ་ཕྱོགས་དང་ ཤར་ཕྱོགས་ནང་ཡང་ འགྲེམ་སྟོན་ ཆུང་ཀུ་ རེ།
དུས་ཚོད། མཐོ་རིམ་སློབ་གྲྭ་ཚུ་ མཐར་འཁྱོལ་བའི་ ཤུལ་ལུ་ (ཟླ་ ༡༢ པ་ ཡང་ན་ ཟླ་ ༢ པ) སློབ་ཕྲུག་ མང་ཤོས་ ཐིམ་ཕུག་ལུ་ཡོད་པའི་ སྐབས།

དེ་འབདཝ་ལས་ ལཱ་གཡོག་འགྲེམ་སྟོན་ འགོ་འདྲེན་འཐབ་གནང་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན།

ཞུ་མི།
(མཚན་རྟགས)
ཤེས་རབ།', null, '[{"point": "ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མི་ (ཤེས་རབ) སྤྱི་ཚེས་ ལེན་མི་ (དྲུང་ཆེན་མཆོག བཟོ་གྲྭ་ཚོང་འབྲེལ་དང་ལཱ་གཡོག་ལྷན་ཁག) དོན་ཚན།", "marks": 5}, {"point": "གནད་དོན་ - ལཱ་གཡོག་ འཚོལ་མི་ (ན་གཞོན) ལེ་ཤ། ལཱ་གཡོག་ ས་སྟོང་ཚུ་ མ་ཤེས། ལཱ་གཡོག་བྱིན་མི་དང་ འཚོལ་མི་ ཐད་ཀར་ འཕྱད་ནིའི་ གོ་སྐབས།", "marks": 6}, {"point": "ས་གནས་དང་ དུས་ཚོད་ ཁུངས་དང་བཅས་ - དཔེར་ན་ ཐིམ་ཕུག་ (ལམ་འགྲུལ་ སྟབས་བདེ། ལས་སྡེ་ མང་ཤོས) དང་ ལྷོ་ཕྱོགས་ / ཤར་ཕྱོགས་ ས་ཁོངས། མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་བའི་ ཤུལ་ལུ་ (ཟླ་ ༡༢ - ༢)།", "marks": 6}, {"point": "ཞུ་བ་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or uncertain RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces 2013 letter ཀ (to the Ministry of Labour and Human Resources about a ''National Job Fair 2013''): that ministry no longer exists and the year is fixed. Now addressed to the Secretary, MoICE (Department of Employment and Entrepreneurship runs the National Job Fair) - sources: https://thebhutanese.bt/?p=41750 ; https://thebhutanlive.com/?p=13434"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2013, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
commit;

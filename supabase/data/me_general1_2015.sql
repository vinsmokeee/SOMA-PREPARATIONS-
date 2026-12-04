-- ME Paper I (General, Dzongkha): BCSE 2015, round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'formal-writing', 'Formal writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'language-and-spelling', 'Language and spelling' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'pr-cis', 'Précis' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་ དོན་ཚན་ གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༢- བཙག་འཐུའི་ནང་ལུ་ ཨམ་སྲུ་གི་ འདེམས་ཁྲིའི་འཐོབ་དབང་ སོ་སོ་འབད་ར་ཡོདཔ་བཟོ་དགོ། ཟེར་བའི་གནད་དོན་འདི་ལུ་ རྒྱབ་སྐྱོར་དང་ ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་བཀོད།', 'ལན་གྱི་དཔེ་ (outline - རྒྱབ་སྐྱོར)

མགོ་བཙུགས། དམངས་གཙོའི་ ལམ་ལུགས་ནང་ འོས་འདེམས་འཐོབ་དབང་ཡོད་མི་ ཡོངས་ཁྱབ་འབད་ མི་རེ་ལུ་ འོས་ཤོག་གཅིག་ཨིན། ཨམ་སྲུ་འདི་ ཁྱོ་ཀ་གི་ ལྟག་ལུ་ མ་བརྟེན་པར་ རང་སོའི་ འདེམས་ཁྲིའི་ འཐོབ་དབང་ ཡོདཔ་ བཟོ་དགོ་ཟེར་ ང་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན།

སྒྲུབ་བྱེད།
༡. འདྲ་མཉམ་ - རྩ་ཁྲིམས་ཆེན་མོ་ནང་ མི་ག་ར་ ཁྲིམས་ཀྱི་ མདུན་ལུ་ འདྲ་མཉམ་ཨིན། སྐྱེས་ཕོ་ སྐྱེས་མོ་ ཁྱད་པར་ མེད།
༢. རང་དབང་ - འོས་འདེམས་འདི་ གསང་བ་དང་ རང་དབང་ཐོག་ལས་ འབད་དགོ། ཁྱོ་ཀ་ ཡང་ན་ ཁྱིམ་ཚང་གི་ བཀོད་རྒྱ་ཁར་ བརྟེན་ནི་ མི་བཏུབ།
༣. ཨམ་སྲུ་ཚུ་གི་ དགོས་མཁོ་ (ཚེ་སྲོག་གི་ བདེ་ཐང་ ཨ་ལོ་ གསོ་སྐྱོང་ ཤེས་རིག) ཚུ་ ཁོང་རའི་ འོས་ཤོག་ཐོག་ལས་ སྲིད་བྱུས་ནང་ ཚུད་ཚུགས།
༤. ཨམ་སྲུ་ཚུ་ སྲིད་དོན་ནང་ བཅའ་མར་ གཏོགས་པ་ཅིན་ རྒྱལ་ཁབ་ ཡར་འཕེལ་ ཡོངས་ཁྱབ་ འགྱོཝ་ཨིན།

ལྡོག་ཕྱོགས་དང་ ལན། ལ་ལུ་གིས་ ཁྱིམ་ཚང་ནང་ རྩོད་རྙོགས་ འབྱུང་འོང་ཟེར་ སླབ་ཨིན། ཨིན་རུང་ འོས་འདེམས་ཀྱི་ ཤེས་ཡོན་ (voter education) བྱིན་པ་ཅིན་ ཕན་ཚུན་ གུས་ཞབས་ཐོག་ལས་ སོ་སོ་ར་ གདམ་ཁ་ རྐྱབ་ཚུགས།

མཇུག་བསྡུ། ཨམ་སྲུ་རེ་རེ་ལུ་ འདེམས་ཁྲིའི་ འཐོབ་དབང་ སོ་སོ་ ཡོདཔ་འདི་ དམངས་གཙོ་ ངོ་མའི་ རྟགས་ཨིན། (རྒྱབ་འགལ་ ཕྱོགས་ བྲིས་རུང་ སྒྲུབ་བྱེད་ ཚུལ་མཐུན་ ཡོད་པ་ཅིན་ སྐུགས་ ཚང་བྱིན།)', null, '[{"point": "མགོ་བཙུགས། གནད་དོན་ ཧ་གོ་སྟེ་ ངོ་སྤྲོད་ (ཨམ་སྲུ་ / ཁྱོ་ཀ་ རེ་རེ་ལུ་ འདེམས་ཁྲིའི་ འཐོབ་དབང་ སོ་སོ) དང་ རང་གི་ ལྟ་བ་ (རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ) གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "སྒྲུབ་བྱེད་ - འོས་འདེམས་ཀྱི་ བཅའ་ཁྲིམས་ (མི་རེ་ལུ་ འོས་ཤོག་ གཅིག) ། སྐྱེས་ཕོ་ སྐྱེས་མོ་ འཐོབ་དབང་ འདྲ་མཉམ། རང་དབང་དང་ གསང་བའི་ འོས་འདེམས། ཨམ་སྲུ་ ཁྱོ་ཀ་གི་ བཀོད་རྒྱ་ཁར་ མ་བརྟེན་པར་ རང་གི་ གདམ་ཁ།", "marks": 10}, {"point": "ལྡོག་ཕྱོགས་ཀྱི་ ལྟ་བ་ / དཀའ་ངལ་དང་ དེའི་ ལན་ - ཁྱིམ་ཚང་ནང་ རྩོད་རྙོགས། ཤེས་རིག་ ཉུང་མི། - ཤེས་ཡོན་ (voter education) གྱི་ ཐབས་ཤེས།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "The paper numbers this essay ༣; shown as ༢."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཀ་ཝང་རྒཔོ་ བསོད་ནམས་ཨིནམ་བཟོ་སྟེ་ འོག་གི་གཏང་ཡིག་གི་ དྲི་བ་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས། (གཏང་ཡིག་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༡- ཐིམ་ཕུག་རྫོང་ཁག་གི་ རྫོང་བདག་མཆོག་ལུ་ རླུང་འཚུབས་ལུ་བརྟེན་ཏེ་ ཁྱོད་ཀྱི་རྒེད་འོག་ནང་ མི་སེར་དག་པ་ཅིག་གི་ཁྱིམ་དང་ ལོ་ཐོག་ཚུ་ལུ་ གནོད་པ་བྱུང་ཡོདཔ་ལས་ དེ་ཚུ་ལུ་ གཞུང་གི་ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་དགོ་པའི་སྐོར་ལས་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ མི་ག་དང་ག་ལུ་ གནོད་པ་ཚུ་ ག་དེ་འབད་ར་ བྱུང་ཡོད་ག་དང་ རྒྱབ་སྐྱོར་ག་ཅི་ར་དགོཔ་ཡོད་ག་ཚུ་ ཁ་གསལ་ཚུད་དགོ།', 'ལན་གྱི་དཔེ།

ཀ་ཝང་རྒཔོ་ བསོད་ནམས།
ཀ་ཝང་རྒེད་འོག་བདག་སྐྱོང་། ཐིམ་ཕུག                    སྤྱི་ཚེས། ......

སྐུ་མདུན།
རྫོང་བདག་མཆོག
ཐིམ་ཕུག་རྫོང་ཁག་བདག་སྐྱོང་། ཐིམ་ཕུ།

དོན་ཚན། རླུང་འཚུབས་ཀྱི་ གནོད་པ་ཐོབ་མི་ མི་སེར་ཚུ་ལུ་ རྒྱབ་སྐྱོར་ ཞུ་ནིའི་ ཞུ་ཡིག།

ཞུ་དོན།
སྤྱི་ཚེས་ ...... གི་ ནུབ་མོ་ ཀ་ཝང་རྒེད་འོག་ནང་ རླུང་འཚུབས་ དྲག་ཏོ་ བྱུང་སྟེ་ མི་སེར་ ལེ་ཤ་ལུ་ གནོད་པ་ ཐོབ་ཡོད།
༡. གཡུས་ ...... ལས་ ཁྱིམ་ ༡༢ གི་ ཐོག་ཁའི་ ལྕགས་ཤོག་ ཕྱེ་སྟེ་ འཕུར་སོ་ཡི། (མིང་ཐོ་ ཟུར་སྦྲགས་ནང་)
༢. གཡུས་ ...... ནང་ ཞིང་ ཨེ་ཀར་ ༢༠ དེ་ཅིག་གི་ འབྲུ་ ཀ་ཤ་ ཉལ་ཏེ་ ཆུད་ཟད་ སོང་ཡོད།
༣. ཤིང་ཏོག་ཤིང་ ཁ་ཙ་ ལེ་ཤ་ བཅག་ཡོད།

དགོ་པའི་ རྒྱབ་སྐྱོར། ཐོག་ཁའི་ ལྕགས་ཤོག་དང་ ཤིང་། ཁྱིམ་ཚང་ ཕོངས་མི་ཚུ་ལུ་ ཟ་ཆས་ (འབྲུ) རྒྱབ་སྐྱོར། ལོ་ཐོག་ ས་བོན་ གསརཔ། རྫོང་ཁག་ ཞིང་ལཱ་ ལས་ཁུངས་ཀྱིས་ ཞིབ་དཔྱད་ གནང་ནི།

དེ་འབདཝ་ལས་ ཕོངས་མི་ མི་སེར་ཚུ་ལུ་ གཞུང་གི་ ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་ གནང་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན།

ཟུར་སྦྲགས། གནོད་པ་ཐོབ་མི་ ཁྱིམ་ཚང་གི་ མིང་ཐོ་དང་ པར།

ཞུ་མི།
(མཚན་རྟགས)
ཀ་ཝང་རྒཔོ་ བསོད་ནམས།', null, '[{"point": "ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མི་ (ཀ་ཝང་རྒཔོ་ བསོད་ནམས། ཀ་ཝང་རྒེད་འོག) སྤྱི་ཚེས་ ལེན་མི་ (རྫོང་བདག་མཆོག ཐིམ་ཕུག་རྫོང་ཁག) དོན་ཚན།", "marks": 5}, {"point": "གནོད་པའི་ ཁ་གསལ་ - རླུང་འཚུབས་ ནམ་ བྱུང་ཡི། གཡུས་ / ཁྱིམ་ ག་དང་ག་ (མིང་ཐོ) ཁྱིམ་གྱི་ ཐོག་ཁ་ ཤིང་ཏོག ལོ་ཐོག་ ཞིང་ ག་དེམ་ཅིག་ ཆུད་ཟད།", "marks": 6}, {"point": "དགོ་པའི་ རྒྱབ་སྐྱོར་ - ཐོག་ཁའི་ ལྕགས་ཤོག ཤིང་ ཟ་ཆས་ (འབྲུ) ས་བོན་ གནོད་འཚབ་ ཞིང་ལཱ་ལས་ཁུངས་ཀྱི་ ཞིབ་དཔྱད།", "marks": 6}, {"point": "ཞུ་བ་ མཇུག་ མཚན་རྟགས་ ཟུར་སྦྲགས་ (གནོད་པའི་ ཐོ་ / པར) ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཀ་ཝང་རྒཔོ་ བསོད་ནམས་ཨིནམ་བཟོ་སྟེ་ འོག་གི་གཏང་ཡིག་གི་ དྲི་བ་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས། (གཏང་ཡིག་དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༢- རྟ་མགོ་ནང་པའི་མཐོ་རིམ་སློབ་གྲྭའི་ དབུ་འཛིན་མཆོག་ལུ་ ཁྱོད་ཀྱི་རྒེད་འོག་ནང་ རང་བཞིན་གྱི་ རྐྱེན་ངན་ལེ་ཤ་ར་འབྱུང་དོ་ཡོདཔ་ལས་ དེའི་དོན་ལུ་ བཟློག་ཐབས་རིམ་གྲོ་ཅིག་ གནང་ནིའི་དོན་ལུ་ འབྱོན་གནང་དགོ་པའི་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ རྐྱེན་ངན་ག་ཅི་ར་བྱུང་ཡོད་ག་དང་ དེའི་དོན་ལུ་ རིམ་གྲོ་ག་ཅི་ར་ གནང་དགོཔ་ཨིན་ན། དེ་ལས་ ས་གནས་ག་ཏེ་ལུ་འབྱོན་དགོཔ་ཨིན་ན་དང་ ཉིན་གྲངས་ ག་དེམ་ཅིག་གནང་དགོཔ་ཨིན་ན་ཚུ་ ཁ་གསལ་ཚུད་དགོ།', 'ལན་གྱི་དཔེ།

ཀ་ཝང་རྒཔོ་ བསོད་ནམས།
ཀ་ཝང་རྒེད་འོག་བདག་སྐྱོང་། ཐིམ་ཕུག                    སྤྱི་ཚེས། ......

སྐུ་མདུན།
དབུ་འཛིན་མཆོག
རྟ་མགོ་ནང་པའི་མཐོ་རིམ་སློབ་གྲྭ། ཐིམ་ཕུ།

དོན་ཚན། བཟློག་ཐབས་རིམ་གྲོ་ གནང་ནིའི་དོན་ལུ་ འབྱོན་གནང་ཟེར་ ཞུ་བ།

ཞུ་དོན།
ད་ལོ་ ཀ་ཝང་རྒེད་འོག་ནང་ རང་བཞིན་གྱི་ རྐྱེན་ངན་ ལེ་ཤ་ བྱུང་ཡོད། ཀ༽ རླུང་འཚུབས་ཀྱིས་ ཁྱིམ་ཚུ་ལུ་ གནོད་པ། ཁ༽ ཆར་པ་ དྲག་དྲགས་ཏེ་ ས་རུད་དང་ ཆུ་ལོག ག༽ ཕྱུགས་ལུ་ ནད་ཡམས་ ཁུམ་ཏེ་ ཤི་ནི།
དེའི་དོན་ལུ་ རྒེད་འོག་གི་ མི་སེར་ཚུ་གིས་ ཟློག་པ་ དང་ བསྐང་གསོལ་ ལ་སོགས་པའི་ བཟློག་ཐབས་ རིམ་གྲོ་ ཉིན་ ༣ གི་རིང་ (སྤྱི་ཚེས་ ...... ལས་ ...... ཚུན) རྒེད་འོག་ ལྷ་ཁང་ ...... ནང་ གནང་གནང་ཟེར་ ཞུ་ནི་ཨིན། འབྱོན་གནང་ནིའི་ འགྲུལ་སྐྱོད་དང་ ཞལ་ལག་ མཆོད་རྫས་ཚུ་ མི་སེར་ཚུ་གིས་ གྲ་སྒྲིག་ ཞུ་ནི་ཨིན།

ཞུ་བ་འདི་ བཀའ་དྲིན་ གཟིགས་གནང་ཟེར་ ཞུ་ཨིན།

ཞུ་མི།
(མཚན་རྟགས)
ཀ་ཝང་རྒཔོ་ བསོད་ནམས།', null, '[{"point": "ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མི་ (ཀ་ཝང་རྒཔོ་ བསོད་ནམས) སྤྱི་ཚེས་ ལེན་མི་ (དབུ་འཛིན་མཆོག རྟ་མགོ་ནང་པའི་མཐོ་རིམ་སློབ་གྲྭ) དོན་ཚན། ཞེ་ས་ མཐུན་ལྡན།", "marks": 5}, {"point": "རྐྱེན་ངན་གྱི་ ཁ་གསལ་ - རླུང་འཚུབས་ ཆུ་ལོག ནད་ཡམས ཕྱུགས་ ཤི་ནི། མེ་བརྐྱབ ལ་སོགས་པ།", "marks": 5}, {"point": "རིམ་གྲོ་ - བཟློག་ཐབས་ (དཔེ - བསྐང་གསོལ། ཟློག་པ། མཎྜལ་ ལ་སོགས་པ)། ས་གནས་ (ལྷ་ཁང་ ......)། ཉིན་གྲངས་ (ཉིན་ ༣) དང་ ཟླ་ཚེས།", "marks": 6}, {"point": "ཞུ་བ་ (འབྱོན་གནང) མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་ཡིག་རྒྱུགས་ནང་ མི་དག་པ་ཅིག་ གཅིག་ཁར་འཛོམས་ཏེ་ ཞལ་འཛོམས་གནང་ཡོད་མི་གི་ བློ་གི་བཅུད་དོན་ཚུ་ དོན་ཚན་ཁག་ལྔ་དེ་ཅིག་ནང་ལུ་ བསྡུས་ཏེ་བྲིས།

༉ ཁྲི་འཛིན་ ཀརྨ་གིས་ ད་རེས་ང་བཅས་ག་ར་ ནཱ་ལུ་འཛོམས་མི་འདི་ ནངས་པར་ ལྷ་ཁང་ཉམས་གསོ་གི་ལཱ་ནང་ ཁས་བླངས་ཞབས་ཏོག་གི་ ལཱ་འབད་བར་ འགྱོ་ནིའི་དོན་ལུ་ བསྟུན་གྲོས་ཅིག་ འབད་ནི་འབད་ཨིན། ཟེར་གསུངསམ་ད་ རྡོ་རྗེ་གིས་ ད་རེས་ཁྲི་འཛིན་མཆོག་གིས་ ནོར་བུ་ལྡིང་གི་ ལྷ་ཁང་ཉམས་གསོའི་ ལཱ་གི་སྐོར་ལས་ ང་བཅས་ག་ར་ནཱ་ལུ་བཀུག་སྟེ་ བསྟུན་གྲོས་འབད་ནིའི་གོ་སྐབས་གནང་མི་ལུ་ བཀའ་དྲིན་ཆེ་ཟེར་ཞུ་ནི་དང་འབྲེལ་ ནངས་པ་གི་ བཟའ་འཐུང་གི་ ཉོ་ཚོང་རྐྱབ་ནིའི་དོན་ལུ་ མ་དངུལ་ག་དེམ་རེ་བསྡུ་ནི་ཨིན་ན་ ཐག་བཅད་དེ་ གནང་དགོཔ་འདུག་ཟེར་ཞུ་ནུག། འདི་ལུ་ ཀརྨ་གིས་ མ་དངུལ་ཐད་ཁར་ བཟའ་འཐུང་དང་ དཀར་མེ་ སྤོས་ཚུ་ ཉོ་ཚོང་རྐྱབ་ནིའི་དོན་ལུ་ མི་རེ་ལས་ ལྔ་བརྒྱ་རེ་འབད་བ་ཅིན་ ག་དེ་སྦེ་ འཚམས་ག་ཟེརཝ་ད་ རྟ་མགྲིན་གྱིས་ ཏི་རུ་ལྔ་བརྒྱ་གིས་འདི་ དཀོན་མཆོག་ལུ་ཕུལ་ནི་དང་ རང་བཟའ་ནི་འབདཝ་ད་ ལང་ཚུགས་མ་ཚུགས་ཅིག་འོང་། དེ་བ་འདི་ ང་བཅས་ག་ར་གིས་ ཀརྨ་གིས་སླབ་མི་འདི་ཁར་ ད་རུང་འཐེབ་ ལྔ་བརྒྱ་རེ་ བཀལ་ཏེ་འབད་བ་ཅིན་ ཡར་ཕུལ་ནི་དང་ ང་བཅས་ར་བཟའ་ནི་ གཉིས་ཆ་ར་ མ་ལང་ལངམ་འབད་འོང་ཟེར་སླབ་ད་ ཁྲི་འཛིན་གྱིས་ དེ་འབད་ར་ འབད་ཚུགས་པ་ཅིན་ ལེགས་ཤོམ་ཨིན་མས་ཟེར་ སླབ་ད་ལུ་ ག་ར་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ལས་ རྟ་མགྲིན་གྱིས་སླབ་མི་དང་འཁྲིལ་ཏེ་ མ་དངུལ་བསྡུ་ནི་འབད་ ཐག་བཅད་ནུག།

ཁྲི་འཛིན་གྱིས་ ད་བཟའ་འཐུང་གི་དོན་ལས་ ཉོ་ཚོང་རྐྱབ་པར་ ག་གཏང་ནི་ཨིན་ན་ཟེར་ བསྟུན་གྲོས་འབདཝ་ད་ འཐུས་མི་ག་ར་གིས་ རྣམ་རྒྱལ་དང་ པ་སངས་གཉིས་ཀྱིས་ ཚོང་གི་གོང་ ག་ཏེ་ལས་ཁེ་ག་དང་ ལེགས་ཉེས་ཚུ་ ལེགས་ཤོམ་འབད་བལྟ་ཤེསཔ་ལས་ ཁོང་གཉིས་གཏང་པ་ཅིན་ དྲག་འོང་ཟེར་སླབ་མི་ལུ་ ཁོང་གཉིས་ཀྱིས་ཡང་ ཁག་བཞེད་ནུག།

དེ་ལས་ སངས་རྒྱས་ཀྱིས་ ང་བཅས་ཆ་ཁྱབ་ནངས་པར་ ག་དེམ་ཅིག་ཁར་ ནཱ་ལས་འགྱོ་ནི་ཨིན་ན་ཟེར་སླབ་ད་ བསྟན་འཛིན་གྱིས་ ཞབས་ཏོག་གི་ལཱ་ལེ་ཤ་ཡོདཔ་ལས་ དྲོ་པ་ཆུ་ཚོད་ དྲུག་ལས་ར་ འགྱོཝ་དྲག་ཟེར་སླབ་ནུག། འདི་ལུ་ ཡེ་ཤེས་ཀྱིས་འབད་བ་ཅིན་ གནམ་དགུན་ཨིནམ་ལས་ གྲང་སྟེ་ལོང་མི་ཚུགསཔ་མ་ཚད་ གནམ་ཡང་མི་ནངས་ནི་ཨིནམ་ལས་ ཆུ་ཚོད་བདུན་ལུ་ དྲག་འོང་ཟེར་ཞུ་ནུག། དཀར་ཅུང་གིས་འབད་བ་ཅིན་ ང་བཅས་ག་དེམ་ཅིག་ཧ་སག་འགྱོ་རུང་ ལྷ་ཁང་སྲུང་རྒྱབ་ཀྱིས་ ལྷ་ཁང་གི་སྒོ་མི་ཕྱེ་ནི་ཨིནམ་ལས་ ཆུ་ཚོད་ བརྒྱད་ལུ་འགྱོ་བ་ཅིན་ ཀྲིག་ཀྲི་འོང་ཟེར་ སླབ་ལས་ དཀར་ཅུང་གིས་ སླབ་མི་དང་འཁྲིལ་ཏེ་འགྱོ་ནི་འབད་ཐག་བཅད་ནུག།

ཁྲི་འཛིན་གྱིས་ ད་ང་བཅས་ཡར་ ལཱ་འབད་ས་ལུ་ལྷོདཔ་ད་ བཞེས་སྒོ་ཚུ་ ག་དང་ག་གིས་ར་ འབད་ནི་སྨོ? ཟེརཝ་ད་ དབང་ཕྱུག་གིས་ ང་བཅས་ཀྱི་གྲས་ལས་ ཁེ་རྒོ་ཡོད་མི་ཚུ་གིས་ ལྷ་ཁང་ཉམས་གསོའི་ལཱ་འབད་ནི་དང་ ཁེ་རྒོ་མེད་མི་དང་ གཟུགས་སྟོབས་ ཞན་མི་ གཉིས་དེ་ཅིག་གིས་ ཐབ་ཚངཔ་འབད་བ་ཅིན་ དྲག་འོང་ཟེར་སླབ་ནུག། འདི་ལུ་ པདྨ་གིས་ གཟུགས་སྟོབས་དྲག་ཞན་གྱི་ དབྱེ་བ་མ་ཕྱེ་བར་ བཞེས་སྒོ་འབད་ནིའི་ ལཱ་སྦྱང་ཡོད་མི་ རྡོ་རྗེ་དང་ དཀར་ཅུང་གཉིས་ བཏོན་པ་ཅིན་ ལཱ་འབད་འུ་སྡུག་སྟེ་འོངམ་ད་ བཟའ་ནི་ཞིམ་ཏོང་ཏོ་འཐོབ་འོང་ཟེར་སླབ་ནུག། རྡོ་རྗེ་གིས་ ལཱ་སྦྱང་གི་ཐད་ཁར་ ཁྱིམ་ནང་ བཞེས་སྒོ་འབད་དེ་ མ་བཟའ་མི་འདིནི་ ག་ཡང་མེདཔ་ལས་ ག་ར་ལཱ་སྦྱང་ཡོད་མི་ར་འོང་མེན་ན། ཟེར་སླབ་ད་ ཀརྨ་གིས་ ཁྱེད་མི་རེ་གིས་ བསམ་འཆར་རེ་སླབ་སྟེ་ སྡོད་པ་ཅིན་ ཞལ་འཛོམས་ནམ་ཡང་ མཇུག་བསྡུ་མི་ཚུགས་ནི་ཨིནམ་ལས་ ང་བཅས་ཀྱིས་ པདྨ་གིས་སླབ་མི་འདི་ལུ་ ཐག་བཏོགཔ་ཨིན་ཟེར་སླབ་སྟེ་ ཞལ་འཛོམས་འདི་ མཇུག་བསྡུ་ནུག།', 'ལན་གྱི་དཔེ།

༡. ཁྲི་འཛིན་ ཀརྨ་གིས་ ནངས་པ་ ནོར་བུ་ལྡིང་ལྷ་ཁང་ ཉམས་གསོའི་ ལཱ་ནང་ ཁས་བླངས་ཞབས་ཏོག་ འབད་བར་ འགྱོ་ནིའི་དོན་ལུ་ བསྟུན་གྲོས་ ཞལ་འཛོམས་ འཚོགས་ཡི།
༢. བཟའ་འཐུང་དང་ དཀར་མེ་ སྤོས་ ཉོ་ནིའི་དོན་ལུ་ རྟ་མགྲིན་གྱི་ བསམ་འཆར་བཞིན་ མི་རེ་ལས་ ཏི་རུ་ ༡༠༠༠ (༥༠༠ དང་ ཁ་སྐོང་ ༥༠༠) བསྡུ་ནི་ ཐག་བཅད་ཡི།
༣. ཚོང་གི་ གོང་ཚད་ ལེགས་ཤོམ་ བལྟ་ཤེསཔ་ལས་ རྣམ་རྒྱལ་དང་ པ་སངས་ གཉིས་ ཉོ་ཚོང་ལུ་ གཏང་ནི་ ཐག་བཅད་ཡི།
༤. ལྷ་ཁང་གི་ སྒོ་ ཆུ་ཚོད་ ༨ མ་ཚུན་ མི་ཕྱེཝ་ལས་ དཀར་ཅུང་གི་ བསམ་འཆར་བཞིན་ དྲོ་པ་ ཆུ་ཚོད་ ༨ ལུ་ འགྱོ་ནི་ ཐག་བཅད་ཡི།
༥. པདྨ་གི་ བསམ་འཆར་བཞིན་ ལཱ་སྦྱང་ཡོད་མི་ རྡོ་རྗེ་དང་ དཀར་ཅུང་ གཉིས་ ཐབ་ཚངཔ་ བཏོན་ཏེ་ ཞལ་འཛོམས་ མཇུག་བསྡུ་ཡི།', null, '[{"point": "༡ - ཁྲི་འཛིན་ ཀརྨ་གིས་ ནངས་པ་ ནོར་བུ་ལྡིང་ ལྷ་ཁང་ ཉམས་གསོའི་ ཁས་བླངས་ཞབས་ཏོག་གི་ དོན་ལུ་ བསྟུན་གྲོས་ ཞལ་འཛོམས་ འཚོགས།", "marks": 2}, {"point": "༢ - མ་དངུལ་ - རྟ་མགྲིན་གྱི་ བསམ་འཆར་བཞིན་ མི་རེ་ལས་ ཏི་རུ་ ༥༠༠ ཁར་ ༥༠༠ བཀལ་ཏེ་ (༡༠༠༠) བསྡུ་ནི་ ཐག་བཅད།", "marks": 2}, {"point": "༣ - ཉོ་ཚོང་ - རྣམ་རྒྱལ་དང་ པ་སངས་ གཉིས་ གཏང་ནི།", "marks": 2}, {"point": "༤ - འགྱོ་ནིའི་ དུས་ཚོད་ - དཀར་ཅུང་གི་ བསམ་འཆར་བཞིན་ དྲོ་པ་ ཆུ་ཚོད་ ༨ ལུ།", "marks": 2}, {"point": "༥ - ཐབ་ཚངཔ་ - པདྨ་གི་ བསམ་འཆར་བཞིན་ ལཱ་སྦྱང་ཡོད་མི་ རྡོ་རྗེ་དང་ དཀར་ཅུང་ གཉིས། (བཅུད་དོན་ ཐུང་ཀུ་ དོན་ཚན་ ལྔ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "Précis words checked on the page image: བཞེད (text layer བཟེད) and གྲང་སྟེ (text layer གྱང་སྟེ) were read as shown; a Dzongkha reader should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'P1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་དྲི་བ་ ཀ་ དང་ ཁ་ གཉིས་ཆ་རའི་ལན་བྲིས།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་ཡོད་མི་ རྗོད་ཚིག་རེའི་ནང་ རྫོང་ཁ་མ་དགཔ་ ༢ རེ་ཡོད་མི་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ རྗོད་ཚིག་དག་ཏོག་ཏོ་འབད་བྲིས། (སྐུགས་ ༥)
༡- ད་ཅི་དྲོ་པ་ལས་ ཁྱོད་ག་ར་ ནཱ་ལུ་འོང་དགོཔ་ཅིག་ཨིན།
༢- ལྷ་ཁང་ནང་ བླམ་ཅིག་ སྡོད་དོ། ཁོང་གིས་ ཉིན་བསར་ ཆོས་ ཞུ་དོ།
༣- མོ་གི་སྲིངམོ་དང་ ཁོ་གི་ནུམོ་ ཆ་རོགས་ཨིན་མས།
༤- ཨ་ཞང་གི་ ལག་པ་ ན་ཡི། ཁོང་ ན་ཚ་ཁང་ལུ་ འགྱོ་ཡི།
༥- ཨ་ཡི་གིས་ ཞལ་ལག་ ཟ་ཡི། དེ་ལས་ ཉལ་ཡི།
ཁ༽ འོག་ལུ་ ཨང་གྲངས་བཀོད་ཡོད་པའི་ ས་སྟོང་ནང་ ཕྲད་དང་རྣམ་དབྱེ་ཚུ་ ག་འོས་འབབ་ཡོད་ག་ ཐིག་སྒྲོམ་ནང་ལས་ གདམ་ཁ་རྐྱབ་སྟེ་བཙུགས། (སྐུགས་ ༥)
[ གི་   སྟེ་   གྱིས་   གིས་   དང་   ལས་   གྱི་   ཏེ་   ལུ་   ཡང་ ]
༄ འབྲུག་རྒྱལ་ཁབ་འདི་ བོད་ཀྱི་ལྷོ་ཕྱོགས་ (༡) ཆགས་ཏེ་ཡོདཔ་ལས་ ལྷོ་དང་། སྔོན་མ་ (༢) ཆོས་མ་དར་རུང་ མི་རིགས་ལེ་ཤ་འཕེལ་ (༣) ཡོདཔ་ལས་ དེ་ཚུ་ལུ་ ཆོས་མེད་ནི་དེ་ (༤) མོནམ་ཟེར་སླབ་ཨིན་པས། མིང་འདི་གཉིས་ གཅིག་ཁར་འབྲེལ་ཏེ་ ལྷོ་མོན་ཟེར་བའི་གུ་ བོད་ལུ་མེད་པའི་ ཙན་དན་ (༥) ཤིང་ཆེན་འཁྲུངསམ་ལས་ ཙན་དན་བཀོད་པའི་ལྗོངས། སྨན་གྱི་རིགས་ (༦) བསམ་ (༧) མི་ཁྱབ་འབད་སྐྱེཝ་ལས་ སྨན་ལྗོངས་ཟེརཝ་ལ་སོགས་པའི་མིང་ག་དེ་འབད་ཡང་བཏགས་ནུག། དེའི་བསྒང་གི་མི་དེ་ཚུ་ རང་རང་སོ་སོ་ (༨) གཡུས་བཟུང་ (༩) སྡོད་ས་གཅིག་ཁ་ར་ སྡོདཔ་མ་གཏོགས་ ཕར་ཚུར་ཚོང་འབྲེལ་ལག་འབྲེལ་འཐབ་ནི། ཤེས་རིག་ལ་སོགས་པའི་ ཡོན་ཏན་ཕར་ཚུར་སྤེལ་ནི་ཚུ་ གང་ཡང་མ་འབད་བར་སྡོདཔ་ལས་ གཡུས་ཚན་རེའི་ནང་ཁ་རེ་ (༡༠)། ཆ་ལུགས་འདྲ་མི་འདྲ་ ལེ་ཤ་ ད་ལྟོ་བར་ན་ཡང་ ཡོད་མི་འདི་ རྒྱུ་མཚན་གཙོ་བོ་དེ་ཨིན་ནོ།།', 'ལན།

ཀ༽
༡- ནངས་པ་ དྲོ་པ་ ཁྱོད་ཚུ་ག་ར་ ནཱ་ལུ་ འོང་དགོཔ་ཅིག་ཨིན།
༢- ལྷ་ཁང་ནང་ བླམ་ཅིག་ བཞུགས་དོ། ཁོང་གིས་ ཉིན་བསར་ ཆོས་ གསུང་དོ།
༣- མོ་གི་ ནུམོ་དང་ ཁོ་གི་ སྲིངམོ་ ཆ་རོགས་ཨིན་མས།
༤- ཨ་ཞང་གི་ ཕྱག་ ན་ཡི། ཁོང་ ན་ཚ་ཁང་ལུ་ བྱོན་ཡི།
༥- ཨ་ཡི་གིས་ ཞལ་ལག་ བཞེས་ཡི། དེ་ལས་ གཟིམ་ཡི།

ཁ༽ (༡) ལུ (༢) ལས (༣) ཏེ (༤) གིས (༥) གྱི (༦) ཡང (༧) གྱིས (༨) གི (༩) སྟེ (༡༠) དང
(རྒྱུ་མཚན - ༣ འཕེལ་ - ལ་ཡིག་མཐའ་ལུ་ ཏེ། ༥ ཙན་དན་ - ན་ཡིག་མཐའ་ལུ་ གྱི། ༧ བསམ་གྱིས་མི་ཁྱབ - ཚིག་གྲུབ། ༩ བཟུང་ - ང་ཡིག་མཐའ་ལུ་ སྟེ།)', null, '[{"point": "ཀ༽ ༡ - ད་ཅི → ནངས་པ (མ་འོངས་པའི་ བྱ་བ)། ཁྱོད་ག་ར → ཁྱོད་ཚུ་ག་ར (མང་ཚིག)", "marks": 1}, {"point": "ཀ༽ ༢ - སྡོད་དོ → བཞུགས་དོ (བླམ་ལུ་ ཞེ་ས)། ཆོས་ ཞུ་དོ → ཆོས་ གསུང་དོ / གནང་དོ", "marks": 1}, {"point": "ཀ༽ ༣ - མོ་གི་ སྲིངམོ → ནུམོ། ཁོ་གི་ ནུམོ → སྲིངམོ (གཉིས་ བརྗེ་དགོ)", "marks": 1}, {"point": "ཀ༽ ༤ - ལག་པ → ཕྱག (ཞེ་ས)། འགྱོ་ཡི → བྱོན་ཡི (ཞེ་ས)", "marks": 1}, {"point": "ཀ༽ ༥ - ཟ་ཡི → བཞེས་ཡི / མཆོད་ཡི (ཞེ་ས)། ཉལ་ཡི → གཟིམ་ཡི (ཞེ་ས)", "marks": 1}, {"point": "ཁ༽ (༡) ལུ (༢) ལས (༣) ཏེ (༤) གིས (༥) གྱི (༦) ཡང (༧) གྱིས (༨) གི (༩) སྟེ (༡༠) དང - ༠.༥ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "(a) sentences ༢, ༤ and ༥ are NEW (the printed ones had no single clear pair of errors); (a) ༡, ༣ and (b) are real. Grammar answers need a Dzongkha teacher''s confirmation, especially (a) ༡ and (b) ༢ and ༤ (fixed by elimination from the box)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་ རྒྱལ་ཡོངས་གསོ་བའི་དམིགས་ཡུལ་དང་འབྲེལ་བའི་ དམིགས་གཏད་བཀོད་དེ་ཡོད་མི་ཚུ་ལུ་ གོ་དོན་མ་འཛོལ་བར་ རྫོང་ཁའི་ནང་ལུ་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

1. Transfer Epidemiology and Research to the Department of Public Health. (2)
2. Place Health Infrastructure and Maintenance under the Department of Medical Services. (2)
3. Place International Health unit under the Department of public health. (2)
4. Bhutan Medical and Health Council should report directly to the minister. (2)
5. Place Quality Assurance Section and Quality Control under the Department of Medical Services. (2)
6. Club Information Communication Technology (ICT) unit with Tele-Medicine unit under the Department of medical services. (3)
7. Place Information Communications Bureau (ICB) under the Department of Public health. (2)', 'ལན་གྱི་དཔེ།

༡. ནད་ཡམས་རིག་པ་དང་ ཞིབ་འཚོལ་ (Epidemiology and Research) འདི་ སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ལུ་ སྤོ་དགོ།
༢. གསོ་བའི་ གཞི་རྟེན་མཐུན་རྐྱེན་དང་ འཚོ་སྐྱོང་ སྡེ་ཚན་འདི་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག་དགོ།
༣. རྒྱལ་སྤྱིའི་ གསོ་བའི་ སྡེ་ཚན་འདི་ སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག་དགོ།
༤. འབྲུག་གི་ སྨན་བཅོས་དང་ གསོ་བའི་ ཚོགས་སྡེ་གིས་ བློན་པོ་ལུ་ ཐད་ཀར་ སྙན་ཞུ་ ཕུལ་དགོ།
༥. སྤུས་ཚད་ ངེས་བརྟན་ སྡེ་ཚན་དང་ སྤུས་ཚད་ ཚད་འཛིན་འདི་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག་དགོ།
༦. བརྡ་དོན་བརྒྱུད་འཕྲིན་འཕྲུལ་རིག་ (ICT) སྡེ་ཚན་འདི་ རྒྱང་སྨན་ (Tele-Medicine) སྡེ་ཚན་དང་ མཉམ་བསྡོམས་འབད་དེ་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག་དགོ།
༧. བརྡ་དོན་བརྒྱུད་འཕྲིན་ ལས་ཁུངས་ཆུང་ (ICB) འདི་ སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག་དགོ།', null, '[{"point": "༡ - ནད་ཡམས་རིག་པ་དང་ ཞིབ་འཚོལ་ (Epidemiology and Research) སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ལུ་ སྤོ། (༢)", "marks": 2}, {"point": "༢ - གསོ་བའི་ གཞི་རྟེན་མཐུན་རྐྱེན་དང་ འཚོ་སྐྱོང་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག (༢)", "marks": 2}, {"point": "༣ - རྒྱལ་སྤྱིའི་ གསོ་བའི་ སྡེ་ཚན་ སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག (༢)", "marks": 2}, {"point": "༤ - འབྲུག་གི་ སྨན་བཅོས་དང་ གསོ་བའི་ ཚོགས་སྡེ་གིས་ བློན་པོ་ལུ་ ཐད་ཀར་ སྙན་ཞུ་ ཕུལ་དགོ (༢)", "marks": 2}, {"point": "༥ - སྤུས་ཚད་ ངེས་བརྟན་ སྡེ་ཚན་དང་ སྤུས་ཚད་ ཚད་འཛིན་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག (༢)", "marks": 2}, {"point": "༦ - བརྡ་དོན་བརྒྱུད་འཕྲིན་ འཕྲུལ་རིག་ (ICT) སྡེ་ཚན་ རྒྱང་སྨན་ (Tele-Medicine) སྡེ་ཚན་དང་ མཉམ་བསྡོམས་ཏེ་ སྨན་བཅོས་ཞབས་ཏོག་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག (༣)", "marks": 3}, {"point": "༧ - བརྡ་དོན་བརྒྱུད་འཕྲིན་ ལས་ཁུངས་ཆུང་ (ICB) སྤྱི་ཚོགས་འཕྲོད་བསྟེན་ལས་ཁུངས་ཀྱི་ འོག་ལུ་ བཞག (༢)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (checked against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "These are 2015 proposals to restructure the Ministry of Health; the ministry has been reorganised since, so the text is a translation exercise, not current fact."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "source": {"title": "BCSE 2015 Main Examination, General category, Paper I (Dzongkha)", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་ དོན་ཚན་ གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༡- ཌི་ཇི་ཊལ་དུས་རབས་ནང་ ལྷག་ནིའི་གོམས་གཤིས་ ཉམས་སྲུང་འབད་ནི་འདི་ ག་ཅི་འབད་ ཁག་ཆེཝ་ཨིན་ན་དང་ དེའི་ཐབས་ལམ་ཚུ་ ཁ་གསལ་བཀོད་དེ་ བསམ་འཆར་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། ད་རེས་ནངས་པ་ མི་ཚུ་གིས་ ཉིན་བསར་ ཆུ་ཚོད་ ལེ་ཤ་ ཁ་པར་ནང་ བརྙན་ཐུང་ཀུ་ དང་ བརྡ་དོན་ ཐུང་ཀུ་ཚུ་ བལྟཝ་ཨིན་རུང་ དཔེ་དེབ་ ཧྲིལ་བུམ་ ལྷག་མི་ ཉུང་སུ་ འགྱོ་དོ་ཡོད།

ག་ཅི་འབད་ ཁག་ཆེ།
༡. ཤེས་ཡོན་ - དཔེ་དེབ་ལས་ ཤེས་ཚད་ ཟབ་ཏོག་ཏོ་ ཐོབ་ཨིན། སློབ་སྦྱོང་གི་ གྲུབ་འབྲས་ ཡར་དྲག་འགྱོཝ་ཨིན།
༢. བསམ་ཤེས་ - ལྷག་ནི་གིས་ མནོ་བསམ་ གཏང་ཐངས་དང་ ཞིབ་དཔྱད་ ལྕོགས་གྲུབ་ ཡར་འཕར་བཅུགཔ་ཨིན།
༣. སྐད་ཡིག་ - རྫོང་ཁ་དང་ ཨིང་ལིཤ་གི་ ཚིག་ ཡི་གུ་ འབྲི་རྩོམ་ ཡར་དྲག་འགྱོཝ་ཨིན།
༤. ཌི་ཇི་ཊལ་ནང་ བརྡ་དོན་ ཐུང་ཀུ་ མ་བདེན་པ་ ལེ་ཤ་ ཡོདཔ་ལས་ དཔེ་དེབ་ ལྷག་མི་ཚུ་གིས་ བདེན་མི་བདེན་ ངོས་འཛིན་ ཚུགསཔ་ཨིན།

ཐབས་ལམ།
༡. ཉིན་བསར་ སྐར་མ་ ༣༠ དེ་ཅིག་ ལྷག་ནིའི་ དུས་ཚོད་ བཞག
༢. ཁྱིམ་དང་ སློབ་གྲྭ་ནང་ དཔེ་མཛོད་ ཆུང་ཀུ་ བཟོ། ཕམ་ཚུ་གིས་ ཨ་ལོ་ཚུ་ལུ་ དཔེ་སྟོན།
༣. ཁ་པར་འདི་ ཌི་ཇི་ཊལ་ དཔེ་དེབ་ ལྷག་ནི་ལུ་ ལག་ལེན་འཐབ། ཨེབ་རྩེད་ལུ་ དུས་ཚོད་ ཚད་འཛིན།
༤. ལྷག་ནིའི་ སྡེ་ཚན་ (book club) དང་ འགྲན་བསྡུར་ འཚོགས།

མཇུག་བསྡུ། ཌི་ཇི་ཊལ་ ལག་ཆས་ ལེགས་ཤོམ་འབད་ ལག་ལེན་འཐབ་སྟེ་ ལྷག་ནིའི་ གོམས་གཤིས་ ཉམས་སྲུང་འབད་བ་ཅིན་ ཤེས་ཡོན་ཅན་གྱི་ སྤྱི་ཚོགས་ཅིག་ བཟོ་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། ལྷག་ནིའི་ གོམས་གཤིས་ཟེར་མི་ (དཔེ་དེབ་ གསར་ཤོག་ ཡིག་རྒྱུགས་ ཉིན་བསར་ ལྷག་ནི) དང་ ཌི་ཇི་ཊལ་ (ཁ་པར་ ཡོངས་འབྲེལ་ བརྙན་འཕྲིན) གྱི་ དུས་རབས་ ངོ་སྤྲོད།", "marks": 6}, {"point": "ག་ཅི་འབད་ ཁག་ཆེ་ - ཤེས་ཡོན་ ཡར་འཕར། མཐོང་རྒྱ་ ཆེ། སྐད་ཡིག་ (རྫོང་ཁ) ཡར་དྲག། བསམ་ཤེས་དང་ ཞིབ་དཔྱད་ ལྕོགས་གྲུབ། ཌི་ཇི་ཊལ་ ལས་ བརྡ་དོན་ ཐུང་ཀུ་ རྐྱངམ་ཅིག་ ཐོབ་ནི་གི་ ཉེན་ཁ།", "marks": 10}, {"point": "ཐབས་ལམ་ - ཉིན་བསར་ ལྷག་ནིའི་ དུས་ཚོད། ཁྱིམ་དང་ སློབ་གྲྭ་ནང་ དཔེ་མཛོད། ཕམ་གྱིས་ དཔེ་སྟོན། ཌི་ཇི་ཊལ་ དཔེ་དེབ་ (e-book) ལེགས་ཤོམ་ ལག་ལེན། ཁ་པར་ ཚད་འཛིན། རྫོང་ཁའི་ དཔེ་དེབ་ ལྷག་ནི།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces 2015 essay ༡, which treated 2015 as the current National Reading Year (out of date)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2015, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
commit;

-- ME Paper I (General, Dzongkha): BCSE 2010, round 3: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ་པ་འབད་བྲིས། (འབྲི་རྩོམ་འདི་ནང་ ཚག་དང་ཤད། ཡི་གུའི་སྦྱོར་བ། ཚིག་མཚམས་དང་དོན་མཚམས། ཚིག་གི་ཉམས། རྒྱུ་རྐྱེན་གྱི་ཁུངས་ཚུ་ ཚུད་དགོ།) (BCSE 2010 ནང་ ཚིག་འབྲུ་ ༣༠༠ ཨིན།)

ཁ- འབྲུག་ལུ་ ཆང་ལས་བརྟེན་ཏེ་ མི་མང་ལུ་ འཚོ་བསྟེན་གྱི་དཀའ་ངལ་ ལེ་ཤ་ཅིག་རང་ འབྱུང་དོ་ཡོདཔ་ཨིན་མས། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ དེ་བཟུམ་མའི་དཀའ་ངལ་གྱི་ རྒྱུ་རྐྱེན་གཙོ་བོ་ ག་ཅི་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིན་ན་ དེའི་ཐབས་ལམ་དང་བཅས་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། འབྲུག་ནང་ ཆང་ཟེར་མི་ སྔར་སྲོལ་ལས་ར་ མགྲོན་པོ་ བསུ་བ་དང་ མཆོད་པ་ རིམ་གྲོ་ཚུ་ནང་ ལག་ལེན་འཐབ་སྲོལ་ཡོད། ཨིན་རུང་ ཚད་ལས་བརྒལ་ཏེ་ བཏུང་མི་ལས་བརྟེན་ མཆིན་པའི་ནད་ ལ་སོགས་པ་ འཚོ་བསྟེན་གྱི་ དཀའ་ངལ་ ལེ་ཤ་ཅིག་ འབྱུང་དོ་ཡོད།

རྒྱུ་རྐྱེན་གཙོ་བོ།
༡. ཁྱིམ་ནང་ རང་བཟོའི་ ཆང་ (ཨ་རག) སྟབས་བདེ་ཏོག་ཏོ་ ཐོབ་ནི།
༢. སྲོལ་ལུགས་ནང་ ཆང་ མ་བྱིན་པ་ཅིན་ མགྲོན་པོ་ལུ་ གུས་ཞབས་ མེད་ཟེར་ མནོ་སྲོལ།
༣. ཁྲོམ་ཁ་ཚུ་ནང་ ཆང་ཚོང་ཁང་ མང་སུ་ ཡོད་ནི་དང་ རིན་གོང་ ཁེ་བ།
༤. ལཱ་མེདཔ་ སེམས་ཁྲལ་ ཆ་རོགས་ཀྱི་ ཤུགས་རྐྱེན་ཚུ་ལུ་ བརྟེན་ ན་གཞོན་ཚུ་ ཆང་ལུ་ གོམས་ནི།
༥. ཆང་གི་ གནོད་པའི་སྐོར་ ཤེས་ཡོན་ ཉུང་བ།

ཐབས་ལམ།
༡. སློབ་གྲྭ་དང་ བརྡ་བརྒྱུད་ལས་བརྒྱུད་དེ་ ཆང་གི་ གནོད་པའི་ ཤེས་ཡོན་ བྱིན།
༢. ཆང་ཚོང་ཁང་གི་ ཆོག་ཐམ་དང་ དུས་ཚོད་ ཚད་འཛིན་འབད། ན་ཚོད་ མ་ལོན་མི་ཚུ་ལུ་ བཙོང་མ་ཆོག
༣. ཆང་ བཏུང་སྟེ་ སྣུམ་འཁོར་ འདེད་མི་ལུ་ ཁྲིམས་ དམ་ཏོང་ཏོ་ བཀོལ།
༤. ཆང་ལུ་ གོམས་མི་ཚུ་གི་དོན་ལུ་ བཅོས་ཁང་དང་ སེམས་ཁྲལ་ བསལ་ཐབས་ཀྱི་ རྒྱབ་སྐྱོར།
༥. མཆོད་པ་དང་ སྲོལ་ལུགས་ནང་ ཆང་གི་ཚབ་ ཇ་ ཡང་ན་ ཆུ་ ལག་ལེན་འཐབ་ནི།

མཇུག་བསྡུ། ཆང་གི་ དཀའ་ངལ་འདི་ མི་ངོ་རྐྱང་ གཅིག་གི་ མེན་པར་ ཁྱིམ་ཚང་དང་ རྒྱལ་ཁབ་ ག་རའི་ དཀའ་ངལ་ཨིན། གཞུང་ ཁྱིམ་ཚང་ སློབ་གྲྭ་ ག་ར་ མཉམ་འབྲེལ་འབད་བ་ཅིན་ ཕྱི་ཁར་ བདེ་ཐང་ཅན་གྱི་ སྤྱི་ཚོགས་ཅིག་ བཟོ་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། ཆང་ (ཨ་རག་ སྦང་ཆང་ ཕྱི་རྒྱལ་གྱི་ཆང) ཟེར་མི་དང་ འབྲུག་ནང་ འཚོ་བསྟེན་གྱི་ དཀའ་ངལ་ (མཆིན་ནད་ ལ་སོགས་པ) བརྗོད་དོན་ གསལ།", "marks": 5}, {"point": "རྒྱུ་རྐྱེན་ - ཁྱིམ་ནང་ རང་བཟོ་ ཆང་ སྟབས་བདེ། སྲོལ་ལུགས་ (མགྲོན་པོ་ བསུ་བ་ མཆོད་པ་ རིམ་གྲོ) ནང་ ཆང་ ཁག་ཆེ་བར་ བརྩི། ཆང་ཚོང་ (bar) མང་། རིན་གོང་ ཁེ། སེམས་ཁྲལ་ ལཱ་མེདཔ་ ཆ་རོགས་ཀྱི་ ཤུགས་རྐྱེན། ཤེས་ཡོན་ ཉུང་།", "marks": 10}, {"point": "ཐབས་ལམ་ - ཤེས་ཡོན་དང་ ཁྱབ་བསྒྲགས། ཆང་ཚོང་ཁང་ ཚད་འཛིན་དང་ ཁྲལ་ མཐོ་བ། ན་ཚོད་ མ་ལོན་མི་ལུ་ བཙོང་མ་ཆོག ཆང་ བཏུང་སྟེ་ སྣུམ་འཁོར་ འདེད་ནི་ ཁྲིམས་ དམ་དྲག སྤྱོད་ཉེས་ བཅོས་ཁང་ (rehabilitation)། ཁྱིམ་ཚང་དང་ སློབ་གྲྭའི་ རྒྱབ་སྐྱོར། མཆོད་པ་ནང་ ཆང་ཚབ་ ཇ་/ཆུ།", "marks": 9}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan (no text layer) - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-laid out to the 2025 layout: BCSE 2010 asked for at least 300 words; 500 words here (30 marks unchanged)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper I (Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ གཏང་ཡིག་གི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (གཏང་ཡིག་འདི་ནང་ ཚག་དང་ཤད། ཡི་གུའི་སྦྱོར་བ། ཚིག་མཚམས་དང་དོན་མཚམས། གཏང་ཡིག་གི་འབྲི་བཀོད་ཚུ་ ཚང་དགོ།)

ཁ- ཁྱོད་ སྐལ་བཟང་ཨིནམ་བཟོ་སྟེ་ ཁྱོད་ཀྱི་མི་ཚེ་འདི་ནང་ ནམ་ཡང་ བརྗེད་མ་བཏུབ་པའི་ གནད་དོན་ཅིག་གི་སྐོར་ལས་ ཆ་རོགས་ལུ་ ཡི་གུ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ།

སྐལ་བཟང་།
སྤ་རོ།                    སྤྱི་ཚེས། ......

སྙིང་གྲོགས་ ཀུན་བཟང་ལུ།

ཁྱོད་ བདེ་ཏོག་ཏོ་ ཡོད་ག? ང་ཡང་ བདེ་ཏོག་ཏོ་ ཡོད། ད་རིས་ ང་གི་ མི་ཚེ་ནང་ ནམ་ཡང་ བརྗེད་མ་བཏུབ་པའི་ གནད་དོན་ཅིག་ ཁྱོད་ལུ་ སླབ་ནི་ཨིན།

ལོ་ཧེ་མ་ ང་ སློབ་གྲྭ་ ༡༠ པ་ནང་ ཡོདཔ་ད་ ང་གི་ ཨམ་ ལྟོ་ཁང་ནང་ མེ་ ཤོར་ཏེ་ ལག་པ་ ཚིག་ནུག། ཕ་ ཁྱིམ་ནང་ མེདཔ་ལས་ ང་གིས་ ཨམ་ ཁྱིམ་ཚང་གི་ རོགས་རམ་དང་གཅིག་ཁར་ སྨན་ཁང་ལུ་ བཏང་ཡི། སྨན་པ་ཚུ་གིས་ ལེགས་ཤོམ་ བཅོས་ཡི། ཟླཝ་ གཅིག་གི་ཤུལ་ལས་ ཨམ་ ལེགས་ཤོམ་ འཁོད་ཡི།

ཉིནམ་དེ་ ང་ ལེ་ཤ་ འཇིགས་ཅི། ཨིན་རུང་ དེ་ལས་ ང་གིས་ ཉེན་ཁ་ བྱུང་པའི་ སྐབས་ སེམས་ བརྟན་ཏོག་ཏོ་ བཞག་དགོཔ་དང་ ཁྱིམ་ཚང་གི་ རོགས་རམ་ ག་དེམ་ཅིག་ ཁག་ཆེཝ་ཨིན་ན་ ཤེས་ཅི། ད་ལྟོ་ ང་གིས་ མེ་ཉེན་ བཀག་ཐབས་ཀྱི་ སྦྱོང་བརྡར་ཡང་ ལེན་ཡི།

ཁྱོད་ཀྱི་ མི་ཚེ་ནང་ཡང་ དེ་བཟུམ་ གནད་དོན་ཡོད་པ་ཅིན་ ང་ལུ་ ལན་ནང་ སླབ་གནང་། ཁྱོད་ཀྱི་ཕམ་ཚུ་ལུ་ ང་གི་ འཚམས་འདྲི་ ཞུ།

ཁྱོད་ཀྱི་ སྙིང་གྲོགས།
སྐལ་བཟང་།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (སྐལ་བཟང) ས་གནས་ སྤྱི་ཚེས། ལེན་མི་ (ཆ་རོགས) ལུ་ འཚམས་འདྲི།", "marks": 4}, {"point": "གནད་དོན་ - ནམ་ ག་ཏེ་ ག་ཅི་ བྱུང་ཡི་ག་ (དགའ་བ ཡང་ན་ སྡུག་བསྔལ་གྱི་ བྱུང་རིམ) རིམ་པ་བཞིན་ ཁ་གསལ།", "marks": 7}, {"point": "ག་ཅི་སྦེ་ བརྗེད་མ་བཏུབ་ག - སེམས་ཀྱི་ ཚོར་བ། མི་ཚེ་ནང་ ཐོབ་པའི་ བསླབ་བྱ་/འགྱུར་བ།", "marks": 5}, {"point": "ཆ་རོགས་ལུ་ རེ་བ་ / དྲི་བ། མཇུག་ཚིག ཡིག་སྡེབ་ ཚུལ་མཐུན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan (no text layer) - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper I (Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ཀ་ དང་ ཁ་ གི་ལན་ ཆ་ཚང་འབྲི་དགོ།
ཀ༽ སྐད་ཡིག (སྐུགས་ ½x༡༠=༥)
འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ བརྗོད་ཚིག་ཚུ་ནང་ འཛོལ་བ་ ༡༠ ཡོད། (བརྗོད་ཚིག་རེ་ནང་ ༢ རེ།) དེ་ཚུ་ རྫོང་ཁའི་ སླབ་ཐངས་དང་འཁྲིལ་ཏེ་ བཅོ་ཁ་རྐྱབས།
༡- ང་གིས་ ཇ་ གསོལ་ཞིནམ་ལས་ ང་རའི་ མཚན་ བྲིས་ཅི།
༢- དྲག་ཤོས་ཀྱིས་ སླབ་མི་འདི་ ང་གིས་ གསན་དོ།
༣- སློབ་དཔོན་གྱིས་ ང་ལུ་ དེབ་ཅིག་ བྱིན་ཡི། ང་གིས་ ཐེང་ཀིའུ་ ཞུ་ཡི།
༤- སློབ་དཔོན་ ཁ་ཙ་ ན་སྟེ་ སྨན་ཁང་ལུ་ སྡོད་ནུག།
༥- བཛར་འགྱོཝ་ད་ ཅ་ལ་ པག་ཀ་ཅིག་ མཐོང་ཅི།
ཁ༽ ཡི་གུའི་སྦྱོར་བ (སྐུགས་ ༡x༥=༥)
འོག་ལུ་ཡོད་པའི་ དོན་མཚམས་ཀྱི་ ས་སྟོང་ཚུའི་ནང་ལུ་ འབྲེལ་སྒྲ་ ལྷག་བཅས་ ལ་དོན་ འབྱུང་ཁུངས་ བྱེད་སྒྲའི་ཕྲད་ ཐོབ་ལམ་ཚུ་ ཨང་གྲངས་དང་འཁྲིལ་ཏེ་ བཙུགས་ཞིནམ་ལས་ ལན་ཤོག་ནང་ འབྲི་དགོ།
༉ ང་བཅས་རའི་ དཔལ་ཆོས་ལྡན་འབྲུག་པའི་ རྒྱལ་ཁབ་འདི་ མི་ལོ་བརྒྱ་སྟོང་གི་ཧེ་མ་ (༡)___ རྒྱལ་ཁབ་གཞན་ (༢)___ འོག་ལུ་ མ་ཚུད་པར་ རང་དབང་རང་བཙན་ གཙང་མའི་ཐོག་ (༣)___ སྡོད་ཡོདཔ་མ་ཚད་ འདི་ནང་གནས་མི་ རྒྱལ་བློན་འབངས་གསུམ་ཡང་ འོག་མ་ (༤)___ གོང་མ་ལུ་ གུས་ཞབས་དང་ གོང་མ་གིས་ འོག་མ་ལུ་ བརྩེ་བས་བསྐྱངས་ (༥)___ རྒྱལ་ཁབ་འདི་ནང་ ཧེ་མ་ཕམ་བཟང་པོ་དང་ སྐྱེས་བུ་དམ་པ་ཚུ་གིས་ མཛད་དེ་ཡོད་པའི་ ཆོས་དང་ རིག་གཞུང་ལམ་སྲོལ་ཚུ་ ཨ་ཅི་ཅིག་ཡང་ མ་ཉམས་པར་ འཛམ་གླིང་ནང་ དཔེ་བལྟ་སའི་ རྒྱལ་ཁབ་ཅིག་ལུ་ འགྱུར་ཏེ་ཡོད།', 'ལན།

ཀ༽ (འཛོལ་བ་ རེ་ལུ་ ½)
༡- ང་གིས་ ཇ་ འཐུང་ཞིནམ་ལས་ ང་རའི་ མིང་ བྲིས་ཅི།
༢- དྲག་ཤོས་ཀྱིས་ གསུང་མི་འདི་ ང་གིས་ ཐོས་ཅི།
༣- སློབ་དཔོན་གྱིས་ ང་ལུ་ དེབ་ཅིག་ གནང་ཡི། ང་གིས་ བཀའ་དྲིན་ཆེ་ ཞུ་ཡི།
༤- སློབ་དཔོན་ ཁ་ཙ་ བསྙུངས་ཏེ་ སྨན་ཁང་ལུ་ བཞུགས་ནུག།
༥- ཁྲོམ་ལུ་ འགྱོཝ་ད་ ཅ་ལ་ ལེགས་ཤོམ་ཅིག་ མཐོང་ཅི།

ཁ༽ (༡) ལས - འབྱུང་ཁུངས (༢) གྱི - འབྲེལ་སྒྲ (ན་ཡིག་མཐའ) (༣) ལུ - ལ་དོན (༤) གིས - བྱེད་སྒྲ (མཐའ་མེད) (༥) ཏེ - ལྷག་བཅས (ས་ཡིག་མཐའ)
ང་བཅས་རའི་ དཔལ་ཆོས་ལྡན་འབྲུག་པའི་ རྒྱལ་ཁབ་འདི་ མི་ལོ་བརྒྱ་སྟོང་གི་ཧེ་མ་ལས་ རྒྱལ་ཁབ་གཞན་གྱི་ འོག་ལུ་ མ་ཚུད་པར་ ... གཙང་མའི་ཐོག་ལུ་ སྡོད་ཡོདཔ་མ་ཚད་ ... འོག་མ་གིས་ གོང་མ་ལུ་ གུས་ཞབས་དང་ གོང་མ་གིས་ འོག་མ་ལུ་ བརྩེ་བས་བསྐྱངས་ཏེ་ ...', null, '[{"point": "ཀ༽ ༡ - གསོལ → འཐུང (རང་ལུ་ ཞེ་ས་ མི་བཀོལ)། མཚན → མིང", "marks": 1}, {"point": "ཀ༽ ༢ - སླབ → གསུང (དྲག་ཤོས་ལུ་ ཞེ་ས)། གསན → ཐོས (རང་ལུ་ ཞེ་ས་ མི་བཀོལ)", "marks": 1}, {"point": "ཀ༽ ༣ - བྱིན → གནང (སློབ་དཔོན་ལུ་ ཞེ་ས)། ཐེང་ཀིའུ → བཀའ་དྲིན་ཆེ (ཕྱི་སྐད་ཀྱི་ཚིག་ མ་བཙུགས)", "marks": 1}, {"point": "ཀ༽ ༤ - ན → བསྙུངས / སྙུང (སློབ་དཔོན་ལུ་ ཞེ་ས)། སྡོད → བཞུགས", "marks": 1}, {"point": "ཀ༽ ༥ - བཛར → ཁྲོམ། པག་ཀ → ལེགས་ཤོམ (ཕྱི་སྐད་ཀྱི་ཚིག་ མ་བཙུགས)", "marks": 1}, {"point": "ཁ༽ (༡) ལས (༢) གྱི (༣) ལུ (༤) གིས (༥) ཏེ - ༡ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan (no text layer) - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "ཀ༽ ༢ and ༥ and all of ཁ༽ are real; ཀ༽ ༡, ༣, ༤ are NEW (the printed sentences had no single clear pair of errors or could not be read with certainty). NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "References (DDC Dictionary 2013): སླབ་པ [HON] གསུང p. 1035; གསན [HONFORM] hear, plain ཐོས/གོ p. 1042, p. 109; གནང [HONFORM] give p. 494; བཀའ་དྲིན་ཆེ thank you p. 15; བསྙུང [HONFORM] fall ill p. 315. Grammar of Dzongkha p. 399 (honorifics for others, plain words for oneself); genitive p. 103, ergative p. 169.", "ཁ༽ (༡) ལས fits best (མི་ལོ་ ... གི་ཧེ་མ་ལས - since); (༣) ལུ (ཐོག་ལུ་ སྡོད) - a teacher should confirm whether ལས is also accepted. The print reads ཧེ་མ་ཕམ་བཟང་པོ (probably ''good ancestors / parents of old'') - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper I (Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ ཨིང་ལིཤ་ནང་ བཀོད་དེ་ཡོད་མི་ དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་རྐྱབ་སྟེ་བྲིས། (སྐད་སྒྱུར་རྐྱབ་པ་ དོན་དག་ལྷག་ཆད་མེད་པར་ བརྗོད་དོན་ཐད་ཀར་སུ་ གོ་ཚུགས་པ་སྦེ་ འབྲི་དགོཔ་ཨིན།) (སྐུགས་ ༡༥)

It is very necessary for everyone to be happy. If you only have 1, 2, 3, people happy, then how can the country be happy? So, when we say Gross National Happiness it means the whole group. The gross must be the whole country and not just one or two people. The way we measure success has always been through GNP or GDP. But, you see, that is not happiness in any way. We can be rich; we can have lots of money. All these lead to stressful and unhappy life. We will find no peace at all because we are attached to materials. Material things don''t last. You are bound to go up and come down; there will be lot of unhappiness. So every country should start measuring what is really good for the country. That''s happiness. We all want happiness. So, we should be measuring this; and GNH will therefore become an index of happiness of the country instead of having products which will make people unhappy mostly. It is always better to measure and really see that everybody is happy. Then, that''s the true success of the country. Therefore, GNH is very important for measuring the success of any country.

(UNESCO Club Magazine: Building Bridges Across Vol II, 2010)', 'ལན་གྱི་དཔེ།

མི་ག་ར་ དགའ་སྐྱིད་ཡོད་ནི་འདི་ ལེ་ཤ་ ཁག་ཆེ། མི་ གཅིག་ གཉིས་ གསུམ་ རྐྱངམ་ཅིག་ དགའ་སྐྱིད་ ཡོད་པ་ཅིན་ རྒྱལ་ཁབ་ ག་དེ་སྦེ་ དགའ་སྐྱིད་ ཡོད་ཚུགས་ག? དེ་འབདཝ་ལས་ ང་བཅས་ཀྱིས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ ཟེརཝ་ད་ ཚོགས་སྡེ་ ཧྲིལ་བུམ་ལུ་ གོཝ་ཨིན། "ཡོངས་" ཟེར་མི་འདི་ མི་ གཅིག་ གཉིས་ རྐྱངམ་གཅིག་མེན་པར་ རྒྱལ་ཁབ་ ཧྲིལ་བུམ་ ཨིན་དགོ། ང་བཅས་ཀྱིས་ མཐར་འཁྱོལ་ འཇལ་ཐངས་འདི་ ཨ་རྟག་ར་ རྒྱལ་ཡོངས་ཐོན་སྐྱེད་ཡོངས་བསྡོམས་ (GNP) ཡང་ན་ ནང་འཁོད་ཐོན་སྐྱེད་ཡོངས་བསྡོམས་ (GDP) གི་ཐོག་ལས་ཨིན། ཨིན་རུང་ ཁྱོད་ཀྱིས་ མཐོངམ་བཟུམ་ འདི་ ག་དེ་སྦེ་ཡང་ དགའ་སྐྱིད་ མེན། ང་བཅས་ ཕྱུགཔོ་ ཨིན་ཚུགས། དངུལ་ ལེ་ཤ་ ཡོད་ཚུགས། འདི་ ག་ར་གིས་ སེམས་ཁྲལ་ཅན་དང་ དགའ་སྐྱིད་མེད་པའི་ འཚོ་བ་ལུ་ ཁྲིདཔ་ཨིན། ང་བཅས་ དངོས་པོ་ལུ་ ཆགས་ཏེ་ཡོདཔ་ལས་ ཞི་བདེ་ ཨ་ཙི་ཡང་ མི་ཐོབ། དངོས་པོ་ཚུ་ ཡུན་མི་བརྟན། ཡར་འཐོན་ མར་ཕབ་ འོངམ་ཨིན། མི་དགའ་བ་ ལེ་ཤ་ཅིག་ འབྱུང་འོང་། དེ་འབདཝ་ལས་ རྒྱལ་ཁབ་ རེ་རེ་གིས་ རྒྱལ་ཁབ་ཀྱི་དོན་ལུ་ ངོ་མ་ ལེགས་པ་ ག་ཅི་ཨིན་ན་ འཇལ་ནི་ འགོ་བཙུགས་དགོ། དེ་ དགའ་སྐྱིད་ཨིན། ང་བཅས་ ག་ར་ དགའ་སྐྱིད་ འདོད། དེ་འབདཝ་ལས་ ང་བཅས་ཀྱིས་ འདི་ འཇལ་དགོ། དེ་ལས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་འདི་ མང་ཤོས་ཅིག་ མི་ དགའ་སྐྱིད་མེད་པ་ བཟོ་མི་ ཐོན་སྐྱེད་ཀྱི་ཚབ་ལུ་ རྒྱལ་ཁབ་ཀྱི་ དགའ་སྐྱིད་ཀྱི་ ཚད་གཞི་ཅིག་ ཆགས་འོང་། འཇལ་ཏེ་ མི་ག་ར་ དགའ་སྐྱིད་ཡོདཔ་ ངོ་མ་ར་ བལྟ་ནི་འདི་ ཨ་རྟག་ར་ ལེགས་ཤོས་ཨིན། དེ་བསྒང་ རྒྱལ་ཁབ་ཀྱི་ མཐར་འཁྱོལ་ ངོ་མ་ ཨིན། དེ་འབདཝ་ལས་ རྒྱལ་ཁབ་ ག་ཅི་ཨིན་རུང་ མཐར་འཁྱོལ་ འཇལ་ནི་ལུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་འདི་ ལེ་ཤ་ ཁག་ཆེ།

(ཡུ་ནེས་ཀོ་ ཚོགས་སྡེའི་ དུས་དེབ། Building Bridges Across Vol II, 2010)', null, '[{"point": "ག་ར་ དགའ་སྐྱིད་ དགོ། མི་ ༡ ༢ ༣ རྐྱངམ་ཅིག་ དགའ་བ་ཅིན་ རྒྱལ་ཁབ་ དགའ་མི་ཚུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཟེར་ ཚོགས་སྡེ་ ཆ་ཚང་ - རྒྱལ་ཁབ་ ཧྲིལ་བུམ།", "marks": 4}, {"point": "མཐར་འཁྱོལ་ཚད་ GNP / GDP ཐོག་ལས་ འཇལ་སྲོལ། ཕྱུགཔོ་ དངུལ་ ལེ་ཤ་ ཡོད་རུང་ སེམས་ཁྲལ་དང་ མི་དགའ་བ། དངོས་པོ་ལུ་ ཆགས་པ་ ལས་ ཞི་བདེ་ མེད། དངོས་པོ་ ཡུན་མི་བརྟན། ཡར་འཐོན་མར་ཕབ།", "marks": 5}, {"point": "རྒྱལ་ཁབ་ཚུ་གིས་ ངོ་མ་ ལེགས་པ་ (དགའ་སྐྱིད) འཇལ་དགོ། GNH འདི་ དགའ་སྐྱིད་ཀྱི་ ཚད་གཞི་ (index)། ག་ར་ དགའ་མི་ མཐོང་བ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་ མཐར་འཁྱོལ་ ངོ་མ། GNH ཁག་ཆེ།", "marks": 4}, {"point": "རྫོང་ཁའི་ ཡིག་སྡེབ་ སྦྱོར་བ་ ཚིག་ ལྷག་ཆད་ མེད་པ། ཐོན་ཁུངས་ (UNESCO Club Magazine) བཀོད།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan (no text layer) - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "English passage typed from the scan as printed (UNESCO Club Magazine: Building Bridges Across Vol II, 2010); a 2010 text used as a translation text."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "source": {"title": "BCSE 2010 Main Examination, General category, Paper I (Dzongkha)", "year": 2010, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ་པ་འབད་བྲིས། (འབྲི་རྩོམ་འདི་ནང་ ཚག་དང་ཤད། ཡི་གུའི་སྦྱོར་བ། ཚིག་མཚམས་དང་དོན་མཚམས། ཚིག་གི་ཉམས། རྒྱུ་རྐྱེན་གྱི་ཁུངས་ཚུ་ ཚུད་དགོ།) (BCSE 2010 ནང་ ཚིག་འབྲུ་ ༣༠༠ ཨིན།)

ཀ- ང་བཅས་རའི་རྒྱལ་ཁབ་འདི་ ཁྱིམ་ཚང་རྒྱལ་ཁབ་ཚུ་དང་འཕྱདཔ་ད་ ཆུང་ཀུ་ཅིག་ཨིནམ་མ་ཚད་ དཔལ་འབྱོར་གྱི་ཐད་ལས་ཡང་ ད་ལྟོ་ཡར་རྒྱས་འགྱོ་བའི་བསྒང་ཡོད་པའི་ རྒྱལ་ཁབ་ཅིག་ཨིན། ཨིན་རུང་ ལོ་ལྟར་བཞིན་དུ་ ལྟ་བཤལ་པ་ སྟོང་ཕྲག་ལེ་ཤ་ཅིག་ རྒྱལ་ཁབ་འདི་ནང་ འོང་མི་འདི་ རྒྱུ་མཚན་ ག་ཅི་ལུ་བརྟེན་ཏེ་ཨིན་ན་དང་། མ་འོངས་པ་ལུ་ཡང་ ལྟ་བཤལ་པ་ཚུ་ ད་ལྟོ་བཟུམ་སྦེ་ར་ འོང་བཅུག་དགོ་པ་ཅིན་ གཞུང་དང་ མི་སེར་གྱི་ཁ་ཐུག་ལས་ འབད་དགོཔ་ ག་ཅི་ར་ཡོད་ག་ ཁྱོད་རའི་བསམ་འཆར་ཚུ་བཙུགས་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། འབྲུག་འདི་ ཁྱིམ་ཚང་རྒྱལ་ཁབ་ཚུ་དང་ འཕྱདཔ་ད་ ཆུང་ཀུ་ཨིན། ཨིན་རུང་ ལོ་ལྟར་ ལྟ་བཤལ་པ་ སྟོང་ཕྲག་ལེ་ཤ་ཅིག་ འོངམ་ཨིན། དེ་ ག་ཅི་སྦེ་ཨིན་ན་དང་ མ་འོངས་པ་ལུ་ཡང་ འོང་བཅུག་ནིའི་ ཐབས་ལམ་ཚུ་ འོག་ལུ་ བཀོད་ཡོད།

རྒྱུ་མཚན།
༡. རང་བཞིན་གྱི་ ཁོར་ཡུག་ - ནགས་ཚལ་ ཁ་བ་རི་ ཆུ་ གཙང་དྭངས་ ཡོད།
༢. ཆོས་དང་ ལམ་སྲོལ་ - རྫོང་ ལྷ་ཁང་ ཚེས་བཅུ་ སྔར་སྲོལ་གྱི་ གྱོན་ཆས་ སྒྲིག་ལམ་རྣམ་གཞག་ ཚུ་ འཛམ་གླིང་ནང་ དཔེ་ ཉུང་བ་ཨིན།
༣. ཞི་བདེ་དང་ བདེ་འཇགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ལྟ་བ་ལུ་ ཕྱི་རྒྱལ་གྱི་མི་ཚུ་ སྤྲོ་བ་ཡོད།
༤. གཞུང་གི་ "རིན་གོང་མཐོ་ ཁྱབ་ཚད་དམའ" (high value, low volume) སྲིད་བྱུས་ཀྱིས་ ལྟ་བཤལ་ ཚད་ལྡན་ བཟོ་ཡི།

གཞུང་གིས་ འབད་དགོཔ། ལྟ་བཤལ་གྱི་ སྲིད་བྱུས་ ཡུན་བརྟན་ བཞག ལམ་དང་ མགྲོན་ཁང་ གནམ་ཐང་ ཚུ་ ལེགས་བཅོས། ལམ་སྟོན་པ་ཚུ་ལུ་ སྦྱོང་བརྡར་ བྱིན། ཁོར་ཡུག་ ཉམས་སྲུང་འབད། ཕྱི་རྒྱལ་ནང་ ཁྱབ་བསྒྲགས་ འབད།

མི་སེར་གྱིས་ འབད་དགོཔ། ལམ་སྲོལ་དང་ སྐད་ཡིག་ ཉམས་སྲུང་ འབད། མགྲོན་པོ་ཚུ་ལུ་ གུས་ཞབས་ཅན་ ཁྲམ་ཏོང་ཏོ་འབད་ བསུ་བ། ས་གནས་ གཙང་སྦྲ་ བཞག ཁྱིམ་སྡོད་ (home stay) དང་ ལག་ཤེས་ཀྱི་ ཅ་ཆས་ཀྱིས་ འོང་འབབ་ བཟོ།

མཇུག་བསྡུ། ང་བཅས་རའི་ ཁོར་ཡུག་དང་ ལམ་སྲོལ་འདི་ར་ ལྟ་བཤལ་གྱི་ ནོར་བུ་ཨིན། གཞུང་དང་ མི་སེར་ ག་ར་ མཉམ་འབྲེལ་ཐོག་ལས་ ཉམས་སྲུང་འབད་བ་ཅིན་ ལྟ་བཤལ་པ་ཚུ་ མ་འོངས་པ་ལུ་ཡང་ འོང་འོང་ཨིན།', null, '[{"point": "མགོ་བཙུགས། འབྲུག་ ཆུང་ཀུ་ དཔལ་འབྱོར་ ཡར་རྒྱས་འགྱོ་བའི་བསྒང་ ཨིན་རུང་ ལྟ་བཤལ་པ་ མང་ཤོས་ འོང་དོ་ - བརྗོད་དོན་ གསལ་ཏོག་ཏོ།", "marks": 5}, {"point": "རྒྱུ་མཚན་ - རང་བཞིན་གྱི་ཁོར་ཡུག་ (ནགས་ཚལ་ ཆུ་ རི) གཙང་དྭངས། ཆོས་དང་ ལམ་སྲོལ་ (རྫོང་ ལྷ་ཁང་ ཚེས་བཅུ་ སྐད་ཡིག་ གོ་ལ) རང་སོའི་ ངོ་རྐྱེན། ཞི་བདེ་དང་ བདེ་འཇགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས། ལྟ་བཤལ་གྱི་ སྲིད་བྱུས་ (རིན་གོང་མཐོ་ ཁྱབ་ཚད་དམའ)།", "marks": 9}, {"point": "གཞུང་གིས་ འབད་དགོཔ་ - ལྟ་བཤལ་གྱི་ སྲིད་བྱུས་ བརྟན་ཏོག་ཏོ། ལམ་ མཐུན་རྐྱེན་ (ལམ་ མགྲོན་ཁང་ གནམ་ཐང) ལེགས་བཅོས། ཁོར་ཡུག་ ཉམས་སྲུང། ལམ་སྟོན་པ་ལུ་ སྦྱོང་བརྡར། ཕྱི་རྒྱལ་ནང་ ཁྱབ་བསྒྲགས། མི་སེར་གྱིས་ - ལམ་སྲོལ་ ཉམས་སྲུང། མགྲོན་པོ་ལུ་ གུས་ཞབས། གཙང་སྦྲ། རང་ཉིད་ཀྱི་ ཅ་ཆས་ (ལག་ཤེས) བཙོང་ནི། ཁྲམ་ཏོང་ཏོ།", "marks": 10}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-laid out to the 2025 layout: BCSE 2010 asked for at least 300 words; 500 words here (30 marks unchanged).", "Same topic as the printed BCSE 2010 essay ཀ (tourism); the stem was re-worded by Claude because a few words of the scan could not be read with certainty. Facts in the model answer: Bhutan''s ''high value, low volume'' tourism policy and the Sustainable Development Fee (SDF) - figures change, so none are given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ གཏང་ཡིག་གི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (གཏང་ཡིག་འདི་ནང་ ཚག་དང་ཤད། ཡི་གུའི་སྦྱོར་བ། ཚིག་མཚམས་དང་དོན་མཚམས། གཏང་ཡིག་གི་འབྲི་བཀོད་ཚུ་ ཚང་དགོ།)

ཀ- ཁྱོད་ཀྱི་ཕམ་གཉིས་ གཞུང་ལམ་ལས་ ཐག་རིང་བའི་ མཐའ་ཟུར་གྱི་གཡུས་ཅིག་ནང་ སྡོད་མི་ཨིནམ་དང་ ཆོས་ཡོན་ཏན་ཡང་ མ་ལྷབ་མི་ཅིག་ཨིན། དེ་འབདཝ་ལས་ ཁོང་གཉིས་ཀྱིས་ ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་སྐོར་ལས་ ག་ཅི་ཡང་ མི་ཤེས། ཁྱོད་ བུམོ་ བསོད་ནམས་ཨིནམ་བཟོ་སྟེ་ ཁྱོད་རའི་ཕམ་གཉིས་ལུ་ འོག་གི་གནས་ཚུལ་ཚུ་ བཙུགས་ཏེ་ གཏང་ཡིག་ཅིག་བྲིས།
✓ ཞི་གཡོག་ཆོས་རྒྱུགས་ཟེར་མི་འདི་ ག་ཅི་ཨིན་ན།
✓ འདི་ནང་ བཅའ་མར་གཏོགས་དགོ་པའི་ དོན་དག་ ག་ཅི་ཨིན་ན།
✓ འདི་ནང་ལས་ མཐར་འཁྱོལ་བ་ཅིན་ ཁེ་ཕན་ ག་ཅི་ཡོདཔ་ཨིན་ན།
✓ ཆོས་རྒྱུགས་འདི་ འགོ་འདྲེན་འཐབ་སའི་ ས་གནས་ ག་ཏེ་ལུ་ཨིན་ན།
✓ དུས་ཚོད་ ནམ་ཨིན་ན།', 'ལན་གྱི་དཔེ།

བསོད་ནམས།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

སྐུ་དྲིན་ཅན་གྱི་ ཨཔ་དང་ ཨའི་ལུ།

ཁྱེད་གཉིས་ སྐུ་ཁམས་བཟང་པོ་ ཡོདཔ་ཨིན་ན? ང་ ཐིམ་ཕུག་ལུ་ བདེ་ཏོག་ཏོ་ ཡོད། ད་རིས་ ང་གིས་ ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་སྐོར་ལས་ ཁྱེད་གཉིས་ལུ་ ཞུ་ནི་ཨིན།

༡. ཞི་གཡོག་ཆོས་རྒྱུགས་ཟེར་མི་འདི་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱིས་ མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ཚུ་ ཞི་གཡོག་ནང་ འདེམས་ནིའི་དོན་ལུ་ ལོ་ལྟར་ འགོ་འདྲེན་འཐབ་མི་ ཆོས་རྒྱུགས་ཅིག་ཨིན།
༢. ཞི་གཡོག་ ཐོབ་ནི་ཨིན་པ་ཅིན་ ཆོས་རྒྱུགས་འདི་ ཕུལ་དགོ། འདི་མེན་པར་ ལམ་གཞན་ མེད།
༣. མཐར་འཁྱོལ་བ་ཅིན་ ང་ལུ་ ལཱ་བརྟན་ཏོག་ཏོ་ཅིག་དང་ གླ་ཆ་ ཐོབ་འོང་། རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག་ ཞུ་ཚུགས་ནི་དང་ ཁྱེད་གཉིས་ལུ་ཡང་ རོགས་རམ་ འབད་ཚུགས།
༤. ཆོས་རྒྱུགས་འདི་ ཐིམ་ཕུ་ ལ་སོགས་པ་ ལྷན་ཚོགས་ཀྱིས་ བཀོད་མི་ ཆོས་རྒྱུགས་ས་ཁོངས་ཚུ་ནང་ འགོ་འདྲེན་འཐབ་ཨིན།
༥. དུས་ཚོད་འདི་ ལོ་ལྟར་ ལྷན་ཚོགས་ཀྱི་ གསལ་བསྒྲགས་ནང་ བཀོད་དེ་ཡོདཔ་ཨིན། ང་གིས་ ད་ལས་ར་ ལྷབ་སྦྱང་ འབད་དེ་ ཡོད།

ཁྱེད་གཉིས་ཀྱིས་ ང་གི་དོན་ལུ་ སྨོན་ལམ་ བཏབ་གནང་། སྐུ་ཁམས་ ལེགས་ཤོམ་ བཞེས་གནང་།

ཁྱེད་ཀྱི་ བུམོ།
བསོད་ནམས།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (བསོད་ནམས) ས་གནས་ སྤྱི་ཚེས། ལེན་མི་ (ཨཔ་ཨའི) ལུ་ གུས་ཞབས་ཀྱི་ འཚམས་འདྲི།", "marks": 4}, {"point": "ཆོས་རྒྱུགས་ ག་ཅི་ཨིན་ན - རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱིས་ མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ཚུ་ ཞི་གཡོག་ནང་ འདེམས་ནིའི་དོན་ལུ་ ལོ་ལྟར་ འགོ་འདྲེན་འཐབ་མི་ ཆོས་རྒྱུགས། ཁ་སྟོན་ཆོས་རྒྱུགས་དང་ ཆོས་རྒྱུགས་གཙོ་བོ།", "marks": 4}, {"point": "བཅའ་མར་གཏོགས་དགོ་པའི་དོན་དག་དང་ ཁེ་ཕན - ཞི་གཡོག་ཐོབ་ནིའི་ ལམ་ཅིག་ར་ཨིན། ཐོབ་པ་ཅིན་ ལཱ་ བརྟན་ཏོག་ཏོ། གླ་ཆ་དང་ ཕོགས་ཀྱི་ རྒྱབ་སྐྱོར། རྒྱལ་ཁབ་ལུ་ ཞབས་ཏོག ཕམ་ཚུ་ལུ་ རོགས་རམ།", "marks": 6}, {"point": "ས་གནས་དང་ དུས་ཚོད - ལྷན་ཚོགས་ཀྱིས་ གསལ་བསྒྲགས་ཐོག་ལས་ བརྡ་བྱིན་ (ཐིམ་ཕུ་ ལ་སོགས་པའི་ ཆོས་རྒྱུགས་ས་ཁོངས) ལོ་ལྟར་ དུས་ཚོད་ གཏན་འཁེལ། མཇུག་ཚིག་ ཡིག་སྡེབ་ ཚུལ་མཐུན།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Same task as the printed BCSE 2010 letter ཀ with the same five points; re-worded by Claude because one word of the scan could not be read with certainty. Facts: the Bhutan Civil Service Examination (BCSE) is held by the Royal Civil Service Commission (RCSC); details such as dates and centres change every year and are given in the RCSC notice."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་ བཀོད་དེ་ཡོད་པའི་ དོན་ཚན་འདི་ ཁྱོད་ཀྱིས་ ག་ཅི་གི་སྐོར་ལས་ཨིན་ན་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ བཅུད་དོན་བཏོན་ཏེ་ ཚིག་འབྲུ་ ༢༠༠ འབད་མི་ དོན་མཚམས་ཅིག་བྲིས།

༉ ཟོ་རིག་ཆུ་གསུམ་ཟེར་མི་འདི་ འབྲུག་གི་ སྔར་སྲོལ་གྱི་ བཟོ་རིག་ བཅུ་གསུམ་ལུ་ སླབ་ཨིན། དེ་ཚུ་གི་ནང་ ལྷ་བྲིས་དང་ ལྷ་བཟོ། པར་བཟོ། ཤིང་བཟོ། རྡོ་བཟོ། ཡིག་བཟོ། ཐག་བཟོ། ཚེམ་བཟོ། མགར་བཟོ། གསེར་བཟོ་ དེ་ལས་ ཚར་བཟོ་ ལ་སོགས་པ་ ཚུདཔ་ཨིན། ཧེ་མ་ ཕ་མེས་ཚུ་གིས་ ལག་ཤེས་དེ་ཚུ་ ཕ་ལས་བུ་ལུ་ བརྒྱུད་དེ་ སློབ་སྟོན་འབད་ཡི།
ང་བཅས་རའི་ རྫོང་དང་ ལྷ་ཁང་། ཁྱིམ་ཚུ་གི་ བཟོ་བཀོད་ ལེགས་ཤོམ་ཚུ་ ག་ར་ བཟོ་རིག་པ་ཚུ་གི་ ལག་ལས་ ཐོན་མི་ཨིན། ཐང་ཀ་ སྐུ་འདྲ་ གོ་ལ་ ཅ་ཆས་ ཚུ་ ཉིན་བསར་ ལག་ལེན་ ཐབ་མི་འདི་ཡང་ ཟོ་རིག་ཆུ་གསུམ་གྱི་ འབྲས་བུ་ཨིན། འདི་གིས་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྐྱེན་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་འབད་ནི་ལུ་ ཕན་ཐོགས་ སྦོམ་ཡོད།
ད་རེས་ནངས་པ་ ཐིམ་ཕུ་དང་ བཀྲ་ཤིས་གཡང་རྩེ་ལུ་ ཟོ་རིག་ཆུ་གསུམ་གྱི་ སློབ་གྲྭ་ཚུ་ ཡོདཔ་ལས་ ན་གཞོན་ ལེ་ཤ་ཅིག་གིས་ ལོ་ ལེ་ཤ་ཅིག་གི་རིང་ བཟོ་རིག་ སྦྱོང་དོ་ཡོདཔ་ཨིན། སློབ་གྲྭ་ མཐར་འཁྱོལ་ཞིནམ་ལས་ ཁོང་ཚུ་གིས་ རང་སོའི་ ལཱ་ཁང་ བཙུགས་ནི་དང་ ལྷ་ཁང་ བཞེངས་སྐྲུན་གྱི་ ལཱ་ནང་ ལཱ་འབད་ནི། ཡང་ཅིན་ ལྟ་བཤལ་པ་ཚུ་ལུ་ ལག་ཤེས་ཀྱི་ ཅ་ཆས་ བཙོང་ནི་ཚུ་ འབད་དེ་ འཚོ་བ་ སྐྱེལ་ཚུགསཔ་ཨིན།
ཨིན་རུང་ ཕྱི་རྒྱལ་ལས་ ཁེ་ཏོག་ཏོ་ ནང་འདྲེན་འབད་མི་ འཕྲུལ་ཆས་ཀྱིས་ བཟོ་བའི་ ཅ་ཆས་ མང་སུ་ འོང་མི་ལས་བརྟེན་ ལག་ལས་ བཟོ་བའི་ ཅ་ཆས་ཀྱི་ ཚོང་ ཉུང་སུ་ འགྱོ་ནི་གི་ ཉེན་ཁ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་དང་ མི་སེར་ ག་ར་གིས་ འབྲུག་གི་ ལག་ཤེས་ཀྱི་ ཅ་ཆས་ ལག་ལེན་ཐབ་སྟེ་ བཟོ་རིག་པ་ཚུ་ལུ་ རྒྱབ་སྐྱོར་ འབད་དགོ། ཟོ་རིག་ཆུ་གསུམ་འདི་ ང་བཅས་རའི་ ཕ་མེས་ཀྱི་ ཤུལ་ལུ་བཞག་པའི་ ནོར་བུ་ཅིག་ཨིནམ་ལས་ མ་འོངས་པའི་ མི་རབས་ཚུ་ལུ་ཡང་ ཉམས་མ་དམས་པར་ སྤྲོད་དགོཔ་ཨིན།', 'ལན་གྱི་དཔེ།

ཟོ་རིག་ཆུ་གསུམ་ ཉམས་སྲུང་གི་ ཁག་ཆེ་བ།

ཟོ་རིག་ཆུ་གསུམ་ཟེར་མི་ འབྲུག་གི་ སྔར་སྲོལ་གྱི་ བཟོ་རིག་ བཅུ་གསུམ་ (ལྷ་བྲིས་ ལྷ་བཟོ་ ཤིང་བཟོ་ ཐག་བཟོ་ ལ་སོགས་པ) ཨིན། ཧེ་མ་ ཕ་མེས་ཚུ་གིས་ ཕ་ལས་བུ་ལུ་ བརྒྱུད་དེ་ སློབ་སྟོན་འབད་ཡི། ང་བཅས་རའི་ རྫོང་ ལྷ་ཁང་ ཁྱིམ་དང་ ཉིན་བསར་གྱི་ ཅ་ཆས་ ག་ར་ བཟོ་རིག་པ་ཚུ་གི་ ལག་ལས་ ཐོནམ་ཨིནམ་ལས་ འདི་གིས་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྐྱེན་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ལུ་ ཕན་ཐོགས་ སྦོམ་ཡོད། ད་ལྟོ་ ཐིམ་ཕུ་དང་ བཀྲ་ཤིས་གཡང་རྩེ་ལུ་ སློབ་གྲྭ་ཡོདཔ་ལས་ ན་གཞོན་ཚུ་གིས་ བཟོ་རིག་ སྦྱོང་སྟེ་ རང་གི་ལཱ་ཁང་ ལྷ་ཁང་གི་ལཱ་ ལག་ཤེས་ཀྱི་ ཅ་ཆས་ བཙོང་ནི་ཚུ་ཐོག་ལས་ འཚོ་བ་ སྐྱེལ་ཚུགས། ཨིན་རུང་ ཕྱི་རྒྱལ་ལས་ འཕྲུལ་ཆས་ཀྱིས་ བཟོ་བའི་ ཁེ་བའི་ ཅ་ཆས་ མང་སུ་ འོངམ་ལས་ ལག་བཟོའི་ ཅ་ཆས་ཀྱི་ ཚོང་ ཉུང་སུ་ འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་དང་ མི་སེར་ ག་ར་གིས་ ནང་འཁོད་ཀྱི་ ལག་ཤེས་ཅ་ཆས་ ལག་ལེན་འཐབ་སྟེ་ བཟོ་རིག་པ་ཚུ་ལུ་ རྒྱབ་སྐྱོར་འབད་ མ་འོངས་མི་རབས་ཚུ་ལུ་ ཉམས་མ་དམས་པར་ སྤྲོད་དགོ།', null, '[{"point": "ཟོ་རིག་ཆུ་གསུམ་ - འབྲུག་གི་ སྔར་སྲོལ་ བཟོ་རིག་ ༡༣ (ལྷ་བྲིས་ ཤིང་བཟོ་ ཐག་བཟོ་ ལ་སོགས) ཕ་ལས་བུ་ལུ་ བརྒྱུད་དེ་ སློབ་སྟོན།", "marks": 3}, {"point": "ཁག་ཆེ་བ - རྫོང་ ལྷ་ཁང་ ཁྱིམ་ ཅ་ཆས་ ཚུ་ ག་ར་ བཟོ་རིག་གི་ འབྲས་བུ། རྒྱལ་ཁབ་ཀྱི་ ངོ་རྐྱེན་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་།", "marks": 2}, {"point": "ད་ལྟོའི་ གནས་སྟངས - ཐིམ་ཕུ་དང་ བཀྲ་ཤིས་གཡང་རྩེ་ལུ་ སློབ་གྲྭ། ན་གཞོན་ཚུ་གིས་ སྦྱོང་སྟེ་ འཚོ་བ་ སྐྱེལ། དཀའ་ངལ - ཕྱི་ལས་ ཁེ་བའི་ འཕྲུལ་ཆས་ཀྱི་ ཅ་ཆས། ཐབས་ལམ - གཞུང་དང་ མི་སེར་གྱི་ རྒྱབ་སྐྱོར། མ་འོངས་མི་རབས་ལུ་ སྤྲོད་དགོ།", "marks": 4}, {"point": "ཚིག་འབྲུ་ ༢༠༠ ནང་ རང་གི་ ཚིག་ཐོག་ལས་ ཐུང་ཀུ་ མགོ་མིང་དང་བཅས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 précis (a Kuensel report on a Bumthang custom), which could not be read with certainty from the scan. Facts kept general. Sources: Bhutanese art, https://en.wikipedia.org/wiki/Bhutanese_art ; Smithsonian Folklife 2008, Zorig Chusum: Bhutan''s Living Arts and Crafts, https://festival.si.edu/articles/2008/zorig-chusum-bhutan-s-living-arts-and-crafts"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ལན་བྲིས།

༉ ཧེ་མ་ གཡུས་ཚན་ཅིག་ནང་ རྡོ་རྗེ་ ཟེར་མི་ སློབ་ཕྲུག་ཅིག་ ཡོདཔ་ཨིན། ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས་ ཁོ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན།
ཉིནམ་ཅིག་ ཁོ་ ཁྲོམ་ལུ་ ཚལ་བཙོང་བར་ འགྱོཝ་ད་ ལམ་ཁར་ དངུལ་ཁུག་ཅིག་ ཐོབ་ནུག། ཁུག་ནང་ལུ་ དངུལ་ཀྲམ་ ལེ་ཤ་ཅིག་དང་ ཨམ་ཅིག་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་ ཡོད་ནུག། རྡོ་རྗེ་གིས་ "དངུལ་འདི་གིས་ ང་གི་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་།" ཟེར་ ཁ་ཙ་ཅིག་ མནོ་ཡི། ཨིན་རུང་ ཁོ་གིས་ "གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག" ཟེར་ ཨའི་གིས་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ དངུལ་ཁུག་དེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ ཐག་བཅད་ཅི།
རྡོ་རྗེ་གིས་ ལག་ཁྱེར་ནང་ གི་ མིང་དང་ གཡུས་ བལྟཝ་ད་ ཨམ་དེ་ ཉེ་འདབས་ཀྱི་ གཡུས་ཚན་ཅིག་ལས་ཨིན་པས། ཁོ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ མཐོང་ནུག། ཨམ་དེ་ ན་ཚོད་ རྒས་ཏེ་ཡོདཔ་དང་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ བསགས་ཡོད་མི་ཨིན་པས། དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ ཨམ་དེ་ ཧིང་སྐྱིད་དྲགས་ཏེ་ མིག་ཆུ་ ཤོར་ནུག།
ཨམ་དེ་གིས་ རྡོ་རྗེ་ལུ་ དངུལ་ཀྲམ་ ཁ་ཙ་ བྱིན་ནི་ འབད་ཡི། ཨིན་རུང་ རྡོ་རྗེ་གིས་ "ཨའི་ ང་གིས་ ལཱ་ ཆེ་ཆེ་ མ་འབད། ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ ང་ལུ་ དེ་ར་ ལགས།" ཟེར་ དངུལ་ མ་ལེན་པར་ ལོག་འོང་ནུག།
ཟླཝ་ ཁ་ཙ་ཅིག་ལས་ ཨམ་དེ་ བུམོ་དང་གཅིག་ཁར་ རྡོ་རྗེ་གི་ ཁྱིམ་ལུ་ འོང་སྟེ་ བཀའ་དྲིན་ ཞུ་ནུག། ཁོང་གིས་ ལོ་ཐོག་ བསྡུ་བའི་ སྐབས་ལུ་ རྡོ་རྗེ་གི་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབད་ཡི། གཡུས་ཚན་ ག་ར་གིས་ རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་ ཨིན་ཟེར་ བསྔགས་བརྗོད་ འབད་ནུག། (Claude གིས་ བྲིས་མི་ སྒྲུང་ཅིག)

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༡- རྡོ་རྗེ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ག་ཅི་ འབདཝ་ཨིན་ན? ག་ཅི་སྦེ?', 'རྡོ་རྗེ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ ཡོདཔ་ལས་ཨིན།', null, '[{"point": "ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་འབདཝ་ཨིན (༢)། ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 comprehension (an anecdote about His Majesty the Third Druk Gyalpo, 6 questions), whose dialogue could not be read with certainty from the scan; a fictional story written by Claude, 5 questions x 3 marks (2025 layout)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2010r3-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ལན་བྲིས།

༉ ཧེ་མ་ གཡུས་ཚན་ཅིག་ནང་ རྡོ་རྗེ་ ཟེར་མི་ སློབ་ཕྲུག་ཅིག་ ཡོདཔ་ཨིན། ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས་ ཁོ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན།
ཉིནམ་ཅིག་ ཁོ་ ཁྲོམ་ལུ་ ཚལ་བཙོང་བར་ འགྱོཝ་ད་ ལམ་ཁར་ དངུལ་ཁུག་ཅིག་ ཐོབ་ནུག། ཁུག་ནང་ལུ་ དངུལ་ཀྲམ་ ལེ་ཤ་ཅིག་དང་ ཨམ་ཅིག་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་ ཡོད་ནུག། རྡོ་རྗེ་གིས་ "དངུལ་འདི་གིས་ ང་གི་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་།" ཟེར་ ཁ་ཙ་ཅིག་ མནོ་ཡི། ཨིན་རུང་ ཁོ་གིས་ "གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག" ཟེར་ ཨའི་གིས་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ དངུལ་ཁུག་དེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ ཐག་བཅད་ཅི།
རྡོ་རྗེ་གིས་ ལག་ཁྱེར་ནང་ གི་ མིང་དང་ གཡུས་ བལྟཝ་ད་ ཨམ་དེ་ ཉེ་འདབས་ཀྱི་ གཡུས་ཚན་ཅིག་ལས་ཨིན་པས། ཁོ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ མཐོང་ནུག། ཨམ་དེ་ ན་ཚོད་ རྒས་ཏེ་ཡོདཔ་དང་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ བསགས་ཡོད་མི་ཨིན་པས། དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ ཨམ་དེ་ ཧིང་སྐྱིད་དྲགས་ཏེ་ མིག་ཆུ་ ཤོར་ནུག།
ཨམ་དེ་གིས་ རྡོ་རྗེ་ལུ་ དངུལ་ཀྲམ་ ཁ་ཙ་ བྱིན་ནི་ འབད་ཡི། ཨིན་རུང་ རྡོ་རྗེ་གིས་ "ཨའི་ ང་གིས་ ལཱ་ ཆེ་ཆེ་ མ་འབད། ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ ང་ལུ་ དེ་ར་ ལགས།" ཟེར་ དངུལ་ མ་ལེན་པར་ ལོག་འོང་ནུག།
ཟླཝ་ ཁ་ཙ་ཅིག་ལས་ ཨམ་དེ་ བུམོ་དང་གཅིག་ཁར་ རྡོ་རྗེ་གི་ ཁྱིམ་ལུ་ འོང་སྟེ་ བཀའ་དྲིན་ ཞུ་ནུག། ཁོང་གིས་ ལོ་ཐོག་ བསྡུ་བའི་ སྐབས་ལུ་ རྡོ་རྗེ་གི་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབད་ཡི། གཡུས་ཚན་ ག་ར་གིས་ རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་ ཨིན་ཟེར་ བསྔགས་བརྗོད་ འབད་ནུག། (Claude གིས་ བྲིས་མི་ སྒྲུང་ཅིག)

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༢- དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ རྡོ་རྗེ་གིས་ དང་པ་ ག་ཅི་ མནོ་ཡི་ག? ཤུལ་ལས་ ག་ཅི་ལུ་བརྟེན་ཏེ་ སེམས་ བསྒྱུར་ཅི་ག?', 'དང་པ་ ཁོ་གིས་ དངུལ་འདི་གིས་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་ ཟེར་ མནོ་ཡི། ཤུལ་ལས་ ཨའི་གིས་ ''གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག'' ཟེར་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ སེམས་ བསྒྱུར་ཅི།', null, '[{"point": "དངུལ་གྱིས་ ཕམ་ཚུ་ལུ་ ཕན་འོང་ ཟེར་ མནོ་ཡི (༡)། ཨའི་གིས་ ''གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ ལེན་མི་ཆོག'' ཟེར་ བསླབ་བྱ་ བྱིན་མི་ དྲན་སྟེ་ སླར་ལོག་ སྤྲོད་ནི་ ཐག་བཅད (༢)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 comprehension (an anecdote about His Majesty the Third Druk Gyalpo, 6 questions), whose dialogue could not be read with certainty from the scan; a fictional story written by Claude, 5 questions x 3 marks (2025 layout)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2010r3-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ལན་བྲིས།

༉ ཧེ་མ་ གཡུས་ཚན་ཅིག་ནང་ རྡོ་རྗེ་ ཟེར་མི་ སློབ་ཕྲུག་ཅིག་ ཡོདཔ་ཨིན། ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས་ ཁོ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན།
ཉིནམ་ཅིག་ ཁོ་ ཁྲོམ་ལུ་ ཚལ་བཙོང་བར་ འགྱོཝ་ད་ ལམ་ཁར་ དངུལ་ཁུག་ཅིག་ ཐོབ་ནུག། ཁུག་ནང་ལུ་ དངུལ་ཀྲམ་ ལེ་ཤ་ཅིག་དང་ ཨམ་ཅིག་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་ ཡོད་ནུག། རྡོ་རྗེ་གིས་ "དངུལ་འདི་གིས་ ང་གི་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་།" ཟེར་ ཁ་ཙ་ཅིག་ མནོ་ཡི། ཨིན་རུང་ ཁོ་གིས་ "གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག" ཟེར་ ཨའི་གིས་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ དངུལ་ཁུག་དེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ ཐག་བཅད་ཅི།
རྡོ་རྗེ་གིས་ ལག་ཁྱེར་ནང་ གི་ མིང་དང་ གཡུས་ བལྟཝ་ད་ ཨམ་དེ་ ཉེ་འདབས་ཀྱི་ གཡུས་ཚན་ཅིག་ལས་ཨིན་པས། ཁོ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ མཐོང་ནུག། ཨམ་དེ་ ན་ཚོད་ རྒས་ཏེ་ཡོདཔ་དང་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ བསགས་ཡོད་མི་ཨིན་པས། དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ ཨམ་དེ་ ཧིང་སྐྱིད་དྲགས་ཏེ་ མིག་ཆུ་ ཤོར་ནུག།
ཨམ་དེ་གིས་ རྡོ་རྗེ་ལུ་ དངུལ་ཀྲམ་ ཁ་ཙ་ བྱིན་ནི་ འབད་ཡི། ཨིན་རུང་ རྡོ་རྗེ་གིས་ "ཨའི་ ང་གིས་ ལཱ་ ཆེ་ཆེ་ མ་འབད། ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ ང་ལུ་ དེ་ར་ ལགས།" ཟེར་ དངུལ་ མ་ལེན་པར་ ལོག་འོང་ནུག།
ཟླཝ་ ཁ་ཙ་ཅིག་ལས་ ཨམ་དེ་ བུམོ་དང་གཅིག་ཁར་ རྡོ་རྗེ་གི་ ཁྱིམ་ལུ་ འོང་སྟེ་ བཀའ་དྲིན་ ཞུ་ནུག། ཁོང་གིས་ ལོ་ཐོག་ བསྡུ་བའི་ སྐབས་ལུ་ རྡོ་རྗེ་གི་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབད་ཡི། གཡུས་ཚན་ ག་ར་གིས་ རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་ ཨིན་ཟེར་ བསྔགས་བརྗོད་ འབད་ནུག། (Claude གིས་ བྲིས་མི་ སྒྲུང་ཅིག)

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༣- རྡོ་རྗེ་གིས་ ཨམ་དེ་ ག་དེ་སྦེ་ འཚོལ་ཡི? ཨམ་དེ་ལུ་ དངུལ་དེ་ ག་ཅི་གི་དོན་ལུ་ དགོཔ་ཨིན་ན?', 'ཁོ་གིས་ ལག་ཁྱེར་ནང་གི་ མིང་དང་ གཡུས་ བལྟ་སྟེ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ འཚོལ་ཡི། ཨམ་དེ་ལུ་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ དགོཔ་ཨིན།', null, '[{"point": "ལག་ཁྱེར་ནང་གི་ མིང་དང་ གཡུས་ བལྟ་སྟེ་ ཆུ་ཚོད་ ༢ གོམ་འགྲུལ་འབད་ (༡½)། བུམོ་ ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ (༡½)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 comprehension (an anecdote about His Majesty the Third Druk Gyalpo, 6 questions), whose dialogue could not be read with certainty from the scan; a fictional story written by Claude, 5 questions x 3 marks (2025 layout)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2010r3-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ལན་བྲིས།

༉ ཧེ་མ་ གཡུས་ཚན་ཅིག་ནང་ རྡོ་རྗེ་ ཟེར་མི་ སློབ་ཕྲུག་ཅིག་ ཡོདཔ་ཨིན། ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས་ ཁོ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན།
ཉིནམ་ཅིག་ ཁོ་ ཁྲོམ་ལུ་ ཚལ་བཙོང་བར་ འགྱོཝ་ད་ ལམ་ཁར་ དངུལ་ཁུག་ཅིག་ ཐོབ་ནུག། ཁུག་ནང་ལུ་ དངུལ་ཀྲམ་ ལེ་ཤ་ཅིག་དང་ ཨམ་ཅིག་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་ ཡོད་ནུག། རྡོ་རྗེ་གིས་ "དངུལ་འདི་གིས་ ང་གི་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་།" ཟེར་ ཁ་ཙ་ཅིག་ མནོ་ཡི། ཨིན་རུང་ ཁོ་གིས་ "གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག" ཟེར་ ཨའི་གིས་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ དངུལ་ཁུག་དེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ ཐག་བཅད་ཅི།
རྡོ་རྗེ་གིས་ ལག་ཁྱེར་ནང་ གི་ མིང་དང་ གཡུས་ བལྟཝ་ད་ ཨམ་དེ་ ཉེ་འདབས་ཀྱི་ གཡུས་ཚན་ཅིག་ལས་ཨིན་པས། ཁོ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ མཐོང་ནུག། ཨམ་དེ་ ན་ཚོད་ རྒས་ཏེ་ཡོདཔ་དང་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ བསགས་ཡོད་མི་ཨིན་པས། དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ ཨམ་དེ་ ཧིང་སྐྱིད་དྲགས་ཏེ་ མིག་ཆུ་ ཤོར་ནུག།
ཨམ་དེ་གིས་ རྡོ་རྗེ་ལུ་ དངུལ་ཀྲམ་ ཁ་ཙ་ བྱིན་ནི་ འབད་ཡི། ཨིན་རུང་ རྡོ་རྗེ་གིས་ "ཨའི་ ང་གིས་ ལཱ་ ཆེ་ཆེ་ མ་འབད། ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ ང་ལུ་ དེ་ར་ ལགས།" ཟེར་ དངུལ་ མ་ལེན་པར་ ལོག་འོང་ནུག།
ཟླཝ་ ཁ་ཙ་ཅིག་ལས་ ཨམ་དེ་ བུམོ་དང་གཅིག་ཁར་ རྡོ་རྗེ་གི་ ཁྱིམ་ལུ་ འོང་སྟེ་ བཀའ་དྲིན་ ཞུ་ནུག། ཁོང་གིས་ ལོ་ཐོག་ བསྡུ་བའི་ སྐབས་ལུ་ རྡོ་རྗེ་གི་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབད་ཡི། གཡུས་ཚན་ ག་ར་གིས་ རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་ ཨིན་ཟེར་ བསྔགས་བརྗོད་ འབད་ནུག། (Claude གིས་ བྲིས་མི་ སྒྲུང་ཅིག)

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༤- རྡོ་རྗེ་གིས་ དངུལ་ མ་ལེན་མི་འདི་ལས་ ཁོ་གི་ གཤིས་ཀ་ ག་ཅི་བཟུམ་ཅིག་ མཐོང་ཚུགས་ག? ཁུངས་དང་བཅས་བྲིས།', 'རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་དང་ གཞན་ཕན་གྱི་ སེམས་ཅན་ཅིག་ཨིན། ཁོ་རའི་ ཁྱིམ་ ཉམ་ཆུང་ཡོད་རུང་ དངུལ་ མ་ལེན་པར་ ''ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ དེ་ར་ ལགས'' ཟེར་ཡི། དེ་ལས་ ཁོ་ རང་དོན་ མ་བལྟ་བར་ གཞན་གྱི་ བདེ་སྐྱིད་ བལྟ་མི་ཅིག་ ཨིནམ་ ཤེསཔ་ཨིན།', null, '[{"point": "ཁྲམ་ཏོང་ཏོ། རང་དོན་ མེད་པར་ གཞན་ཕན་གྱི་ སེམས། བྱམས་བརྩེ་ - ཨམ་གྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་ནི་ ར་ ཁོ་ལུ་ དགའ་བ (གཤིས་ཀ ༢ + ཁུངས ༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 comprehension (an anecdote about His Majesty the Third Druk Gyalpo, 6 questions), whose dialogue could not be read with certainty from the scan; a fictional story written by Claude, 5 questions x 3 marks (2025 layout).", "Opinion with a reason: any sensible answer is accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2010r3-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ལན་བྲིས།

༉ ཧེ་མ་ གཡུས་ཚན་ཅིག་ནང་ རྡོ་རྗེ་ ཟེར་མི་ སློབ་ཕྲུག་ཅིག་ ཡོདཔ་ཨིན། ཁོ་གི་ ཕམ་གཉིས་ ཉམ་ཆུང་ཡོདཔ་ལས་ ཁོ་གིས་ སློབ་གྲྭ་ ངལ་གསོའི་ སྐབས་ལུ་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབདཝ་ཨིན།
ཉིནམ་ཅིག་ ཁོ་ ཁྲོམ་ལུ་ ཚལ་བཙོང་བར་ འགྱོཝ་ད་ ལམ་ཁར་ དངུལ་ཁུག་ཅིག་ ཐོབ་ནུག། ཁུག་ནང་ལུ་ དངུལ་ཀྲམ་ ལེ་ཤ་ཅིག་དང་ ཨམ་ཅིག་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་ ཡོད་ནུག། རྡོ་རྗེ་གིས་ "དངུལ་འདི་གིས་ ང་གི་ ཕམ་ཚུ་ལུ་ ལེ་ཤ་ ཕན་འོང་།" ཟེར་ ཁ་ཙ་ཅིག་ མནོ་ཡི། ཨིན་རུང་ ཁོ་གིས་ "གཞན་གྱི་ནོར་ ཁྱིམ་ནང་ལུ་ ལེན་མི་ཆོག" ཟེར་ ཨའི་གིས་ བསླབ་བྱ་ བྱིན་མི་འདི་ དྲན་སྟེ་ དངུལ་ཁུག་དེ་ ཇོ་བདག་ལུ་ སླར་ལོག་ སྤྲོད་ནི་ཨིན་ ཟེར་ ཐག་བཅད་ཅི།
རྡོ་རྗེ་གིས་ ལག་ཁྱེར་ནང་ གི་ མིང་དང་ གཡུས་ བལྟཝ་ད་ ཨམ་དེ་ ཉེ་འདབས་ཀྱི་ གཡུས་ཚན་ཅིག་ལས་ཨིན་པས། ཁོ་ ཆུ་ཚོད་ གཉིས་ཀྱི་རིང་ གོམ་འགྲུལ་ཐོག་ལས་ འགྱོ་སྟེ་ ཨམ་དེ་ མཐོང་ནུག། ཨམ་དེ་ ན་ཚོད་ རྒས་ཏེ་ཡོདཔ་དང་ དངུལ་དེ་ ཁོ་གི་ བུམོ་ན་མི་ སྨན་ཁང་ལུ་ བཏང་ནིའི་དོན་ལུ་ བསགས་ཡོད་མི་ཨིན་པས། དངུལ་ཁུག་ ཐོབ་ཞིནམ་ལས་ ཨམ་དེ་ ཧིང་སྐྱིད་དྲགས་ཏེ་ མིག་ཆུ་ ཤོར་ནུག།
ཨམ་དེ་གིས་ རྡོ་རྗེ་ལུ་ དངུལ་ཀྲམ་ ཁ་ཙ་ བྱིན་ནི་ འབད་ཡི། ཨིན་རུང་ རྡོ་རྗེ་གིས་ "ཨའི་ ང་གིས་ ལཱ་ ཆེ་ཆེ་ མ་འབད། ཁྱོད་ཀྱི་ བུམོ་ ལེགས་ཤོམ་ འཁོད་པ་ཅིན་ ང་ལུ་ དེ་ར་ ལགས།" ཟེར་ དངུལ་ མ་ལེན་པར་ ལོག་འོང་ནུག།
ཟླཝ་ ཁ་ཙ་ཅིག་ལས་ ཨམ་དེ་ བུམོ་དང་གཅིག་ཁར་ རྡོ་རྗེ་གི་ ཁྱིམ་ལུ་ འོང་སྟེ་ བཀའ་དྲིན་ ཞུ་ནུག། ཁོང་གིས་ ལོ་ཐོག་ བསྡུ་བའི་ སྐབས་ལུ་ རྡོ་རྗེ་གི་ ཕམ་ཚུ་ལུ་ ཞིང་ལཱ་ནང་ རོགས་རམ་ འབད་ཡི། གཡུས་ཚན་ ག་ར་གིས་ རྡོ་རྗེ་ ཁྲམ་ཏོང་ཏོ་ ཨིན་ཟེར་ བསྔགས་བརྗོད་ འབད་ནུག། (Claude གིས་ བྲིས་མི་ སྒྲུང་ཅིག)

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༥- སྒྲུང་འདི་ལས་ ཁྱོད་ཀྱིས་ བསླབ་བྱ་ ག་ཅི་ ཐོབ་ཅི་ག? ཁྱོད་རའི་ མི་ཚེ་ནང་ ག་དེ་སྦེ་ ལག་ལེན་ཐབ་ནི་ཨིན་ན་ བསམ་འཆར་བྲིས།', 'སྒྲུང་འདི་ལས་ ང་གིས་ ཁྲམ་ཏོང་ཏོ་ འབད་དགོཔ་དང་ གཞན་གྱི་ནོར་ ནམ་ཡང་ ལེན་མ་ཆོག་ཟེར་ བསླབ་བྱ་ ཐོབ་ཅི། ལེགས་པའི་ ལཱ་འབད་བ་ཅིན་ མཐའ་མ་ དགའ་སྐྱིད་ འབྱུངམ་ཨིན། ང་གིས་ ལཱ་ཁང་དང་ ཉིན་བསར་གྱི་ འཚོ་བ་ནང་ ཁྲམ་ཏོང་ཏོ་ འབད་ནི་དང་ དཀའ་ངལ་ཅན་ཚུ་ལུ་ རོགས་རམ་ འབད་ནི་ཨིན།', null, '[{"point": "ཁྲམ་ཏོང་ཏོ་ འབད་ནི་ གཞན་གྱི་ནོར་ མ་ལེན་ནི་ ཕམ་གྱི་ བསླབ་བྱ་ ཉན་ནི་ ལེགས་པའི་ལཱ་ལུ་ འབྲས་བུ་ ལེགས་ཤོམ་ ཐོབ་ནི (༡½) + རང་གི་ མི་ཚེ་ནང་ ལག་ལེན་ ཐབ་ཐངས (༡½)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an RCSC item that could not be read with certainty or had more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the printed BCSE 2010 comprehension (an anecdote about His Majesty the Third Druk Gyalpo, 6 questions), whose dialogue could not be read with certainty from the scan; a fictional story written by Claude, 5 questions x 3 marks (2025 layout).", "Opinion question: any sensible answer is accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2010, round 3", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2010r3-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
commit;

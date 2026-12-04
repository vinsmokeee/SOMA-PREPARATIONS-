-- ME Paper I (General, Dzongkha): BCSE 2012, round 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས།

ཀ- དམངས་གཙོའི་གཞུང་ནང་ལུ་ མི་སྡེའི་འགོ་ཁྲིདཔ་འབད་ བཙག་འཐུ་འགྲུབ་ནིའི་དོན་ལུ་ ག་ཅི་ར་འབད་དགོཔ་ཡོད་ག་ ཁྱོད་རའི་ བསམ་འཆར་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། དམངས་གཙོའི་ གཞུང་ནང་ མི་སེར་ཚུ་གིས་ བཙག་འཐུ་ཐོག་ལས་ རང་གི་ འགོ་ཁྲིདཔ་ འདེམས་ཨིན། བཙག་འཐུ་ ལེགས་ཤོམ་ འགྲུབ་པ་ཅིན་ དམངས་གཙོ་ བརྟན་ཏོག་ཏོ་ འགྱོཝ་ཨིན། མི་སྡེའི་ འགོ་ཁྲིདཔ་ཅིག་གིས་ འགན་ཁག་ སྦོམ་ ཡོད།

ཐབས་ལམ།
༡. བཙག་འཐུའི་ ཤེས་ཡོན་ - གཡུས་ཚན་ནང་ འཛོམས་འདུ་ འཚོགས་ཏེ་ འོས་ཤོག་གི་ ཁག་ཆེ་བ་དང་ འོས་ཤོག་ བཀལ་ཐངས་ ཧ་གོ་བཅུག་ནི། ལོ་ ༡༨ ལངམ་ཚུ་ འོས་འདེམས་པའི་ མིང་ཐོ་ནང་ བཀོད་བཅུག་ནི།
༢. བཅའ་ཁྲིམས་ བརྩི་སྲུང་ - བཙག་འཐུ་ལྷན་ཚོགས་ཀྱི་ བཅའ་ཁྲིམས་དང་འཁྲིལ་ཏེ་ ཕྱོགས་མེད་ དྲང་བདེན་ ཐོག་ལས་ ལཱ་འབད་ནི། དངུལ་ ཡང་ན་ ཅ་ལ་ བྱིན་ཏེ་ འོས་ཤོག་ ཉོ་ནི་ བཀག་ནི།
༣. མཐུན་ལམ་ - བཙག་འཐུའི་ ཤུལ་ལས་ གཡུས་ཁའི་ མི་སེར་ ཕྱོགས་ གཉིས་ལུ་ མ་ཕྱེ་བར་ མཐུན་ལམ་ མ་ཆད་པར་ བཞག་ནི།
༤. བཅའ་མར་གཏོགས་ - ཨམ་སྲུ་ ན་གཞོན་ རྒན་རྒས་ ག་ར་ འོས་འདེམས་ཀྱི་ ཉིནམ་ འོང་ཐབས་ (འགྲུལ་སྐྱོད་ སྟབས་བདེ) བཟོ་ནི།
༥. དཔེ་སྟོན་ - འགོ་ཁྲིདཔ་ ཁོ་རང་ ཁ་ཐུག་ དྲང་པོ། འཆར་གཞི་ ཁ་གསལ།

མཇུག་བསྡུ། འགོ་ཁྲིདཔ་ ལེགས་ཤོམ་ཡོད་པ་ཅིན་ བཙག་འཐུ་ ཞི་བདེ་ཐོག་ལས་ འགྲུབ་སྟེ་ དམངས་གཙོ་ ཡར་རྒྱས་འགྱོཝ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། དམངས་གཙོ་དང་ བཙག་འཐུའི་ ཁག་ཆེ་བ། མི་སྡེའི་ འགོ་ཁྲིདཔ་ (རྒཔོ། ཚོགས་པ། འཐུས་མི) གི་ འགན་ཁག", "marks": 6}, {"point": "བཙག་འཐུ་ ལེགས་ཤོམ་ འགྲུབ་ནིའི་ ཐབས་ལམ་ - བཙག་འཐུའི་ ཤེས་ཡོན་ (voter education) མི་སེར་ཚུ་ མིང་ཐོ་ བཀོད་ནི། བཙག་འཐུ་ལྷན་ཚོགས་ཀྱི་ བཅའ་ཁྲིམས་ བརྩི་སྲུང་། དྲང་བདེན་ ཕྱོགས་མེད། དངུལ་དང་ ཡོ་བྱད་ཀྱིས་ འོས་ཤོག་ ཉོ་ནི་ མེད།", "marks": 10}, {"point": "འགོ་ཁྲིདཔ་ཀྱི་ དཔེ་སྟོན་ - འཆར་གཞི་ ཁ་གསལ། མི་སེར་ ཕན་ཚུན་ མཐུན་ལམ་ མ་ཆད། ཨམ་སྲུ་དང་ ན་གཞོན་ བཅའ་མར་གཏོགས་ བཅུག་ནི། འོས་འདེམས་ཀྱི་ ཉིནམ་ མི་སེར་ ཚང་མ་ འོང་བཅུག", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF has no text layer).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "The print reads བཙག་འཐུ་འགྲུབ་ཞིའི; typed as འགྲུབ་ནིའི (the usual form). Topic: what a community leader must do so that elections in a democracy succeed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "source": {"title": "BCSE 2012 Main Examination, General category, Paper I (Dzongkha)", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་གི་ གསལ་བསྒྲགས་འདི་ལྷག་སྟེ་ གཏང་ཡིག་དྲི་བ་༢ ལས་ ག་འབད་རུང་གཅིག་གི་ ལན་བྲིས། (སྐུགས་ ༢༠ - BCSE 2012 ནང་ སྐུགས་ ༡༠ ཨིན།)

[གསལ་བསྒྲགས་ (པར་ལུ་བལྟ)]
ནང་སྲིད་དང་སྲོལ་འཛིན་ལྷན་ཁག། གཡོག་གི་ས་སྟོང་གསལ་བསྒྲགས། (ཡིག་ཨང་ ......../༢༠༡༢)
རྫོང་ཁག་༢༠ གི་ རྒེད་འོག་ག་རའི་ནང་ རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་རེ་ གསར་བཙུགས་འབད་ནི་ཨིན། དེ་འབདཝ་ལས་ ངང་འདོད་ཡོད་མི་ གཙུག་ལག་མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ཚུ་གིས་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་ ལཱ་གཡོག་ཞུ་ཡིག་བཀོད་ཤོག་དང་ ཡིག་ཆ་ཚུ་ མི་སྟོབས་ལས་ཚན་ནང་ བཙུགས་གནང་།
ཡིག་ཆ་ཚང་དགོཔ། ༡- མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་འདྲ་བཤུས། ༢- སློབ་རིམ་༡༠ པ་དང་༡༢ པ་ དེ་ལས་ གཙུག་ལག་མཐོ་རིམ་ མཐར་འཁྱོལ་གྱི་ ལག་ཁྱེར་དང་སྐུགས་ཤོག ༣- ཁྲིམས་སྲུང་ཉེས་མེད་ལག་ཁྱེར། ༤- གསོ་བའི་ལག་ཁྱེར། ༥- འབྲེལ་ཡོད་ལག་ཁྱེར་གཞན་ཡང་ཡོད་པ་ཅིན།
ཞུ་ཡིག་ཚུ་ མི་སྟོབས་ལས་ཚན་ནང་ སྤྱི་ཚེས་ ༡༢/༡༡/༢༠༡༢ ལས་ ༢༢/༡༡/༢༠༡༢ ཚུན་གྱི་ནང་འཁོད་ བཙུགས་དགོཔ་དང་། བཙག་འཐུའི་ཆོས་རྒྱུགས་དེ་ཡང་ སྤྱི་ཚེས་ ༢༧-༢༨/༡༡/༢༠༡༢ ཚུན་ ལེན་ནི་ཨིན། - དྲུང་ཆེན།

ཀ- ཁྱོད་ ཐིམ་ཕུག་ལུ་སྡོད་མི་ རྣམ་རྒྱལ་ཨིནམ་བཟོ་སྟེ་ མཐོ་རིམ་ཤེས་ཚད་མཐར་འཁྱོལ་ཏེ་ མཐའ་ཟུར་གཡུས་ཚན་ཅིག་ནང་ ཕམ་གི་ཕྱག་ཞུ་སྟེ་སྡོད་ཡོད་མི་ ཁྱོད་རའི་ཆ་རོགས་བཀྲ་ཤིས་ཟེར་མི་ཅིག་ལུ་ གོང་གི་གསལ་བསྒྲགས་ནང་ཡོད་པའི་ གནད་དོན་ཚུ་ བཤད་བྱིན་ཏེ་ གཡོག་གི་ས་སྟོང་དེ་གི་དོན་ལུ་ ཞུ་ཡིག་བཙུགས་ཟེར་བའི་ གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ།

རྣམ་རྒྱལ།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

ཆ་རོགས་ བཀྲ་ཤིས་ལུ།

ཁྱོད་དང་ ཕམ་ཚུ་ སྐུ་ཁམས་ བཟང་པོ་ ཡོད་ག? ང་ ཐིམ་ཕུག་ལུ་ བདེ་ཏོག་ཏོ་ ཡོད།

ད་རེས་ ནང་སྲིད་དང་སྲོལ་འཛིན་ལྷན་ཁག་གིས་ གཡོག་གི་ ས་སྟོང་ གསལ་བསྒྲགས་ཅིག་ འབད་ཡོད། རྫོང་ཁག་ ༢༠ གི་ རྒེད་འོག་ ག་ར་ནང་ རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་ རེ་ གསར་བཙུགས་འབད་ནི་ཨིན། གཙུག་ལག་མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ཚུ་གིས་ ཞུ་ཡིག་ བཙུགས་ཆོག ཁྱོད་ཀྱི་ རྒེད་འོག་ནང་ར་ ལཱ་འབད་ཚུགསཔ་ལས་ ཕམ་གི་ ཕྱག་ཞུ་རུང་ ཚུགས།

ཞུ་ཡིག་དང་གཅིག་ཁར་ ཡིག་ཆ་ འདི་ཚུ་ དགོ།
༡. མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་ འདྲ་བཤུས།
༢. སློབ་རིམ་ ༡༠ པ་དང་ ༡༢ པ། གཙུག་ལག་མཐོ་རིམ་ མཐར་འཁྱོལ་གྱི་ ལག་ཁྱེར་དང་ སྐུགས་ཤོག
༣. ཁྲིམས་སྲུང་ཉེས་མེད་ལག་ཁྱེར།
༤. གསོ་བའི་ལག་ཁྱེར།
༥. འབྲེལ་ཡོད་ ལག་ཁྱེར་ གཞན།

ཞུ་ཡིག་འདི་ ལྷན་ཁག་གི་ མི་སྟོབས་ལས་ཚན་ནང་ སྤྱི་ཚེས་ ༡༢/༡༡/༢༠༡༢ ལས་ ༢༢/༡༡/༢༠༡༢ ཚུན་ བཙུགས་དགོ། བཙག་འཐུའི་ ཆོས་རྒྱུགས་ སྤྱི་ཚེས་ ༢༧-༢༨/༡༡/༢༠༡༢ ལུ་ ལེན་ནི་ཨིན། གོ་སྐབས་འདི་ མ་ཤོར་བར་ ཞུ་ཡིག་ བཙུགས། རོགས་རམ་ དགོ་པ་ཅིན་ ང་ལུ་ ཁ་པར་ གཏང་།

ཁྱོད་ཀྱི་ ཆ་རོགས།
རྣམ་རྒྱལ།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (རྣམ་རྒྱལ། ཐིམ་ཕུ) སྤྱི་ཚེས་ ལེན་མི་ (ཆ་རོགས་ བཀྲ་ཤིས། གཡུས་ ......) འཚམས་འདྲི།", "marks": 4}, {"point": "གསལ་བསྒྲགས་ཀྱི་ ནང་དོན་ - ནང་སྲིད་དང་སྲོལ་འཛིན་ལྷན་ཁག རྫོང་ཁག་ ༢༠ གི་ རྒེད་འོག་ག་ར་ནང་ རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་ རེ་ གསར་བཙུགས། གཙུག་ལག་མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི།", "marks": 5}, {"point": "ཡིག་ཆ་ ༥ (མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར། སློབ་རིམ་ ༡༠ / ༡༢ / ཤེས་ཚད་ ལག་ཁྱེར་དང་ སྐུགས་ཤོག ཁྲིམས་སྲུང་ཉེས་མེད། གསོ་བའི་ལག་ཁྱེར། གཞན) དང་ ཞུ་ཡིག་ བཙུགས་ས་ (མི་སྟོབས་ལས་ཚན) དུས་ཚོད་ (༡༢-༢༢/༡༡/༢༠༡༢) ཆོས་རྒྱུགས་ (༢༧-༢༨/༡༡/༢༠༡༢)།", "marks": 6}, {"point": "རྒྱུད་སྐུལ་ (ཁྱོད་ ཕམ་གི་ ཕྱག་ཞུ་རུང་ གཡོག་འདི་ རང་གི་ རྒེད་འོག་ནང་ ཡོད་ནི་ ཨིན་) མཇུག་ ཚིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF has no text layer).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-marked to the 2025 layout: 10 marks in BCSE 2012, 20 marks here (key points scaled). Advert typed from the picture in the paper (cropped as gen1-2012-vacancy.png); the picture is the reference.", "The advert is from 2012 (then Ministry of Home and Cultural Affairs, now Ministry of Home Affairs); it is kept as a letter-writing task, not as a current vacancy."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "source": {"title": "BCSE 2012 Main Examination, General category, Paper I (Dzongkha)", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/gen1-2012-vacancy.png')
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་གི་ གསལ་བསྒྲགས་འདི་ལྷག་སྟེ་ གཏང་ཡིག་དྲི་བ་༢ ལས་ ག་འབད་རུང་གཅིག་གི་ ལན་བྲིས། (སྐུགས་ ༢༠ - BCSE 2012 ནང་ སྐུགས་ ༡༠ ཨིན།)

[གསལ་བསྒྲགས་ (པར་ལུ་བལྟ)]
ནང་སྲིད་དང་སྲོལ་འཛིན་ལྷན་ཁག། གཡོག་གི་ས་སྟོང་གསལ་བསྒྲགས། (ཡིག་ཨང་ ......../༢༠༡༢)
རྫོང་ཁག་༢༠ གི་ རྒེད་འོག་ག་རའི་ནང་ རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་རེ་ གསར་བཙུགས་འབད་ནི་ཨིན། དེ་འབདཝ་ལས་ ངང་འདོད་ཡོད་མི་ གཙུག་ལག་མཐོ་རིམ་ཤེས་ཚད་ མཐར་འཁྱོལ་མི་ཚུ་གིས་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་ ལཱ་གཡོག་ཞུ་ཡིག་བཀོད་ཤོག་དང་ ཡིག་ཆ་ཚུ་ མི་སྟོབས་ལས་ཚན་ནང་ བཙུགས་གནང་།
ཡིག་ཆ་ཚང་དགོཔ། ༡- མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་འདྲ་བཤུས། ༢- སློབ་རིམ་༡༠ པ་དང་༡༢ པ་ དེ་ལས་ གཙུག་ལག་མཐོ་རིམ་ མཐར་འཁྱོལ་གྱི་ ལག་ཁྱེར་དང་སྐུགས་ཤོག ༣- ཁྲིམས་སྲུང་ཉེས་མེད་ལག་ཁྱེར། ༤- གསོ་བའི་ལག་ཁྱེར། ༥- འབྲེལ་ཡོད་ལག་ཁྱེར་གཞན་ཡང་ཡོད་པ་ཅིན།
ཞུ་ཡིག་ཚུ་ མི་སྟོབས་ལས་ཚན་ནང་ སྤྱི་ཚེས་ ༡༢/༡༡/༢༠༡༢ ལས་ ༢༢/༡༡/༢༠༡༢ ཚུན་གྱི་ནང་འཁོད་ བཙུགས་དགོཔ་དང་། བཙག་འཐུའི་ཆོས་རྒྱུགས་དེ་ཡང་ སྤྱི་ཚེས་ ༢༧-༢༨/༡༡/༢༠༡༢ ཚུན་ ལེན་ནི་ཨིན། - དྲུང་ཆེན།

ཁ- ཁྱོད་ མཐོ་རིམ་ཤེས་ཚད་མཐར་འཁྱོལ་ཏེ་ ཐིམ་ཕུག་ལུ་སྡོད་མི་ རྣམ་རྒྱལ་ཨིནམ་བཟོ་སྟེ་ གཡུས་ཁའི་ ཕམ་གཉིས་ལུ་ གོང་གི་ གསལ་བསྒྲགས་ཀྱི་ནང་དོན་ཚུ་ བཤད་བྱིན་ཏེ་ དེ་ནང་བཅའ་མར་གཏོགས་ནིའི་དོན་ལུ་ ཁག་ཆེ་བའི་ཡིག་ཆ་ཚུ་ གཡུས་ཁར་ལུས་སོ་པ་ལས་ དེ་ཚུ་འཕྲལ་མགྱོགས་ར་ བསྐྱལ་གནང་གནང་ཟེར་ ཕམ་ལུ་གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ།

རྣམ་རྒྱལ།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

ཨཔ་དང་ ཨའི་ མཆོག་ལུ།

ཁྱེད་གཉིས་ སྐུ་ཁམས་ བཟང་པོ་ ཡོད་ག? ང་ ཐིམ་ཕུག་ལུ་ བདེ་ཏོག་ཏོ་ ཡོད།

ད་རེས་ ནང་སྲིད་དང་སྲོལ་འཛིན་ལྷན་ཁག་གིས་ རྫོང་ཁག་ ༢༠ གི་ རྒེད་འོག་ ག་ར་ནང་ རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་ གསར་བཙུགས་འབད་ནིའི་ གསལ་བསྒྲགས་ཅིག་ འབད་ཡོད། ང་ཡང་ ཞུ་ཡིག་ བཙུགས་ནི་ཨིན། ཞུ་ཡིག་འདི་ སྤྱི་ཚེས་ ༢༢/༡༡/༢༠༡༢ མ་ཚུན་ བཙུགས་དགོ། ཆོས་རྒྱུགས་ སྤྱི་ཚེས་ ༢༧-༢༨/༡༡/༢༠༡༢ ལུ་ཨིན།

ཨིན་རུང་ ཁག་ཆེ་བའི་ ཡིག་ཆ་ཚུ་ གཡུས་ཁར་ ལུས་སོ་ཡོད། ང་གི་ སྒམ་ནང་ ཡོད་པའི་ ༡. མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར། ༢. སློབ་རིམ་ ༡༠ པ་དང་ ༡༢ པའི་ ལག་ཁྱེར་དང་ སྐུགས་ཤོག ༣. ཁྲིམས་སྲུང་ཉེས་མེད་ལག་ཁྱེར། ༤. གསོ་བའི་ལག་ཁྱེར་ ཚུ་ ཐིམ་ཕུག་ལུ་ འོང་མི་ བཱས་ ཡང་ན་ ཉེ་འབྲེལ་ཅིག་གི་ ལག་ལུ་ འཕྲལ་མགྱོགས་ར་ བསྐྱལ་གནང་། དུས་ཚོད་ཁར་ མ་ལྷོད་པ་ཅིན་ ང་ ཆོས་རྒྱུགས་ནང་ བཅའ་མར་ གཏོགས་ མི་ཚུགས།

ཁྱེད་ཀྱི་ བུ།
རྣམ་རྒྱལ།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (རྣམ་རྒྱལ། ཐིམ་ཕུ) སྤྱི་ཚེས་ ལེན་མི་ (ཨཔ་ཨའི) ཞེ་ས་དང་ འཚམས་འདྲི།", "marks": 4}, {"point": "གསལ་བསྒྲགས་ཀྱི་ ནང་དོན་ ཐུང་ཀུ་ - རྒེད་འོག་བདག་སྐྱོང་འགོ་དཔོན་གྱི་ ས་སྟོང་། ཞུ་ཡིག་ བཙུགས་ཚར་དགོ་པའི་ དུས་ཚོད་ (༢༢/༡༡/༢༠༡༢) དང་ ཆོས་རྒྱུགས།", "marks": 5}, {"point": "དགོས་མཁོ་ཡོད་པའི་ ཡིག་ཆ་ ཁ་གསལ་ (མི་ཁུངས་ངོ་སྤྲོད་ལག་ཁྱེར། སློབ་རིམ་ ༡༠ / ༡༢ གི་ སྐུགས་ཤོག ཁྲིམས་སྲུང་ཉེས་མེད། གསོ་བའི་ལག་ཁྱེར) ག་ཏེ་ བཞག་ཡོད་ག་ དང་ བསྐྱལ་ཐངས་ (སྣུམ་འཁོར་ / ཡིག་སྒམ) འཕྲལ་མགྱོགས།", "marks": 7}, {"point": "ཞུ་བ་ ཞེ་ས་ཅན་ མཇུག་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF has no text layer).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-marked to the 2025 layout: 10 marks in BCSE 2012, 20 marks here (key points scaled). Advert typed from the picture in the paper (cropped as gen1-2012-vacancy.png); the picture is the reference."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "source": {"title": "BCSE 2012 Main Examination, General category, Paper I (Dzongkha)", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/gen1-2012-vacancy.png')
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ དབྱིན་སྐད་ནང་ཡོད་པའི་ ཀུན་གསལ་གསར་ཤོག་གི་ གནས་ཚུལ་འདི་ དོན་དག་ཚངམ་འབད་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

A pilgrimage for the youth

A group of 98 students from the Gaeddu College of Business Studies left for a two week long in-country pilgrimage yesterday.

The College''s Dharma Practice Association with 181 members was initiated by final year students Kinley Rabgay and Drubchen Lepcha in December 2009 to engage youth in dharma practice.
The pilgrimage to Haa, Paro, Thimphu and Punakha is coordinated by the Tsula Lopen, Samten Dorji of Zhung Dratshang.

"The main aim of organizing such a tour is to engage youth in religious events because people are not aware of the holy sites in our country," the Tsula Lopen said. "Many instead go out of country for pilgrimage spending lots of money."

The pilgrimage is supported by the college, Zhung Dratshang, Tsula Lopen Samten Dorji, Jinseg Tshogpa, Tala Hydropower Project and the Bank of Bhutan.', 'ལན་གྱི་དཔེ།

ན་གཞོན་གྱི་དོན་ལུ་ གནས་སྐོར།

དགེ་འདུ་ཚོང་རིག་མཐོ་རིམ་སློབ་གྲྭ་གི་ སློབ་ཕྲུག་ ༩༨ ཁ་ཙ་ རྒྱལ་ཁབ་ནང་འཁོད་ལུ་ བདུན་ཕྲག་ ༢ གི་ གནས་སྐོར་ལུ་ འགྱོ་ཡི།

སློབ་གྲྭའི་ འཐུས་མི་ ༡༨༡ ཡོད་པའི་ ཆོས་ཀྱི་ ཉམས་ལེན་ ཚོགས་པ་འདི་ ན་གཞོན་ཚུ་ ཆོས་ཀྱི་ ཉམས་ལེན་ནང་ བཅའ་མར་གཏོགས་བཅུག་ནིའི་དོན་ལུ་ སྤྱི་ལོ་ ༢༠༠༩ ཟླ་ ༡༢ པ་ལུ་ མཐའ་མཇུག་ལོ་རིམ་གྱི་ སློབ་ཕྲུག་ ཀུན་ལེགས་རབ་རྒྱས་དང་ སྒྲུབ་ཆེན་ལེབ་ཅ་གིས་ འགོ་བཙུགས་ཡི། ཧཱ་ སྤ་རོ་ ཐིམ་ཕུ་ དང་ སྤུ་ན་ཁ་ལུ་ འགྱོ་མི་ གནས་སྐོར་འདི་ གཞུང་གྲྭ་ཚང་གི་ རྩ་ལ་སློབ་དཔོན་ བསམ་གཏན་རྡོ་རྗེ་གིས་ འགོ་འདྲེན་འཐབ་ཨིན།

"གནས་སྐོར་ འདི་བཟུམ་ འཚོགས་པའི་ དམིགས་ཡུལ་ གཙོ་བོ་འདི་ ང་བཅས་རའི་ རྒྱལ་ཁབ་ནང་གི་ གནས་ཆེན་ཚུ་ མི་ཚུ་གིས་ མ་ཤེསཔ་ལས་ ན་གཞོན་ཚུ་ ཆོས་ཀྱི་ ལཱ་ནང་ བཅའ་མར་གཏོགས་བཅུག་ནི་ཨིན།" ཟེར་ རྩ་ལ་སློབ་དཔོན་གྱིས་ གསུངས་ཡི། "མི་ ལེ་ཤ་ཅིག་ དངུལ་ ལེ་ཤ་ ཟད་བཏང་སྟེ་ ཕྱི་རྒྱལ་ལུ་ གནས་སྐོར་ འགྱོཝ་ཨིན།"

གནས་སྐོར་འདི་ལུ་ སློབ་གྲྭ། གཞུང་གྲྭ་ཚང་། རྩ་ལ་སློབ་དཔོན་ བསམ་གཏན་རྡོ་རྗེ། སྦྱིན་སྲེག་ཚོགས་པ། ཏ་ལ་ཆུ་གློག་ལས་འགུལ་ དང་ འབྲུག་རྒྱལ་ཡོངས་དངུལ་ཁང་ ཚུ་གིས་ རྒྱབ་སྐྱོར་འབད་དོ་ཡོད།', null, '[{"point": "མགོ་མིང་དང་ དོན་ཚན་ ༡ - ན་གཞོན་གྱི་ གནས་སྐོར། དགེ་འདུ་ཚོང་རིག་མཐོ་རིམ་སློབ་གྲྭ་ལས་ སློབ་ཕྲུག་ ༩༨ ཁ་ཙ་ རྒྱལ་ཁབ་ནང་ བདུན་ཕྲག་ ༢ གི་ གནས་སྐོར་ལུ་ འགྱོ་ཡི།", "marks": 3}, {"point": "དོན་ཚན་ ༢ - ཆོས་ཀྱི་ ཉམས་ལེན་ ཚོགས་པ་ (འཐུས་མི་ ༡༨༡) སྤྱི་ལོ་ ༢༠༠༩ ཟླ་ ༡༢ པ་ལུ་ ཀུན་ལེགས་རབ་རྒྱས་དང་ སྒྲུབ་ཆེན་ལེབ་ཅ་གིས་ འགོ་བཙུགས། ཧཱ་ སྤ་རོ་ ཐིམ་ཕུ་ སྤུ་ན་ཁ། གཞུང་གྲྭ་ཚང་གི་ རྩ་ལ་སློབ་དཔོན་ བསམ་གཏན་རྡོ་རྗེ།", "marks": 5}, {"point": "དོན་ཚན་ ༣ - དམིགས་ཡུལ་ - ན་གཞོན་ ཆོས་ཀྱི་ ལཱ་ནང་ བཅའ་མར་གཏོགས། རང་རྒྱལ་གྱི་ གནས་ མ་ཤེས། མི་ ལེ་ཤ་ དངུལ་ ཟད་དེ་ ཕྱི་རྒྱལ་ལུ་ གནས་སྐོར།", "marks": 4}, {"point": "དོན་ཚན་ ༤ - རྒྱབ་སྐྱོར་ - སློབ་གྲྭ། གཞུང་གྲྭ་ཚང་། རྩ་ལ་སློབ་དཔོན། སྦྱིན་སྲེག་ཚོགས་པ། ཏ་ལ་ཆུ་གློག་ ལས་འགུལ། འབྲུག་རྒྱལ་ཡོངས་དངུལ་ཁང་།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF has no text layer).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "English text typed from the scan (Kuensel, by Yeshey Dema; photo caption left out). A past news report used as a translation text, not current fact."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "source": {"title": "BCSE 2012 Main Examination, General category, Paper I (Dzongkha)", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས།

ཁ- ཁྲོམ་ཁ་ཚུ་ནང་ བདུན་ཕྲག་རེ་ལུ་ ཉིནམ་གཅིག་ སྣུམ་འཁོར་ འགྲོ་འགྲུལ་འབད་མ་ཆོག་པའི་ (སྣུམ་འཁོར་མེད་པའི་ཉིནམ) ལམ་ལུགས་ཅིག་ བཟོ་དགོ། ཟེར་བའི་གནད་དོན་འདི་ལུ་ ཁྱོད་ཀྱི་ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་དང་ ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - ཆ་རྐྱེན་ཅན་གྱི་ རྒྱབ་སྐྱོར)

མགོ་བཙུགས། ཁྲོམ་ཁ་ཚུ་ནང་ སྣུམ་འཁོར་ ལོ་ལྟར་ མང་སུ་འགྱོ་དོ་ཡོདཔ་ལས་ ལམ་ཁར་ འགག་ནི་དང་ རླུང་ བཙོག་པ་ ཡར་འཕར་འགྱོ་དོ། བདུན་ཕྲག་རེ་ལུ་ ཉིནམ་ཅིག་ སྣུམ་འཁོར་མེད་པའི་ ཉིནམ་ བཟོ་ནི་ལུ་ ང་གིས་ ཆ་རྐྱེན་ཅན་གྱི་ རྒྱབ་སྐྱོར་ འབདཝ་ཨིན།

སྒྲུབ་བྱེད།
༡. ཁོར་ཡུག - རླུང་ བཙོག་པ་དང་ སྒྲ་ ཉུང་སུ་འགྱོཝ་ཨིན། ཁོར་ཡུག་ ཉམས་སྲུང་ འབྲུག་གི་ ལྟ་བ་དང་ མཐུན།
༢. དཔལ་འབྱོར - སྣུམ་ ཕྱི་རྒྱལ་ལས་ ཉོཝ་ལས་ སྣུམ་ སྲི་ཞུ་ འབད་བ་ཅིན་ ཕྱི་དངུལ་ སྲི་ཞུ་ འབདཝ་ཨིན།
༣. བདེ་ཐང - མི་ཚུ་ གོམ་འགྲོས་དང་ རྐང་འཁོར་ ལག་ལེན་འཐབ་སྟེ་ ལུས་སྦྱོང་ འབདཝ་ཨིན།
༤. ཉེན་སྲུང - ལམ་ཁར་ ཨ་ལོ་དང་ རྒན་རྒས་ཚུ་ལུ་ ཉེན་ཁ་ ཉུང་།

དཀའ་ངལ་དང་ ཐབས་ཤེས། ཚོང་པ་ཚུ་གི་ ཚོང་ ཆག་ནི་དང་ ན་ཚ་ཅན་ཚུ་ལུ་ དཀའ་ངལ་ འབྱུང་ཚུགས། དེ་འབདཝ་ལས་ ཉིནམ་འདི་ ཁྲོམ་གྱི་ ལྟེ་བ་ རྐྱངམ་ཅིག་ནང་ བཟོ་ནི། ན་ཚ་ཁང་དང་ མེ་སྲུང་ ཉེན་སྲུང་གི་ སྣུམ་འཁོར་ལུ་ ཆོག་ཐམ་ བྱིན་ནི། མི་མང་གི་ བཱས་ ལེ་ཤ་ བཏང་ནི། ཟླཝ་རེ་ལུ་ ཉིནམ་ཅིག་ལས་ འགོ་བཙུགས་ནི།

མཇུག་བསྡུ། ཐབས་ཤེས་དང་བཅས་ ལག་ལེན་འཐབ་པ་ཅིན་ སྣུམ་འཁོར་མེད་པའི་ ཉིནམ་འདི་ ཁྲོམ་དང་ མི་སེར་ ག་ར་ལུ་ ཕན་ཐོགས་ཡོད། (རྒྱབ་འགལ་ ཕྱོགས་ བྲིས་རུང་ སྒྲུབ་བྱེད་ ཚུལ་མཐུན་ ཡོད་པ་ཅིན་ སྐུགས་ ཚང་བྱིན།)', null, '[{"point": "མགོ་བཙུགས། སྣུམ་འཁོར་མེད་པའི་ ཉིནམ་ཟེར་མི་ ངོ་སྤྲོད་དང་ རང་གི་ ལྟ་བ་ (རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ) གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "རྒྱབ་སྐྱོར་གྱི་ སྒྲུབ་བྱེད་ - རླུང་ བཙོག་པ་ ཉུང་། སྣུམ་ (ཕྱི་རྒྱལ་ལས་ ཉོ་མི) སྲི་ཞུ། ལུས་སྦྱོང་ (གོམ་འགྲོས་ བཞུར་རྒྱུག) ། ལམ་ཁར་ ཉེན་ཁ་ ཉུང་། ཁྲོམ་ ཞི་བདེ།", "marks": 10}, {"point": "ལྡོག་ཕྱོགས་ / དཀའ་ངལ་ - ཚོང་པ་ཚུ་གི་ ཚོང་ ཆག། ན་ཚ་ / རྒན་རྒས་ / འཕྲལ་མགྱོགས་ དགོས་མཁོ། ཐབས་ཤེས་ - ཟླཝ་རེ་ལུ་ ཉིནམ་ཅིག ཁྲོམ་གྱི་ ཆ་ཤས་ཅིག ཤེས་བྱ་ ཡོད་པའི་ སྣུམ་འཁོར་ (ན་ཚ་ཁང་ མེ་སྲུང) ལུ་ ཆོག་ཐམ།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces 2012 essay ཁ (Thimphu''s weekly vehicle-free ''Pedestrian Day'', which was cut back in Dec 2012 and later lifted - out of date). Sources: https://www.downtoearth.org.in/environment/tuesdays-are-pedestrians-day-out-in-bhutan-38387 ; https://www.bbs.bt/news/?p=30046"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་སྒྲུང་འདི་ལྷག་ཞིནམ་ལས་ སྒྲུང་གི་ ས་གནས་དང་ སྒྲུང་རྩེདཔ་ རྙོགས་གཞི་ ཞི་ཐབས་ བརྗོད་དོན་ཚུ་ ཚུདཔ་འབད་ བཅུད་དོན་ ཚིག་འབྲུ་༡༥༠ ལས་ མ་མངམ་ཅིག་ནང་ བསྡུས་ཏེ་བྲིས།

༉ སྔོན་མར་ མཚོ་ཆུང་ཀུ་ཅིག་གི་ནང་ རུས་སྦལ་ཅིག་དང་ ངང་པ་གཉིས་ ཆ་རོགས་ མཐུན་ཏོག་ཏོ་འབད་ སྡོད་ཡོདཔ་མས། རུས་སྦལ་དེ་ ཁ་ཤུགས་ཅན་ཅིག་ཨིནམ་ལས་ ཉིནམ་ཧྲིལ་བུ་ ཁ་སླབ་སྟེ་ར་ སྡོད་ཨིན་ནུག།

ལོ་ཅིག་ ཆར་པ་ མ་རྐྱབ་པར་ ཐན་པ་བྱུང་སྟེ་ མཚོ་འདི་ སྐམ་འགྱོ་ནི་ཉེཝ་ད་ ངང་པ་གཉིས་ཀྱིས་ ང་བཅས་ ཐག་རིང་སར་ཡོད་པའི་ མཚོ་སྦོམ་ཅིག་ལུ་ འཕུར་འགྱོ་ནི་ཨིན་ ཟེར་ སླབ་ནུག། རུས་སྦལ་གྱིས་ ང་ འཕུར་མ་ཤེསཔ་ལས་ ང་ཡང་ ཁྲིད་འགྱོ་གནང་ ཟེར་ ཞུ་ནུག།

ངང་པ་གཉིས་ཀྱིས་ ཐབས་ཤེས་ཅིག་ མནོ་སྟེ་ ཤིང་ཆ་ཅིག་ འབག་འོང་ཞིནམ་ལས་ ང་བཅས་ཀྱིས་ ཤིང་ཆ་གི་ མཐའ་གཉིས་ ཁ་ལུ་ བཟུང་ནི། ཁྱོད་ཀྱིས་ བར་ན་ སོ་གིས་ དམ་ཏོང་ཏོ་ བཟུང་། ཨིན་རུང་ ལམ་ཁར་ ཁ་ཕྱེ་སྟེ་ ཚིག་ཅིག་ཡང་ མ་སླབ་ ཟེར་ བཀོད་རྒྱ་བྱིན་ནུག། རུས་སྦལ་གྱིས་ ཁས་བླངས་ནུག།

ངང་པ་གཉིས་ཀྱིས་ རུས་སྦལ་ ཁྲིད་དེ་ གཡུས་ཚན་ཅིག་གི་ ལྟག་ཁར་ འཕུར་འགྱོཝ་ད་ གཡུས་ཁའི་ ཨ་ལོ་ཚུ་གིས་ མཐོང་སྟེ་ ལྟ་ ངང་པ་གཉིས་ཀྱིས་ རུས་སྦལ་ ཁྲིད་འགྱོ་དོ་ ཟེར་ གད་མོ་ བགད་ནུག། རུས་སྦལ་ ཁོང་ཁྲོ་ལངས་ཏེ་ ཁྱེད་ཚུ་ལུ་ ག་ཅི་ལཱ་ཡོདཔ་ ཟེར་ སླབ་ནི་ལུ་ ཁ་ཕྱེཝ་ཅིག་ ཤིང་ཆ་ ཁ་ལས་ཤོར་ཏེ་ ས་ཁར་ བུད་དེ་ ཤི་སོ་ནུག།

ངང་པ་གཉིས་ཀྱིས་ ཆ་རོགས་ཀྱིས་ ཁ་ ཚོད་འཛིན་འབད་མ་ཚུགསཔ་ལས་ ཚེ་སྲོག་ ཤོར་སོ་ཡི་ ཟེར་ སེམས་སྡུག་ཐོག་ལས་ མཚོ་སྦོམ་དེ་ལུ་ འཕུར་སོ་ནུག། དེ་འབདཝ་ལས་ ཁ་ ཚོད་འཛིན་འབད་ཚུགས་མི་ལུ་ ཉེན་ཁ་ ཉུང་ཟེར་ སླབ་ཨིན།', 'ལན་གྱི་དཔེ།

མཚོ་ཆུང་ཀུ་ཅིག་ནང་ ཁ་ཤུགས་ཅན་གྱི་ རུས་སྦལ་ཅིག་དང་ ངང་པ་ གཉིས་ ཆ་རོགས་ མཐུན་ཏོག་ཏོ་འབད་ སྡོད་ཡོདཔ་ཨིན། ཐན་པ་ བྱུང་སྟེ་ མཚོ་ སྐམ་ནི་ ཉེཝ་ད་ ངང་པ་ཚུ་ མཚོ་སྦོམ་ཅིག་ལུ་ འཕུར་འགྱོ་ནི་ ཐག་བཅད་ཡི། རུས་སྦལ་གྱིས་ ཁྲིད་འགྱོ་གནང་ ཟེར་ ཞུཝ་ད་ ངང་པ་ཚུ་གིས་ ཤིང་ཆ་ཅིག་གི་ མཐའ་ གཉིས་ བཟུང་ཞིནམ་ལས་ རུས་སྦལ་གྱིས་ བར་ན་ སོ་གིས་ བཟུང་ཞིནམ་ལས་ ལམ་ཁར་ ཁ་ མ་ཕྱེ་ ཟེར་ བཀོད་རྒྱ་ བྱིན་ཡི། གཡུས་ཚན་ཅིག་གི་ ལྟག་ཁར་ ཨ་ལོ་ཚུ་གིས་ མཐོང་སྟེ་ བགད་པའི་ སྐབས་ རུས་སྦལ་ ཁོང་ཁྲོ་ལངས་ཏེ་ ལན་ སླབ་ནི་ལུ་ ཁ་ཕྱེཝ་ཅིག་ ས་ཁར་ བུད་དེ་ ཤི་སོ་ཡི། ཁ་ ཚོད་འཛིན་ མ་ཚུགས་པ་ཅིན་ ཉེན་ཁ་ འབྱུང་ཟེར་ སྒྲུང་འདི་གིས་ སྟོནམ་ཨིན།', null, '[{"point": "ས་གནས་དང་ སྒྲུང་རྩེདཔ་ - མཚོ་ཆུང་ཀུ་ཅིག རུས་སྦལ་ (ཁ་ཤུགས་ཅན) དང་ ངང་པ་ གཉིས།", "marks": 2}, {"point": "རྙོགས་གཞི་ - ཐན་པ་བྱུང་སྟེ་ མཚོ་ སྐམ་ནི་ཉེ། རུས་སྦལ་ འཕུར་ མ་ཤེས།", "marks": 2}, {"point": "ཞི་ཐབས་ - ཤིང་ཆ་ སོ་གིས་ བཟུང་ ཁ་ མ་ཕྱེ་ ཟེར་ བཀོད་རྒྱ། ཨ་ལོ་ཚུ་གིས་ བགད་དེ་ རུས་སྦལ་ ཁོང་ཁྲོ་ལངས་ ཁ་ཕྱེ་ བུད་དེ་ ཤི།", "marks": 4}, {"point": "བརྗོད་དོན་ - ཁ་ ཚོད་འཛིན། ཚིག་འབྲུ་ ༡༥༠ ནང་ རང་གི་ ཚིག་ཐོག་ལས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 précis (a classical Buddhist story about a sinful monk): several words could not be read with certainty from the scan. New story: the talkative tortoise and the two geese (a well-known Jataka tale), retold by Claude. Words: རུས་སྦལ (tortoise), ངང་པ (goose)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ཀ་དང་ཁ་ གཉིས་ཆ་རའི་ལན་ ཆ་ཚང་འབྲི་དགོ།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ རྗོད་ཚིག་རེ་ནང་ རྫོང་ཁ་མ་དགཔ་ ༢ རེ་ཡོད་མི་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ རྗོད་ཚིག་དག་ཏོག་ཏོ་འབད་བྲིས། (སྐུགས་ ༥)
༡- ཕམ་ཚུ་གིས་ ཨ་ལོ་ཚུ་ལུ་ ཤེས་རིགས་ཡོན་ཏན་ སྦྱང་བཅུགས་དགོ།
༢- ང་བཅས་ཀྱིས་ རྒྱལ་ཁབ་གྱི་ ཁོར་ཡུག་ ཉམས་སྲུངས་འབད་དགོ།
༣- སློབ་དཔོན་ ཡིག་ཚང་ནང་ སྡོད་དེ་ ཞལ་ལག་ ཟ་དོ།
༤- ཆ་རོགས་གྱིས་ ང་ལུ་ དཔེ་དེབ་ཅིག་ བྱིན་ཡི། ང་ཀྱིས་ དཔེ་དེབ་འདི་ ལྷག་ཡི།
༥- ད་རིས་ ང་ ཨོ་ཕིསི་ལུ་ ལེཊ་ ལྷོད་ཡི།
ཁ༽ ཡི་གུའི་སྦྱོར་བ། འོག་ལུ་ ཨང་གྲངས་བཀོད་ཡོད་པའི་ ས་སྟོང་ནང་ ཕྲད་དང་རྣམ་དབྱེ་ཚུ་ ག་འདི་འོས་འབབ་འདུག་ག་ ཐིག་སྒྲོམ་ནང་ལས་ གདམ་ཁ་རྐྱབ་སྟེ་ ས་སྟོང་སུབས། (སྐུགས་ ༥)
[ ལུ་   ཀྱིས་   གྱི་   སྟེ་   གི་   ཏེ་   དང་   ལས་   ཀྱི་   གྱིས་ ]
འབྲུག་ (༡) རྒྱལ་ཡོངས་སྐད་ཡིག་འདི་ རྫོང་ཁ་ཨིན། རྫོང་ཁ་འདི་ ཆོས་སྐད་ (༢) གཞི་རྟེན་ལས་ ཡར་འཕེལ་འགྱོ་ཡོདཔ་ཨིན། ང་བཅས་ (༣) ཉིན་བསར་ ཁ་སླབ་ (༤) ཡིག་ཐོག་ གཉིས་ཆ་ར་ནང་ རྫོང་ཁ་ ལག་ལེན་འཐབ་ (༥) ཡར་དྲག་གཏང་དགོ། སློབ་གྲྭ་ཚུ་ནང་ སློབ་དཔོན་ (༦) སློབ་ཕྲུག་ཚུ་ (༧) རྫོང་ཁ་ ལེགས་ཤོམ་འབད་ སློབ་སྟོན་འབདཝ་ཨིན། ཁྲོམ་ (༨) ཡིག་བྱང་ཚུ་ཡང་ རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ (༩) བྱིན་མི་ ཡིག་སྦྱོར་གྱི་ ལམ་སྟོན་དང་ བསྟུན་ (༡༠) བྲི་དགོ།', 'ལན།

ཀ༽
༡- ཕམ་ཚུ་གིས་ ཨ་ལོ་ཚུ་ལུ་ ཤེས་རིག་ཡོན་ཏན་ སྦྱང་བཅུག་དགོ།
༢- ང་བཅས་ཀྱིས་ རྒྱལ་ཁབ་ཀྱི་ ཁོར་ཡུག་ ཉམས་སྲུང་འབད་དགོ།
༣- སློབ་དཔོན་ ཡིག་ཚང་ནང་ བཞུགས་ཏེ་ ཞལ་ལག་ བཞེས་དོ།
༤- ཆ་རོགས་ཀྱིས་ ང་ལུ་ དཔེ་དེབ་ཅིག་ བྱིན་ཡི། ང་གིས་ དཔེ་དེབ་འདི་ ལྷག་ཡི།
༥- ད་རིས་ ང་ ཡིག་ཚང་ལུ་ ཕྱི་སྟེ་ ལྷོད་ཡི།

ཁ༽ (༡) གི (༢) ཀྱི (༣) ཀྱིས (༤) དང (༥) སྟེ (༦) གྱིས (༧) ལུ (༨) གྱི (༩) ལས (༡༠) ཏེ
(རྒྱུ་མཚན - ༡ འབྲུག་ - ག་ཡིག་མཐའ་ལུ་ གི། ༢ ཆོས་སྐད་ - ད་ཡིག་མཐའ་ལུ་ ཀྱི། ༣ ང་བཅས་ - ས་ཡིག་མཐའ་ལུ་ ཀྱིས (བྱེད་སྒྲ)། ༥ འཐབ་ - བ་ཡིག་མཐའ་ལུ་ སྟེ། ༦ སློབ་དཔོན་ - ན་ཡིག་མཐའ་ལུ་ གྱིས། ༨ ཁྲོམ་ - མ་ཡིག་མཐའ་ལུ་ གྱི། ༡༠ བསྟུན་ - ན་ཡིག་མཐའ་ལུ་ ཏེ།)', null, '[{"point": "ཀ༽ ༡ - ཤེས་རིགས → ཤེས་རིག། བཅུགས → བཅུག", "marks": 1}, {"point": "ཀ༽ ༢ - རྒྱལ་ཁབ་གྱི → རྒྱལ་ཁབ་ཀྱི (བ་ཡིག་མཐའ)། ཉམས་སྲུངས → ཉམས་སྲུང", "marks": 1}, {"point": "ཀ༽ ༣ - སྡོད་དེ → བཞུགས་ཏེ། ཟ་དོ → བཞེས་དོ / མཆོད་དོ (སློབ་དཔོན་ལུ་ ཞེ་ས)", "marks": 1}, {"point": "ཀ༽ ༤ - ཆ་རོགས་གྱིས → ཆ་རོགས་ཀྱིས (ས་ཡིག་མཐའ)། ང་ཀྱིས → ང་གིས (ང་ཡིག་མཐའ)", "marks": 1}, {"point": "ཀ༽ ༥ - ཨོ་ཕིསི → ཡིག་ཚང། ལེཊ → ཕྱི་སྟེ / འགྱངས་ཏེ (ཕྱི་སྐད་ཀྱི་ ཚིག་ མ་བཙུགས)", "marks": 1}, {"point": "ཁ༽ (༡) གི (༢) ཀྱི (༣) ཀྱིས (༤) དང (༥) སྟེ (༦) གྱིས (༧) ལུ (༨) གྱི (༩) ལས (༡༠) ཏེ - ༠.༥ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces all of 2012 Q4: the printed sentences had no single clear pair of errors and several words of the ཁ༽ passage could not be read with certainty from the scan. Particle rules: The Grammar of Dzongkha p. 103 (genitive) and p. 169 (ergative): after ན མ ར ལ གྱི/གྱིས; after ག ང གི/གིས; after ད བ ས ཀྱི/ཀྱིས. Honorific speech p. 399."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ།

༉ ལམ་སྲོལ་ཟེར་མི་འདི་ མི་སྡེ་ཅིག་གི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། རྒྱལ་ཁབ་རེ་རེ་ལུ་ སོ་སོའི་ ལམ་སྲོལ་ཡོདཔ་ལས་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་དེའི་ ངོ་རྟགས་ཨིན།

འབྲུག་ནང་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། རྫོང་ཁག་ཚུ་ནང་ ཚེས་བཅུ་ འཚོགས་ནི། ཁང་བཟོ་ནང་ འབྲུག་གི་ བཟོ་རིག་ ལག་ལེན་འཐབ་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ཚུ་ ལམ་སྲོལ་གྱི་ དཔེ་ཨིན། ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན།

ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ཚུ་ནང་ གཡུས་ཁའི་ མི་ག་ར་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཕན་ཚུན་ རོགས་རམ་འབདཝ་ཨིན། དེ་མ་ཚད་ ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པའི་ ལམ་སྲོལ་གྱི་ དངོས་པོ་ཚུ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཀྱི་ འབྱུང་ཁུངས་ཅིག་ཡང་ཨིན།

ཨིན་རུང་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ཅིག་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའ་ཞིནམ་ལས་ རང་གི་ ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།

རྒྱལ་ཁབ་ཅིག་ལུ་ ལམ་སྲོལ་ མེད་པ་ཅིན་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ག་ར་གིས་ རང་གི་ ལམ་སྲོལ་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་དང་ གོང་འཕེལ་ གཏང་དགོ།

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (༥x༣=༡༥)
༡- ལམ་སྲོལ་ཟེར་མི་འདི་ ག་ཅི་ཨིན་ན? ཡིག་རྒྱུགས་ནང་ལས་ འབྲུག་གི་ ལམ་སྲོལ་གྱི་ དཔེ་ ༣ བཀོད།', 'ལམ་སྲོལ་ཟེར་མི་འདི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། དཔེར་ན་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། ཚེས་བཅུ་ འཚོགས་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག', null, '[{"point": "ལམ་སྲོལ - ཕ་མེས་ལས་ མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ དུས་ཆེན་ སྤྱོད་ལམ (༡.༥)། དཔེ་ ༣ - གོ་/ཀི་ར། ཚེས་བཅུ། འབྲུག་གི་ བཟོ་རིག ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག - གང་རུང་ ༣ (༠.༥ རེ)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 comprehension (a passage on traditions and craftsmen''s skill): several words could not be read with certainty from the scan. New passage on the same theme, written by Claude; questions modelled on the printed ones."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2012r2-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ།

༉ ལམ་སྲོལ་ཟེར་མི་འདི་ མི་སྡེ་ཅིག་གི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། རྒྱལ་ཁབ་རེ་རེ་ལུ་ སོ་སོའི་ ལམ་སྲོལ་ཡོདཔ་ལས་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་དེའི་ ངོ་རྟགས་ཨིན།

འབྲུག་ནང་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། རྫོང་ཁག་ཚུ་ནང་ ཚེས་བཅུ་ འཚོགས་ནི། ཁང་བཟོ་ནང་ འབྲུག་གི་ བཟོ་རིག་ ལག་ལེན་འཐབ་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ཚུ་ ལམ་སྲོལ་གྱི་ དཔེ་ཨིན། ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན།

ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ཚུ་ནང་ གཡུས་ཁའི་ མི་ག་ར་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཕན་ཚུན་ རོགས་རམ་འབདཝ་ཨིན། དེ་མ་ཚད་ ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པའི་ ལམ་སྲོལ་གྱི་ དངོས་པོ་ཚུ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཀྱི་ འབྱུང་ཁུངས་ཅིག་ཡང་ཨིན།

ཨིན་རུང་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ཅིག་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའ་ཞིནམ་ལས་ རང་གི་ ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།

རྒྱལ་ཁབ་ཅིག་ལུ་ ལམ་སྲོལ་ མེད་པ་ཅིན་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ག་ར་གིས་ རང་གི་ ལམ་སྲོལ་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་དང་ གོང་འཕེལ་ གཏང་དགོ།

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (༥x༣=༡༥)
༢- བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ག་ཅི་ར་འབྱུང་ཨིནམ་འབད་ བཀོད་ནུག་གོ?', 'ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན་ ཟེར་ བཀོད་ནུག།', null, '[{"point": "བཟོ་རིག་པའི་ རིག་རྩལ་ (ཐགཔ། ཤིང་བཟོ། ལྷ་བྲིས) ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན (༣)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 comprehension (a passage on traditions and craftsmen''s skill): several words could not be read with certainty from the scan. New passage on the same theme, written by Claude; questions modelled on the printed ones."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2012r2-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ།

༉ ལམ་སྲོལ་ཟེར་མི་འདི་ མི་སྡེ་ཅིག་གི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། རྒྱལ་ཁབ་རེ་རེ་ལུ་ སོ་སོའི་ ལམ་སྲོལ་ཡོདཔ་ལས་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་དེའི་ ངོ་རྟགས་ཨིན།

འབྲུག་ནང་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། རྫོང་ཁག་ཚུ་ནང་ ཚེས་བཅུ་ འཚོགས་ནི། ཁང་བཟོ་ནང་ འབྲུག་གི་ བཟོ་རིག་ ལག་ལེན་འཐབ་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ཚུ་ ལམ་སྲོལ་གྱི་ དཔེ་ཨིན། ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན།

ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ཚུ་ནང་ གཡུས་ཁའི་ མི་ག་ར་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཕན་ཚུན་ རོགས་རམ་འབདཝ་ཨིན། དེ་མ་ཚད་ ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པའི་ ལམ་སྲོལ་གྱི་ དངོས་པོ་ཚུ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཀྱི་ འབྱུང་ཁུངས་ཅིག་ཡང་ཨིན།

ཨིན་རུང་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ཅིག་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའ་ཞིནམ་ལས་ རང་གི་ ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།

རྒྱལ་ཁབ་ཅིག་ལུ་ ལམ་སྲོལ་ མེད་པ་ཅིན་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ག་ར་གིས་ རང་གི་ ལམ་སྲོལ་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་དང་ གོང་འཕེལ་ གཏང་དགོ།

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (༥x༣=༡༥)
༣- ལམ་སྲོལ་འདི་ མི་སྡེ་དང་ དཔལ་འབྱོར་ལུ་ ཕན་ཐོགས་ ག་དེ་སྦེ་ར་ཡོདཔ་སྨོ?', 'ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ནང་ མི་ག་ར་ འཛོམས་ཏེ་ རོགས་རམ་འབདཝ་ཨིན། ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཡང་ འབྱུངམ་ཨིན།', null, '[{"point": "མི་སྡེ - མཐུན་ལམ་དང་ གཅིག་མཐུན། དུས་ཆེན་ནང་ འཛོམས་ཏེ་ རོགས་རམ (༡.༥)། དཔལ་འབྱོར - ཐགཔ་ དཀར་ཆ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་ འོང་འབབ (༡.༥)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 comprehension (a passage on traditions and craftsmen''s skill): several words could not be read with certainty from the scan. New passage on the same theme, written by Claude; questions modelled on the printed ones."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2012r2-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ།

༉ ལམ་སྲོལ་ཟེར་མི་འདི་ མི་སྡེ་ཅིག་གི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། རྒྱལ་ཁབ་རེ་རེ་ལུ་ སོ་སོའི་ ལམ་སྲོལ་ཡོདཔ་ལས་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་དེའི་ ངོ་རྟགས་ཨིན།

འབྲུག་ནང་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། རྫོང་ཁག་ཚུ་ནང་ ཚེས་བཅུ་ འཚོགས་ནི། ཁང་བཟོ་ནང་ འབྲུག་གི་ བཟོ་རིག་ ལག་ལེན་འཐབ་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ཚུ་ ལམ་སྲོལ་གྱི་ དཔེ་ཨིན། ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན།

ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ཚུ་ནང་ གཡུས་ཁའི་ མི་ག་ར་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཕན་ཚུན་ རོགས་རམ་འབདཝ་ཨིན། དེ་མ་ཚད་ ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པའི་ ལམ་སྲོལ་གྱི་ དངོས་པོ་ཚུ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཀྱི་ འབྱུང་ཁུངས་ཅིག་ཡང་ཨིན།

ཨིན་རུང་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ཅིག་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའ་ཞིནམ་ལས་ རང་གི་ ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།

རྒྱལ་ཁབ་ཅིག་ལུ་ ལམ་སྲོལ་ མེད་པ་ཅིན་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ག་ར་གིས་ རང་གི་ ལམ་སྲོལ་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་དང་ གོང་འཕེལ་ གཏང་དགོ།

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (༥x༣=༡༥)
༤- ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ ག་ཅི་ལས་བརྟེན་ཏེ་ ཡོདཔ་སྨོ? ཁྱོད་ཀྱིས་ ཉམས་སྲུང་འབད་ནི་ལུ་ ག་ཅི་ར་འབད་འོང་ག?', 'འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའཝ་ལས་ ཉེན་ཁ་ཡོད། ང་གིས་ ཉིན་བསར་ རྫོང་ཁ་ སླབ་ནི། གོ་ གྱོན་ནི། དུས་ཆེན་ནང་ བཅའ་མར་གཏོགས་ནི་ ཚུ་ འབད་འོང་།', null, '[{"point": "ཉེན་ཁ - འཛམ་གླིང་གཅིག་འགྱུར། བརྙན་འཕྲིན་ ཡོངས་འབྲེལ། ཕྱི་རྒྱལ་གྱི་ གོ་ལ་ སྐད་ཡིག་ལུ་ དགའ་ནི (༡.༥)། རང་གི་ ཐབས་ལམ་ ༢ - རྫོང་ཁ་ སླབ་ནི། གོ་ ཀི་ར་ གྱོན་ནི། དུས་ཆེན་ནང་ བཅའ་མར་གཏོགས། བཟོ་རིག་ ལྷབ་ནི (༡.༥)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 comprehension (a passage on traditions and craftsmen''s skill): several words could not be read with certainty from the scan. New passage on the same theme, written by Claude; questions modelled on the printed ones."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2012r2-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་ཚུ་ ཚངམ་འབད་བྲིས།

ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ།

༉ ལམ་སྲོལ་ཟེར་མི་འདི་ མི་སྡེ་ཅིག་གི་ ཕ་མེས་ཚུ་ལས་ མི་རབས་ལས་མི་རབས་བརྒྱུད་དེ་ འོང་མི་ སྐད་ཡིག་ གོ་ལ་ ཟ་འཐུང་ དུས་ཆེན་ སྒྱུ་རྩལ་དང་ སྤྱོད་ལམ་ཚུ་ཨིན། རྒྱལ་ཁབ་རེ་རེ་ལུ་ སོ་སོའི་ ལམ་སྲོལ་ཡོདཔ་ལས་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་དེའི་ ངོ་རྟགས་ཨིན།

འབྲུག་ནང་ ཕོ་ཚུ་གིས་ གོ་ དང་ མོ་ཚུ་གིས་ ཀི་ར་ གྱོན་ནི། རྫོང་ཁག་ཚུ་ནང་ ཚེས་བཅུ་ འཚོགས་ནི། ཁང་བཟོ་ནང་ འབྲུག་གི་ བཟོ་རིག་ ལག་ལེན་འཐབ་ནི། ཞེ་ས་དང་ སྒྲིག་ལམ་རྣམ་གཞག་ཚུ་ ལམ་སྲོལ་གྱི་ དཔེ་ཨིན། ཐགཔ་ ཤིང་བཟོ་ ལྷ་བྲིས་ ལ་སོགས་པའི་ བཟོ་རིག་པ་ཚུ་གི་ རིག་རྩལ་ལས་བརྟེན་ཏེ་ ལམ་སྲོལ་འདི་ མ་ཉམས་པར་ ཡར་རྒྱས་འགྱོཝ་ཨིན།

ལམ་སྲོལ་གྱིས་ མི་ཚུ་ ཕན་ཚུན་ མཐུན་ལམ་དང་ གཅིག་མཐུན་ བཟོཝ་ཨིན། དུས་ཆེན་ཚུ་ནང་ གཡུས་ཁའི་ མི་ག་ར་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཕན་ཚུན་ རོགས་རམ་འབདཝ་ཨིན། དེ་མ་ཚད་ ཐགཔ་དང་ དཀར་ཆ་ ལ་སོགས་པའི་ ལམ་སྲོལ་གྱི་ དངོས་པོ་ཚུ་ ཚོང་དང་ ཡུལ་སྐོར་ལས་བརྟེན་ཏེ་ འོང་འབབ་ཀྱི་ འབྱུང་ཁུངས་ཅིག་ཡང་ཨིན།

ཨིན་རུང་ ད་རེས་ནངས་པ་ འཛམ་གླིང་གཅིག་འགྱུར་དང་ བརྙན་འཕྲིན་ ཡོངས་འབྲེལ་ལས་བརྟེན་ཏེ་ ན་གཞོན་ལ་ལུ་ཅིག་ ཕྱི་རྒྱལ་གྱི་ གོ་ལ་དང་ སྐད་ཡིག་ལུ་ དགའ་ཞིནམ་ལས་ རང་གི་ ལམ་སྲོལ་ མར་ཉམས་འགྱོ་ནིའི་ ཉེན་ཁ་ཡོད།

རྒྱལ་ཁབ་ཅིག་ལུ་ ལམ་སྲོལ་ མེད་པ་ཅིན་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ག་ར་གིས་ རང་གི་ ལམ་སྲོལ་ ཧ་གོ་སྟེ་ ཉམས་སྲུང་དང་ གོང་འཕེལ་ གཏང་དགོ།

འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (༥x༣=༡༥)
༥- "ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ" ཟེར་མི་ དཔེ་འདི་གིས་ ག་ཅི་སྟོན་ནི་ཨིན་ན?', 'ཨ་མ་མེད་པའི་ ཨ་ལོ་ལུ་ རྒྱབ་རྟེན་ མེདཔ་བཟུམ་ ལམ་སྲོལ་ མེད་པའི་ རྒྱལ་ཁབ་ལུ་ རང་གི་ ངོ་རྟགས་དང་ རྒྱབ་རྟེན་ མེད་པར་ འགྱོཝ་ཨིན་ ཟེར་ སྟོནམ་ཨིན། དེ་འབདཝ་ལས་ ལམ་སྲོལ་ ཉམས་སྲུང་ ཁག་ཆེ།', null, '[{"point": "ལམ་སྲོལ་ མེད་པའི་ རྒྱལ་ཁབ་འདི་ ཨ་མ་མེད་པའི་ ཨ་ལོ་བཟུམ་ རྒྱབ་རྟེན་དང་ ངོ་རྟགས་ མེད་པར་ འགྱོཝ་ཨིན (༢)། དེ་འབདཝ་ལས་ ལམ་སྲོལ་ ཉམས་སྲུང་ ཁག་ཆེ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an out-of-date or unreadable RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2012 comprehension (a passage on traditions and craftsmen''s skill): several words could not be read with certainty from the scan. New passage on the same theme, written by Claude; questions modelled on the printed ones."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2012, round 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2012r2-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
commit;

-- ME Paper I (General, Dzongkha): BCSE 2011, round 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་༢ ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས། (འབྲི་རྩོམ་ དབྱེ་ཞིབ་འབདཝ་ད་ བརྗོད་དོན་ ཡིག་སྡེབ་དང་སྦྱོར་བ་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།) (BCSE 2011 ནང་ ཚིག་འབྲུ་ ༣༥༠ ཨིན།)

༡- རང་གི་ཁོག་པའི་ནང་ལུ་ ཡོན་ཏན་འདི་ར་ སྒྲིང་སྒྲིང་ཡོད་པ་ཅིན་ ད་རིས་ནངས་པར་ ལཱ་གཡོག་མ་ཐོབ་པའི་ དཀའ་ངལ་མེད། ཟེར་ ཁུངས་བཀལ་ཏེ་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། ད་རེས་ནངས་པ་ ན་གཞོན་ ལེ་ཤ་ཅིག་གིས་ ལཱ་གཡོག་ མ་ཐོབ་ ཟེར་ དཀའ་ངལ་ བཤདཔ་ཨིན། ཨིན་རུང་ ཡོན་ཏན་ཟེར་མི་འདི་ ཤེས་ཚད་ལག་ཁྱེར་ རྐྱངམ་གཅིག་མེན་པར་ ཤེས་ཡོན་ རིག་རྩལ་ ལག་ཤེས་དང་ ཀུན་སྤྱོད་ ཚུ་ཨིན། འདི་བཟུམ་གྱི་ ཡོན་ཏན་ ཁོག་པ་ནང་ སྒྲིང་སྒྲིང་ ཡོད་མི་ལུ་ ལཱ་གཡོག་གི་ དཀའ་ངལ་ མེད་ཟེར་ ང་ མོས་མཐུན་ཡོད།

ཁུངས།
༡. ལཱ་གཡོག་ཟེར་མི་ ཞི་གཡོག་ ཁོ་ན་མེན། ཡོན་ཏན་ཅན་གྱིས་ སྒེར་སྡེའི་ ལས་འཛིན་ ཚོང་ ཞིང་ལཱ་ ལག་ཤེས་ཀྱི་ ལཱ་ ཚུ་ནང་ ཡང་ ཐོབ་ཚུགས།
༢. ཡོན་ཏན་ཅན་གྱིས་ རང་གི་ ལཱ་ རང་གིས་ བཟོ་ཚུགས། དཔེར་ན་ ཞིང་ལཱ་ ཁེ་ཕན་ཅན་ ཚོང་ཆུང་ ཚུ་ འགོ་བཙུགས་ཏེ་ གཞན་ལུ་ཡང་ ལཱ་ བྱིནམ་ཨིན།
༣. ལས་གཡོག་ ཕུལ་མི་ཚུ་གིས་ ཤེས་ཚད་ཀྱི་ སྐུགས་ ལས་ལྷག་སྟེ་ ཤེས་ཡོན་ རིག་རྩལ་ དང་ ཀུན་སྤྱོད་ བལྟཝ་ཨིན།

ལྡོག་ཕྱོགས་དང་ ཐབས་ཤེས། ལཱ་གཡོག་ ཉུང་བ་ཡོདཔ་བདེན། ཨིན་རུང་ ཡོན་ཏན་ཅན་གྱིས་ ལཱ་ལུ་ གདམ་ཁ་ མ་བརྐྱབ་པར་ ལཱ་ཆུང་ཆུང་ལས་ འགོ་བཙུགས་ ལག་ཤེས་ སྦྱོང་བརྡར་ ལེན་ ལཱ་ལུ་ གུས་ཞབས་ཡོད་པ་ཅིན་ ཡར་འཕེལ་འགྱོཝ་ཨིན།

མཇུག་བསྡུ། ཡོན་ཏན་ ངོ་མ་ ཡོད་མི་ ནོར་བུ་ཅིག་ ཨིནམ་ལས་ ག་ཏེ་ འགྱོ་རུང་ ལཱ་ ཐོབ་ཨིན། ཡོན་ཏན་ ཁོག་པ་ནང་ ཡོད་པ་ཅིན་ ལཱ་གཡོག་གི་ དཀའ་ངལ་ མེད།', null, '[{"point": "མགོ་བཙུགས། ཡོན་ཏན་ཟེར་མི་ (ཤེས་ཚད་ ལག་ཁྱེར་ རྐྱངམ་གཅིག་མེན་པར་ ཤེས་ཡོན་ རིག་རྩལ་ ཀུན་སྤྱོད) ངོ་སྤྲོད་དང་ རང་གི་ ལྟ་བ་ གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "ཁུངས་ - ཡོན་ཏན་ཅན་ལུ་ ལཱ་གཡོག་ ཞི་གཡོག་ཁོ་ན་ མེན་པར་ སྒེར་སྡེ། རང་ལཱ་ (ཚོང་ ཞིང་ལཱ་ ལག་ཤེས) བཟོ་ཚུགས། ཡོན་ཏན་ཅན་གྱིས་ གོ་སྐབས་ བཟོཝ་ཨིན། དཔེ།", "marks": 10}, {"point": "ལྡོག་ཕྱོགས་ - ལཱ་གཡོག་ ཉུང་བ་ ཤེས་ཚད་ཅན་ མང་། ལཱ་ལུ་ གདམ་ཁ་ རྐྱབ་ནི། ཐབས་ཤེས་ - ལག་ཤེས་ སྦྱོང་བརྡར། ཀུན་སྤྱོད། ལཱ་ཆུང་ཆུང་ལས་ འགོ་བཙུགས།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཡིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ ལས་མ་ཉུངམ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-laid out to the 2025 layout: BCSE 2011 asked for at least 350 words; 500 words here (30 marks unchanged)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་དྲི་བ་ དོན་ཚན་༢ ལས་ ག་འབད་རུང་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་༥༠༠ ལས་མ་ཉུངམ་ཅིག་ནང་ འབྲི་རྩོམ་ཅིག་བྲིས། (འབྲི་རྩོམ་ དབྱེ་ཞིབ་འབདཝ་ད་ བརྗོད་དོན་ ཡིག་སྡེབ་དང་སྦྱོར་བ་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།) (BCSE 2011 ནང་ ཚིག་འབྲུ་ ༣༥༠ ཨིན།)

༢- རྒྱལ་ཁབ་ནང་ བཟོ་གྲྭ་འཕྲུལ་ཁང་ཚུ་ གོང་འཕེལ་གཏང་པ་ཅིན་ ཕན་གནོད་ ག་ཅི་ར་ཡོད་ག་ ཁྱོད་རའི་ བསམ་འཆར་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། བཟོ་གྲྭ་ཟེར་མི་ ཅ་ཆས་དང་ ཅ་དངོས་ ཚུ་ འཕྲུལ་ཆས་ཀྱིས་ བཟོ་ས་ཨིན། འབྲུག་གི་ དཔལ་འབྱོར་ ཡར་འཕེལ་ གཏང་ནི་ལུ་ བཟོ་གྲྭ་ཚུ་ ཁག་ཆེ། ཨིན་རུང་ ཕན་ཐོགས་དང་ གནོད་སྐྱོན་ གཉིས་ཆ་ར་ ཡོད།

ཕན་ཐོགས།
༡. ན་གཞོན་ཚུ་ལུ་ ལཱ་གཡོག་ ཐོབ་ཨིན།
༢. གཞུང་ལུ་ ཁྲལ་དང་ ཕྱི་འཚོང་ལས་ འོང་འབབ་ ཡར་སེང་འགྱོཝ་ཨིན།
༣. ཕྱི་རྒྱལ་ལས་ ཅ་ཆས་ ཉོ་མི་ ཉུང་སུ་ འགྱོཝ་ལས་ རང་མགོ་རང་ཐོན་ ཡར་འཕེལ་འགྱོཝ་ཨིན།
༤. ཆུ་གློག་དང་ ས་གནས་ཀྱི་ ཅ་དངོས་ (རྡོ་ སོ་ནམ་གྱི་ ཐོན་སྐྱེད) ལག་ལེན་ ལེགས་ཤོམ་ འཐབ་ཚུགས།

གནོད་སྐྱོན།
༡. ཆུ་ རླུང་ ས་ ཚུ་ བཙོག་པ་ འགྱོཝ་དང་ ནགས་ཚལ་ ཉམས་ནི།
༢. ཉེ་འདབས་ཀྱི་ མི་སེར་ཚུ་གི་ བདེ་ཐང་ལུ་ གནོད་པ།
༣. ཕྱི་རྒྱལ་གྱི་ ལཱ་གཡོག་པ་ མང་སུ་ འོང་ནི་དང་ སྲོལ་འཛིན་ལུ་ ཤུགས་རྐྱེན།

ཐབས་ཤེས། ཁོར་ཡུག་གི་ ཆ་འཇོག་ མ་ཐོབ་པར་ བཟོ་གྲྭ་ མ་བཙུགས། ཁྲིམས་ དམ་ཏོང་ཏོ་ བཀོལ། ཁོར་ཡུག་ལུ་ གནོད་པ་ ཉུང་བའི་ བཟོ་གྲྭ་ (ཆུ་གློག་ ལག་ལེན་ ཡོད་མི) ལུ་ གཙོ་བོར་ བཏོན།

མཇུག་བསྡུ། བཟོ་གྲྭ་ཚུ་ ཁོར་ཡུག་དང་ སྲོལ་འཛིན་ ཉམས་སྲུང་དང་བཅས་ གོང་འཕེལ་ གཏང་པ་ཅིན་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ དམིགས་ཡུལ་དང་ མཐུན་ཏེ་ ཕན་ཐོགས་ སྦོམ་ ཡོད།', null, '[{"point": "མགོ་བཙུགས། བཟོ་གྲྭ་འཕྲུལ་ཁང་ (བཟོ་གྲྭ) ཟེར་མི་ ངོ་སྤྲོད་དང་ འབྲུག་གི་ དཔལ་འབྱོར་ནང་ ཁག་ཆེ་བ།", "marks": 6}, {"point": "ཕན་ཐོགས་ - ལཱ་གཡོག་ ཐོབ། རྒྱལ་ཁབ་ཀྱི་ འོང་འབབ་ (ཁྲལ། ཕྱི་འཚོང) ཡར་སེང་། ཕྱི་རྒྱལ་ལས་ ཉོ་མི་ ཉུང་། ཆུ་གློག་དང་ ས་གནས་ཀྱི་ ཅ་དངོས་ ལག་ལེན། རང་མགོ་རང་ཐོན།", "marks": 9}, {"point": "གནོད་སྐྱོན་ - ཁོར་ཡུག་ (ཆུ་ རླུང་ ས་ བཙོག་པ། ནགས་ཚལ) ། མི་ཚུ་གི་ བདེ་ཐང། ཕྱི་རྒྱལ་གྱི་ ལཱ་གཡོག་པ་ མང་། སྲོལ་འཛིན། ཐབས་ཤེས - ཁོར་ཡུག་གི་ ཆ་འཇོག ཁྲིམས་ དམ་དྲག ཆུ་གློག་ ལག་ལེན།", "marks": 9}, {"point": "མཇུག་བསྡུ་ (ཕན་གནོད་ ཆ་སྙོམས་ - རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས) དང་ འབྲི་བཀོད་ ཚིག་འབྲུ་ ༥༠༠།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Re-laid out to the 2025 layout: BCSE 2011 asked for at least 350 words; 500 words here (30 marks unchanged)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ཀྱི་མིང་ བསམ་གཏན་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ གཏང་ཡིག་ དོན་ཚན་གཉིས་ལས་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (གཏང་ཡིག་ དབྱེ་ཞིབ་འབདཝ་ད་ དྲི་བ་དང་འཁྲིལ་བའི་ ལན་ཕོག་མ་ཕོག་དང་ ཡིག་སྡེབ་སྦྱོར་བ་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༡- ཁྱོད་ མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་ཏེ་ ཐིམ་ཕུག་ལུ་ཡོདཔ་ལས་ དགེ་འདུ་མཐོ་རིམ་སློབ་གྲྭ་ནང་ཡོད་མི་ ཁྱོད་རའི་ཆ་རོགས་ རྣམ་རྒྱལ་ཟེར་མི་ཅིག་ ཡོདཔ་ཨིནམ་བཟོ་སྟེ་ དེ་ལུ་ ལཱ་གཡོག་འཐོབ་ནིའི་དོན་ལུ་ མཐོ་རིམ་སློབ་གྲྭ་ནང་ སྡོདཔ་ད་ བཅའ་སྒྲིག་རྐྱབ་དགོཔ་ ག་ཅི་ར་ཡོད་ག་ཚུ་ ལེགས་ཤོམ་འབད་ བཙུགས་ཏེ་ གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ།

བསམ་གཏན།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

ཆ་རོགས་ རྣམ་རྒྱལ་ལུ།

ཁྱོད་ དགེ་འདུ་ལུ་ བདེ་ཏོག་ཏོ་ ཡོད་ག? ང་ མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་ཏེ་ ད་ལྟོ་ ཐིམ་ཕུག་ལུ་ ཡོད། ང་གིས་ ཐོབ་མི་ ཉམས་མྱོང་ལས་ ཁྱོད་ལུ་ བསླབ་བྱ་ ཁ་ཙ་ བྱིན་ནི་ཨིན།

༡. ལྷབ་སྦྱང་ - སྐུགས་ ལེགས་ཤོམ་ ཐོབ་ནི་ལུ་ དུས་ཚོད་ ལེགས་ཤོམ་ བཀོལ། ལཱ་གཡོག་ གསལ་བསྒྲགས་ཚུ་ནང་ སྐུགས་ ལུ་ བལྟཝ་ཨིན།
༢. ཞི་གཡོག་ཆོས་རྒྱུགས་ (BCSE) - ད་ལས་ར་ རྫོང་ཁ་དང་ དབྱིན་སྐད་ ལེགས་ཤོམ་ སྦྱོང་། གསར་ཤོག་ ལྷག་སྟེ་ རྒྱལ་ཁབ་ཀྱི་ གནས་ཚུལ་ ཤེས་དགོ།
༣. ལག་ཤེས - གློག་རིག་ ལག་ལེན་ ཞུ་ཡིག་དང་ ལོ་རྒྱུས་ (CV) འབྲི་ཐངས་ སྦྱོང་།
༤. ཀུན་སྤྱོད - སྒྲིག་ལམ་ཅན་ ལཱ་ལུ་ གུས་ཞབས། ཚོགས་སྡེ་ (club) དང་ རང་དབང་ལཱ་ནང་ བཅའ་མར་གཏོགས་ཏེ་ ཉམས་མྱོང་ ལེན།
༥. ཡིག་ཆ - ལག་ཁྱེར་ སྐུགས་ཤོག་ ཚུ་ ལེགས་ཤོམ་ བཞག

ད་ལས་ར་ གྲ་སྒྲིག་ འབད་བ་ཅིན་ ལཱ་ཐོབ་ནི་ ལཱ་ཁག་ མེད། ཕམ་ཚུ་ལུ་ སྐུ་གཟུགས་ བཟང་པོ་ ཞུ།

ཁྱོད་ཀྱི་ ཆ་རོགས།
བསམ་གཏན།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (བསམ་གཏན། ཐིམ་ཕུ) སྤྱི་ཚེས་ ལེན་མི་ (རྣམ་རྒྱལ། དགེ་འདུ་མཐོ་རིམ་སློབ་གྲྭ) འཚམས་འདྲི།", "marks": 4}, {"point": "བཅའ་སྒྲིག་ ༡ - ལྷབ་སྦྱང་ ལེགས་ཤོམ་ (སྐུགས་ ལེགས་ཤོམ) བཀའ་རྒྱ་ཤོག་ (BCSE) གི་ དོན་ལུ་ རྫོང་ཁ་དང་ དབྱིན་སྐད་ ཤེས་ཡོན་ སྤྱིར་བཏང་ གནས་ཚུལ་ ལྷག་ནི།", "marks": 5}, {"point": "བཅའ་སྒྲིག་ ༢ - ལག་ཤེས་ (གློག་རིག་ ཞུ་ཡིག་ འབྲི་ཐངས) ། ཀུན་སྤྱོད་ སྒྲིག་ལམ། ལཱ་ཁག་ཆེ་ ཚོགས་སྡེ་དང་ རང་དབང་ལཱ་ནང་ བཅའ་མར་གཏོགས། ཡིག་ཆ་ ཚུ་ གྲ་སྒྲིག", "marks": 7}, {"point": "རྒྱུད་སྐུལ་དང་ མཇུག་ ཚིག་སྦྱོར། ཡིག་སྡེབ་ཀྱི་ ཚུལ་མཐུན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ཀྱི་མིང་ བསམ་གཏན་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ གཏང་ཡིག་ དོན་ཚན་གཉིས་ལས་ གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (གཏང་ཡིག་ དབྱེ་ཞིབ་འབདཝ་ད་ དྲི་བ་དང་འཁྲིལ་བའི་ ལན་ཕོག་མ་ཕོག་དང་ ཡིག་སྡེབ་སྦྱོར་བ་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༢- བཀང་ལུང་མཐོ་རིམ་སློབ་གྲྭ་ནང་ ཁྱོད་རའི་སྙིང་གྲོགས་ པདྨ་ཟེར་མི་ཅིག་ ཡོདཔ་ཨིནམ་བཟོ་སྟེ་ ཁྱོད་ར་ ཐིམ་ཕུག་ལུ་ ག་ཅི་ར་འབད་དེ་ སྡོད་ཡོད་ག་ དེའི་སྐོར་ལས་ གནས་ཚུལ་ཚུ་ བཙུགས་ཏེ་ སྙིང་གྲོགས་དྲན་པའི་ གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ།

བསམ་གཏན།
ཐིམ་ཕུ།                    སྤྱི་ཚེས། ......

སྙིང་གྲོགས་ པདྨ་ལུ།

ཁྱོད་ བཀང་ལུང་ལུ་ བདེ་ཏོག་ཏོ་ ཡོད་ག? ཁྱོད་ མཇལ་མ་ཐོབ་ ཡུན་རིང་ འགྱོ་ཡི། ང་ ཁྱོད་ ལེ་ཤ་ དྲན་དོ།

ད་ལྟོ་ ང་ ཐིམ་ཕུག་ལུ་ སྒེར་སྡེའི་ ལས་འཛིན་ཅིག་ནང་ ཐེངས་འཕྲལ་ ལཱ་འབད་དེ་ ཡོད། ཉིནམ་ ལཱ་ཡོདཔ་ལས་ ཕྱི་རུ་ ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་ དོན་ལུ་ དཔེ་མཛོད་ལུ་ ལྷབ་སྦྱང་ འབདཝ་ཨིན། ཚེས་བཅུ་ ཡང་ན་ གཟའ་ཟླཝ་ལུ་ ཆ་རོགས་ཚུ་དང་གཅིག་ཁར་ སྒོ་འཕྲང་ (ཀུན་བཟང་ཕོ་བྲང) ལུ་ སྐོར་བ་ འགྱོཝ་ཨིན།

ཐིམ་ཕུ་ ཁྲོམ་འདི་ ཉིན་ལྟར་ སྦོམ་སུ་ འགྱོ་དོ། ཁྱིམ་གླ་དང་ ཟད་འགྲོ་ མཐོཝ་ལས་ དཀའ་ངལ་ ཡོད། ཨིན་རུང་ ཨཔ་ཨའི་ཚུ་ལས་ རང་དབང་ཐོག་ལས་ སྡོད་ནི་འདི་ ཉམས་མྱོང་ ཅིག་ཨིན།

ཁྱོད་ཀྱི་ ལྷབ་སྦྱང་ ག་དེ་སྦེ་ ཡོདཔ་ཨིན་ན? ཆོས་རྒྱུགས་ ལེགས་ཤོམ་ ཐོབ་པ་ ཅིན་ ཐིམ་ཕུག་ལུ་ ཕྱོགས། ང་གིས་ ལམ་སྟོན་ འབད་གེ། ལན་ མགྱོགས་པར་ གཏང་།

ཁྱོད་ཀྱི་ སྙིང་གྲོགས།
བསམ་གཏན།', null, '[{"point": "གཏང་ཡིག་གི་ འབྲི་བཀོད་ - གཏང་མི་ (བསམ་གཏན། ཐིམ་ཕུ) སྤྱི་ཚེས་ ལེན་མི་ (སྙིང་གྲོགས་ པདྨ། བཀང་ལུང་མཐོ་རིམ་སློབ་གྲྭ) སྙིང་གྲོགས་ དྲན་པའི་ འཚམས་འདྲི།", "marks": 4}, {"point": "ཐིམ་ཕུག་ལུ་ ག་ཅི་འབད་དེ་ སྡོད་ཡོད་ག - ལཱ་ / ལྷབ་སྦྱང་ / ཆོས་རྒྱུགས་ གྲ་སྒྲིག ཉིན་བསར་གྱི་ འཚོ་བ།", "marks": 6}, {"point": "གནས་ཚུལ་ གཞན་ - ཁྲོམ་གྱི་ འགྱུར་བ། ཆ་རོགས། ཕྱལ་ཟད། དཀའ་ངལ་དང་ དགའ་སྐྱིད། ཧེ་མའི་ སློབ་གྲྭའི་ དྲན་པ།", "marks": 6}, {"point": "སྙིང་གྲོགས་ལུ་ དྲི་བ་ / རེ་བ་ (ལན་ གཏང་) མཇུག་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་དེ་ཡོད་མི་དེ་ ཀུན་གསལ་གསར་ཤོག་ནང་གི་ གནས་ཚུལ་ཅིག་ཨིན། དོན་ཚན་འདི་ ག་ཅི་གི་སྐོར་ལས་ཨིན་ན་ ལྷག་ཞིནམ་ལས་ བཅུད་དོན་བཏོན་ཏེ་ ཚིག་འབྲུ་༢༠༠ འི་ནང་ ཚུདཔ་འབད་བྲིས།

༉ ལྷུན་རྩེ་རྫོང་ཁག་ མཐའ་ཟུར་གྱི་ རྒེད་འོག་ཅིག་ཨིན་མི་ སྨིན་རྗེ་རྒེད་འོག་ ཀུ་པི་ཉལ་སའི་ གཡུས་ཚན་ནང་ གེ་ཟའི་ སྲིབ་བརྡུང་ནི་གི་ འཕྲུལ་ཆས་ཅིག་ གཞི་བཙུགས་འབད་དེ་ཡོདཔ་ལས་ ས་གནས་ཀྱི་ མི་སེར་དང་ ལྷག་པར་དུ་ རྫོང་ཁག་འདིའི་ ཉེ་འདབས་ཀྱི་ མི་སེར་ཚུ་ལུ་ ཕན་ཐོགས་ རྒྱ་ཆེ་དྲགས་འབད་ འབྱུང་དོཝ་ཡོདཔ་ཨིན་པས།
འཕྲུལ་ཆས་འདི་ཡང་ དངུལ་ཀྲམ་ ༢༢.༠༠༠ དེ་ཅིག་ ཟད་འགྲོ་བཏང་སྟེ་ སྤྱི་ལོ་ ༢༠༠༧ ལུ་ ཇོ་བདག་ ཆུང་ལ་ཟེར་མི་གིས་ སྒེར་དབང་ཐོག་ལས་ གཞི་བཙུགས་འབད་དེ་ཡོདཔ་ཨིན་པས། ས་གནས་ཀྱི་ མི་སེར་ ཆ་ཁྱབ་ཀྱིས་ བཤད་མི་ནང་ ཧེ་མར་ འདི་བཟུམ་གྱི་ འཕྲུལ་ཆས་ མེད་པའི་སྐབས་ལུ་ སྲིབ་བརྡུང་ནི་ལུ་ ཉིནམ་གཅིག་ འགོར་མི་དེ་ ད་རིས་ འཕྲུལ་ཆས་དེ་གིས་ སྐར་ ༣༠ དེ་ཅིག་ལས་ བརྒལ་ཏེ་ མི་འགོརཝ་ཨིན་ ཟེར་ བཤདཔ་ཨིན་པས།
ད་རིས་ ས་གནས་ཀྱི་ མི་སེར་ཚུ་གིས་ གེ་ཟའི་སྲིབ་ཚུ་ ཉེ་འདབས་ཀྱི་ རྫོང་ཁག་ཚུ་ནང་དང་ ཐིམ་ཕུག་ཚུན་ལུ་ ཚོང་སྒྱུར་འཐབ་ཐོག་ལས་ འོང་འབབ་ ལེགས་ཤོམ་ བཟོ་ཚུགས་དོཝ་ཡོདཔ་མ་ཚད་ འཕྲུལ་ཆས་ལས་བརྟེན་ཏེ་ ལོ་བསྟར་བཞིན་དུ་ ཁེ་སང་ དངུལ་ཀྲམ་ ༦༠.༠༠༠ རེ་ བཟོ་ཚུགས་པས་ ཟེར་ འཕྲུལ་ཆས་ཀྱི་ ཇོ་བདག་གིས་ བཤདཔ་ཨིན་པས།
ད་རེས་ དེ་བཟུམ་གྱི་ འཕྲུལ་ཆས་ གཞི་བཙུགས་འབད་མི་འདི་གིས་ གེ་ཟའི་ ཞིང་ལཱ་འབད་ནི་ལུ་ཡང་ སྤྲོ་བ་འཐེབས་ཅིག་ རང་འབྱུངམ་མས་ ཟེར་ ས་གནས་ཀྱི་ མི་སེར་ཚུ་གིས་ བཤདཔ་ཨིན་པས། དེ་མ་ཚད་ གཞུང་གི་ཁ་ཐུག་ལས་ཡང་ མི་སེར་ཉམ་ཆུང་ཚུ་གི་དོན་ལུ་ གཡུས་སྒོ་ཁག་ཚུ་ལས་ ཕར་ སོ་ནམ་དང་འབྲེལ་བའི་ མཐུན་རྐྱེན་ཚུ་ཡང་ ལེགས་ཤོམ་འབད་ རང་གནང་དང་ གནང་བཞིན་དུ་ཡོད་ ཟེར་ཨིན་པས།
གེ་ཟའི་ ཚོང་སྒྱུར་ལས་བརྟེན་ ཁྱིམ་ནང་གི་ འགྲོ་སོང་དང་ སློབ་གྲྭའི་ནང་ ཆོས་ལྟ་མི་ ཨ་ལོ་ཚུ་གི་དོན་ལུ་ཡང་ ཟད་འགྲོ་ ལང་ཚུགས་པས་ ཟེར་ཨིན་པས། ཧེ་མ་འབད་བ་ཅིན་ མི་སེར་ཚུ་གིས་ གེ་ཟའི་སྲིབ་ ཀེ་ཇི་རེ་ལུ་ དངུལ་ཀྲམ་ ༦༠ རེ་འབད་ ཚོང་སྒྱུར་འཐབ་སྲོལ་ཡོད་མི་དེ་ ད་རེས་ནངས་པར་ དངུལ་ཀྲམ་ ༡༠༠ རེ་འབད་ ཚོང་སྒྱུར་འཐབ་དོ་ ཟེར་ཨིན་པས།
ཨིན་རུང་ ཀུ་པི་ཉལ་སའི་ གཡུས་ཚན་དེ་ མཐའ་ཟུར་གྱི་ གཡུས་ཚན་ཅིག་ འབདཝ་ལས་ སྐྱེལ་འདྲེན་དོན་ལུ་ སྣུམ་འཁོར་ མ་ཐོབ་པའི་ དཀའ་ངལ་ཡོད་ ཟེར་ ས་གནས་ཀྱི་ མི་སེར་ཚུ་གིས་ བཤདཔ་ཨིན་པས། (འབྲུག་གནས་ཚུལ་གསར་ཤོག་ལས།)', 'ལན་གྱི་དཔེ།

གེ་ཟའི་ འཕྲུལ་ཆས་ཀྱིས་ ཀུ་པི་ཉལ་སའི་ མི་སེར་ལུ་ ཕན་ཐོགས།

ལྷུན་རྩེ་རྫོང་ཁག་ སྨིན་རྗེ་རྒེད་འོག་ ཀུ་པི་ཉལ་སའི་ གཡུས་ཚན་ནང་ ཇོ་བདག་ ཆུང་ལ་གིས་ སྤྱི་ལོ་ ༢༠༠༧ ལུ་ དངུལ་ཀྲམ་ ༢༢,༠༠༠ ཟད་དེ་ གེ་ཟ་ སྲིབ་བརྡུང་ནིའི་ འཕྲུལ་ཆས་ཅིག་ སྒེར་དབང་ཐོག་ལས་ གཞི་བཙུགས་འབད་ཡི། ཧེ་མ་ ཉིནམ་གཅིག་ འགོར་མི་ ལཱ་འདི་ ད་རིས་ སྐར་མ་ ༣༠ ནང་ འགྲུབ་ཨིན། ཇོ་བདག་ལུ་ ལོ་ལྟར་ ཁེ་སང་ དངུལ་ཀྲམ་ ༦༠,༠༠༠ ཐོབ། མི་སེར་ཚུ་གིས་ གེ་ཟའི་ སྲིབ་ ཉེ་འདབས་ཀྱི་ རྫོང་ཁག་དང་ ཐིམ་ཕུག་ལུ་ ཀེ་ཇི་རེ་ལུ་ དངུལ་ཀྲམ་ ༦༠ ལས་ ༡༠༠ ཚུན་ ཚོང་སྟེ་ འོང་འབབ་ ཡར་སེང་ འགྱོཝ་ལས་ ཁྱིམ་གྱི་ ཟད་འགྲོ་དང་ ཨ་ལོའི་ སློབ་གྲྭའི་ ཟད་འགྲོ་ ལང་ཚུགས། གེ་ཟའི་ ཞིང་ལཱ་ལུ་ཡང་ སྤྲོ་བ་ འཐེབས་ཡི། གཞུང་གིས་ཡང་ སོ་ནམ་གྱི་ མཐུན་རྐྱེན་ གནང་དོ། ཨིན་རུང་ གཡུས་ཚན་ མཐའ་ཟུར་ ཨིནམ་ལས་ སྐྱེལ་འདྲེན་གྱི་ སྣུམ་འཁོར་ མ་ཐོབ་པའི་ དཀའ་ངལ་ ཡོད།', null, '[{"point": "ག་ཅི་ ག་ཏེ - ལྷུན་རྩེ་ སྨིན་རྗེ་རྒེད་འོག་ ཀུ་པི་ཉལ་སར་ གེ་ཟ་ སྲིབ་བརྡུང་ནིའི་ འཕྲུལ་ཆས། ཇོ་བདག་ ཆུང་ལ། ༢༠༠༧ ལུ་ དངུལ་ཀྲམ་ ༢༢,༠༠༠ ཟད་དེ་ སྒེར་དབང་ཐོག་ལས།", "marks": 3}, {"point": "ཕན་ཐོགས་ - ཉིནམ་གཅིག་གི་ ལཱ་ སྐར་མ་ ༣༠ ནང་། ཁེ་སང་ ལོ་ལྟར་ ༦༠,༠༠༠། གོང་ཚད་ ཀེ་ཇི་ ༦༠ → ༡༠༠། ཞིང་ལཱ་ལུ་ སྤྲོ་བ། ཁྱིམ་ཟད་དང་ སློབ་ཕྲུག་གི་ ཟད་འགྲོ།", "marks": 4}, {"point": "དཀའ་ངལ་ - མཐའ་ཟུར་ལས་ སྐྱེལ་འདྲེན་གྱི་ སྣུམ་འཁོར་ མ་ཐོབ། གཞུང་གི་ རྒྱབ་སྐྱོར།", "marks": 2}, {"point": "ཚིག་འབྲུ་ ༢༠༠ ནང་ རང་གི་ ཚིག་ཐོག་ལས་ ཐུང་ཀུ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "A 2011 Kuensel report (machine set up in 2007) used as a précis text, not current fact. ༢༢.༠༠༠ / ༦༠.༠༠༠ = Nu 22,000 / 60,000 as printed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'P1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དྲི་བ་ ཀ་དང་ཁ་ གི་ལན་ ཆ་ཚང་འབྲི་དགོ།
ཀ༽ སྐད་ཡིག། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ རྗོད་ཚིག་ཚུའི་ནང་ འཛོལ་བ་ཡོད་མི་ཚུ་ རྫོང་ཁའི་ ཁ་སླབ་ཐངས་དང་འཁྲིལ་ཏེ་ བཅོ་ཁ་རྐྱབ། (རྗོད་ཚིག་རེ་ནང་ འཛོལ་བ་ ༢ རེ་ཡོད།) (སྐུགས་ ༥)
༡- བླམ་ ཐིམ་ཕུ་ལུ་ འགྱོཝ་ད་ ང་ཡང་ ཐིམ་ཕུ་ལུ་ འབྱོན་ནི་ཨིན།
༢- ང་ ལཱ་འབད་ནིའི་ ཀྲ་ཡེམ་ མེད་རུང་ ཁྱོད་ཀྱིས་ ལཱ་ པག་ཀ་འབད་ འབད་ནུག།
༣- དྲགོས་ལུ་ སླབ་མི་དགོ། ང་གིས་ མཁྱེན།
༤- སློབ་དཔོན་ སྡོད་ས་ མ་ཐོབ་ལས་ སློབ་ཕྲུག་ ཐུགས་ཕམ་ནུག།
༥- ང་ ཞལ་ལག་ བཞེས་ཞིནམ་ལས་ ཡིག་ཚང་ལུ་ འགྱོ་ཡི།
ཁ༽ ཡི་གུའི་སྦྱོར་བ། འོག་ལུ་ཡོད་མིའི་ ཚིག་གི་ས་སྟོང་ཚུའི་ནང་ལུ་ ལ་དོན་ འབྱུང་ཁུངས་ འབྲེལ་སྒྲ་ བྱེད་སྒྲ་ ལྷག་བཅས་ཚུ་གི་ ཕྲད་ ག་ཅི་ཐོབ་ག་ ཨང་གྲངས་དང་འཁྲིལ་ཏེ་ བཙུགས་ཞིནམ་ལས་ ལན་ཤོག་ནང་ ཨང་གྲངས་དང་ སྦྲགས་ཏེ་བྲིས། (སྐུགས་ ༥)
༉ ང་བཅས་རའི་ རྒྱལ་ཁབ་ (༡) ཞི་བདེ་དང་ དགའ་སྐྱིད་ཚུ་ ང་བཅས་རའི་ མི་སེར་གྱི་ ལག་པ་ (༢) ཨིན། མི་སེར་ (༣) བརྩོན་ཤུགས་ལུ་ བརྟེན་ཏེ་ བདེ་སྐྱིད་ འབྱུངམ་ཨིན་པས། ང་བཅས་ ག་ར་ (༤) མནོ་བསམ་ འཐེབས་ཅིག་ར་ བཏང་དགོཔ་ ཁག་ཆེ། ང་བཅས་ར་ (༥) ཕོག་མིའི་ ལཱ་ཚུ་ སེམས་ཤུགས་ བསྐྱེད་དེ་ འབད་དགོ།', 'ལན།

ཀ༽
༡- བླམ་ ཐིམ་ཕུ་ལུ་ བྱོནམ་ད་ ང་ཡང་ ཐིམ་ཕུ་ལུ་ འགྱོ་ནི་ཨིན།
༢- ང་ ལཱ་འབད་ནིའི་ དུས་ཚོད་ མེད་རུང་ ཁྱོད་ཀྱིས་ ལཱ་ ལེགས་ཤོམ་འབད་ འབད་ནུག།
༣- དྲགོས་ལུ་ ཞུ་མི་དགོ། ང་གིས་ ཤེས།
༤- སློབ་དཔོན་ བཞུགས་ས་ མ་ཐོབཔ་ལས་ སློབ་ཕྲུག་ སེམས་ཕམ་ནུག།
༥- ང་ ལྟོ་ ཟ་ཞིནམ་ལས་ ཡིག་ཚང་ལུ་ འགྱོ་ཡི།

ཁ༽ (༡) ཀྱི - འབྲེལ་སྒྲ (བ་ཡིག་མཐའ) (༢) ལུ - ལ་དོན (༣) གྱི - འབྲེལ་སྒྲ (ར་ཡིག་མཐའ) (༤) གིས - བྱེད་སྒྲ (ག་ར་ - མཐའ་མེད) (༥) ལུ - ལ་དོན
ང་བཅས་རའི་ རྒྱལ་ཁབ་ཀྱི་ ཞི་བདེ་དང་ དགའ་སྐྱིད་ཚུ་ ང་བཅས་རའི་ མི་སེར་གྱི་ ལག་པ་ལུ་ཨིན། མི་སེར་གྱི་ བརྩོན་ཤུགས་ལུ་ བརྟེན་ཏེ་ ... ང་བཅས་ ག་ར་གིས་ མནོ་བསམ་ ... ང་བཅས་ར་ལུ་ ཕོག་མིའི་ ལཱ་ཚུ་ ...', null, '[{"point": "ཀ༽ ༡ - འགྱོཝ་ད → བྱོནམ་ད (བླམ་ལུ་ ཞེ་ས)། འབྱོན་ནི → འགྱོ་ནི (རང་ལུ་ ཞེ་ས་ མི་བཀོལ)", "marks": 1}, {"point": "ཀ༽ ༢ - ཀྲ་ཡེམ → དུས་ཚོད། པག་ཀ → ལེགས་ཤོམ / ཏག་ཏག (ཕྱི་སྐད་ཀྱི་ ཚིག་ མ་བཙུགས)", "marks": 1}, {"point": "ཀ༽ ༣ - སླབ → ཞུ (དྲགོས་ལུ་ ཞེ་ས)། མཁྱེན → ཤེས (རང་ལུ་ ཞེ་ས་ མི་བཀོལ)", "marks": 1}, {"point": "ཀ༽ ༤ - སྡོད་ས → བཞུགས་ས (སློབ་དཔོན་ལུ་ ཞེ་ས)། ཐུགས་ཕམ → སེམས་ཕམ (སློབ་ཕྲུག)", "marks": 1}, {"point": "ཀ༽ ༥ - ཞལ་ལག → ལྟོ། བཞེས → ཟ (རང་ལུ་ ཞེ་ས་ མི་བཀོལ)", "marks": 1}, {"point": "ཁ༽ (༡) ཀྱི (༢) ལུ (༣) གྱི (༤) གིས (༥) ལུ - ༡ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "NEW item written by Claude to replace an RCSC item with more than one possible key (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "ཀ༽ ༡-༤ and ཁ༽ are real; ཀ༽ ༥ is NEW (the printed sentence རྐང་པར་ལྷམ་མ་གྱོན་ནུག། has no clear pair of errors). Honorific speech: The Grammar of Dzongkha p. 399 (honorific words for others, plain/humble words for oneself); ལག་པ (plain) vs ཕྱག (honorific): DDC Dictionary p. 944. Particles: genitive p. 103, ergative p. 169 (after ན མ ར ལ གྱི/གྱིས; after ད བ ས ཀྱི/ཀྱིས; after an open syllable གི/གིས).", "ཁ༽ (༡) ཀྱི fits best (རྒྱལ་ཁབ་ཀྱི་ ཞི་བདེ); a teacher should confirm whether ལུ (la don) is also accepted there. The print has ང་བཅས་གེ་ར (written ག་ར)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ ལན་བྲིས།

༉ སྤྱིར་ འཇིག་རྟེན་འདི་ནང་ དུས་ཚོད་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག། བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་དང་གཅིག་ཁར་ སྔོན་བྱོན་ རྒྱལ་བ་གོངམ་ཚུ་གིས་ ང་བཅས་ འགྲོ་བ་སེམས་ཅན་ཚུ་ སྡུག་བསྔལ་ལས་ འགྲོལ་ཐབས་ལུ་ ལོ་འཁོར་གཅིག་གི་ནང་འཁོད་ལུ་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ བསམ་བརྗོད་ལས་འདསཔ་ འབད་ཡོད།
ཨིན་རུང་ དེ་ཚུ་ མདོར་བསྡུས་ཏེ་ སྤྱིར་བཏང་ ཟླ་རིམ་བཞིན་དུ་ བརྩི་སྲོལ་ཡོད་མི་ ཉ་སྟོང་བརྒྱད་གསུམ་གྱི་ དུས་ཆེན་གསུམ་ དེ་གུར་ ཡར་ངོ་དང་ མར་ངོའི་ དུས་ཆེན་ ཟེར་ཡོད་མི་ཚུ་ རིམ་པ་བཞིན་དུ་ ཞུ་བ་ཅིན། ཉ་ཟེར་ ཟླཝ་ ཐད་སྒོར་སྒོར་ འགྱོ་བའི་ དུས་ཚོད་ ཚེས་བཅོ་ལྔ་ལུ་ཨིན། དེ་ལུ་ ཟླཝ་ཉ་གང་ ཟེར་ཡང་ སླབ་ཨིན། ཚེས་བཅོ་ལྔ་དེ་ སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན་དང་། སྟོང་ཟེར་ ཟླཝ་ ཤར་ནི་མེད་པའི་ དུས་ཚོད་ ཚེས་ ༣༠ ཨིན། དེ་ལུ་ ཟླཝ་མེདཔ་ལས་ སྟོང་དང་ ཡང་ཅིན་ གནམ་གང་ ཟེར་ཡང་ སླབ་ཨིན། གནམ་གང་དེ་ སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན་ཨིན། བརྒྱད་ཟེར་ ཚེས་ ༨ ལུ་ སླབ་ཨིན། ཚེས་བརྒྱད་འདི་ སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན་ཨིན་པས། ཡར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ ཡར་འཕེལ་གྱི་ དུས་ཚོད་དང་ ཡར་ངོའི་ དུས་ཆེན་ ཚེས་ ༡༠ ཐམ་དེ་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན། མར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ མར་སྒྲིབ་པའི་ དུས་ཚོད་ཨིན། མར་ངོའི་ དུས་ཆེན་ ཚེས་ ༢༥ དེ་ མཁའ་འགྲོའི་ དུས་ཆེན་ཨིན་པས། དུས་ཆེན་དེ་ཚུའི་ནང་ ང་བཅས་ར་ཚུ་གིས་ ཕྱག་དང་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ག་ཅི་ར་ འབད་ཚུགས་རུང་ ཕན་ཡོན་ བདུན་འགྱུར་གྱིས་ འཕེལ་འགྱོཝ་མ་ཚད་ བསོད་ནམས་ ཚད་མེདཔ་ཅིག་ བསགསཔ་ཨིན་ ཟེར་ སངས་རྒྱས་ཀྱི་ མདོ་དང་ རྒྱུད་སྡེ་ཚུ་གི་ནང་ལས་ ཐོནམ་ཨིན་པས།
ད་རེས་ ང་བཅས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ ཚེས་བཅུ་འདི་ཡང་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ཚུ་ལས་ མང་ཆེ་ཤོས་ ཡར་ངོའི་ དུས་ཆེན་ལུ་ ཕོགཔ་ཨིན། ཡར་ངོའི་ དུས་ཆེན་དེ་ ཨོ་རྒྱན་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན་ ཁྱད་པར་ཅན་ཨིན། ང་བཅས་ ག་ར་ འབད་རུང་ དུས་ཆེན་འདི་ཁར་ ཕྱག་དང་ མཆོད་པ་ ལ་སོགས་པ་ རྣམ་དཀར་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་པ་ཅིན་ ཚེ་ད་རེས་ རྐྱེན་དང་ བར་ཆད་ བསལ་ཏེ་ བསམ་པའི་ དོན་ཚུ་ འགྲུབ་ཚུགས་ནི་དང་། ཚེ་ཕྱི་མར་ ངན་སོང་ལུ་ འགྱོ་མ་དགོ་པའི་ བསོད་ནམས་དང་ ཕན་ཡོན་ ཚད་མེདཔ་ཅིག་ འཐོབ་ནི་ཨིན།
དེ་དང་འདྲཝ་འབད་ གཡུས་ཚན་ཚུའི་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི་དང་། ལོ་ཕྱུགས་ རྟག་ཏུ་ ལེགས་ག་ མི་ལེགས། ནད་མུག་ འཁྲུགས་རྩོད་ཚུ་ འབྱུང་ག་ མི་འབྱུང་། བྱ་བ་ ལམ་འགྲོ་ཚུ་ ལེགས་ཤོམ་ འོང་ག་ མི་འོང་། ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་འབད་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ སྐྱ་སེར་ ཕོ་མོ་ ག་ར་གིས་ ཚེས་བཅུའི་ སྐབས་ལུ་ རྟེན་འབྲེལ་ འཁྱུག་མ་བཅུག་པར་ བཟང་པོའི་ རྟེན་འབྲེལ་ བསྒྲིགས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་ དད་གུས་སྤྲོ་གསུམ་གྱི་ ཐོག་ལས་ དཀར་པོ་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་དགོ་ ཟེར་ ཞུ་ནི་ཨིན།

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༡- དུས་ཚོད་ འབྱུང་ཐངས་ ག་དེ་སྦེ་ ཨིན་པས་གོ?', 'དུས་ཚོད་འདི་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་ཨིན།', null, '[{"point": "སྐད་ཅིག་མ → དབུགས → ཆུ་སྲང → ཆུ་ཚོད → ཉིན་ཞག → བདུན་ཕྲག → ཟླཝ → ལོ - རིམ་པ་བཞིན་ (ཆ་ཚང ༣; ཆ་ཤས ༡-༢)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2011r2-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ ལན་བྲིས།

༉ སྤྱིར་ འཇིག་རྟེན་འདི་ནང་ དུས་ཚོད་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག། བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་དང་གཅིག་ཁར་ སྔོན་བྱོན་ རྒྱལ་བ་གོངམ་ཚུ་གིས་ ང་བཅས་ འགྲོ་བ་སེམས་ཅན་ཚུ་ སྡུག་བསྔལ་ལས་ འགྲོལ་ཐབས་ལུ་ ལོ་འཁོར་གཅིག་གི་ནང་འཁོད་ལུ་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ བསམ་བརྗོད་ལས་འདསཔ་ འབད་ཡོད།
ཨིན་རུང་ དེ་ཚུ་ མདོར་བསྡུས་ཏེ་ སྤྱིར་བཏང་ ཟླ་རིམ་བཞིན་དུ་ བརྩི་སྲོལ་ཡོད་མི་ ཉ་སྟོང་བརྒྱད་གསུམ་གྱི་ དུས་ཆེན་གསུམ་ དེ་གུར་ ཡར་ངོ་དང་ མར་ངོའི་ དུས་ཆེན་ ཟེར་ཡོད་མི་ཚུ་ རིམ་པ་བཞིན་དུ་ ཞུ་བ་ཅིན། ཉ་ཟེར་ ཟླཝ་ ཐད་སྒོར་སྒོར་ འགྱོ་བའི་ དུས་ཚོད་ ཚེས་བཅོ་ལྔ་ལུ་ཨིན། དེ་ལུ་ ཟླཝ་ཉ་གང་ ཟེར་ཡང་ སླབ་ཨིན། ཚེས་བཅོ་ལྔ་དེ་ སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན་དང་། སྟོང་ཟེར་ ཟླཝ་ ཤར་ནི་མེད་པའི་ དུས་ཚོད་ ཚེས་ ༣༠ ཨིན། དེ་ལུ་ ཟླཝ་མེདཔ་ལས་ སྟོང་དང་ ཡང་ཅིན་ གནམ་གང་ ཟེར་ཡང་ སླབ་ཨིན། གནམ་གང་དེ་ སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན་ཨིན། བརྒྱད་ཟེར་ ཚེས་ ༨ ལུ་ སླབ་ཨིན། ཚེས་བརྒྱད་འདི་ སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན་ཨིན་པས། ཡར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ ཡར་འཕེལ་གྱི་ དུས་ཚོད་དང་ ཡར་ངོའི་ དུས་ཆེན་ ཚེས་ ༡༠ ཐམ་དེ་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན། མར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ མར་སྒྲིབ་པའི་ དུས་ཚོད་ཨིན། མར་ངོའི་ དུས་ཆེན་ ཚེས་ ༢༥ དེ་ མཁའ་འགྲོའི་ དུས་ཆེན་ཨིན་པས། དུས་ཆེན་དེ་ཚུའི་ནང་ ང་བཅས་ར་ཚུ་གིས་ ཕྱག་དང་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ག་ཅི་ར་ འབད་ཚུགས་རུང་ ཕན་ཡོན་ བདུན་འགྱུར་གྱིས་ འཕེལ་འགྱོཝ་མ་ཚད་ བསོད་ནམས་ ཚད་མེདཔ་ཅིག་ བསགསཔ་ཨིན་ ཟེར་ སངས་རྒྱས་ཀྱི་ མདོ་དང་ རྒྱུད་སྡེ་ཚུ་གི་ནང་ལས་ ཐོནམ་ཨིན་པས།
ད་རེས་ ང་བཅས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ ཚེས་བཅུ་འདི་ཡང་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ཚུ་ལས་ མང་ཆེ་ཤོས་ ཡར་ངོའི་ དུས་ཆེན་ལུ་ ཕོགཔ་ཨིན། ཡར་ངོའི་ དུས་ཆེན་དེ་ ཨོ་རྒྱན་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན་ ཁྱད་པར་ཅན་ཨིན། ང་བཅས་ ག་ར་ འབད་རུང་ དུས་ཆེན་འདི་ཁར་ ཕྱག་དང་ མཆོད་པ་ ལ་སོགས་པ་ རྣམ་དཀར་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་པ་ཅིན་ ཚེ་ད་རེས་ རྐྱེན་དང་ བར་ཆད་ བསལ་ཏེ་ བསམ་པའི་ དོན་ཚུ་ འགྲུབ་ཚུགས་ནི་དང་། ཚེ་ཕྱི་མར་ ངན་སོང་ལུ་ འགྱོ་མ་དགོ་པའི་ བསོད་ནམས་དང་ ཕན་ཡོན་ ཚད་མེདཔ་ཅིག་ འཐོབ་ནི་ཨིན།
དེ་དང་འདྲཝ་འབད་ གཡུས་ཚན་ཚུའི་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི་དང་། ལོ་ཕྱུགས་ རྟག་ཏུ་ ལེགས་ག་ མི་ལེགས། ནད་མུག་ འཁྲུགས་རྩོད་ཚུ་ འབྱུང་ག་ མི་འབྱུང་། བྱ་བ་ ལམ་འགྲོ་ཚུ་ ལེགས་ཤོམ་ འོང་ག་ མི་འོང་། ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་འབད་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ སྐྱ་སེར་ ཕོ་མོ་ ག་ར་གིས་ ཚེས་བཅུའི་ སྐབས་ལུ་ རྟེན་འབྲེལ་ འཁྱུག་མ་བཅུག་པར་ བཟང་པོའི་ རྟེན་འབྲེལ་ བསྒྲིགས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་ དད་གུས་སྤྲོ་གསུམ་གྱི་ ཐོག་ལས་ དཀར་པོ་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་དགོ་ ཟེར་ ཞུ་ནི་ཨིན།

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༢- སྤྱིར་བཏང་ལུ་ ཆུ་ཚོད་དང་ ཉིན་ཞག་ བདུན་ཕྲག་ཚུ་ ག་དེམ་ཅིག་གིས་ ཉིན་ཞག་དང་ བདུན་ཕྲག་ ཟླཝ་ཚུ་ བརྩིཝ་ཨིན་ན་ ཁ་གསལ་བྲིས།', 'སྤྱིར་བཏང་ ཆུ་ཚོད་ ༢༤ ལུ་ ཉིན་ཞག་ ༡ བརྩིཝ་ཨིན། ཉིན་ཞག་ ༧ ལུ་ བདུན་ཕྲག་ ༡ དང་ ཉིན་ཞག་ ༣༠ དེ་ཅིག་ (བདུན་ཕྲག་ ༤ དེ་ཅིག) ལུ་ ཟླཝ་ ༡ བརྩིཝ་ཨིན།', null, '[{"point": "ཆུ་ཚོད་ ༢༤ ལུ་ ཉིན་ཞག་ ༡ (༡)། ཉིན་ཞག་ ༧ ལུ་ བདུན་ཕྲག་ ༡ (༡)། ཉིན་ཞག་ ༣༠ / བདུན་ཕྲག་ ༤ དེ་ཅིག་ལུ་ ཟླཝ་ ༡ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "The answer is general knowledge, not in the passage: modern reckoning 24 hours a day, 7 days a week, about 30 days (4 weeks) a month; traditional reckoning (60 ཆུ་ཚོད a day, each about 24 minutes) also accepted - a teacher should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2011r2-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ ལན་བྲིས།

༉ སྤྱིར་ འཇིག་རྟེན་འདི་ནང་ དུས་ཚོད་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག། བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་དང་གཅིག་ཁར་ སྔོན་བྱོན་ རྒྱལ་བ་གོངམ་ཚུ་གིས་ ང་བཅས་ འགྲོ་བ་སེམས་ཅན་ཚུ་ སྡུག་བསྔལ་ལས་ འགྲོལ་ཐབས་ལུ་ ལོ་འཁོར་གཅིག་གི་ནང་འཁོད་ལུ་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ བསམ་བརྗོད་ལས་འདསཔ་ འབད་ཡོད།
ཨིན་རུང་ དེ་ཚུ་ མདོར་བསྡུས་ཏེ་ སྤྱིར་བཏང་ ཟླ་རིམ་བཞིན་དུ་ བརྩི་སྲོལ་ཡོད་མི་ ཉ་སྟོང་བརྒྱད་གསུམ་གྱི་ དུས་ཆེན་གསུམ་ དེ་གུར་ ཡར་ངོ་དང་ མར་ངོའི་ དུས་ཆེན་ ཟེར་ཡོད་མི་ཚུ་ རིམ་པ་བཞིན་དུ་ ཞུ་བ་ཅིན། ཉ་ཟེར་ ཟླཝ་ ཐད་སྒོར་སྒོར་ འགྱོ་བའི་ དུས་ཚོད་ ཚེས་བཅོ་ལྔ་ལུ་ཨིན། དེ་ལུ་ ཟླཝ་ཉ་གང་ ཟེར་ཡང་ སླབ་ཨིན། ཚེས་བཅོ་ལྔ་དེ་ སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན་དང་། སྟོང་ཟེར་ ཟླཝ་ ཤར་ནི་མེད་པའི་ དུས་ཚོད་ ཚེས་ ༣༠ ཨིན། དེ་ལུ་ ཟླཝ་མེདཔ་ལས་ སྟོང་དང་ ཡང་ཅིན་ གནམ་གང་ ཟེར་ཡང་ སླབ་ཨིན། གནམ་གང་དེ་ སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན་ཨིན། བརྒྱད་ཟེར་ ཚེས་ ༨ ལུ་ སླབ་ཨིན། ཚེས་བརྒྱད་འདི་ སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན་ཨིན་པས། ཡར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ ཡར་འཕེལ་གྱི་ དུས་ཚོད་དང་ ཡར་ངོའི་ དུས་ཆེན་ ཚེས་ ༡༠ ཐམ་དེ་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན། མར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ མར་སྒྲིབ་པའི་ དུས་ཚོད་ཨིན། མར་ངོའི་ དུས་ཆེན་ ཚེས་ ༢༥ དེ་ མཁའ་འགྲོའི་ དུས་ཆེན་ཨིན་པས། དུས་ཆེན་དེ་ཚུའི་ནང་ ང་བཅས་ར་ཚུ་གིས་ ཕྱག་དང་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ག་ཅི་ར་ འབད་ཚུགས་རུང་ ཕན་ཡོན་ བདུན་འགྱུར་གྱིས་ འཕེལ་འགྱོཝ་མ་ཚད་ བསོད་ནམས་ ཚད་མེདཔ་ཅིག་ བསགསཔ་ཨིན་ ཟེར་ སངས་རྒྱས་ཀྱི་ མདོ་དང་ རྒྱུད་སྡེ་ཚུ་གི་ནང་ལས་ ཐོནམ་ཨིན་པས།
ད་རེས་ ང་བཅས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ ཚེས་བཅུ་འདི་ཡང་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ཚུ་ལས་ མང་ཆེ་ཤོས་ ཡར་ངོའི་ དུས་ཆེན་ལུ་ ཕོགཔ་ཨིན། ཡར་ངོའི་ དུས་ཆེན་དེ་ ཨོ་རྒྱན་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན་ ཁྱད་པར་ཅན་ཨིན། ང་བཅས་ ག་ར་ འབད་རུང་ དུས་ཆེན་འདི་ཁར་ ཕྱག་དང་ མཆོད་པ་ ལ་སོགས་པ་ རྣམ་དཀར་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་པ་ཅིན་ ཚེ་ད་རེས་ རྐྱེན་དང་ བར་ཆད་ བསལ་ཏེ་ བསམ་པའི་ དོན་ཚུ་ འགྲུབ་ཚུགས་ནི་དང་། ཚེ་ཕྱི་མར་ ངན་སོང་ལུ་ འགྱོ་མ་དགོ་པའི་ བསོད་ནམས་དང་ ཕན་ཡོན་ ཚད་མེདཔ་ཅིག་ འཐོབ་ནི་ཨིན།
དེ་དང་འདྲཝ་འབད་ གཡུས་ཚན་ཚུའི་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི་དང་། ལོ་ཕྱུགས་ རྟག་ཏུ་ ལེགས་ག་ མི་ལེགས། ནད་མུག་ འཁྲུགས་རྩོད་ཚུ་ འབྱུང་ག་ མི་འབྱུང་། བྱ་བ་ ལམ་འགྲོ་ཚུ་ ལེགས་ཤོམ་ འོང་ག་ མི་འོང་། ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་འབད་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ སྐྱ་སེར་ ཕོ་མོ་ ག་ར་གིས་ ཚེས་བཅུའི་ སྐབས་ལུ་ རྟེན་འབྲེལ་ འཁྱུག་མ་བཅུག་པར་ བཟང་པོའི་ རྟེན་འབྲེལ་ བསྒྲིགས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་ དད་གུས་སྤྲོ་གསུམ་གྱི་ ཐོག་ལས་ དཀར་པོ་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་དགོ་ ཟེར་ ཞུ་ནི་ཨིན།

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༣- ཉ་སྟོང་བརྒྱད་གསུམ་ ཟེར་མི་འདི་ ཚེས་ ག་ཅི་ལུ་ར་ ཕོགཔ་སྨོ?', 'ཉ་ཟེར་མི་ ཚེས་ ༡༥ (སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན)། སྟོང་ ཟེར་མི་ ཚེས་ ༣༠ (གནམ་གང་ - སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན)། བརྒྱད་ ཟེར་མི་ ཚེས་ ༨ (སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན) ལུ་ ཕོགཔ་ཨིན།', null, '[{"point": "ཉ - ཚེས་ ༡༥ (སྣང་བ་མཐའ་ཡས)། སྟོང - ཚེས་ ༣༠ (གནམ་གང - སངས་རྒྱས་བཅོམ་ལྡན་འདས)། བརྒྱད - ཚེས་ ༨ (སྨན་ལྷ) - ༡ རེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2011r2-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ ལན་བྲིས།

༉ སྤྱིར་ འཇིག་རྟེན་འདི་ནང་ དུས་ཚོད་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག། བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་དང་གཅིག་ཁར་ སྔོན་བྱོན་ རྒྱལ་བ་གོངམ་ཚུ་གིས་ ང་བཅས་ འགྲོ་བ་སེམས་ཅན་ཚུ་ སྡུག་བསྔལ་ལས་ འགྲོལ་ཐབས་ལུ་ ལོ་འཁོར་གཅིག་གི་ནང་འཁོད་ལུ་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ བསམ་བརྗོད་ལས་འདསཔ་ འབད་ཡོད།
ཨིན་རུང་ དེ་ཚུ་ མདོར་བསྡུས་ཏེ་ སྤྱིར་བཏང་ ཟླ་རིམ་བཞིན་དུ་ བརྩི་སྲོལ་ཡོད་མི་ ཉ་སྟོང་བརྒྱད་གསུམ་གྱི་ དུས་ཆེན་གསུམ་ དེ་གུར་ ཡར་ངོ་དང་ མར་ངོའི་ དུས་ཆེན་ ཟེར་ཡོད་མི་ཚུ་ རིམ་པ་བཞིན་དུ་ ཞུ་བ་ཅིན། ཉ་ཟེར་ ཟླཝ་ ཐད་སྒོར་སྒོར་ འགྱོ་བའི་ དུས་ཚོད་ ཚེས་བཅོ་ལྔ་ལུ་ཨིན། དེ་ལུ་ ཟླཝ་ཉ་གང་ ཟེར་ཡང་ སླབ་ཨིན། ཚེས་བཅོ་ལྔ་དེ་ སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན་དང་། སྟོང་ཟེར་ ཟླཝ་ ཤར་ནི་མེད་པའི་ དུས་ཚོད་ ཚེས་ ༣༠ ཨིན། དེ་ལུ་ ཟླཝ་མེདཔ་ལས་ སྟོང་དང་ ཡང་ཅིན་ གནམ་གང་ ཟེར་ཡང་ སླབ་ཨིན། གནམ་གང་དེ་ སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན་ཨིན། བརྒྱད་ཟེར་ ཚེས་ ༨ ལུ་ སླབ་ཨིན། ཚེས་བརྒྱད་འདི་ སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན་ཨིན་པས། ཡར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ ཡར་འཕེལ་གྱི་ དུས་ཚོད་དང་ ཡར་ངོའི་ དུས་ཆེན་ ཚེས་ ༡༠ ཐམ་དེ་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན། མར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ མར་སྒྲིབ་པའི་ དུས་ཚོད་ཨིན། མར་ངོའི་ དུས་ཆེན་ ཚེས་ ༢༥ དེ་ མཁའ་འགྲོའི་ དུས་ཆེན་ཨིན་པས། དུས་ཆེན་དེ་ཚུའི་ནང་ ང་བཅས་ར་ཚུ་གིས་ ཕྱག་དང་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ག་ཅི་ར་ འབད་ཚུགས་རུང་ ཕན་ཡོན་ བདུན་འགྱུར་གྱིས་ འཕེལ་འགྱོཝ་མ་ཚད་ བསོད་ནམས་ ཚད་མེདཔ་ཅིག་ བསགསཔ་ཨིན་ ཟེར་ སངས་རྒྱས་ཀྱི་ མདོ་དང་ རྒྱུད་སྡེ་ཚུ་གི་ནང་ལས་ ཐོནམ་ཨིན་པས།
ད་རེས་ ང་བཅས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ ཚེས་བཅུ་འདི་ཡང་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ཚུ་ལས་ མང་ཆེ་ཤོས་ ཡར་ངོའི་ དུས་ཆེན་ལུ་ ཕོགཔ་ཨིན། ཡར་ངོའི་ དུས་ཆེན་དེ་ ཨོ་རྒྱན་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན་ ཁྱད་པར་ཅན་ཨིན། ང་བཅས་ ག་ར་ འབད་རུང་ དུས་ཆེན་འདི་ཁར་ ཕྱག་དང་ མཆོད་པ་ ལ་སོགས་པ་ རྣམ་དཀར་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་པ་ཅིན་ ཚེ་ད་རེས་ རྐྱེན་དང་ བར་ཆད་ བསལ་ཏེ་ བསམ་པའི་ དོན་ཚུ་ འགྲུབ་ཚུགས་ནི་དང་། ཚེ་ཕྱི་མར་ ངན་སོང་ལུ་ འགྱོ་མ་དགོ་པའི་ བསོད་ནམས་དང་ ཕན་ཡོན་ ཚད་མེདཔ་ཅིག་ འཐོབ་ནི་ཨིན།
དེ་དང་འདྲཝ་འབད་ གཡུས་ཚན་ཚུའི་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི་དང་། ལོ་ཕྱུགས་ རྟག་ཏུ་ ལེགས་ག་ མི་ལེགས། ནད་མུག་ འཁྲུགས་རྩོད་ཚུ་ འབྱུང་ག་ མི་འབྱུང་། བྱ་བ་ ལམ་འགྲོ་ཚུ་ ལེགས་ཤོམ་ འོང་ག་ མི་འོང་། ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་འབད་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ སྐྱ་སེར་ ཕོ་མོ་ ག་ར་གིས་ ཚེས་བཅུའི་ སྐབས་ལུ་ རྟེན་འབྲེལ་ འཁྱུག་མ་བཅུག་པར་ བཟང་པོའི་ རྟེན་འབྲེལ་ བསྒྲིགས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་ དད་གུས་སྤྲོ་གསུམ་གྱི་ ཐོག་ལས་ དཀར་པོ་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་དགོ་ ཟེར་ ཞུ་ནི་ཨིན།

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༤- དུས་ཆེན་ཚུ་གི་ སྐབས་ལུ་ ངལ་གསོ་ མེད་པ་ཅིན་ ག་ཅི་ར་ འབད་ནི་ཡོདཔ་སྨོ? བསམ་འཆར་བྲིས།', 'ངལ་གསོ་ མེད་རུང་ ཞྭ་ཏོ་ ལཱ་ལས་ ཕྱི་རུ་ ལྷ་ཁང་ལུ་ ཕྱག་དང་ མཆོད་པ་ ཕུལ་ནི། ཁ་ཐུན་ དགེ་སྦྱོར་ འབད་ནི། ཤ་ མ་ཟ་བར་ སྲོག་ བསྐྱབ་ནི། ལཱ་ལུ་ དགེ་བའི་ སེམས་ཐོག་ལས་ འབད་ནི་ ཚུ་ འབད་ཚུགས།', null, '[{"point": "ཕྱག་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ལྷ་ཁང་ལུ་ སྐོར་བ་ ཤ་ མ་ཟ་ནི་ ཚེ་ཐར་ ལ་སོགས་པ་ དགེ་བའི་ལཱ་ - ལཱ་ཡོད་རུང་ ཕྱི་རུ་ ཡང་ན་ ལཱ་འབད་བའི་ སྐབས་ ཁ་ཐུན་ - བསམ་འཆར་ ཚུལ་མཐུན་ (༣)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Opinion question: any sensible answer is accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2011r2-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ཚུ་གི་ ལན་བྲིས།

༉ སྤྱིར་ འཇིག་རྟེན་འདི་ནང་ དུས་ཚོད་ སྐད་ཅིག་མ་ལས་ འགོ་བཙུགས་ཏེ་ དབུགས། དབུགས་ལས་ ཆུ་སྲང་། ཆུ་སྲང་ལས་ ཆུ་ཚོད། ཆུ་ཚོད་ལས་ ཉིན་ཞག ཉིན་ཞག་ལས་ བདུན་ཕྲག། བདུན་ཕྲག་ལས་ ཟླཝ། ཟླཝ་ལས་ ལོ་ ཟེར་ རིམ་པ་བཞིན་དུ་ འབྱུངམ་དང་གཅིག་ཁར་ སྔོན་བྱོན་ རྒྱལ་བ་གོངམ་ཚུ་གིས་ ང་བཅས་ འགྲོ་བ་སེམས་ཅན་ཚུ་ སྡུག་བསྔལ་ལས་ འགྲོལ་ཐབས་ལུ་ ལོ་འཁོར་གཅིག་གི་ནང་འཁོད་ལུ་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ བསམ་བརྗོད་ལས་འདསཔ་ འབད་ཡོད།
ཨིན་རུང་ དེ་ཚུ་ མདོར་བསྡུས་ཏེ་ སྤྱིར་བཏང་ ཟླ་རིམ་བཞིན་དུ་ བརྩི་སྲོལ་ཡོད་མི་ ཉ་སྟོང་བརྒྱད་གསུམ་གྱི་ དུས་ཆེན་གསུམ་ དེ་གུར་ ཡར་ངོ་དང་ མར་ངོའི་ དུས་ཆེན་ ཟེར་ཡོད་མི་ཚུ་ རིམ་པ་བཞིན་དུ་ ཞུ་བ་ཅིན། ཉ་ཟེར་ ཟླཝ་ ཐད་སྒོར་སྒོར་ འགྱོ་བའི་ དུས་ཚོད་ ཚེས་བཅོ་ལྔ་ལུ་ཨིན། དེ་ལུ་ ཟླཝ་ཉ་གང་ ཟེར་ཡང་ སླབ་ཨིན། ཚེས་བཅོ་ལྔ་དེ་ སངས་རྒྱས་ སྣང་བ་མཐའ་ཡས་ཀྱི་ དུས་ཆེན་དང་། སྟོང་ཟེར་ ཟླཝ་ ཤར་ནི་མེད་པའི་ དུས་ཚོད་ ཚེས་ ༣༠ ཨིན། དེ་ལུ་ ཟླཝ་མེདཔ་ལས་ སྟོང་དང་ ཡང་ཅིན་ གནམ་གང་ ཟེར་ཡང་ སླབ་ཨིན། གནམ་གང་དེ་ སངས་རྒྱས་ བཅོམ་ལྡན་འདས་ཀྱི་ དུས་ཆེན་ཨིན། བརྒྱད་ཟེར་ ཚེས་ ༨ ལུ་ སླབ་ཨིན། ཚེས་བརྒྱད་འདི་ སངས་རྒྱས་ སྨན་ལྷའི་ དུས་ཆེན་ཨིན་པས། ཡར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ ཡར་འཕེལ་གྱི་ དུས་ཚོད་དང་ ཡར་ངོའི་ དུས་ཆེན་ ཚེས་ ༡༠ ཐམ་དེ་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན། མར་ངོ་ཟེར་མི་དེ་ ཟླཝ་ མར་སྒྲིབ་པའི་ དུས་ཚོད་ཨིན། མར་ངོའི་ དུས་ཆེན་ ཚེས་ ༢༥ དེ་ མཁའ་འགྲོའི་ དུས་ཆེན་ཨིན་པས། དུས་ཆེན་དེ་ཚུའི་ནང་ ང་བཅས་ར་ཚུ་གིས་ ཕྱག་དང་ མཆོད་པ་ ཁ་ཐུན་ དགེ་སྦྱོར་ ག་ཅི་ར་ འབད་ཚུགས་རུང་ ཕན་ཡོན་ བདུན་འགྱུར་གྱིས་ འཕེལ་འགྱོཝ་མ་ཚད་ བསོད་ནམས་ ཚད་མེདཔ་ཅིག་ བསགསཔ་ཨིན་ ཟེར་ སངས་རྒྱས་ཀྱི་ མདོ་དང་ རྒྱུད་སྡེ་ཚུ་གི་ནང་ལས་ ཐོནམ་ཨིན་པས།
ད་རེས་ ང་བཅས་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ ཚེས་བཅུ་འདི་ཡང་ བྱིན་གྱིས་བརླབས་པའི་ དུས་ཆེན་ཚུ་ལས་ མང་ཆེ་ཤོས་ ཡར་ངོའི་ དུས་ཆེན་ལུ་ ཕོགཔ་ཨིན། ཡར་ངོའི་ དུས་ཆེན་དེ་ ཨོ་རྒྱན་ གུ་རུ་རིན་པོ་ཆེའི་ དུས་ཆེན་ ཁྱད་པར་ཅན་ཨིན། ང་བཅས་ ག་ར་ འབད་རུང་ དུས་ཆེན་འདི་ཁར་ ཕྱག་དང་ མཆོད་པ་ ལ་སོགས་པ་ རྣམ་དཀར་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་པ་ཅིན་ ཚེ་ད་རེས་ རྐྱེན་དང་ བར་ཆད་ བསལ་ཏེ་ བསམ་པའི་ དོན་ཚུ་ འགྲུབ་ཚུགས་ནི་དང་། ཚེ་ཕྱི་མར་ ངན་སོང་ལུ་ འགྱོ་མ་དགོ་པའི་ བསོད་ནམས་དང་ ཕན་ཡོན་ ཚད་མེདཔ་ཅིག་ འཐོབ་ནི་ཨིན།
དེ་དང་འདྲཝ་འབད་ གཡུས་ཚན་ཚུའི་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི་དང་། ལོ་ཕྱུགས་ རྟག་ཏུ་ ལེགས་ག་ མི་ལེགས། ནད་མུག་ འཁྲུགས་རྩོད་ཚུ་ འབྱུང་ག་ མི་འབྱུང་། བྱ་བ་ ལམ་འགྲོ་ཚུ་ ལེགས་ཤོམ་ འོང་ག་ མི་འོང་། ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་འབད་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ཨིན། དེ་འབདཝ་ལས་ ང་བཅས་ སྐྱ་སེར་ ཕོ་མོ་ ག་ར་གིས་ ཚེས་བཅུའི་ སྐབས་ལུ་ རྟེན་འབྲེལ་ འཁྱུག་མ་བཅུག་པར་ བཟང་པོའི་ རྟེན་འབྲེལ་ བསྒྲིགས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་ དད་གུས་སྤྲོ་གསུམ་གྱི་ ཐོག་ལས་ དཀར་པོ་ དགེ་བའི་ ལཱ་ལུ་ བརྩོན་གནང་དགོ་ ཟེར་ ཞུ་ནི་ཨིན།

འོག་གི་དྲི་བ་ ག་རའི་ལན་ རྐྱབ་དགོ། (༥x༣=༡༥)
༥- ཚེས་བཅུའི་ སྐབས་སུ་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་ སྒྲིག་དགོ་ ཟེར་བའི་ ཁུངས་ ག་ཅི་འབད་ཨིན་ན?', 'གཡུས་ཚན་ནང་ ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི། ལོ་ཕྱུགས་ ལེགས་ནི། ནད་མུག་ འཁྲུགས་རྩོད་ མ་འབྱུང་ནི། བྱ་བ་ ལམ་འགྲོ་ ལེགས་ནི་ ཚུ་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ ལེགས་ཤོམ་ སྒྲིག་ མི་སྒྲིག་ལུ་ རག་ལསཔ་ལས་ཨིན།', null, '[{"point": "ཆར་ཆུ་ དུས་ལུ་ འབབས་ནི། ལོ་ཕྱུགས་ ལེགས་ནི། ནད་མུག་ འཁྲུགས་རྩོད་ མ་འབྱུང་ནི། བྱ་བ་ ལམ་འགྲོ་ ལེགས་ནི་ - ལེགས་ཉེས་ ག་ར་ ཚེས་བཅུའི་ རྟེན་འབྲེལ་ལུ་ རག་ལསཔ་ལས (༣)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2011r2-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ དབྱིན་སྐད་ནང་ བཀོད་དེ་ཡོད་མི་དེ་ ཚིག་འབྲུ་གཅིག་ར་ མ་ལུས་པར་ ཆ་མཉམ་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་རྐྱབ་སྟེ་བྲིས། འབྲི་བཀོད་ཡང་ དབྱིན་སྐད་ནང་ ག་ཨིནམ་འབད་ འབྲི་དགོཔ་ཨིན། (སྐུགས་ ༡༥)

ANNOUNCEMENT
DZONGKHAG ADMINISTRATION
Sarpang
SARDZONG/REVENUE/11/2011/2103

Dzongkhag Administration, Sarpang is pleased to announce that the Annual Mandarin Auction is finalized to be held on 20/10/2011, 10 am at DYT hall. Therefore, all interested buyers are invited to participate in the auction. Interested buyers are asked to visit the orchard of all 7 (seven) Gewogs prior to the auction. Dzongkhag Administration will not be held responsible for any inconvenience caused by not complying to the above notice. Orchard in a single Gewog will be considered as one package.
For further information, please contact Dzongkhag Agriculture Division at 06-365454.
Dzongda', 'ལན་གྱི་དཔེ།

གསལ་བསྒྲགས།
རྫོང་ཁག་བདག་སྐྱོང་།
གསར་སྤང་།
ཡིག་ཨང་། SARDZONG/REVENUE/11/2011/2103

གསར་སྤང་ རྫོང་ཁག་བདག་སྐྱོང་གིས་ ལོ་བསྟར་ ཚ་ལུ་མའི་ རིན་བསྡུར་འདི་ སྤྱི་ཚེས་ ༢༠/༡༠/༢༠༡༡ ཕྱི་ཆ་ ཆུ་ཚོད་ ༡༠ ལུ་ རྫོང་ཁག་ཡར་རྒྱས་ཚོགས་ཆུང་གི་ ཚོགས་ཁང་ནང་ འཚོགས་ནི་ཨིན་པའི་ གཏན་འཁེལ་ ཐག་བཅད་ཡོདཔ་ དགའ་ཚོར་ཐོག་ལས་ གསལ་བསྒྲགས་ཞུ་ནི་ཨིན། དེ་འབདཝ་ལས་ ཉོ་མི་ ངང་འདོད་ཡོད་མི་ ག་ར་ རིན་བསྡུར་ནང་ བཅའ་མར་གཏོགས་ནི་ལུ་ མགྲོན་བརྡ་ཞུ་ཨིན། ཉོ་མི་ ངང་འདོད་ཡོད་མི་ཚུ་གིས་ རིན་བསྡུར་ མ་འབད་བའི་ ཧེ་མ་ རྒེད་འོག་ ༧ (བདུན) ཆ་ར་གི་ ཚ་ལུ་མའི་ ཤིང་ཚལ་ཚུ་ལུ་ བལྟ་བར་ འགྱོ་དགོ། གོང་གི་ གསལ་བསྒྲགས་དང་ མ་འཁྲིལ་བའི་ རྐྱེན་ལས་ དཀའ་ངལ་ ག་ཅི་ར་ བྱུང་རུང་ རྫོང་ཁག་བདག་སྐྱོང་གིས་ འགན་ མི་འཁུར། རྒེད་འོག་ གཅིག་གི་ ཤིང་ཚལ་ ཆ་མཉམ་ ཐུམ་སྒྲིལ་ གཅིག་སྦེ་ བརྩི་འཇོག་འབད་ནི་ཨིན།
གནས་ཚུལ་ ཁ་གསལ་ དགོས་མཁོ་ཡོད་པ་ཅིན་ རྫོང་ཁག་ སོ་ནམ་ལས་ཚན་ལུ་ ཁ་པར་ ༠༦-༣༦༥༤༥༤ ནང་ འབྲེལ་བ་ འཐབ་གནང་།
རྫོང་བདག', null, '[{"point": "འབྲི་བཀོད་ - གསལ་བསྒྲགས། རྫོང་ཁག་བདག་སྐྱོང་། གསར་སྤང་། ཡིག་ཨང་ (དབྱིན་སྐད་དང་ འདྲཝ)", "marks": 3}, {"point": "ལོ་བསྟར་ ཚ་ལུ་མ་ རིན་བསྡུར་ - ༢༠/༡༠/༢༠༡༡ ཆུ་ཚོད་ ༡༠ ལུ་ རྫོང་ཁག་ཡར་རྒྱས་ཚོགས་ཆུང་གི་ ཚོགས་ཁང་ནང་། ཉོ་མི་ ངང་འདོད་ཡོད་མི་ག་ར་ བཅའ་མར་གཏོགས།", "marks": 5}, {"point": "རིན་བསྡུར་ མ་འབད་བའི་ ཧེ་མ་ རྒེད་འོག་ ༧ གི་ ཚ་ལུ་མའི་ ཤིང་ཚལ་ ལུ་ བལྟ་དགོ། མ་འབད་ཚེ་ རྫོང་ཁག་གིས་ འགན་ མི་འཁུར། རྒེད་འོག་ ༡ གི་ ཤིང་ཚལ་ ཐུམ་སྒྲིལ་ ༡།", "marks": 5}, {"point": "བརྒྱུད་འཕྲིན་ - སོ་ནམ་ལས་ཚན། ཁ་པར་ ༠༦-༣༦༥༤༥༤། རྫོང་བདག ཚིག་ ཡིག་སྦྱོར།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Text from the PDF text layer (the font drops stacked letters); damaged parts checked against the page images - compare with the RCSC PDF.", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "English notice typed from the text layer; printed typos ''DzongkgagAdministration'' and ''Dzongkha administration'' corrected to ''Dzongkhag Administration''. A 2011 notice used as a translation text."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2011, round 2", "source": {"title": "BCSE 2011 Main Examination, General category, Paper I (Dzongkha)", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
commit;

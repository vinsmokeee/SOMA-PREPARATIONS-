-- ME Paper I (General, Dzongkha): BCSE 2016, round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་ དོན་ཚན་ གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༡- སློབ་གྲྭའི་སློབ་ཕྲུག་ཚུ་ལུ་ འགྲུལ་འཕྲིན་མོ་བཱ་ཡིལ་ ལག་ལེན་འཐབ་བཅུག་དགོཔ་འདི་ཁག་ཆེ། ཟེར་བའི་ བརྗོད་དོན་གྱི་ཐོག་ལུ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - རྒྱབ་སྐྱོར་ ཚད་འཛིན་དང་བཅས)

མགོ་བཙུགས། ད་རེས་ནངས་པ་ འགྲུལ་འཕྲིན་མོ་བཱ་ཡིལ་འདི་ མི་ཚེ་གི་ ཆ་ཤས་ཅིག་ ཆགས་ཏེ་ཡོད། སློབ་ཕྲུག་ཚུ་ལུ་ ལག་ལེན་འཐབ་བཅུག་ནི་འདི་ ཁག་ཆེ་ཟེར་ ང་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན་ རུང་ སྒྲིག་གཞི་དང་ ཚད་འཛིན་ དགོ།

སྒྲུབ་བྱེད།
༡. ཤེས་ཡོན་ - ཡོངས་འབྲེལ་ཐོག་ལས་ དཔེ་དེབ་ ཚིག་མཛོད་ ཞིབ་འཚོལ་ཚུ་ འཕྲལ་ར་ འཚོལ་ཚུགས། སློབ་སྦྱོང་ཌི་ཇི་ཊལ་ ལས་རིམ་ཚུ་ ལག་ལེན།
༢. ཕམ་དང་ འབྲེལ་བ་ - སློབ་གྲྭ་ རིང་སར་ཡོད་མི་ སློབ་ཕྲུག་ཚུ་གིས་ ཕམ་དང་ འབྲེལ་བ་ འཐབ་ཚུགས། ཉེན་ཁའི་སྐབས་ རོགས་རམ་ ཞུ་ཚུགས།
༣. ད་རེས་ནངས་པའི་ ལྕོགས་གྲུབ་ - ལཱ་གཡོག་ནང་ ཌི་ཇི་ཊལ་ ལག་ཆས་ ལག་ལེན་ ཤེས་དགོཔ་ཨིན།

ཉེན་ཁ་དང་ ཐབས་ཤེས། ཁ་པར་ནང་ ཨེབ་རྩེད་ (game) དང་ བརྙན་འཕྲིན་ ལུ་ དུས་ཚོད་ འཕྲོ་བརླག ལྷབ་ནི་ལུ་ བར་ཆད། ཡོངས་འབྲེལ་ཐོག་ ཉེན་ཁ། - སློབ་ཁང་ནང་ སློབ་དཔོན་གྱི་ བཀོད་རྒྱ་བཞིན་ རྐྱངམ་ཅིག་ ལག་ལེན། དུས་ཚོད་ ཚད་བཀག ཕམ་དང་ སློབ་གྲྭའི་ ལྟ་རྟོག

མཇུག་བསྡུ། ཁ་པར་འདི་ ལག་ཆས་ཅིག་ཨིན། ལེགས་ཤོམ་འབད་ ལག་ལེན་འཐབ་པ་ཅིན་ ཕན་ནུས་ཡོད། (རྒྱབ་འགལ་ ཕྱོགས་ བྲིས་རུང་ སྒྲུབ་བྱེད་ ཚུལ་མཐུན་ ཡོད་པ་ཅིན་ སྐུགས་ ཚང་བྱིན།)', null, '[{"point": "མགོ་བཙུགས། བརྗོད་དོན་ ངོ་སྤྲོད་ (སློབ་གྲྭ་ནང་ ཁ་པར་ / མོ་བཱ་ཡིལ་) དང་ རང་གི་ ལྟ་བ་ (རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ) གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "རྒྱབ་སྐྱོར་གྱི་ སྒྲུབ་བྱེད་ - ཡོངས་འབྲེལ་ལས་ ཤེས་ཡོན་ འཚོལ་ཚུགས། ཕམ་དང་ འབྲེལ་བ། ཉེན་སྲུང་། ཌི་ཇི་ཊལ་ ལྕོགས་གྲུབ།", "marks": 8}, {"point": "རྒྱབ་འགལ་ / ཉེན་ཁ་ - སློབ་སྦྱོང་ལུ་ བར་ཆད། ཨེབ་རྩེད་ (game) གི་ ཁ་ཆུ། ཡོངས་འབྲེལ་ནང་ ཉེན་ཁ། ཁྲིམས་འགལ། ལུས་སེམས་ཀྱི་ བདེ་ཐང་། - དེ་ཚུ་ ཚད་འཛིན་ (སྒྲིག་གཞི) ཐོག་ལས་ ཐབས་ཤེས།", "marks": 10}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Scan: the verb may read བཙུག; typed as བཅུག."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་ དོན་ཚན་ གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༢- འབྲུག་གི་ ན་གཞོན་ཚུ་གིས་ མ་འོངས་ ལྷ་གཡོག་གི་དོན་ལུ་ མཐོ་བསམ་ག་དེ་སྦེ་ར་ གཏང་དགོཔ་ཨིན་ན་དང་། དེ་དང་འབྲེལ་བའི་ བཅའ་སྒྲིག་ཚུ་ ག་དེ་སྦེ་ར་ རྐྱབ་དགོཔ་ཨིན་ན་ དེ་ཚུ་གཞི་བཞག་སྟེ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། ན་གཞོན་ཚུ་ འབྲུག་གི་ མ་འོངས་པའི་ རྒྱབ་རྟེན་ཨིན། ལཱ་གཡོག་ ལེགས་ཤོམ་ཅིག་ ཐོབ་ནི་གི་དོན་ལུ་ ད་ལས་ར་ མཐོ་བསམ་ ཚུལ་མཐུན་ གཏང་སྟེ་ བཅའ་སྒྲིག་ རྐྱབ་དགོ།

མཐོ་བསམ།
༡. རང་གི་ ཤེས་ཚད་ སྤྲོ་བ་ ལྕོགས་གྲུབ་ ཧ་གོ་སྟེ་ དམིགས་ཡུལ་ བཙུགས།
༢. ཞི་གཡོག་ རྐྱངམ་ཅིག་ མ་བལྟ་བར་ སྒེར་སྡེ་ རང་གཡོག་ ཞིང་ལཱ་ བཟོ་རིག་ ཚོང་ ལ་སོགས་པ་ ཡང་ བརྩི།
༣. ལཱ་ལུ་ མཐོ་དམན་ མེད། ལཱ་ཚུ་ ག་ར་ རྒྱལ་ཁབ་ལུ་ ཕན་ཐོགས།

བཅའ་སྒྲིག།
༡. ལྷབ་ནི་ ལེགས་ཤོམ་ - ཤེས་ཚད་ ཐོབ་ནི།
༢. ལག་ལེན་ ལྕོགས་གྲུབ་ - གློག་རིག ཁ་སླབ་ ཡི་གུ་ འབྲི་ ལག་རྩལ་ སྦྱོང་བརྡར།
༣. ཉམས་མྱོང་ - དང་འདོད་ཞབས་ཏོག ལཱ་ཡུན་ (internship)།
༤. ཞི་གཡོག་ཆོས་རྒྱུགས་ - ཧེ་མའི་ དྲི་ཤོག ཤེས་ཡོན་སྤྱི་ཚོགས་ ལྷག་ནི།
༥. སྤྱོད་ལམ་ - དུས་ཚོད་ བརྩི་ནི། དྲང་བདེན། བརྩོན་འགྲུས།

རྒྱུད་སྐུལ་ / མཇུག་བསྡུ། ན་གཞོན་ཆ་རོགས་ཚུ་ ལཱ་ ཆུང་ཀུ་ལས་ འགོ་བཙུགས་རུང་ བརྩོན་འགྲུས་ བསྐྱེད་པ་ཅིན་ མ་འོངས་པ་ ལེགས་ཤོམ་འོང་།', null, '[{"point": "མགོ་བཙུགས། ན་གཞོན་ཚུ་ རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ཨིནམ་དང་ ལཱ་གཡོག་ (ལྷ་གཡོག) གི་ ཁག་ཆེ་བ།", "marks": 6}, {"point": "མཐོ་བསམ་ - རང་གི་ ཤེས་ཚད་དང་ སྤྲོ་བ་ ཧ་གོ། ཞི་གཡོག་ རྐྱངམ་ཅིག་ མེན་པར་ སྒེར་སྡེ་ རང་གཡོག་ ཞིང་ལཱ་ བཟོ་རིག་ ལག་རྩལ་ ཡང་ བརྩི་ནི། ལཱ་ལུ་ མཐོ་དམན་ མ་བལྟ།", "marks": 8}, {"point": "བཅའ་སྒྲིག་ - ཤེས་ཡོན་ ལེགས་ཤོམ། ལག་ལེན་ ལྕོགས་གྲུབ་ སྦྱོང་བརྡར། ཉམས་མྱོང་ (དང་འདོད་ཞབས་ཏོག) ། ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་ གྲ་སྒྲིག ལཱ་གི་ སྤྱོད་ལམ།", "marks": 10}, {"point": "རྒྱུད་སྐུལ་ མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཤེས་རབ་རྩེ་མཐོ་རིམ་སློབ་གྲྭ་ལས་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ རྣམ་རྒྱལ་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་ཡོད་མི་ཞུ་ཡིག་གི་ དྲི་བ་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་གི་ལན་བྲིས། (ཞུ་ཡིག་ དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༡- འབྲུག་རྒྱང་བསྒྲགས་ལས་འཛིན་ནང་ལུ་ གནས་ཚུལ་རྩོམ་སྒྲིག་པའི་ གཡོག་གི་ ས་སྟོང་ཅིག་ཡོད་པའི་སྐོར་ ལས་སྡེ་དེ་ནང་གི་ འཛིན་སྐྱོང་མདོ་ཆེན་གྱིས་ ཁྱབ་བསྒྲགས་འབད་ཡོདཔ་ལས་ ཁྱོད་དེ་ནང་ སྤྲོ་བ་ཡོད་པའི་སྐོར་ལས་ གནད་དོན་ཚུ་བཙུགས་ཏེ་ དེང་རབས་ལམ་ལུགས་ཀྱི་ འབྲི་བཀོད་ཐོག་ལུ་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ གོ་གནས་འདི་ གདམ་ཁ་རྐྱབ་དགོ་པའི་གནད་དོན་དང་ ལྷ་གཡོག་དང་འབྲེལ་བའི་ ཧེ་མའི་ཉམས་མྱོང་། དེ་ལས་ གོ་སྐབས་ཐོབ་པ་ཅིན་ ཕྱག་ག་དེ་སྦེ་ར་ ཞུ་ནི་ཨིན་ན་ཚུ་ ཚུད་དགོ་པའི་ཁར་ དེང་རབས་ལམ་ལུགས་ཀྱི་ འབྲི་བཀོད་དང་ ཁྱད་ཆོས་ཚུ་ ག་ར་ཚངམ་འབད་ བྲི་དགོ།', 'ལན་གྱི་དཔེ།

རྣམ་རྒྱལ།
...... གཡུས། ...... རྫོང་ཁག  ཁ་པར་ ......                    སྤྱི་ཚེས། ......

སྐུ་མདུན།
འཛིན་སྐྱོང་མདོ་ཆེན་མཆོག
འབྲུག་རྒྱང་བསྒྲགས་ལས་འཛིན། ཐིམ་ཕུ།

དོན་ཚན། གནས་ཚུལ་རྩོམ་སྒྲིག་པའི་ ས་སྟོང་ལུ་ ཞུ་ཡིག།

ཞུ་དོན།
ལས་འཛིན་གྱིས་ ཁྱབ་བསྒྲགས་གནང་མི་ གནས་ཚུལ་རྩོམ་སྒྲིག་པའི་ ས་སྟོང་ལུ་ ང་ཞུ་ཡིག་ཕུལ་ནི་ཨིན།
༡. ང་གིས་ ཤེས་རབ་རྩེ་མཐོ་རིམ་སློབ་གྲྭ་ལས་ ...... ཤེས་ཚད་ ཐོབ་ཡོད། རྫོང་ཁ་དང་ ཨིང་ལིཤ་ གཉིས་ཆ་ར་ འབྲི་ ཁ་སླབ་ ཤེས་ཡོདཔ་དང་ གནས་ཚུལ་ ལས་སྡེ་ནང་ ལཱ་འབད་ནི་ལུ་ སྤྲོ་བ་ ཡོད།
༢. སློབ་གྲྭ་ནང་ སློབ་ཕྲུག་གི་ གསར་ཤོག་ རྩོམ་སྒྲིག་པ་ འབད་ ལོ་ ༢ ལཱ་ འབད་ཡི། ལྷོད་ཞིནམ་ལས་ ཡང་ ཟླ་ཝ་ ...... གསར་ཤོག་ ཅིག་ནང་ ལཱ་ཡུན་ (internship) འབད་དེ་ ཉམས་མྱོང་ ཐོབ་ཡོད།
༣. གོ་སྐབས་ གནང་པ་ཅིན་ གནས་ཚུལ་ ཁ་གསལ་ ཕྱོགས་རིས་མེད་པ་ དུས་ཚོད་ཁར་ བཀོད་དེ་ ལས་འཛིན་གྱི་ སྒྲིག་གཞི་ དང་འཁྲིལ་ ཕྱག་ཞབས་ཏོག་ ཞུ་ནི་ཨིན།

ཟུར་སྦྲགས། ཤེས་ཚད་ལག་ཁྱེར་ ངོ་སྤྲོད་ལག་ཁྱེར་ སྐྱེ་རིམ་ ཉམས་མྱོང་ ཡི་གུ།

ཞུ་མི།
(མཚན་རྟགས)
རྣམ་རྒྱལ།', null, '[{"point": "དེང་རབས་ ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མིའི་ཁ་བྱང་ (རྣམ་རྒྱལ།) སྤྱི་ཚེས་ ལེན་མིའི་ཁ་བྱང་ (འཛིན་སྐྱོང་མདོ་ཆེན། འབྲུག་རྒྱང་བསྒྲགས་ལས་འཛིན།) དོན་ཚན།", "marks": 5}, {"point": "གོ་གནས་ (གནས་ཚུལ་རྩོམ་སྒྲིག་པ) གདམ་ཁ་རྐྱབ་པའི་ གནད་དོན་ - སྤྲོ་བ་ ཤེས་ཚད་ (ཤེས་རབ་རྩེ་མཐོ་རིམ་སློབ་གྲྭ) ཁ་སླབ་ ཡི་གུ་འབྲི་ལུ་ ལྕོགས་གྲུབ།", "marks": 5}, {"point": "ཧེ་མའི་ ཉམས་མྱོང་ - སློབ་གྲྭའི་ དུས་དེབ་ / གསར་ཤོག་ རྩོམ་སྒྲིག སྒྲ་བརྙན་ ལས་རིམ། ཡུན་ཐུང་ ལཱ།", "marks": 5}, {"point": "ཁས་བླངས་ ཟུར་སྦྲགས་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཤེས་རབ་རྩེ་མཐོ་རིམ་སློབ་གྲྭ་ལས་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ རྣམ་རྒྱལ་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་ཡོད་མི་ཞུ་ཡིག་གི་ དྲི་བ་གཉིས་ལས་ ག་འབད་རུང་ གཅིག་གི་ལན་བྲིས། (ཞུ་ཡིག་ དབྱེ་ཞིབ་འབདཝ་ད་ སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།)

༢- སྔར་སྲོལ་ལམ་ལུགས་ཀྱི་འབྲི་བཀོད་ཐོག་ལུ་ གཞུང་རྩིས་སློབ་དཔོན་ ཀརྨ་བཀྲ་ཤིས་ཟེར་མི་ཅིག་ལུ་ ཁྱོད་མཐོ་རིམ་སློབ་སྦྱོང་མཐར་འཁྱོལ་ཏེ་ཡོདཔ་ལས་ ལྷ་གཡོག་ག་ཅིའི་ནང་ འཛུལ་བ་ཅིན་ ལེགས་ཤོམ་འོང་ནི་ཨིན་ན་ བརྟག་པ་ཅིག་ གཟིགས་གནང་ཟེར་བའི་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ ཁྱོད་ར་ལུ་ སྤྲོ་བ་ཡོདཔ་དང་ གདམ་ཁ་ཡོད་པའི་ ལྷ་གཡོག་ ག་ཅི་ར་ ཡོདཔ་ཨིན་ན་ཚུ་བཀོད་དེ་ དེ་ཚུ་གི་ བརྟག་པ་གཟིགས་དགོ་པའི་ གནད་དོན་ཚུ་ཚུད་དགོཔ་དང་། སྔར་སྲོལ་ལམ་ལུགས་ཀྱི་ ཞུ་ཡིག་གི་འབྲི་བཀོད་དང་ ཁྱད་ཆོས་ཚུ་ ག་ར་ཚངམ་འབད་བྲི་དགོ།', 'ལན་གྱི་དཔེ།

༄༅། །དཔལ་ལྡན་བླ་མའི་ ཞབས་ལ་ ཕྱག་འཚལ་ལོ།

སྐྱབས་རྗེ་ གཞུང་རྩིས་སློབ་དཔོན་ ཀརྨ་བཀྲ་ཤིས་མཆོག་གི་ ཞབས་དྲུང་ལུ།

ཞུ་དོན། སློབ་དཔོན་མཆོག་ སྐུ་ཁམས་ བཟང་པོ་ ཡོདཔ་འོང་ མནོ་སྟེ་ ཡིད་ལུ་ དགའ་ཡི། ང་ རྣམ་རྒྱལ་ ཤེས་རབ་རྩེ་མཐོ་རིམ་སློབ་གྲྭ་ལས་ ད་རེས་ མཐར་འཁྱོལ་ཏེ་ ལཱ་འཚོལ་དོ་ཡོདཔ་ཨིན།
ང་ལུ་ སྤྲོ་བ་ཡོད་པའི་ ལྷ་གཡོག་ ༡. ཞི་གཡོག་ཆོས་རྒྱུགས་ ཕུལ་ཏེ་ རྒྱལ་གཞུང་གི་ ལཱ། ༢. སྒེར་སྡེའི་ ལས་འཛིན་ནང་ ལཱ། ༣. རང་གཡོག་ ཞིང་ལཱ་ ཡང་ན་ ཚོང་ - ཚུ་ཨིན། ག་ཅི་ལུ་ འཛུལ་བ་ཅིན་ ལེགས་ཤོམ་ འོང་ནི་ཨིན་ན་ བརྟག་པ་ཅིག་ གཟིགས་གནང་ཟེར་ ཞུ་ནི་ཨིན། ལཱ་ ཐོབ་པ་ཅིན་ ཕམ་དང་ རྒྱལ་ཁབ་ལུ་ ཕན་ཐོགས་ཅན་ ཕྱག་ཞབས་ཏོག་ ཞུ་ནིའི་ རེ་བ་ཡོད།

ཞུ་བ་འདི་ བཀའ་དྲིན་ གཟིགས་གནང་ཟེར་ སྤྱི་ཚེས་ ...... ལུ་ ...... ལས་ ཞབས་ཏོག་པ་ རྣམ་རྒྱལ་གྱིས་ ཕུལ།', null, '[{"point": "སྔར་སྲོལ་ ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཡིག་མགོ / བསྔགས་བརྗོད་ (གཞུང་རྩིས་སློབ་དཔོན་ ཀརྨ་བཀྲ་ཤིས་ མཆོག་ལུ)། ཞེ་ས་ མཐུན་ལྡན། མཇུག་ - སྤྱི་ཚེས་ ས་གནས་ ཕུལ་མི།", "marks": 6}, {"point": "མཐོ་རིམ་ མཐར་འཁྱོལ་ཏེ་ ལྷ་གཡོག་ གདམ་ཁ་ཡོད་མི་ (དཔེ - ཞི་གཡོག སྒེར་སྡེ། རང་གཡོག) ཁ་གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "བརྟག་པ་ གཟིགས་གནང་ ཟེར་ ཞུ་བ་ དང་ རྒྱུ་མཚན་ (ལེགས་ཤོམ་ འོང་ནིའི་ རེ་བ)། ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་དྲི་བ་ ཀ་ དང་ ཁ་ གཉིས་ཆ་རའི་ལན་བྲིས།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་ཡོད་མི་ རྗོད་ཚིག་རེའི་ནང་ རྫོང་ཁ་མ་དགཔ་ ༢ རེ་ཡོད་མི་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ རྗོད་ཚིག་དག་ཏོག་ཏོ་འབད་བྲིས། (སྐུགས་ ༥)
༡- བ་འདི་གི་ ཕྱུག་གུ་འདི་ ཤིང་ ག་བཟུམ་ཅིག་གུ་ བཏགས་ནི་སྨོ?
༢- ང་གིས་ སློབ་དཔོན་ལུ་གནང་མི་འདི་ ལོག་སྟེ་ར་ ང་ལུ་བྱིན་དེས།
༣- སློབ་དཔོན་གྱིས་ ང་ལུ་ བཀའ་སློབ་ ཞུ་ཡི། ང་གིས་ སློབ་དཔོན་ལུ་ དྲི་བ་ཅིག་ གནང་ཡི།
༤- ཨ་ཞང་ ནཱ་ལུ་ བྱོན་ཡི། ཁོ་གིས་ ཇ་ འཐུང་ཡི།
༥- ཐགཔ་བརྡོག་ཡར་སོཔ་ལས་ ས་ཁར་བུད་དེ་ མིག་ཤེལ་ཡང་ བཅག་ཡར་སོ་ནུག།
ཁ༽ འོག་ལུ་ ཨང་གྲངས་བཀོད་ཡོད་པའི་ ས་སྟོང་ནང་ ཕྲད་དང་རྣམ་དབྱེ་ཚུ་ ག་འོས་འབབ་ཡོད་ག་ ཐིག་སྒྲོམ་ནང་ལས་ གདམ་ཁ་རྐྱབ་སྟེ་བཙུགས། (སྐུགས་ ༥)
[ དེ་   རུང་   ཏེ་   ན་   གྱི་   ཀྱི་   གི་   ཡང་   ལས་   ལུ ]
༄ ཚིགས་བཅད་ཟེར་མི་འདི་ རྒྱལ་སྲས་ལག་ལེན་དང་ བཤེས་སྤྲིངས་ (༡) རྩ་བ་བཟུམ་ རྗོད་ཚིག་རིངམོ་འབད་ བསྟར་ (༢) མེན་པར་ བཤད་དགོ་པའི་དོན་ཚུ་ ཚིག་འབྲུ་འདྲ་མཉམ་ཡོད་པའི་ ཚིག་རྐང་ནང་ལུ་ རྗོད་མཚམས་བཅད་ (༣) བཤད་མི་ (༤) གོཔ་ཨིན། ཚིགས་བཅད་གཅིག་ནང་ ཡོངས་གྲགས་ལུ་ ཚིག་རྐང་བཞི་རེ་འོང་དགོཔ་ཨིན། དེ་འབདཝ་ད་ བསམ་པ་སྔོན་ལ་གཏང་ (༥) མཁས་པ་ཡིན། །འགྱོད་པ་རྗེས་ལ་བསྐྱེད་ན་བླུན་པོ་ཡིན། ། ཟེར་དོ་བཟུམ་ ཚིག་རྐང་གཉིས་ འབད་མི་ (༦) ཚིག་འབྲུ་ འདྲ་མཉམ་ ཡོདཔ་ཅིན་ ཚིགས་བཅད་འབད་བརྩི་ནི་དང་། དཔེར་ན་ གང་ཕྱིར་མཁས་པའི་ལས་གསུམ་ལས། །འཆད་རྩོད་ངག་ལ་མ་ངེས་པ། །སྲིད་ཕྱིར་མི་འཕྲུལ་རྩོམ་པ་མཆོག། ཟེར་དོ་བཟུམ་ ཚིག་རྐང་ནང་ལུ་ ཚིག་འབྲུ་འདྲ་མཉམ་ ཡོདཔ་ཅིན་ ཚིག་རྐང་གསུམ་ར་འབད་ (༧) ཚིགས་བཅད་འབད་བརྩི་སྲོལ་ཡོདཔ་ཨིན། ཚིགས་བཅད་གཅིག་ནང་ (༨) ཚིག་རྐང་ག་རའི་ མཇུག་ལུ་ཤད་གཉིས་རེ་རྐྱབ་དགོ། དེ་འབདཝ་ད་ ཚིག་རྐང་མཇུག་གི་ཡི་གུ་འདི་ ཀ་ ག་ ཤ་ གསུམ་རྐྱངཔ་ འབད་ཡོདཔ་ཅིན་ ཡི་གུ་དེ་ གསུམ་ (༩) ཟུར་ཕྱེད་ཀ་ ཤད་བཟུམ་མཐོང་ནི་ཡོདཔ་ (༡༠) ཤད་གཅིག་བ་ལྷགཔ་རྐྱབ་མི་དགོ།', 'ལན།

ཀ༽
༡- བ་འདི་གི་ ཕྱུ་གུ་འདི་ ཤིང་ ག་ཅི་བཟུམ་ཅིག་གུ་ བཏགས་ནི་སྨོ?
༢- ང་གིས་ སློབ་དཔོན་ལུ་ ཕུལ་མི་འདི་ ལོག་སྟེ་ར་ ང་ལུ་ གནང་དེས།
༣- སློབ་དཔོན་གྱིས་ ང་ལུ་ བཀའ་སློབ་ གནང་ཡི། ང་གིས་ སློབ་དཔོན་ལུ་ དྲི་བ་ཅིག་ ཞུ་ཡི།
༤- ཨ་ཞང་ ནཱ་ལུ་ བྱོན་ཡི། ཁོང་གིས་ ཇ་ མཆོད་ཡི། (གསོལ་ཡི་ ཡང་ བཏུབ)
༥- ཐགཔ་ ཆད་ཡར་སོཔ་ལས་ ས་ཁར་ བུད་དེ་ མིག་ཤེལ་ཡང་ ཆག་ཡར་སོ་ནུག།

ཁ༽ (༡) ཀྱི (༢) ཏེ (༣) དེ (༤) ལུ (༥) ན (༦) ཡང (༧) རུང (༨) གི (༩) གྱི (༡༠) ལས
(རྒྱུ་མཚན - ༡ སྤྲིངས་ - ས་ཡིག་མཐའ་ལུ་ ཀྱི། ༢ བསྟར་ - ར་ཡིག་མཐའ་ལུ་ ཏེ། ༣ བཅད་ - ད་ཡིག་མཐའ་ལུ་ དེ། ༩ གསུམ་ - མ་ཡིག་མཐའ་ལུ་ གྱི། ༨ ནང་ - ང་ཡིག་མཐའ་ལུ་ གི།)', null, '[{"point": "ཀ༽ ༡ - ཕྱུག་གུ → ཕྱུ་གུ (བའི་ ཕྲུ་གུ - DDC ཚིག་མཛོད་ ཤོག་ ༥༨༡)། ག་བཟུམ → ག་ཅི་བཟུམ (ཤིང་ ཅ་ལ་ལུ)", "marks": 1}, {"point": "ཀ༽ ༢ - སློབ་དཔོན་ལུ་ གནང → ཕུལ (ང་གིས་ མཐོ་བ་ལུ)། ང་ལུ་ བྱིན → གནང (སློབ་དཔོན་གྱིས་ ང་ལུ)", "marks": 1}, {"point": "ཀ༽ ༣ - ཞུ་ཡི → གནང་ཡི (སློབ་དཔོན་གྱིས་ ང་ལུ)། གནང་ཡི → ཞུ་ཡི (ང་གིས་ སློབ་དཔོན་ལུ)", "marks": 1}, {"point": "ཀ༽ ༤ - ཁོ → ཁོང (མཐོ་བ་ལུ་ ཞེ་ས)། འཐུང → མཆོད / གསོལ (ཞེ་ས)", "marks": 1}, {"point": "ཀ༽ ༥ - བརྡོག → ཆད (ཐགཔ་ རང་བཞིན་གྱིས་ ཆད)། བཅག → ཆག (བྱ་ཚིག་ ཐ་མི་དད་པ)", "marks": 1}, {"point": "ཁ༽ (༡) ཀྱི (༢) ཏེ (༣) དེ (༤) ལུ (༥) ན (༦) ཡང (༧) རུང (༨) གི (༩) གྱི (༡༠) ལས - ༠.༥ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "(a) sentences ༣ and ༤ are NEW (in the printed sentences one of the two errors could not be fixed with certainty); (a) ༡, ༢, ༥ and (b) are real. Grammar answers need a Dzongkha teacher''s confirmation, especially (b) ༢ and ༤. ཕྱུ་གུ: DDC Dzongkha-English Dictionary (2013) p. 581."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་ལིཤ་ནང་ བཀོད་ཡོད་པའི་ དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ གོ་དོན་ཚངམ་འབད་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

The future success of the Bhutanese will lie in the inspiration, integrity and vision of the school curriculum. The curriculum should show the path for the future and specify what students should know, understand, and be able to do. The growing Bhutanese economy and the expanding world economy demand for knowledge, skill and values to be not just the best in Bhutan but also in the world. The national consultation revealed the need to revise the social science curriculum and text books and also to integrate GNH values and principles and 21st century skills.', 'ལན་གྱི་དཔེ།

འབྲུག་མི་ཚུ་གི་ མ་འོངས་པའི་ མཐར་འཁྱོལ་འདི་ སློབ་གྲྭའི་ སློབ་ཚན་གྱི་ སྤྲོ་བ་བསྐྱེད་ཚུལ་དང་ དྲང་བདེན་ མཐོང་སྣང་ལུ་ རག་ལསཔ་ཨིན། སློབ་ཚན་འདི་གིས་ མ་འོངས་པའི་ ལམ་སྟོན་ཏེ་ སློབ་ཕྲུག་ཚུ་གིས་ ག་ཅི་ ཤེས་དགོཔ་ ཧ་གོ་དགོཔ་དང་ འབད་ཚུགས་དགོཔ་ཨིན་ན་ ཁ་གསལ་ ངོས་འཛིན་འབད་དགོ། ཡར་འཕེལ་འགྱོ་བའི་ འབྲུག་གི་ དཔལ་འབྱོར་དང་ རྒྱ་ཆེ་འགྱོ་བའི་ འཛམ་གླིང་གི་ དཔལ་འབྱོར་གྱིས་ ཤེས་ཡོན་ ལྕོགས་གྲུབ་ གཞི་རྩའི་ཀུན་སྤྱོད་ཚུ་ འབྲུག་ནང་ རྐྱངམ་ཅིག་ མེན་པར་ འཛམ་གླིང་ནང་ཡང་ ལེགས་ཤོས་ ཨིན་དགོཔ་ དགོས་མཁོ་ཡོད། རྒྱལ་ཡོངས་ གྲོས་བསྡུར་ལས་ སྤྱི་ཚོགས་ཚན་རིག་གི་ སློབ་ཚན་དང་ སློབ་དེབ་ཚུ་ བསྐྱར་བཅོས་འབད་དེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ གཞི་རྩའི་ཀུན་སྤྱོད་དང་ གཞི་རྩའི་སྲིད་བྱུས་ དེ་ལས་ དུས་རབས་ ༢༡ པའི་ ལྕོགས་གྲུབ་ཚུ་ མཉམ་བསྡོམས་འབད་དགོཔ་ མཐོང་ཡི།', null, '[{"point": "ཚིག་རྐང་ ༡-༢ - འབྲུག་མི་ཚུ་གི་ མ་འོངས་ མཐར་འཁྱོལ་ སློབ་སྦྱོང་གི་ སློབ་ཚན་ (curriculum) གྱི་ སྤྲོ་བ་ བསྐྱེད་ཚུལ་ དྲང་བདེན་ མཐོང་སྣང་ལུ་ རག་ལས། སློབ་ཚན་གྱིས་ ལམ་སྟོན་ཏེ་ སློབ་ཕྲུག་ཚུ་གིས་ ཤེས་དགོཔ་ ཧ་གོ་དགོཔ་ འབད་ཚུགས་དགོཔ་ ངོས་འཛིན།", "marks": 6}, {"point": "ཚིག་རྐང་ ༣ - འབྲུག་དང་ འཛམ་གླིང་གི་ དཔལ་འབྱོར་ ཡར་འཕེལ་གྱིས་ ཤེས་ཡོན་ ལྕོགས་གྲུབ་ གཞི་རྩའི་ཀུན་སྤྱོད་ འབྲུག་རྐྱངམ་ཅིག་ མེན་པར་ འཛམ་གླིང་ནང་ ལེགས་ཤོས་ དགོཔ།", "marks": 4}, {"point": "ཚིག་རྐང་ ༤ - རྒྱལ་ཡོངས་ གྲོས་བསྡུར་ - སྤྱི་ཚོགས་ཚན་རིག་གི་ སློབ་ཚན་དང་ སློབ་དེབ་ བསྐྱར་བཅོས། GNH གི་ གཞི་རྩའི་ཀུན་སྤྱོད་དང་ དུས་རབས་ ༢༡ པའི་ ལྕོགས་གྲུབ་ མཉམ་བསྡོམས། ཚིག་སྦྱོར་དང་ གོ་དོན་ ཚངམ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Typed from a scan - compare with the RCSC PDF (the PDF text layer is broken).", "Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "source": {"title": "BCSE 2016 Main Examination, General category, Paper I (Dzongkha)", "year": 2016, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་སྒྲུང་འདི་ ལྷག་ཞིནམ་ལས་ སྒྲུང་གི་འབྱུང་རིམ་དང་འཁྲིལ་བའི་ གནས་དུས་ སྒྲུང་རྩེདཔ་དང་ རྙོགས་གཞི་ ཞི་ཐབས་ཚུ་ ཚངམ་འབད་ཡོད་པའི་ བཅུད་དོན་ ཚིག་འབྲུ་ ༡༠༠ དེ་ཅིག་ནང་ བཏོན་ཏེ་བྲིས། (སྐུགས་ ༡༠)

༉ ཧེ་མ་ ནགས་ཚལ་ཅིག་ནང་ ཤིང་ཏོག་ཤིང་ སྦོམ་ཅིག་གི་ མཐའ་འཁོར་ལུ་ གླང་པོ་ཆེ་ སྤྲེའུ་ རི་བོང་ བྱ་ཆུང་ཀུ་ཅིག་ཟེར་ སེམས་ཅན་བཞི་ སྡོད་དེ་ཡོད་ནུག། ཤིང་དེ་གི་ ཤིང་ཏོག་ཚུ་ ཞིམ་དྲགས་ཡོདཔ་ལས་ ཁོང་བཞི་ར་ ཟ་ནི་ལུ་ འོང་རུང་ ག་གི་ཤིང་ཨིན་ན་ཟེར་ ཨ་རྟག་ར་ རྩོད་རྙོགས་ འབྱུང་ནུག།

ཉིནམ་ཅིག་ ཁོང་བཞི་ གཅིག་ཁར་ འཛོམས་ཏེ་ ཤིང་འདི་ ག་གིས་ ཧེ་མ་ཤེས་ཡི་ག་ བལྟ་སྟེ་ དེ་ལུ་ རྒན་གཞོན་གྱི་ རིམ་པ་ བཟོ་གེ་ཟེར་ གྲོས་ཐག་བཅད་ནུག། གླང་པོ་ཆེ་གིས་ "ང་ཆུང་ཀུ་ཨིན་པའི་སྐབས་ ཤིང་འདི་ ང་བཟུམ་ སྦོམ་ཡོདཔ་ཨིན།" ཟེར་ནུག། སྤྲེའུ་གིས་ "ང་ཆུང་ཀུ་ཨིན་པའི་སྐབས་ ཤིང་འདི་གི་ ཡལ་ག་གི་ ལྟག་ལུ་ ཤིང་ཏོག་ ཟ་ཡི།" ཟེར་ནུག། རི་བོང་གིས་ "ང་ཆུང་ཀུ་ཨིན་པའི་སྐབས་ ཤིང་འདི་ ཕྱང་ཕྱུང་ ཐུང་ཀུ་ཅིག་ ཨིནམ་ལས་ ང་གིས་ དེའི་ ལོ་མ་ ཟ་ཡི།" ཟེར་ནུག། མཐའ་མཇུག་ བྱ་ཆུང་ཀུ་གིས་ "ང་གིས་ ཤིང་ཏོག་ཅིག་ ཟ་སྟེ་ དེའི་ སོན་འདི་ ས་ཁར་ བཀོག་མི་ལས་ ཤིང་འདི་ སྐྱེས་ཡོདཔ་ཨིན།" ཟེར་ནུག།

དེ་འབདཝ་ལས་ ཁོང་བཞི་གིས་ བྱ་འདི་ རྒན་ཤོས་ ཨིནམ་ ཁས་ལེན་འབད་དེ་ རི་བོང་ སྤྲེའུ་ གླང་པོ་ཆེ་ རིམ་པ་བཞིན་དུ་ གུས་ཞབས་ ཞུ་ནི་ཨིན་ཟེར་ ཆ་འཇོག་འབད་ནུག། ཤིང་ཏོག་ཤིང་ མཐོ་དྲགས་ཡོདཔ་ལས་ གླང་པོ་ཆེ་གི་ རྒྱབ་ཁར་ སྤྲེའུ་ སྤྲེའུ་གི་ རྒྱབ་ཁར་ རི་བོང་ རི་བོང་གི་ མགུ་ཏོ་ཁར་ བྱ་ བཞག་སྟེ་ ཤིང་ཏོག་ཚུ་ བཏོགས་ཏེ་ ག་ར་ལུ་ བགོ་བཤའ་རྐྱབ་ནུག། དེ་ལས་ཕར་ ཁོང་བཞི་ མཐུན་ཏོག་ཏོ་འབད་ སྡོད་ནུག་ཟེར་ ད་ལྟོ་ཡང་ མཐུན་པ་སྤུན་བཞི་ཟེར་ བཤད་སྲོལ་ཡོདཔ་ཨིན།', 'ལན་གྱི་དཔེ།

ཧེ་མ་ ནགས་ཚལ་ཅིག་ནང་ ཤིང་ཏོག་ཤིང་ཅིག་གི་ མཐའ་འཁོར་ལུ་ གླང་པོ་ཆེ་ སྤྲེའུ་ རི་བོང་ བྱ་ཟེར་ སེམས་ཅན་བཞི་ སྡོད་ནུག། ཤིང་དེ་ ག་གི་ཨིན་ན་ཟེར་ ཁོང་ཚུ་ ཨ་རྟག་ར་ རྩོད་རྙོགས་ འབྱུང་ནུག།

ཁོང་བཞི་གིས་ ཤིང་འདི་ ཧེ་མ་ ཤེས་མི་ཅིག་ རྒན་ཤོས་ བརྩི་ནི་ཟེར་ གྲོས་ཐག་ བཅད་ནུག། གླང་པོ་ཆེ་དང་ སྤྲེའུ་ རི་བོང་ཚུ་གིས་ ཆུང་ཀུ་ཨིན་པའི་ སྐབས་ ཤིང་འདི་ ཡོདཔ་ མཐོང་ཡི་ཟེར་ སླབ་ནུག། བྱ་གིས་ ཤིང་ཏོག་གི་ སོན་ ས་ཁར་ བཀོག་མི་ལས་ ཤིང་འདི་ སྐྱེས་ཡོདཔ་ཨིན་ཟེར་ནུག།

དེ་འབདཝ་ལས་ བྱ་ རྒན་ཤོས་ ཨིནམ་ ཁས་ལེན་ཏེ་ རིམ་པ་བཞིན་ གུས་ཞབས་ ཞུ་ནི་ཟེར་ ཆ་འཇོག་འབད་ནུག། ཁོང་བཞི་ གཅིག་གི་ རྒྱབ་ཁར་ གཅིག་ བཞག་སྟེ་ ཤིང་ཏོག་ བཏོགས་ཏེ་ བགོ་བཤའ་ རྐྱབ་ཞིནམ་ལས་ མཐུན་ཏོག་ཏོ་ སྡོད་ནུག། དེ་ལུ་ མཐུན་པ་སྤུན་བཞི་ཟེར་ སླབ་ཨིན།', null, '[{"point": "གནས་དུས་དང་ སྒྲུང་རྩེདཔ་ - ནགས་ཚལ་ནང་ ཤིང་ཏོག་ཤིང་ཅིག། གླང་པོ་ཆེ་ སྤྲེའུ་ རི་བོང་ བྱ།", "marks": 2}, {"point": "རྙོགས་གཞི་ - ཤིང་ཏོག་ ག་གིས་ ཟ་ནི་ / ཤིང་ ག་གི་ཨིན་ན་ཟེར་ རྩོད་རྙོགས།", "marks": 2}, {"point": "ཞི་ཐབས་ - ཤིང་ ཧེ་མ་ ཤེས་མི་ བལྟ་སྟེ་ རྒན་གཞོན་ བཟོ། བྱ་གིས་ སོན་ བཀོག་མི་ལས་ སྐྱེསཔ་ལས་ རྒན་ཤོས། རིམ་པ་བཞིན་ གུས་ཞབས། ཕྱོགས་བཞི་ རྒྱབ་ཁར་ བཞག་སྟེ་ ཤིང་ཏོག་ བཏོགས་ བགོ་བཤའ། མཐུན་པ་སྤུན་བཞི།", "marks": 4}, {"point": "བཅུད་དོན་གྱི་ ཚད་གཞི་ - འབྱུང་རིམ་ ཕྲང་ཏང་ཏ། རང་གི་ཚིག ཚིག་འབྲུ་ ༡༠༠ དེ་ཅིག ཁ་སླབ་ཐད་ཀར་ མ་བཙུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 précis (Kashi story of a blind couple and their son), whose scan had several words that could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ མདའ་རྩེད། འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན།

མདའ་རྩེད་འདི་ འབྲུག་མི་ཚུ་གིས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ལེ་ཤ་ཅིག་གི་ ཧེ་མ་ལས་ར་ རྩེདཔ་ཨིན། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མདའ་རྩེད་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡོདཔ་ཨིན། ལོ་གསར་དང་ ཚེས་བཅུ་ ཁྱིམ་ཚང་གི་ རིམ་གྲོ་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ མདའ་རྩེད་ མེད་པ་ ཉུང་ཤོས་ཅིག་ཨིན།

སྔར་སྲོལ་གྱི་ མདའ་འདི་ སྨྱུག་མ་ལས་ བཟོཝ་ཨིན། མདའ་ཡོར་ (དམིགས་ཚད) འདི་ ཕྱོགས་གཉིས་ཆ་ར་ཁར་ བཙུགསཔ་ཨིན་རུང་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ མདའ་ཕོག་ནི་ལུ་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་ དགོཔ་ཨིན། མདའ་ཡོར་ལུ་ ཕོག་པ་ཅིན་ སྡེ་ཚན་ཆ་ར་ གཞས་ ལེན་ཏེ་ ཞབས་ བྲོ་ཨིན། སྡེ་ཚན་ ལྡོག་ཕྱོགས་ཀྱིས་ མདའ་ རྐྱབ་པའི་སྐབས་ ཁ་རྩེད་དང་ ཨ་ཙི་ཅིག་ སྨད་པའི་ ཚིག་ཚུ་ སླབ་ཨིན་རུང་ དེ་ཚུ་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ཨམ་སྲུ་ཚུ་ཡང་ མདའ་ཁར་ འོང་སྟེ་ གཞས་ལེན་ཏེ་ སྡེ་ཚན་ལུ་ སྤྲོ་བ་ བསྐྱེདཔ་ཨིན།

ད་ལྟོ་ ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ (compound bow) ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་གིས་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ ཉམས་སྲུང་ འབད་ནིའི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ཚུ་ སོ་སོ་ར་ འཚོགས་དོ་ཡོདཔ་ཨིན། མདའ་རྩེད་འདི་ རྩེད་འགྲན་ རྐྱངམ་ཅིག་ མེན་པར་ མི་ཚུ་ གཅིག་ཁར་ འཛོམས་ཏེ་ མཐུན་ལམ་ བཟོ་ནི་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ འབད་ནིའི་ ཐབས་ལམ་ཅིག་ཨིན།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༡- མདའ་རྩེད་འདི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་འབད་ ནམ་ ངོས་འཛིན་འབད་ཡི? དུས་ཆེན་ ག་ཅི་ཚུ་ནང་ རྩེདཔ་ཨིན་ན་ ༢ བྲིས།', 'མདའ་རྩེད་འདི་ སྤྱི་ལོ་ ༡༩༧༡ ལུ་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡི། ལོ་གསར་དང་ ཚེས་བཅུའི་ དུས་ཆེན་ཚུ་ནང་ རྩེདཔ་ཨིན།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༧༡ (༡)། དུས་ཆེན་ ༢ - ལོ་གསར། ཚེས་བཅུ། ཁྱིམ་ཚང་གི་ རིམ་གྲོ - གང་རུང་ ༢ (༡ རེ)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 comprehension (a Kuensel report of 17 June 2016 on a visit by India''s External Affairs Minister - out of date). Facts: national sport since 1971, bamboo bows, target about 140-150 m away - sources: Archery in Bhutan, https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery, https://worldarchery.org/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2016r1-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ མདའ་རྩེད། འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན།

མདའ་རྩེད་འདི་ འབྲུག་མི་ཚུ་གིས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ལེ་ཤ་ཅིག་གི་ ཧེ་མ་ལས་ར་ རྩེདཔ་ཨིན། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མདའ་རྩེད་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡོདཔ་ཨིན། ལོ་གསར་དང་ ཚེས་བཅུ་ ཁྱིམ་ཚང་གི་ རིམ་གྲོ་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ མདའ་རྩེད་ མེད་པ་ ཉུང་ཤོས་ཅིག་ཨིན།

སྔར་སྲོལ་གྱི་ མདའ་འདི་ སྨྱུག་མ་ལས་ བཟོཝ་ཨིན། མདའ་ཡོར་ (དམིགས་ཚད) འདི་ ཕྱོགས་གཉིས་ཆ་ར་ཁར་ བཙུགསཔ་ཨིན་རུང་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ མདའ་ཕོག་ནི་ལུ་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་ དགོཔ་ཨིན། མདའ་ཡོར་ལུ་ ཕོག་པ་ཅིན་ སྡེ་ཚན་ཆ་ར་ གཞས་ ལེན་ཏེ་ ཞབས་ བྲོ་ཨིན། སྡེ་ཚན་ ལྡོག་ཕྱོགས་ཀྱིས་ མདའ་ རྐྱབ་པའི་སྐབས་ ཁ་རྩེད་དང་ ཨ་ཙི་ཅིག་ སྨད་པའི་ ཚིག་ཚུ་ སླབ་ཨིན་རུང་ དེ་ཚུ་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ཨམ་སྲུ་ཚུ་ཡང་ མདའ་ཁར་ འོང་སྟེ་ གཞས་ལེན་ཏེ་ སྡེ་ཚན་ལུ་ སྤྲོ་བ་ བསྐྱེདཔ་ཨིན།

ད་ལྟོ་ ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ (compound bow) ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་གིས་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ ཉམས་སྲུང་ འབད་ནིའི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ཚུ་ སོ་སོ་ར་ འཚོགས་དོ་ཡོདཔ་ཨིན། མདའ་རྩེད་འདི་ རྩེད་འགྲན་ རྐྱངམ་ཅིག་ མེན་པར་ མི་ཚུ་ གཅིག་ཁར་ འཛོམས་ཏེ་ མཐུན་ལམ་ བཟོ་ནི་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ འབད་ནིའི་ ཐབས་ལམ་ཅིག་ཨིན།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༢- མདའ་རྩེད་ནང་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་དགོ་པའི་ རྒྱུ་མཚན་ ག་ཅི་ཨིན་ན?', 'མདའ་ཡོར་ གཉིས་ཀྱི་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ ཕོག་ནི་ ཧ་ཅང་ ལཱ་ཁག་ཨིན། དེ་འབདཝ་ལས་ ལག་ལེན་དང་ ཤེས་ཚད་ དགོཔ་ཨིན།', null, '[{"point": "མདའ་ཡོར་ གཉིས་ཀྱི་ བར་ན་ མི་ཊར་ ༡༤༠-༡༥༠ དེ་ཅིག་ རིང་ (༢)། དེ་འབདཝ་ལས་ ཕོག་ནི་ ལཱ་ཁག་ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 comprehension (a Kuensel report of 17 June 2016 on a visit by India''s External Affairs Minister - out of date). Facts: national sport since 1971, bamboo bows, target about 140-150 m away - sources: Archery in Bhutan, https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery, https://worldarchery.org/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2016r1-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ མདའ་རྩེད། འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན།

མདའ་རྩེད་འདི་ འབྲུག་མི་ཚུ་གིས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ལེ་ཤ་ཅིག་གི་ ཧེ་མ་ལས་ར་ རྩེདཔ་ཨིན། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མདའ་རྩེད་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡོདཔ་ཨིན། ལོ་གསར་དང་ ཚེས་བཅུ་ ཁྱིམ་ཚང་གི་ རིམ་གྲོ་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ མདའ་རྩེད་ མེད་པ་ ཉུང་ཤོས་ཅིག་ཨིན།

སྔར་སྲོལ་གྱི་ མདའ་འདི་ སྨྱུག་མ་ལས་ བཟོཝ་ཨིན། མདའ་ཡོར་ (དམིགས་ཚད) འདི་ ཕྱོགས་གཉིས་ཆ་ར་ཁར་ བཙུགསཔ་ཨིན་རུང་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ མདའ་ཕོག་ནི་ལུ་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་ དགོཔ་ཨིན། མདའ་ཡོར་ལུ་ ཕོག་པ་ཅིན་ སྡེ་ཚན་ཆ་ར་ གཞས་ ལེན་ཏེ་ ཞབས་ བྲོ་ཨིན། སྡེ་ཚན་ ལྡོག་ཕྱོགས་ཀྱིས་ མདའ་ རྐྱབ་པའི་སྐབས་ ཁ་རྩེད་དང་ ཨ་ཙི་ཅིག་ སྨད་པའི་ ཚིག་ཚུ་ སླབ་ཨིན་རུང་ དེ་ཚུ་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ཨམ་སྲུ་ཚུ་ཡང་ མདའ་ཁར་ འོང་སྟེ་ གཞས་ལེན་ཏེ་ སྡེ་ཚན་ལུ་ སྤྲོ་བ་ བསྐྱེདཔ་ཨིན།

ད་ལྟོ་ ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ (compound bow) ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་གིས་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ ཉམས་སྲུང་ འབད་ནིའི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ཚུ་ སོ་སོ་ར་ འཚོགས་དོ་ཡོདཔ་ཨིན། མདའ་རྩེད་འདི་ རྩེད་འགྲན་ རྐྱངམ་ཅིག་ མེན་པར་ མི་ཚུ་ གཅིག་ཁར་ འཛོམས་ཏེ་ མཐུན་ལམ་ བཟོ་ནི་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ འབད་ནིའི་ ཐབས་ལམ་ཅིག་ཨིན།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༣- ལྡོག་ཕྱོགས་ཀྱི་ སྡེ་ཚན་ལུ་ ཁ་རྩེད་ སླབ་ནི་འདི་ ག་ཅིའི་དོན་ལུ་ཨིན་ན? ཁྱོད་ཀྱི་ བསམ་འཆར་ཡང་ བཀོད།', 'ཁ་རྩེད་འདི་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ང་གི་ བསམ་འཆར་ལུ་ ཁ་རྩེད་འདི་ ལམ་སྲོལ་ཨིན་རུང་ ཚད་ལས་ བརྒལ་ཏེ་ མི་ལུ་ སེམས་ཕམ་ མ་བཅུག་དགོ།', null, '[{"point": "ཁོང་ཁྲོ་ བསླང་ནི་ མེན། རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནི་ (༢)། རང་གི་ བསམ་འཆར་ ཚུལ་མཐུན་ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 comprehension (a Kuensel report of 17 June 2016 on a visit by India''s External Affairs Minister - out of date). Facts: national sport since 1971, bamboo bows, target about 140-150 m away - sources: Archery in Bhutan, https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery, https://worldarchery.org/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2016r1-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ མདའ་རྩེད། འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན།

མདའ་རྩེད་འདི་ འབྲུག་མི་ཚུ་གིས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ལེ་ཤ་ཅིག་གི་ ཧེ་མ་ལས་ར་ རྩེདཔ་ཨིན། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མདའ་རྩེད་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡོདཔ་ཨིན། ལོ་གསར་དང་ ཚེས་བཅུ་ ཁྱིམ་ཚང་གི་ རིམ་གྲོ་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ མདའ་རྩེད་ མེད་པ་ ཉུང་ཤོས་ཅིག་ཨིན།

སྔར་སྲོལ་གྱི་ མདའ་འདི་ སྨྱུག་མ་ལས་ བཟོཝ་ཨིན། མདའ་ཡོར་ (དམིགས་ཚད) འདི་ ཕྱོགས་གཉིས་ཆ་ར་ཁར་ བཙུགསཔ་ཨིན་རུང་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ མདའ་ཕོག་ནི་ལུ་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་ དགོཔ་ཨིན། མདའ་ཡོར་ལུ་ ཕོག་པ་ཅིན་ སྡེ་ཚན་ཆ་ར་ གཞས་ ལེན་ཏེ་ ཞབས་ བྲོ་ཨིན། སྡེ་ཚན་ ལྡོག་ཕྱོགས་ཀྱིས་ མདའ་ རྐྱབ་པའི་སྐབས་ ཁ་རྩེད་དང་ ཨ་ཙི་ཅིག་ སྨད་པའི་ ཚིག་ཚུ་ སླབ་ཨིན་རུང་ དེ་ཚུ་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ཨམ་སྲུ་ཚུ་ཡང་ མདའ་ཁར་ འོང་སྟེ་ གཞས་ལེན་ཏེ་ སྡེ་ཚན་ལུ་ སྤྲོ་བ་ བསྐྱེདཔ་ཨིན།

ད་ལྟོ་ ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ (compound bow) ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་གིས་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ ཉམས་སྲུང་ འབད་ནིའི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ཚུ་ སོ་སོ་ར་ འཚོགས་དོ་ཡོདཔ་ཨིན། མདའ་རྩེད་འདི་ རྩེད་འགྲན་ རྐྱངམ་ཅིག་ མེན་པར་ མི་ཚུ་ གཅིག་ཁར་ འཛོམས་ཏེ་ མཐུན་ལམ་ བཟོ་ནི་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ འབད་ནིའི་ ཐབས་ལམ་ཅིག་ཨིན།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༤- ཡིག་རྒྱུགས་ནང་ལུ་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ལུ་ ཉེན་ཁ་ ག་ཅི་ འཐོན་ཏེ་ཡོད་ག་ དང་ གཞུང་གིས་ ག་ཅི་ འབད་དོ་ཡོད་ག་ བྲིས།', 'ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། གཞུང་གིས་ སྔར་སྲོལ་ ཉམས་སྲུང་གི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ སོ་སོ་ར་ འཚོགས་དོ་ཡོད།', null, '[{"point": "ཉེན་ཁ་ - ཕྱི་རྒྱལ་གྱི་ མདའ་ (compound bow) ཡར་སེང་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་འགྱོ་དོ་ (༡.༥)། གཞུང་གིས་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ སོ་སོ་ར་ འཚོགས་དོ་ (༡.༥)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 comprehension (a Kuensel report of 17 June 2016 on a visit by India''s External Affairs Minister - out of date). Facts: national sport since 1971, bamboo bows, target about 140-150 m away - sources: Archery in Bhutan, https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery, https://worldarchery.org/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2016r1-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ མདའ་རྩེད། འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན།

མདའ་རྩེད་འདི་ འབྲུག་མི་ཚུ་གིས་ ལོ་ངོ་ བརྒྱ་ཕྲག་ ལེ་ཤ་ཅིག་གི་ ཧེ་མ་ལས་ར་ རྩེདཔ་ཨིན། སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མདའ་རྩེད་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་རྩེད་འགྲན་ འབད་ ངོས་འཛིན་འབད་ཡོདཔ་ཨིན། ལོ་གསར་དང་ ཚེས་བཅུ་ ཁྱིམ་ཚང་གི་ རིམ་གྲོ་ ལ་སོགས་པའི་ དུས་ཆེན་ཚུ་ནང་ མདའ་རྩེད་ མེད་པ་ ཉུང་ཤོས་ཅིག་ཨིན།

སྔར་སྲོལ་གྱི་ མདའ་འདི་ སྨྱུག་མ་ལས་ བཟོཝ་ཨིན། མདའ་ཡོར་ (དམིགས་ཚད) འདི་ ཕྱོགས་གཉིས་ཆ་ར་ཁར་ བཙུགསཔ་ཨིན་རུང་ བར་ན་ མི་ཊར་ ༡༤༠ ལས་ ༡༥༠ དེ་ཅིག་ རིང་ཡོདཔ་ལས་ མདའ་ཕོག་ནི་ལུ་ ལག་ལེན་དང་ ཤེས་ཚད་ ཧ་ཅང་ དགོཔ་ཨིན། མདའ་ཡོར་ལུ་ ཕོག་པ་ཅིན་ སྡེ་ཚན་ཆ་ར་ གཞས་ ལེན་ཏེ་ ཞབས་ བྲོ་ཨིན། སྡེ་ཚན་ ལྡོག་ཕྱོགས་ཀྱིས་ མདའ་ རྐྱབ་པའི་སྐབས་ ཁ་རྩེད་དང་ ཨ་ཙི་ཅིག་ སྨད་པའི་ ཚིག་ཚུ་ སླབ་ཨིན་རུང་ དེ་ཚུ་ ཁོང་ཁྲོ་ བསླང་ནིའི་ དོན་ལུ་ མེན་པར་ རྩེད་འགྲན་ནང་ དགའ་སྤྲོ་ བསྐྱེད་ནིའི་ དོན་ལུ་ཨིན། ཨམ་སྲུ་ཚུ་ཡང་ མདའ་ཁར་ འོང་སྟེ་ གཞས་ལེན་ཏེ་ སྡེ་ཚན་ལུ་ སྤྲོ་བ་ བསྐྱེདཔ་ཨིན།

ད་ལྟོ་ ཕྱི་རྒྱལ་ལས་ འོང་མི་ ཁྱད་རིག་ཅན་གྱི་ མདའ་ (compound bow) ལག་ལེན་ ཡར་སེང་འགྱོ་སྟེ་ སྨྱུག་མའི་ མདའ་ ཉུང་སུ་ འགྱོ་དོ་ཡོད། དེ་འབདཝ་ལས་ གཞུང་གིས་ སྔར་སྲོལ་གྱི་ མདའ་རྩེད་ ཉམས་སྲུང་ འབད་ནིའི་དོན་ལུ་ སྨྱུག་མའི་ མདའ་རྩེད་ཀྱི་ འགྲན་བསྡུར་ཚུ་ སོ་སོ་ར་ འཚོགས་དོ་ཡོདཔ་ཨིན། མདའ་རྩེད་འདི་ རྩེད་འགྲན་ རྐྱངམ་ཅིག་ མེན་པར་ མི་ཚུ་ གཅིག་ཁར་ འཛོམས་ཏེ་ མཐུན་ལམ་ བཟོ་ནི་དང་ ལམ་སྲོལ་ ཉམས་སྲུང་ འབད་ནིའི་ ཐབས་ལམ་ཅིག་ཨིན།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༥- འོག་གི་ མིང་ཚིག་ཚུ་གི་ དོན་དག་བྲིས། ཀ- མདའ་ཡོར། ཁ- ཉམས་སྲུང་། ག- མཐུན་ལམ།', 'ཀ༽ མདའ་ཡོར - མདའ་ ཕོག་ནི་གི་ དམིགས་ཚད་ (བྱང་བུ)། ཁ༽ ཉམས་སྲུང་ - ཉམས་མ་འགྱོ་ནིའི་ དོན་ལུ་ སྲུང་སྐྱོབ་ འབད་ནི། ག༽ མཐུན་ལམ - མི་ཚུ་ ཕན་ཚུན་ མཐུན་ཏོག་ཏོ་ ཡོད་མི་ འབྲེལ་བ།', null, '[{"point": "མདའ་ཡོར - མདའ་ ཕོག་ནིའི་ དམིགས་ཚད། ཉམས་སྲུང - མ་ཉམས་པར་ བཞག་ / སྲུང་ནི། མཐུན་ལམ - མི་ཚུ་ ཕན་ཚུན་ མཐུན་ཏོག་ཏོ་ ཡོད་མི་ འབྲེལ་བ། (༡ རེ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NEW item written by Claude to replace an uncertain or out-of-date RCSC item (same kind and marks). Dzongkha text and model answer: a fluent Dzongkha reader must check both before publishing.", "Replaces the 2016 comprehension (a Kuensel report of 17 June 2016 on a visit by India''s External Affairs Minister - out of date). Facts: national sport since 1971, bamboo bows, target about 140-150 m away - sources: Archery in Bhutan, https://en.wikipedia.org/wiki/Archery_in_Bhutan ; World Archery, https://worldarchery.org/news/155244/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2016, round 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-general-1-2016r1-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
commit;

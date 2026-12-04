-- ME Paper I (General, Dzongkha): BCSE 2018, round 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་དོན་ཚན་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་གཞི་བཞག་སྟེ་སྐུགས་བྱིན་ནི་ཨིན)

༡- ནང་སེམས་ཀྱི་ཞི་བདེ་ཡར་རྒྱས་ཀྱི་ཐབས་ལམ། ཟེར་བའི་ བརྗོད་དོན་གྱི་ཐོག་ལུ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། ད་རེས་ནངས་པ་ མི་ཚུ་ ལཱ་དང་ ཆོས་རྒྱུགས་ འགྲན་བསྡུར་ ཁ་པར་དང་ ཡོངས་འབྲེལ་ནང་ ཨ་རྟག་ར་ བྲེལ་བ་ཡོདཔ་ལས་ སེམས་ཁར་ སེམས་ཁྲལ་དང་ ཐེ་ཚོམ་ ཡར་འཕར་འགྱོ་དོ། ནང་སེམས་ཀྱི་ཞི་བདེ་ཟེར་མི་འདི་ ཕྱི་ཁར་ ག་ཅི་བྱུང་རུང་ སེམས་འདི་ དལ་ཏོང་ཏོ་འབད་ བཞག་ཚུགས་མི་དེ་ཨིན། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་དོག་ནང་ཡང་ སེམས་ཀྱི་བདེ་ཐབས་ ཚུད་དེ་ཡོད།

ཐབས་ལམ།
༡. ཉིན་བསར་ སྐར་མ་ ༡༠ དེ་ཅིག་ སྒོམ་ཆེན་ ཡང་ན་ དབུགས་ལུ་ དྲན་པ་བཞག་ནི། ཨ་ཙི་ཅིག་ལས་ འགོ་བཙུགས་ཏེ་ རྒྱུན་ཆད་མེད་པར་ འབད་བ་ཅིན་ སེམས་ དལ་ཏོང་ཏོ་འོང་།
༢. ཆོས་དང་ དགེ་བའི་ལཱ་ - མ་ཎི་བགྲང་ནི། སྐོར་བ་རྐྱབ་ནི། མི་གཞན་ལུ་ རོགས་རམ་འབད་ནི། མི་གཞན་ལུ་ ཕན་པ་ཅིན་ རང་གི་ སེམས་ཡང་ དགའ་ཏོག་ཏོ་འོང་།
༣. ཆོག་ཤེས་ - མི་གཞན་དང་ འགྲན་མ་འབད་བར་ ཡོད་མི་ལུ་ ཆོག་ཤེས་ཡོད་པ་ཅིན་ འདོད་ཆགས་དང་ ཕྲག་དོག་ ཉུང་སུ་འགྱོཝ་ཨིན།
༤. ལུས་ཀྱི་ བདེ་ཐང་ - རྩེད་འགྲན་ ལུས་སྦྱོང་ ཟ་ཆས་ ལེགས་ཤོམ། ཉལ་ཁུག་ ལངམ་ (ཆུ་ཚོད་ ༧-༨)། ལུས་ བདེ་བ་ཅིན་ སེམས་ཡང་ བདེཝ་ཨིན།
༥. ཕམ་དང་ ཆ་རོགས་ - སེམས་ཁར་ ཡོད་མི་ མི་གཞན་ལུ་ སླབ་ནི། འབྲེལ་བ་ ལེགས་ཤོམ་ བཞག་ནི།
༦. ཁ་པར་དང་ ཡོངས་འབྲེལ་ - དུས་ཚོད་ ཚད་འཛིན་འབད་ནི། རང་བྱུང་ཁམས་ནང་ འགྲུལ་བ་ འགྱོ་ནི།

རྒྱུད་སྐུལ། ཆ་རོགས་ཚུ་ ཞི་བདེ་འདི་ ཕྱི་ཁར་ འཚོལ་མ་དགོ། ནང་སེམས་ལས་ར་ འཐོབ་ཨིན། ད་རིས་ལས་ར་ ཐབས་ལམ་ ཆུང་ཀུ་ཅིག་ འགོ་བཙུགས་གེ།

མཇུག་བསྡུ། ནང་སེམས་ཞི་བདེ་ཅན་གྱི་ མི་རེ་རེ་ལས་ ཞི་བདེ་ཅན་གྱི་ ཁྱིམ་ཚང་དང་ སྤྱི་ཚོགས་ རྒྱལ་ཁབ་ ཡར་འཕེལ་འགྱོཝ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། ནང་སེམས་ཀྱི་ཞི་བདེ་ཟེར་མི་ (སེམས་ཁར་ ཞི་བ་ དལ་བ་ བདེ་བ) གི་ ངོ་སྤྲོད་དང་ ད་རེས་ནངས་པའི་ འཚོ་བ་ནང་ ཁག་ཆེ་བའི་ རྒྱུ་མཚན།", "marks": 6}, {"point": "ཐབས་ལམ་ - སྒོམ་ཆེན་ / དྲན་ཤེས། ཆོས་དང་ དགེ་བའི་ལཱ། རང་ལུ་ ཚོད་འཛིན། ཕམ་དང་ ཆ་རོགས་ཚུ་དང་ འབྲེལ་བ་ལེགས་ཤོམ། ལུས་སྟོབས་ (རྩེད་འགྲན་ ཟ་ཆས་ ཉལ་ཁུག)། ཆོག་ཤེས། རང་བྱུང་ཁམས་ལུ་ དུས་ཚོད་བཏང་ནི།", "marks": 12}, {"point": "རྒྱུད་སྐུལ་ - ལྷག་མི་ལུ་ ལག་ལེན་ ལཱ་སླ་ཏོག་ཏོ་ (ཉིན་བསར་ སྐར་མ་ ༡༠ སྒོམ་ཆེན་ ལ་སོགས་པ) བཀོད་ནི། དཔེ་དང་ ཁུངས་ (GNH གི་ ཀ་དོག་ སེམས་ཀྱི་བདེ་ཐབས)།", "marks": 6}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་དོན་ཚན་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་གཞི་བཞག་སྟེ་སྐུགས་བྱིན་ནི་ཨིན)

༢- བཙག་འཐུ་དང་འབྲེལ་བའི་རྩོད་བསྡུར་ཚུ་ནང་ ཁ་སྐད་རྫོང་ཁ་འདི་ར་ ལག་ལེན་འཐབ་དགོ། ཟེར་བའི་བརྗོད་དོན་གྱི་ཐོག་ལུ་ སྒྲུབ་བྱེད་ཚུ་བཀོད་དེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - རྒྱབ་སྐྱོར)

མགོ་བཙུགས། བཙག་འཐུའི་སྐབས་ ཚོགས་པའི་ འཐུས་མི་ཚུ་གིས་ འོས་འདེམས་པ་ཚུ་ལུ་ ཁོང་རའི་ འཆར་གཞི་ཚུ་ རྩོད་བསྡུར་ཐོག་ལས་ བཀོད་དེ་ཡོདཔ་ཨིན། རྫོང་ཁ་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིནམ་ལས་ རྩོད་བསྡུར་ཚུ་ ཁ་སྐད་རྫོང་ཁ་ཐོག་ལས་ར་ འབད་དགོ་ཟེར་ ང་གིས་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན།

སྒྲུབ་བྱེད།
༡. རྫོང་ཁ་ རྒྱལ་ཡོངས་སྐད་ཡིག - རྩ་ཁྲིམས་ཆེན་མོ་ནང་ རྫོང་ཁ་འདི་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིནམ་ གསལ་ཏོ་རང་ བཀོད་ཡོད། རྒྱལ་ཡོངས་ཀྱི་ ལཱ་དོན་ཚུ་ ཁོ་ཐོག་ལས་ འབད་བ་ཅིན་ སྐད་ཡིག་ དར་ཁྱབ་འགྱོཝ་ཨིན།
༢. འོས་འདེམས་པ་ ཕལ་ཆེར་ཅིག་ - ཨིང་ལིཤ་ མ་གོ་མི་ ཡུལ་ཕྱོགས་ཀྱི་ རྒན་རྒས་ཚུ་གིས་ ཁ་སྐད་རྫོང་ཁ་ ཧ་གོཝ་ལས་ ཚོགས་པའི་ འཆར་གཞི་ ཧ་གོ་སྟེ་ ཤེས་ཡོན་ཅན་གྱི་ གདམ་ཁ་ རྐྱབ་ཚུགས།
༣. རང་ངོ་ཐུན་མོང་ - སྐད་ཡིག་འདི་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས་ཨིན། འཐུས་མི་ཚུ་གིས་ དཔེ་སྟོན་ བཀོད་དགོ།
༤. རྒྱལ་ཡོངས་ཚོགས་འདུ་ནང་ཡང་ རྫོང་ཁ་ ལག་ལེན་འཐབ་དོ་ཡོདཔ་ལས་ བཙག་འཐུ་ལས་ར་ ལྷབ་དགོ།

དཀའ་ངལ་དང་ ཐབས་ཤེས། ཤར་ཕྱོགས་དང་ ལྷོ་ཕྱོགས་ཀྱི་ མི་ལ་ལུ་གིས་ རྫོང་ཁ་ ལེགས་ཤོམ་ མ་གོཝ་འོང་། དེ་གི་དོན་ལུ་ བཙག་འཐུ་ལྷན་ཚོགས་ཀྱིས་ འཆར་གཞི་ཚུ་ ཡིག་ཐོག་ལུ་ སྐད་སྒྱུར་ཐོག་ལས་ བཀྲམ་སྤེལ་འབད་ཚུགས།

མཇུག་བསྡུ། རྩོད་བསྡུར་ཚུ་ རྫོང་ཁ་ཐོག་ལས་ འབད་བ་ཅིན་ རྒྱལ་ཡོངས་སྐད་ཡིག་ ཡར་འཕེལ་འགྱོཝ་མ་ཚད་ འོས་འདེམས་པ་ ཕལ་ཆེར་ཅིག་གིས་ གོ་ཚུགས། (རྒྱབ་འགལ་ཕྱོགས་ བྲིས་རུང་ སྒྲུབ་བྱེད་ ཚུལ་མཐུན་ཡོད་པ་ཅིན་ སྐུགས་ཚང་བྱིན།)', null, '[{"point": "མགོ་བཙུགས། བཙག་འཐུའི་ རྩོད་བསྡུར་ (ཚོགས་པའི་ འཐུས་མི་ཚུ་གི་ རྩོད་བསྡུར) དང་ རྫོང་ཁ་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིནམ་ ངོ་སྤྲོད། རང་གི་ ལྟ་བ་ (རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ) གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "རྒྱབ་སྐྱོར་གྱི་ སྒྲུབ་བྱེད་ - རྫོང་ཁ་ རྒྱལ་ཡོངས་སྐད་ཡིག ཡུལ་ཕྱོགས་ཀྱི་ འོས་འདེམས་པ་ ཕལ་ཆེར་ཅིག་གིས་ གོཝ། རང་ངོ་ ཐུན་མོང་ ཉམས་སྲུང་། འཐུས་མི་ཚུ་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ནང་ རྫོང་ཁ་ ལག་ལེན།", "marks": 10}, {"point": "ལྡོག་ཕྱོགས་ / དཀའ་ངལ་ དང་ དེའི་ ལན་ - ཤར་ཕྱོགས་ ལྷོ་ཕྱོགས་ཀྱི་ མི་ལ་ལུ་ (ཚང་ལ་ ལྷོཙམ) གིས་ ལེགས་ཤོམ་ མ་གོཝ། སྐད་སྒྱུར་དང་ ཡིག་ཐོག་ ལམ་སྟོན་ཚུ་ ཡུལ་སྐད་ནང་ ཐབས་ཤེས། ཨིང་ལིཤ་ ཐོབ་དབང་།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ར་ མཐོ་རིམ་ཤེས་ཡོན་ མཐར་འཁྱོལ་ཏེ་ ལཱ་གཡོག་འཚོལ་ཏེ་སྡོད་མི་ འགྲུལ་འཕྲིན་ཨང་ ༡༩༠༦༢༥༤༩ ཅན་མ་འཆང་མི་ ངོ་མིང་ རིག་འཛིན་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་བཀོད་ཡོད་པའི་ ཞུ་ཡིག་དྲི་བ་ཁག་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་བྲིས། སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་གཞི་བཞག་ནི་ཨིན།

༡- འོག་ལུ་ ཀུན་གསལ་གནས་ཚུལ་གསར་ཤོག་ནང་བཀོད་ཡོད་པའི་ གསལ་བསྒྲགས་དང་འཁྲིལ་ཏེ་ ད་རེས་ནངས་པའི་ལམ་ལུགས་ཀྱི་ཐོག་ལས་ ཞུ་ཡིག་ཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ སྤྱིར་བཏང་ཚང་དགོ་པའི་ ཁྱད་ཆོས་ཚུ་ག་ར་ཚང་དགོ་པའི་ཁར་ གཡོག་འདི་གདམ་ཁ་རྐྱབ་དགོ་པའི་གནད་དོན་དང་། ཧེ་མ་སློབ་སྦྱོང་འབད་བའི་སྐབས་ལུ་ འགན་ཁག་ག་ཅི་ར་འབག་པའི་ ཉམས་མྱོང་ཡོད་ག། གོ་སྐབས་འཐོབ་པ་ཅིན་ ཕྱག་ ག་དེ་སྦེ་ཞུ་ནིའི་ཁས་བླངས་ཡོད་ག་ཚུ་ ཁ་གསལ་ཚུད་དགོ།

(གསལ་བསྒྲགས་འདི་ པར་ནང་བལྟ། གནད་དོན་གཙོ་བོ - ས་སྟོང་གསལ་བསྒྲགས། གཙུག་ལག་གཙོ་འཛིན་འོག་མའི་ཡིག་ཚང་། ལྷ་གཡོག་གི་ས་སྟོང་ ༡. སློབ་ཕྲུག་ལས་འབྲེལ་སྒྲིག་འཛིན། ༢. ས་ཁོངས་བཟོ་རིག་འགོ་དཔོན། འོས་འབབ་ཁྱད་ཚད་ཀྱི་ཁ་གསལ་ www.rub.edu.bt ནང་ གཟིགས་གནང་། ཞུ་ཡིག་ སྤྱི་ཚེས་ ༧/༩/༢༠༡༨ གི་ནང་འཁོད་ལུ་ གཙུག་ལག་གཙོ་འཛིན་གྱི་ཡིག་ཚང་ མི་སྟོབས་སྡེ་ཚན་ནང་ བཙུགས་གནང་། - མི་སྟོབས་སྡེ་ཚན།)', 'ལན་གྱི་དཔེ།

རིག་འཛིན།
...... གཡུས། ...... རྫོང་ཁག
འགྲུལ་འཕྲིན་ ༡༩༠༦༢༥༤༩                    སྤྱི་ཚེས། ༥/༩/༢༠༡༨

སྐུ་མདུན།
གཙུག་ལག་གཙོ་འཛིན་མཆོག
གཙུག་ལག་གཙོ་འཛིན་འོག་མའི་ཡིག་ཚང་ (མི་སྟོབས་སྡེ་ཚན)

དོན་ཚན། སློབ་ཕྲུག་ལས་འབྲེལ་སྒྲིག་འཛིན་གྱི་ ས་སྟོང་ལུ་ ཞུ་ཡིག།

ཞུ་དོན།
ཀུན་གསལ་གནས་ཚུལ་གསར་ཤོག་ནང་ ཁྱབ་བསྒྲགས་གནང་མི་ སློབ་ཕྲུག་ལས་འབྲེལ་སྒྲིག་འཛིན་གྱི་ ས་སྟོང་ལུ་ ང་ཞུ་ཡིག་ཕུལ་ནི་ཨིན།

༡. ང་གིས་ ...... མཐོ་རིམ་སློབ་གྲྭ་ལས་ ...... ཤེས་ཚད་ཐོབ་སྟེ་ མཐར་འཁྱོལ་ཡོདཔ་ཨིན། སློབ་ཕྲུག་ཚུ་དང་ ལཱ་འབད་ནི་ལུ་ སྤྲོ་བ་ཡོདཔ་ལས་ གཡོག་འདི་ གདམ་ཁ་བརྐྱབ་ཨིན།
༢. སློབ་སྦྱོང་འབད་བའི་སྐབས་ སློབ་ཕྲུག་ཚོགས་པའི་ འགོ་འཛིན་དང་ རྩེད་འགྲན་ ལམ་སྲོལ་ ལས་རིམ་ཚུ་ སྒྲིག་འཛིན་འབད་དེ་ ཉམས་མྱོང་ཐོབ་ཡོད། སློབ་ཕྲུག་ཚུ་གི་ དཀའ་ངལ་ ཧ་གོ་ཚུགས།
༣. གོ་སྐབས་གནང་པ་ཅིན་ ཡིག་ཚང་གི་ སྒྲིག་གཞི་དང་འཁྲིལ་ཏེ་ ཁ་གསལ་ དྲང་བདེན་ དུས་ཚོད་ལུ་ ལཱ་འབད་དེ་ སློབ་ཕྲུག་ཚུ་གི་ ལས་རིམ་ཚུ་ ཡར་དྲག་གཏང་ནིའི་ ཁས་བླངས་ཞུཝ་ཨིན།

ཟུར་སྦྲགས། ༡. ཤེས་ཚད་ལག་ཁྱེར་གྱི་ འདྲ་བཤུས། ༢. ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་ འདྲ་བཤུས། ༣. སྐྱེ་རིམ་ (ལོ་རྒྱུས་ཐུང་ཀུ)། ༤. སྤྱོད་ལམ་ ལག་ཁྱེར།

ཞུ་མི།
(མཚན་རྟགས)
རིག་འཛིན།', null, '[{"point": "ད་རེས་ནངས་པའི་ ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མིའི་ཁ་བྱང་ (རིག་འཛིན། འགྲུལ་འཕྲིན་ ༡༩༠༦༢༥༤༩) སྤྱི་ཚེས་ ལེན་མིའི་ཁ་བྱང་ (གཙུག་ལག་གཙོ་འཛིན་ / མི་སྟོབས་སྡེ་ཚན) དོན་ཚན་ (ས་སྟོང་ ག་འདི་ - ༡ ཡང་ན་ ༢)", "marks": 5}, {"point": "གཡོག་འདི་ གདམ་ཁ་རྐྱབ་པའི་ གནད་དོན་ - རང་གི་ ཤེས་ཡོན་ (མཐོ་རིམ་) དང་ ཤེས་ཚད་ ལཱ་དང་མཐུནམ། སྤྲོ་བ།", "marks": 5}, {"point": "སློབ་སྦྱོང་སྐབས་ཀྱི་ འགན་ཁག་དང་ ཉམས་མྱོང་ - སློབ་ཕྲུག་ ཚོགས་པའི་ འགོ་འཛིན། ལས་རིམ་ སྒྲིག་འཛིན། ཞབས་ཏོག", "marks": 5}, {"point": "ཁས་བླངས་ (ཕྱག་ ག་དེ་སྦེ་ཞུ་ནི) ཟུར་སྦྲགས་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "Advert typed from the picture in the paper (cropped as gen1-2018-vacancy.png); a few advert words were not certain, so the picture is the reference."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, '/papers/me/gen1-2018-vacancy.png')
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ར་ མཐོ་རིམ་ཤེས་ཡོན་ མཐར་འཁྱོལ་ཏེ་ ལཱ་གཡོག་འཚོལ་ཏེ་སྡོད་མི་ འགྲུལ་འཕྲིན་ཨང་ ༡༩༠༦༢༥༤༩ ཅན་མ་འཆང་མི་ ངོ་མིང་ རིག་འཛིན་ཨིནམ་བཟོ་སྟེ་ འོག་ལུ་བཀོད་ཡོད་པའི་ ཞུ་ཡིག་དྲི་བ་ཁག་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་བྲིས། སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ ཚུ་ལུ་གཞི་བཞག་ནི་ཨིན།

༢- འོག་གི་གཏང་ཡིག་འདི་ལྷག་སྟེ་ འདི་གི་ལན་གསལ་ཅིག་ ཧེ་མའི་ལམ་ལུགས་ཐོག་ལས་བྲིས། གཏང་ཡིག་ནང་སྤྱིར་བཏང་ཁྱད་ཆོས་ཚུ་ཚང་དགོ་པའི་ཁར་ གཏང་ཡིག་འདི་ནང་འཁོད་ཡོད་པའི་ དྲི་བའི་ལན་ཚུ་ ཁ་གསལ་ཚུད་དགོ།

ཧིང་ལས་དྲན་པའི་ཆ་རོགས་རིག་འཛིན་ལུ།
ད་རེས་སྐབས་ཅིག་ ཁྱོད་ཡང་ མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་ཏེ་ ཐིམ་ཕུག་ལུ་ ལཱ་གཡོག་ལེགས་ཤོམ་ཅིག་འཚོལ་ཏེ་ དགའ་ཏོག་ཏོ་འབད་ར་ ཡོདཔ་འོང་མནོ་བའི་རེ་བ་ཡོད། ང་ཡང་ནཱ་ དཔལ་རི་མཐོ་རིམ་སློབ་གྲྭ་ནང་ལུ་ དཔེ་ཆ་ར་འགེངས་ལྷབ་སྟེ་ ལེགས་ཤོམ་འབད་ར་ཡོད་ཟེར་ཞུ་ནི་ཨིན།
ད་རེས་ཁྱོད་ལུ་སླབ་ནི་ཟེར་རུང་ ང་བཅས་ཆ་ཁྱབ་ མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་ཏེ་ ཞི་གཡོག་ཆོས་རྒྱུགས་ཕུལ་ནིའི་དོན་ལུ་ ད་ལྟོ་མཐོ་རིམ་སློབ་གྲྭ་ནང་ སྡོད་པའི་བསྒང་ལས་ར་ བཅའ་སྒྲིག་རྐྱབ་དགོཔ་ག་ཅི་ཡོད་ག? ལཱ་གཡོག་འཚོལ་བའི་སྐབས་ལུ་ དཀའ་ངལ་ཚུ་ག་ཅི་བཟུམ་འབྱུངམ་ཨིན་ན? སྐབས་ཅིག་ཁྱོད་ར་ ལཱ་གཡོག་ལེགས་ཤོམ་ཅིག་ ཐོབ་སྟེ་ཡོད་ག? མེད་པ་ཅིན་ ལཱ་གཡོག་ག་ཅི་བཟུམ་ཅིག་ འཚོལ་ནིའི་མནོ་བསམ་གཏང་དོ་ག? དེ་ཚུ་གི་སྐོར་ལས་གནས་ཚུལ་ཅིག་ བསྐྱལ་གནང་ཟེར་ཞུ་ནི་ཨིན།
མཇུག་ར་ དགའ་བའི་ཆ་རོགས་ཁྱོད་ ལེགས་ཤོམ་འབད་ར་བཞུགས་ཏེ་ ཡོདཔ་འོང་མནོ་བའི་རེ་སྨོན་བཅས་ སྤྱི་ཚེས་ ༡༨/༩/༢༠༡༨ ལུ་ དཔལ་རི་མཐོ་རིམ་སློབ་གྲྭ་ནང་ལས་ ཁྱོད་རའི་ཆ་རོགས་ རྣམ་རྒྱལ་གྱིས་ ཆ་རོགས་ཁྱོད་འཕྲལ་མགྱོགས་ར་འཕྱད་པའི་རེ་སྨོན་བཅས་ ཕུལ།', 'ལན་གྱི་དཔེ།

ཧིང་ལས་དྲན་པའི་ ཆ་རོགས་ རྣམ་རྒྱལ་ལུ།

ཆ་རོགས་ཁྱོད་ཀྱིས་ སྤྱི་ཚེས་ ༡༨/༩/༢༠༡༨ ལུ་ བཏང་མི་ གཏང་ཡིག་ ལེགས་ཤོམ་འབད་ ཐོབ་ཡི། ཁྱོད་ དཔལ་རི་མཐོ་རིམ་སློབ་གྲྭ་ནང་ ལེགས་ཤོམ་འབད་ ཡོདཔ་ཤེས་ཏེ་ སྦོམ་སྦེ་ དགའ་ཡི།

༡. ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་དོན་ལུ་ ད་ལས་ར་ - རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་ ཆོས་རྒྱུགས་ལམ་སྟོན་ ལྷག་ནི། ཧེ་མའི་ དྲི་ཤོག་ཚུ་ ལྷག་སྟེ་ སྦྱོང་བརྡར་འབད་ནི། ཉིན་བསར་ གནས་ཚུལ་ (ཀུན་གསལ་ ལ་སོགས་པ) ལྷག་ནི། རྫོང་ཁ་དང་ ཨིང་ལིཤ་ ཡི་གུ་ འབྲི་རྩོམ་ སྦྱོང་ནི། དུས་ཚོད་ ཚད་འཛིན་ཐོག་ལས་ ལན་བྲི་ སྦྱོང་ནི།
༢. ལཱ་འཚོལ་བའི་སྐབས་ - ས་སྟོང་ ཉུང་ཉུང་ལུ་ ཞུ་མི་ ལེ་ཤ་ཡོདཔ་ལས་ འགྲན་བསྡུར་ སྦོམ་ཡོད། ལཱ་ལེ་ཤ་ཅིག་ལུ་ ཉམས་མྱོང་ དགོཔ་ཨིན། ཐིམ་ཕུག་ནང་ ཁང་གླ་དང་ འཚོ་བའི་ འགྲོ་སོང་ ཡང་ མཐོ་དྲགས་ཡོད།
༣. ང་ད་ལྟོ་ ལཱ་ཐོབ་སྟེ་མེད། ཞི་གཡོག་ཆོས་རྒྱུགས་ ཕུལ་བའི་ཁར་ སྒེར་སྡེ་ནང་ཡང་ ལཱ་ཞུ་དོ་ཡོད། མ་ཐོབ་པ་ཅིན་ རང་གཡོག་ (ཚོང་ ཡང་ན་ ཞིང་ལཱ) ཅིག་ འགོ་བཙུགས་ནིའི་ མནོ་བསམ་ཡོད།

ཆ་རོགས་ཁྱོད་ ལྷབ་ནི་ ལེགས་ཤོམ་འབད་ དཔེ་ཆ་ར་འགེངས་ ལྷབ། མགྱོགས་པར་ འཕྱད་ནིའི་ རེ་སྨོན་བཅས།

སྤྱི་ཚེས་ ...... ལུ་ ཐིམ་ཕུག་ལས་ ཁྱོད་རའི་ ཆ་རོགས་ རིག་འཛིན་གྱིས་ ཕུལ།', null, '[{"point": "ཧེ་མའི་ (སྔར་སྲོལ) གཏང་ཡིག་གི་ འབྲི་བཀོད་ - ཡིག་མགོ་ / བསྔགས་བརྗོད་ (ཆ་རོགས་ རྣམ་རྒྱལ་ལུ)། གཏང་ཡིག་ཐོབ་ཡོདཔ་ དགའ་ཚོར། མཇུག་ - རེ་སྨོན་ སྤྱི་ཚེས་ ས་གནས་ ཕུལ་མི་ (རིག་འཛིན)", "marks": 5}, {"point": "དྲི་བ་ ༡ - ཞི་གཡོག་ཆོས་རྒྱུགས་ཀྱི་ བཅའ་སྒྲིག་ - ཆོས་རྒྱུགས་ཀྱི་ ལམ་སྟོན་ (RCSC)། ཧེ་མའི་ དྲི་ཤོག ཤེས་ཡོན་སྤྱི་ཚོགས་ / གནས་ཚུལ། རྫོང་ཁ་དང་ ཨིང་ལིཤ་ འབྲི་རྩོམ་ སྦྱོང་བརྡར། དུས་ཚོད་ ཚད་འཛིན།", "marks": 5}, {"point": "དྲི་བ་ ༢ - ལཱ་འཚོལ་སྐབས་ཀྱི་ དཀའ་ངལ་ - ས་སྟོང་ ཉུང་ཉུང་ འགྲན་བསྡུར་ སྦོམ། ཉམས་མྱོང་ དགོཔ། འགྲུལ་སྐྱོད་དང་ འཚོ་བའི་ འགྲོ་སོང་།", "marks": 5}, {"point": "དྲི་བ་ ༣ - ལཱ་ཐོབ་ ཡང་ན་ མ་ཐོབ་ / འཚོལ་ནིའི་ འཆར་གཞི་ (སྒེར་སྡེ་ རང་གཡོག་ ཞི་གཡོག) ཚིག་སྦྱོར་ ཞེ་ས་ མཐུན་ལྡན།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་དོན་མཚམས་ནང་ལས་ ཁག་ཆེ་བའི་གནད་དོན་ཚུ་ཚུད་པའི་ བཅུད་དོན་ཅིག་ ཚིག་འབྲུ་ ༣༥༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ བསྡུས་ཏེ་བྲིས།

༉ ཆོས་རྗེ་འགྲོ་བའི་མགོན་པོ་ གཙང་པ་རྒྱ་རས་ཀྱི་སྐུ་ཚཝ་ སངས་རྒྱས་དབོན་རས་ཀྱིས་ བཀའ་གནངམ་བཞིན་དུ། ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ འབྲུག་ར་ལུང་ལས་ ལྷོ་མོན་གྱི་གཡུས་འདི་ན་བྱོན་པའི་སྐབས་ལུ། ལ་ཡག་གླིང་བཞི་ལུ་ཕེབས་ད། གླིང་བཞིའི་ཕྱུགཔོ་ མ་སྟོང་གི་ཟེར་མི་ཅིག་གི་ཁྱིམ་ནང་ འབྱིམོ་ཅིག་ལུ་ བོའུ་ཅུང་ལྟས་ངན་ སྦྲུལ་མགོ་བོང་མཇུག་འབད་མི་ཅིག་ འཚའ་ནུག་ཟེར་ འབྱོགཔ་ཅིག་ཞུ་བར་འོངས་ནུག། བླམ་དེ་ཁར་བྱོན་ཏེ་ ལྟས་ངན་སྦྲུལ་མགོ་བོང་མཇུག་བཏུལ་ཞིནམ་ལས་ བོའུ་ཅུང་ངོ་མ་ལུ་གྱུར་ཏེ་ ཨོམ་འཐུང་པར་འགྱོ་ནུག། དེ་བསྒང་ གླིང་བཞི་གི་མི་གེ་ར་ བླམ་ལུ་བལྟ་སྟེ་ དད་པ་དང་མོས་གུས་ ཡིད་ཆེས་དང་ངལ་རངས་ཚུ་ སྦོམ་ར་བྱུངམ་ལས་ སྟོང་དཔོན་སྲིད་ཐུབ། སྟོང་དཔོན་ཤེ་ས་དར་པོ། སྟོང་དཔོན་ལྷ་མོ་དཔལ་ཚུ་གིས་ གཙོ་བོ་འབད་དེ་ གླིང་བཞི་རྟ་རྭ་ལ་ཁར་ ཁྲི་བརྩིགས་ཏེ་ བླམ་བཞུགས་བཅུག་ནུག། དེ་ལས་ མ་སྟོང་ཕྱུགཔོ་གིས་ གཡག་གཅིག་དང་ འབྱིམོ་ཁལ་གཅིག་བཅས་ ཁྲོ་གཅིག་མར་གྱིས་བཀང་སྟེ་ ཕུལཝ་ད་ སྟོང་དཔོན་ཤེ་ས་དར་པོ་གིས་ ལེགས་སྦྱར་དང་བཅསཔ་འབད་ གླིང་བཞི་བྱ་རྒོད་རྫོང་གིས་གཙོས་པའི་ ལ་གནས་གེ་ར་ བླམ་ཕ་ཇོ་ལུ་ཕུལ་ནུག།

གླིང་བཞི་ལས་ སྤ་རོ་སྟག་ཚང་ལུ་བྱོན་ཏེ་ སྒྲུབ་པ་གནང་པའི་ཤུལ་ལུ་ ཐིམ་ཕུ་གི་བྱག་ རྟའི་མགུ་ཏོ་ རང་བྱོན་ཡོད་སར་ རྟ་མགོ་ཆོས་དབྱིངས་རྫོང་བཞེངས་ཏེ་ བཞུགས་པའི་སྐབས་ལུ། ཝང་ཆུ་མདོ་ལས་ མཁའ་འགྲོ་མ་བསོད་ནམས་དཔལ་སྒྲོན་ ལུང་བསྟན་ཟམ་པ་ལུ་ མཇལ་འཕྲད་གནང་སྟེ་ ལྕམ་འབད་བཞེས་པའི་ཤུལ་ལུ་ སྲས་བཞི་འཁྲུངས་ནུག། སྲས་ཚུ་ལས་ སྲས་མགར་སྟོན་ ཁོ་ཐང་ཁ་དང་། སྲས་ཉི་མ་ ཝང་དང་ལྕང་། དེ་ལས་ སྲས་དབང་ཕྱུག་ ཐེད་ དགོན་མགར་ས་ ཚུ་ནང་ལས་ཕར་ བྱོན་ཡོདཔ་དང་། སྲས་དམ་པ་ སྤ་རོ་གི་གཡུས་སྒོ་ཚུ་ནང་ལུ་ བླམ་དང་དཔོན་འབྲེལ་ཏེ་བསྐོསཔ་ད། སྔོན་མ་ལས་བྱོན་པའི་ བླམ་ལྷ་པ་ཟེར་མི་འདི་ ཧ་ཅལ་ཁ་ལུ་ རྫོང་རྐྱབ་སྟེ་ བླམ་དང་དཔོན་གཉིས་ཆ་ར་ ཁོ་ར་གིས་འཐུསཔ་འབད་མཛད་དེ་བཞུགས་ཡོདཔ་ལས་ མ་རངས་པར། མང་པའི་དམག་ཚར་གཉིས་གསུམ་ཅིག་རྐྱབ། ཉུང་པའི་མཐུ་དང་རྫུ་འཕྲུལ་ ལོག་ཅི་ལོག་ཅི་སྒྲོནམ་ལ་སོགས་པ་ ག་དེ་འབད་རུང་མ་ཐུབ་པར་ ལྷ་པ་ཆ་ཁྱབ་ཕམ་སོ་ནུག།

དེ་ལས་ ཕ་ཇོ་ཡབ་སྲས་ཚུ་གི་ མཛད་པ་དང་འཕྲིན་ལས་ རྒྱས་པའི་དབང་གིས། རྒྱ་ཨ་སཾ་གྱི་རྒྱལ་ཁབ་ ཀ་མ་རྡ་ལ་ (ཀ་མ་རུཔ) ལས་ རྒྱལ་པོ་བྷ་ནན་ལ་ ཟེར་མི་དེ་གིས་ གསེར་གྱི་བུམ་པ་ཆ་གཅིག། དངུལ་གྱི་བུམ་པ་ཆ་གཅིག། ཁ་ཤ་དར་རས་ལ་སོགས་པའི་ དོས་ལེ་ཤ་བཏང་ནུག། མོནམ་གཙང་སྒང་ཕྱུགཔོ་ཟེར་མི་དེ་གིས་ཡང་། ཀ་ཤི་ཀའི་རས་དང་། སྟག་གཟིག་གུང་གསུམ་གྱི་པགས་ཀོ་ བུ་རམ། རྒྱ་ཟོང་ལྷམ་ཚང་ལ་སོགས་པ་ དོས་ཡང་ལེ་ཤ་ཕུལ་བར་བཅརཝ་ལས། མངའ་ཐང་དར་ཞིང་རྒྱས་ཏེ་ ཤར། ཝང་། སྤ་རོ། ཐེད། ཐིམ་ཕུ་ཚུ་ ད་ལས་ཕར་ དཔལ་ལྡན་འབྲུག་པ་གིས་ དབངམ་ཨིན་ནོ། ཟེར་བའི་ ཐོ་བརྩིགས་ཏེ་ དཔལ་ལྡན་འབྲུག་པའི་ ཆོས་སྲིད་ལུགས་གཉིས་ཀྱི་སྲོལ་ བླམ་དེ་གིས་བཙུགས་གནངམ་མ་ཚད། སྲས་བཞི་ལས་ཡང་ དཔལ་ལྡན་འབྲུག་པའི་བསྟན་སྲིད་ལུ་ཕན་པའི་ གདུང་བརྒྱུད་ལེ་ཤ་གྱེས་ཏེ་ སྔ་ལུང་གི་གཡུས་ཚན་ཚུ་ནང་ ད་ལྟོ་ཡང་ཡོད་པའི་ཁར། བུམ་ཐང་ཨུ་ར་དགེ་ལྡན་བླམ་ཟེར་ ཆོས་དང་གདུང་བརྒྱུད་གཉིས་ཆ་ར་མ་ཉམས་པར་ཡོད་མི་དེ་ཡང་ ཕ་ཇོ་གི་གདུང་བརྒྱུད་ཨིན་ནོ།།

དེའི་ཤུལ་ལུ་ དཔལ་ལྡན་འབྲུག་པའི་ ཆོས་དང་གདུང་གི་ཆེ་བ་གཉིས་ཆ་ར་ལྡན་པའི་བླམ་ འཇམ་དབྱངས་ཀུན་དགའ་སེངྒེ། རྒྱལ་དབང་རྗེ། ངག་དབང་ཆོས་རྒྱལ། འབྲུག་པ་ཀུན་ལེགས། ངག་གི་དབང་ཕྱུག། མི་ཕམ་ཆོས་རྒྱལ། མི་ཕམ་བསྟན་པའི་ཉི་མ་ཚུ་ བོད་ཀྱི་འབྲུག་ར་ལུང་ལས་ ལྷོ་ལུངམ་འདི་ནང་ལུ་ རིམ་པ་བཞིན་དུ་བྱོན་ཏེ། འབྲུག་པ་བཀའ་བརྒྱུད་པའི་ བསྟན་པ་མཐའ་དབུས་མེད་པར་ ཁྱབ་འབད་མཛད་ཞིནམ་ལས། ས་ལུ་ལྷོ་དང་ མི་ལུ་མོན་ཟེར་མི་དེ་བཞག་སྟེ། ས་ལུ་འབྲུག་ཡུལ་དང་ མི་ལུ་འབྲུག་པ་ཟེར་བའི་ མཚན་སྙན་གྱི་གྲགས་པ་དར་ཁྱབ་བྱུང་ནུག།', 'ལན་གྱི་དཔེ།

ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་གིས་ གཙང་པ་རྒྱ་རས་ཀྱི་ སྐུ་ཚཝ་ སངས་རྒྱས་དབོན་རས་ཀྱི་ བཀའ་བཞིན་དུ་ འབྲུག་ར་ལུང་ལས་ ལྷོ་མོན་ལུ་ བྱོན་ཏེ་ ལ་ཡག་གླིང་བཞི་ལུ་ ཕེབས་ནུག། དེ་ཁར་ ཕྱུགཔོ་ མ་སྟོང་གི་ འབྱིམོ་ལུ་ སྦྲུལ་མགོ་བོང་མཇུག་གི་ བོའུ་ཅུང་ ལྟས་ངན་ཅིག་ འཚའ་ཡོད་མི་འདི་ བླམ་གྱིས་ བཏུལ་ཏེ་ བོའུ་ཅུང་ ངོ་མ་ལུ་ གྱུར་ནུག། དེ་ལས་ གླིང་བཞིའི་ མི་ཚུ་ ཡིད་ཆེས་སྐྱེས་ཏེ་ སྟོང་དཔོན་ཚུ་གིས་ ཁྲི་བརྩིགས་ཏེ་ བཞུགས་བཅུག་སྟེ་ བྱ་རྒོད་རྫོང་གིས་ གཙོས་པའི་ ལ་གནས་ཚུ་ ཕུལ་ནུག།

དེ་ལས་ བླམ་གྱིས་ སྤ་རོ་སྟག་ཚང་ལུ་ སྒྲུབ་པ་གནང་སྟེ་ ཐིམ་ཕུ་ལུ་ རྟ་མགོ་ཆོས་དབྱིངས་རྫོང་ བཞེངས་ནུག། མཁའ་འགྲོ་མ་ བསོད་ནམས་དཔལ་སྒྲོན་ ལྕམ་ བཞེས་ཏེ་ སྲས་བཞི་ འཁྲུངས་པའི་ནང་ལས་ སྲས་ཚུ་ ཁོ་ཐང་ཁ་ ཝང་ ཐེད་ སྤ་རོ་ཚུ་ནང་ བླམ་དང་ དཔོན་འབད་ བསྐོས་ནུག། ཧ་ཅལ་ཁ་གི་ བླམ་ལྷ་པ་གིས་ དམག་དང་ མཐུ་རྫུ་འཕྲུལ་ བཏང་རུང་ ཕམ་ནུག།

ཕ་ཇོ་ཡབ་སྲས་ཀྱི་ མཛད་པ་ རྒྱས་ཏེ་ ཀ་མ་རུཔ་ཀྱི་ རྒྱལ་པོ་དང་ མོནམ་ ཕྱུགཔོ་ཚུ་གིས་ དོས་ ལེ་ཤ་ ཕུལ་ནུག། ཤར་ ཝང་ སྤ་རོ་ ཐེད་ ཐིམ་ཕུ་ཚུ་ འབྲུག་པའི་ མངའ་འོག་ལུ་ ཚུད་དེ་ ཆོས་སྲིད་ལུགས་གཉིས་ཀྱི་ སྲོལ་ བཙུགས་ནུག། ཕ་ཇོ་གི་ གདུང་བརྒྱུད་ (ཨུ་ར་ དགེ་ལྡན་བླམ་ ལ་སོགས་པ) ད་ལྟོ་ཡང་ ཡོད། ཤུལ་ལས་ འབྲུག་ར་ལུང་ལས་ བླམ་ ལེ་ཤ་ བྱོན་ཏེ་ འབྲུག་པ་བཀའ་བརྒྱུད་ཀྱི་ བསྟན་པ་ ཁྱབ་སྟེ་ ལྷོ་མོན་ཟེར་མི་ མིང་འདི་ འབྲུག་ཡུལ་དང་ འབྲུག་པ་ཟེར་ དར་ནུག།', null, '[{"point": "ཕ་ཇོ་ སངས་རྒྱས་དབོན་རས་ཀྱི་ བཀའ་བཞིན་ འབྲུག་ར་ལུང་ལས་ ལྷོ་མོན་ལུ་ བྱོན། གླིང་བཞི་ལུ་ བོའུ་ཅུང་ ལྟས་ངན་ བཏུལ། མི་ཚུ་གིས་ དད་པ་སྐྱེས་ཏེ་ ཁྲི་དང་ ལ་གནས་ (བྱ་རྒོད་རྫོང) ཕུལ།", "marks": 3}, {"point": "སྟག་ཚང་ལུ་ སྒྲུབ་པ། རྟ་མགོ་ཆོས་དབྱིངས་རྫོང་ བཞེངས། མཁའ་འགྲོ་མ་ བསོད་ནམས་དཔལ་སྒྲོན་ ལྕམ་ བཞེས། སྲས་བཞི་ ཤར་ ཝང་ ཐེད་ སྤ་རོ་ལུ་ བསྐོས། བླམ་ལྷ་པ་ ཕམ།", "marks": 3}, {"point": "ཀ་མ་རུཔ་ རྒྱལ་པོ་དང་ མོནམ་ ཕྱུགཔོ་ཚུ་གིས་ དོས་ ཕུལ། མངའ་ཐང་ རྒྱས་ཏེ་ ཆོས་སྲིད་ལུགས་གཉིས་ཀྱི་ སྲོལ་ བཙུགས། གདུང་བརྒྱུད་ (ཨུ་ར་ དགེ་ལྡན་བླམ) ལ་སོགས། ཤུལ་ལས་ བླམ་ཚུ་ བྱོན་ཏེ་ འབྲུག་ཡུལ་ / འབྲུག་པ་ཟེར་བའི་ མིང་ དར།", "marks": 3}, {"point": "བཅུད་དོན་གྱི་ ཚད་གཞི་ - རང་གི་ཚིག་ ཐུང་ཀུ་ (ཚིག་འབྲུ་ ༣༥༠ ནང་འཁོད)། གོ་རིམ་ ཕྲང་ཏང་ཏ། དཔེ་དང་ ཚིག་རྐང་ མ་བཙུགས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "The précis is printed out of order in the PDF text; the order and spelling were checked against the same passage in BCSE 2015 Q5. The Kamarupa king''s land (ཀ་མ་རྡ་ལ) could not be confirmed letter by letter."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'P1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་མི་དྲི་བ་ ཀ་ དང་ ཁ་ གཉིས་ཆ་རའི་ལན་བྲིས།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་ཡོད་མི་ རྗོད་ཚིག་རེའི་ནང་ རྫོང་ཁ་མ་དགཔ་ ༢ རེ་ཡོད་མི་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ རྗོད་ཚིག་དག་ཏོག་ཏོ་འབད་བྲིས། (སྐུགས་ ༥)
༡- ཨ་ཞང་གིས་ ང་ལུ་ དཔེ་དེབ་ཅིག་ ཕུལ་ཡི། ང་གིས་ ཁོང་ལུ་ བཀའ་དྲིན་ཆེ་ ཟེར་ གསུངས་ཡི།
༢- ལྗིད་ཀྱིས་ཐགཔ་བཏོག་འོངམ་ལས་ ས་ཁར་བུད་དེ་ བཅག་ཡར་སོ་ཡི།
༣- ཅ་ལ་ག་བཟུམ་ཅིག་མཐོང་རུང་ མི་ག་ཅི་བཟུམ་དང་འཕྱད་རུང་ སེམས་ཤོར་ནི་མི་འོང་།
༤- དྲགོས་ལུ་ བློན་པོ་གིས་ ཡར་ཤོག་ཟེར་ཞུཝ་ད་ མ་བྱོན་པར་སྡོད་ནི་མི་འོང་ ཟེར་ཞུ་ཡི།
༥- གངས་བར་ན་གི་ཉིམ་བསྲོ། སྤྲིན་བར་ན་གི་ཆུ་འཐུང་།
ཁ༽ ཡི་གུའི་སྦྱོར་བའི་དྲི་བ། འོག་ལུ་ ཨང་གྲངས་བཀོད་ཡོད་པའི་ ས་སྟོང་ནང་ལུ་ ཕྲད་དང་རྣམ་དབྱེ་ཚུ་ ག་འོས་འབབ་ཡོད་ག་ ཐིག་སྒྲོམ་ནང་ལས་ གདམ་ཁ་རྐྱབ་སྟེ་བཙུགས། (སྐུགས་ ༡༠x༠.༥=༥)
[ གི་   ཡང་   ཀྱི་   ལུ་   ཀྱིས་   སྟེ་   དང་   ཏེ་   ལས་   གྱི་ ]
ང་བཅས་ར་འབྲུག་ (༡) སྐྱེས་མི་ཚུ་ནི་ ནང་པའི་ཆོས་ཧ་གོཝ་ (༢) ལས་རྒྱུ་འབྲས་བརྩི་ཤེས་ ཐ་དམ་ཚིག་བསྟེན་ཤེས་ དགེ་སྡིག་བླང་དོར་ (༣) གནས་ཤེསཔ་ལས་བརྟེན་ (༤) ལ་ལོ་ཚེ་སྡོད་ཐབས་མེད་ སྡིག་པ་འབད་དགོཔ་འབད་དགོཔ་ཐོན་རུང་ ཚེ་སྨད་མ་ཎི་བགྲང་ནི་ལ་སོགས་པ་ སྡིག་སྦྱོང་འབད་ནིའི་གོ་སྐབས་ཐོབ་ (༥) རྒྱལ་ཁབ་གཞན་ཁར་བྱུང་པའི་ དཀའ་ངལ་ (༦) སྡུག་བསྔལ་ཚུ་ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་མ་བྱུང་པར་ དགའ་སྐྱིད་ (༧) ངང་ལུ་ལོངས་སྤྱོད་དེ་ སྡོད་ནི་ཡོདཔ་ཨིན་ནོ། དེ་སྦེ་ ང་བཅས་ར་མི་སེར་ཚུ་ལུ་ ཞི་བདེ་དང་དགའ་སྐྱིད་ནེ་ཅིག་ཡོད་མི་འདི་ གཙོ་བོ་དྲིན་ཅན་གྱི་རྒྱལཔོ་མཆོག་དང་ རྒྱལ་ཁབ་ཀྱི་བཀའ་དྲིན་ཁོ་ན་ལུ་བརྟེན་ཏེ་ཨིནམ་ལས་ བཀའ་དྲིན་འདི་དུས་ནམ་ (༨) བརྗེད་པར་ཕངས་པའི་ བསམ་ཤེས་ཀྱི་སྒོ་ལས་ ཐ་དང་དམ་ཚིག་བསྟེན་ཏེ་ ལྷག་བསམ་རྣམ་དག་ (༩) སྒོ་ལས་ ཕྱག་ཞབས་ཏོག་ ཅི་ཤེས་གང་ལྕོགས་ (༡༠) ཞུ་དགོཔ་འདི་ ང་བཅས་རའི་མི་སེར་ཚུ་ལུ་ རང་བཞིན་ལས་ཀྱིས་འཁྲིལ་བའི་ལཱ་འགན་ངོ་མ་ཅིག་ཨིན་ནོ།།', 'ལན།

ཀ༽
༡- ཨ་ཞང་གིས་ ང་ལུ་ དཔེ་དེབ་ཅིག་ གནང་ཡི། ང་གིས་ ཁོང་ལུ་ བཀའ་དྲིན་ཆེ་ ཟེར་ ཞུ་ཡི།
༢- ལྗིད་ཀྱིས་ ཐགཔ་ ཆད་འོངམ་ལས་ ས་ཁར་ བུད་དེ་ ཆག་ཡར་སོ་ཡི།
༣- ཅ་ལ་ ག་ཅི་བཟུམ་ཅིག་ མཐོང་རུང་ མི་ ག་བཟུམ་དང་ འཕྱད་རུང་ སེམས་ཤོར་ནི་མི་འོང་།
༤- དྲགོས་ལུ་ བློན་པོ་གིས་ ཡར་ཤོག་ཟེར་ གསུངམ་ད་ མ་འོང་པར་ སྡོད་ནི་མི་འོང་ ཟེར་ ཞུ་ཡི།
༥- སྤྲིན་བར་ན་གི་ ཉིམ་བསྲོ། གངས་བར་ན་གི་ ཆུ་འཐུང་།

ཁ༽ (༡) ལུ (༢) ལས (༣) གྱི (༤) ཏེ (༥) སྟེ (༦) དང (༧) ཀྱི (༨) ཡང (༩) གི (༡༠) ཀྱིས
(རྒྱུ་མཚན - ༢ ཧ་གོཝ་ལས = ལས་བརྟེན། ༣ བླང་དོར་ - ར་ཡིག་མཐའ་ལུ་ གྱི། ༤ བརྟེན་ - ན་ཡིག་མཐའ་ལུ་ ཏེ། ༥ ཐོབ་ - བ་ཡིག་མཐའ་ལུ་ སྟེ། ༧ སྐྱིད་ - ད་ཡིག་མཐའ་ལུ་ ཀྱི། ༩ དག་ - ག་ཡིག་མཐའ་ལུ་ གི། ༡༠ ལྕོགས་ - ས་ཡིག་མཐའ་ལུ་ ཀྱིས།)', null, '[{"point": "ཀ༽ ༡ - ཕུལ་ཡི → གནང་ཡི (ཨ་ཞང་ མཐོ་བ་གིས་ ང་ལུ་ བྱིན་པ་ ཞེ་ས་ གནང)། གསུངས་ཡི → ཞུ་ཡི (ང་གིས་ མཐོ་བ་ལུ་ སླབ་པ)", "marks": 1}, {"point": "ཀ༽ ༢ - བཏོག → ཆད (ཐགཔ་ རང་བཞིན་གྱིས་ ཆད)། བཅག → ཆག (བྱ་ཚིག་ ཐ་མི་དད་པ - རང་བཞིན་གྱིས་ ཆག)", "marks": 1}, {"point": "ཀ༽ ༣ - ཅ་ལ་ ག་བཟུམ → ག་ཅི་བཟུམ (ཅ་ལ་ལུ)། མི་ ག་ཅི་བཟུམ → ག་བཟུམ (མི་ལུ) - གཉིས་ བརྗེ་དགོ", "marks": 1}, {"point": "ཀ༽ ༤ - བློན་པོ་གིས་ དྲགོས་ལུ་ ཞུཝ་ད → གསུངམ་ད / སླབ་པ་ད (མཐོ་བ་གིས་ དམའ་བ་ལུ)། མ་བྱོན་པར → མ་འོང་པར (རང་ལུ་ ཞེ་ས་ མི་བཏུབ)", "marks": 1}, {"point": "ཀ༽ ༥ - གངས་ ↔ སྤྲིན་ བརྗེ་དགོ - སྤྲིན་བར་ན་གི་ ཉིམ་བསྲོ། གངས་བར་ན་གི་ ཆུ་འཐུང་།", "marks": 1}, {"point": "ཁ༽ (༡) ལུ (༢) ལས (༣) གྱི (༤) ཏེ (༥) སྟེ (༦) དང (༧) ཀྱི (༨) ཡང (༩) གི (༡༠) ཀྱིས - ༠.༥ རེ", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "(a) sentence ༡ is NEW (the printed sentence had no single clear pair of errors); (a) ༢-༥ and (b) are real. Grammar answers need a Dzongkha teacher''s confirmation, especially (a) ༤ and (b) ༢, ༣ and ༡༠."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར།

ལས་རྒྱུ་འབྲས་ཟེར་མི་གི་དོན་དག་འདི་ རང་གིས་རྒྱུ་སྡིག་པ་འབད་བ་ཅིན་ དེའི་ལས་ངན་པ་བསགས་ཏེ་ འབྲས་བུ་སྡུག་བསྔལ་མྱོང་ནི་དང་ རྒྱུ་དགེ་བ་འབད་བ་ཅིན་ དེའི་ལས་བཟང་པོ་བསགས་ཏེ་ འབྲས་བུ་བདེ་བ་མྱོང་མི་འདི་ལུ་ ལས་རྒྱུ་འབྲས་ཟེར་སླབ་ཨིནམ་ད་ རང་གིས་བསགས་པའི་ལས་དེ་ རང་གིས་རང་མྱོང་ནི་མ་གཏོགས་ གཞན་ལུ་འགྱོ་ས་མེདཔ་ལས་ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས་-
ཁྱོད་ཀྱིས་བྲམ་ཟེ་དགེ་སློང་ལྷ་དང་ནི། །མགྲོན་དང་ཡབ་ཡུམ་དག་དང་བཙུན་མོ་དང་། །འཁོར་གྱི་སླད་དུ་སྡིག་པ་མི་བགྱི་སྟེ། །དམྱལ་བའི་རྣམ་སྨིན་སྐལ་ནོད་འགའ་མ་མཆིས། །
ཟེར་གསུངས་དོ་བཟུམ་ རང་གིས་བསགས་པའི་ལས་ རང་གིས་མྱོང་དགོཔ་ཨིན། ཨིན་རུང་ མི་ལ་ལུ་ཅིག་ སྡིག་པའི་ལཱ་འབད་ཡི་རང་དོ་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཡང་ཡོད། དེ་ཡང་ ཁོང་ཚུ་ལུ་ ལ་ཡོགས་མ་འཁོརཝ་མེན་པར་ ལས་འདི་ལུ་ མྱོང་ཐངས་ཀྱི་རིམ་པ་མ་འདྲཝ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེ་གནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ གོ་རིམ་མ་འདྲཝ་གསུམ་འབད་ མྱོང་དགོཔ་ལས་བརྟེན་ཏེ་ཨིན།

ལ་ལུ་ཅིག་ སྡིག་པ་འབད་བའི་རྣམ་སྨིན་འདི་ འཕྲལ་ལས་རང་མྱོང་དགོཔ་ཐོན་རུང་ ལ་ལུ་ཅིག་ སྡིག་པའི་ཁ་མ་གང་ཚུན་ཚོད་ རྣམ་སྨིན་མ་མྱོང་པར་སྡོད་དེ་ ཚེ་སྨད་ལུ་མྱོང་དགོཔ་དང་ དེ་ལས་རིང་མི་ཚུ་ ཚེ་ཕྱི་མ་མར་ འདི་ལས་ཡང་རིང་མི་ཚུ་ མི་ཚེ་གཅིག་བར་ན་བཞག་སྟེ་ ཚེ་གཉིས་པའི་ནང་ མྱོང་དགོཔ་ཨིན། རྒྱུ་མ་བཏུབ་པའི་ལཱ་ཅིག་འབད་ཚར་ཞིན་ན་ འབྲས་བུ་སྡུག་བསྔལ་ཚར་གཅིག་ མ་མྱོང་པར་ སྤུ་ལས་རང་ མི་ལུས་ནི་ཨིན་མི་འདི་ཡང་ མདོ་སྡེ་བརྒྱ་པ་ལས་-
ལུས་ཅན་དག་གི་ལས་རྣམས་ནི། །བསྐལ་པ་བརྒྱར་ཡང་ཆུད་མི་ཟ། །ཚོགས་ཤིང་དུས་ལ་འབབ་པ་ན། །འབྲས་བུ་ཉིད་དུ་སྨིན་པར་འགྱུར། །
ཟེར་གསུངས་ཡོདཔ་བཟུམ་ ལཱ་ལེགས་ཤོམ་དང་ཟོགཔ་ ག་ཅི་རང་འབད་རུང་ དེའི་ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ ལུས་ནིའི་གོ་སྐབས་སྤུ་ལས་རང་ མེདཔ་ལས་བརྟེན་ ད་རེས་ང་བཅས་ར་ སྨྲ་ཤེས་ཤིང་དོན་གོ་བ་ མིའི་ལུས་རྟེན་ཐོབ་སྟེ་ ག་ཅི་ཡང་ཧ་གོ་ཚུགས་པའི་ མི་ཚེ་འདི་ནང་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་མྱོང་མ་དགོཔ་ཅིག་ འབད་ནིའི་མནོ་བསམ་བཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་སྤངས་ཞིན་ན་ ལེགས་ཤོམ་ཙང་ཙང་འབད་ནིའི་ མནོ་བསམ་གཏང་དགོཔ་ཨིན།

ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ སྲོག་གཅོད་པ་དང་ མ་བྱིན་པར་ལེན་པ་ལ་སོགས་པའི་ མི་དགེ་བ་བཅུ་སྤང་ནི་ རྐྱངམ་གཅིག་གིས་མ་དོ་བར་ དཔེར་ན་ གཞུང་གི་ཕྱག་ཞུ་མི་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ རང་གི་དབང་ཚད་ནང་ཡོད་པའི་ གཞུང་དང་མི་མང་གི་རྒྱུ་དངུལ་ཚུ་ རྒྱལ་ཁབ་དང་གཞུང་གི་ལཱ་དོན་ལུ་ འགྱོ་དགོཔ་བདེན་བདེན་དེ་རང་མ་གཏོགས། རང་དོན་ལུ་ གཞུང་གི་གནང་བ་ཡོད་མི་གིས་མ་ཚད་པའི་ གཡོ་སྒྱུ་ཁྲམ་གསུམ་དང་ སྦ་གསང་གི་ཐོག་ལས་ ཟ་སྤྱོད་འབད་ནི་དང་ ཐ་ན་གཞུང་གི་རྒྱུ་ལུ་ འཛེམ་ཟོན་བག་གསུམ་མེད་པར་ ག་མནོཝ་སྦེ་ འཕྲོ་བརླག་གཏང་ནི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ལཱ་ཨིན། དེ་ཚུ་སྤང་ནིའི་མནོ་བསམ་བཏང་སྟེ་ གཞུང་གི་རྒྱུ་ལུ་ རང་གི་སྒེར་གྱི་རྒྱུ་ལས་ ཕངས་པའི་བསམ་པ་བསྐྱེད་དེ་འབད་བ་ཅིན་ གཞུང་དང་རྒྱལ་ཁབ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་བསྟེན་ཏེ་ ཕྱག་ཞུ་མི་འབད་ བརྩིཝ་ཨིན།

དེ་བཟུམ་ཅིག་འབད་ རོགས་ཡོད་པ་ལུ་ མིག་ཏོ་ཚ་བའི་ཕྲག་དོག་དང་ དགའ་བའི་མི་ལུ་ གནོད་སེམས་བསྐྱེད་དེ་ ལཱ་བྱ་ངན་པ་བརྩམ་ནི་དང་ ཉེ་རིང་ཆགས་སྡང་ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ལཱ་དང་བྱ་བ་ཚུ་ནང་ལུ་ དགའ་མི་ཚུར་འཐེན་ མ་དགའ་མི་ཕར་ཕུད་རྐྱབ་སྟེ་ ཕྲང་སྟེ་མ་འབད་མི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ ལཱ་ཨིནམ་ལས་ སྤང་དགོཔ་ཨིན། གཞན་ཡང་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ཐ་ན་རང་གི་རྒྱུ་དངུལ་ ཟ་ཆས་ བཀབ་གོ་ཚུ་རང་ཨིན་རུང་ ཡོད་པ་གིས་ཕན་ མེད་པ་གིས་གནོད་ཟེར་བའི་ དཔེ་གཏམ་བཟུམ་ རང་བཞིན་བྱེལ་མེད་ཀྱི་ བར་གཏོར་དང་ཆུ་ཟོས་མ་བཏང་པར་ རང་གིས་མ་རྫོགས་པའི་ལྷག་མཇུག་འདི་གིས་ མི་གཞན་ལུ་ཕན་ནི་ཨིན་པའི་ མནོ་བསམ་གཏང་ནི་ཚུ་ ལས་རྒྱུ་འབྲས་བརྩི་བའི་ བློའོ་ཨིནམ་ལས་ ག་ར་འབད་རུང་ དུས་རྟག་པར་རྒྱུན་དུ་ དེ་བཟུམ་མའི་ མནོ་བསམ་བཏང་སྟེ་ ལཱ་འབད་ནི་དེ་ འབྲུག་ཆོས་ལྡན་རྒྱལ་ཁབ་ཀྱི་ མིང་དོན་མཐུན་པའི་ ཁྱད་ཆོས་ངོ་མ་ཅིག་ཨིན།

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༡- ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ག་ཅི་ལུ་སླབ་ཨིན་ན? འདི་ལུ་ཁྱོད་ཀྱིས་ཡིད་ཆེས་ཡོད་ག་མེད? ག་ཅི་འབད?', 'ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ རང་གིས་ རྒྱུ་ སྡིག་པ་འབད་བ་ཅིན་ ལས་ངན་པ་ བསགས་ཏེ་ འབྲས་བུ་ སྡུག་བསྔལ་ མྱོང་ནི་དང་ རྒྱུ་ དགེ་བ་འབད་བ་ཅིན་ འབྲས་བུ་ བདེ་བ་ མྱོང་མི་འདི་ལུ་ སླབ་ཨིན། ང་ ཡིད་ཆེས་ཡོད། ག་ཅི་འབད་ཟེར་བ་ཅིན་ རང་གིས་ ལཱ་ ལེགས་ཤོམ་འབད་བ་ཅིན་ མི་ཚུ་གིས་ ཡིད་ཆེས་དང་ རོགས་རམ་ ཐོབ་ཨིནམ་དང་ ཟོགཔ་འབད་བ་ཅིན་ སེམས་ཁར་ ཡིད་མ་ཚིམ་ཏེ་ ཉེས་པ་ ཐོབ་མི་ མཐོང་ཚུགས།', null, '[{"point": "ལས་རྒྱུ་འབྲས་ - རྒྱུ་ སྡིག་པ་འབད་ན་ འབྲས་བུ་ སྡུག་བསྔལ། རྒྱུ་ དགེ་བ་འབད་ན་ འབྲས་བུ་ བདེ་བ་ མྱོང་མི་ (༡)། ཡིད་ཆེས་ ཡོད་/མེད་ (༡)། རྒྱུ་མཚན་ ཚུལ་མཐུན་ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "Paragraph 5: the word རོགས (རོགས་ཡོད་པ་ལུ) could not be confirmed from the page image."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2018r1-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར།

ལས་རྒྱུ་འབྲས་ཟེར་མི་གི་དོན་དག་འདི་ རང་གིས་རྒྱུ་སྡིག་པ་འབད་བ་ཅིན་ དེའི་ལས་ངན་པ་བསགས་ཏེ་ འབྲས་བུ་སྡུག་བསྔལ་མྱོང་ནི་དང་ རྒྱུ་དགེ་བ་འབད་བ་ཅིན་ དེའི་ལས་བཟང་པོ་བསགས་ཏེ་ འབྲས་བུ་བདེ་བ་མྱོང་མི་འདི་ལུ་ ལས་རྒྱུ་འབྲས་ཟེར་སླབ་ཨིནམ་ད་ རང་གིས་བསགས་པའི་ལས་དེ་ རང་གིས་རང་མྱོང་ནི་མ་གཏོགས་ གཞན་ལུ་འགྱོ་ས་མེདཔ་ལས་ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས་-
ཁྱོད་ཀྱིས་བྲམ་ཟེ་དགེ་སློང་ལྷ་དང་ནི། །མགྲོན་དང་ཡབ་ཡུམ་དག་དང་བཙུན་མོ་དང་། །འཁོར་གྱི་སླད་དུ་སྡིག་པ་མི་བགྱི་སྟེ། །དམྱལ་བའི་རྣམ་སྨིན་སྐལ་ནོད་འགའ་མ་མཆིས། །
ཟེར་གསུངས་དོ་བཟུམ་ རང་གིས་བསགས་པའི་ལས་ རང་གིས་མྱོང་དགོཔ་ཨིན། ཨིན་རུང་ མི་ལ་ལུ་ཅིག་ སྡིག་པའི་ལཱ་འབད་ཡི་རང་དོ་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཡང་ཡོད། དེ་ཡང་ ཁོང་ཚུ་ལུ་ ལ་ཡོགས་མ་འཁོརཝ་མེན་པར་ ལས་འདི་ལུ་ མྱོང་ཐངས་ཀྱི་རིམ་པ་མ་འདྲཝ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེ་གནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ གོ་རིམ་མ་འདྲཝ་གསུམ་འབད་ མྱོང་དགོཔ་ལས་བརྟེན་ཏེ་ཨིན།

ལ་ལུ་ཅིག་ སྡིག་པ་འབད་བའི་རྣམ་སྨིན་འདི་ འཕྲལ་ལས་རང་མྱོང་དགོཔ་ཐོན་རུང་ ལ་ལུ་ཅིག་ སྡིག་པའི་ཁ་མ་གང་ཚུན་ཚོད་ རྣམ་སྨིན་མ་མྱོང་པར་སྡོད་དེ་ ཚེ་སྨད་ལུ་མྱོང་དགོཔ་དང་ དེ་ལས་རིང་མི་ཚུ་ ཚེ་ཕྱི་མ་མར་ འདི་ལས་ཡང་རིང་མི་ཚུ་ མི་ཚེ་གཅིག་བར་ན་བཞག་སྟེ་ ཚེ་གཉིས་པའི་ནང་ མྱོང་དགོཔ་ཨིན། རྒྱུ་མ་བཏུབ་པའི་ལཱ་ཅིག་འབད་ཚར་ཞིན་ན་ འབྲས་བུ་སྡུག་བསྔལ་ཚར་གཅིག་ མ་མྱོང་པར་ སྤུ་ལས་རང་ མི་ལུས་ནི་ཨིན་མི་འདི་ཡང་ མདོ་སྡེ་བརྒྱ་པ་ལས་-
ལུས་ཅན་དག་གི་ལས་རྣམས་ནི། །བསྐལ་པ་བརྒྱར་ཡང་ཆུད་མི་ཟ། །ཚོགས་ཤིང་དུས་ལ་འབབ་པ་ན། །འབྲས་བུ་ཉིད་དུ་སྨིན་པར་འགྱུར། །
ཟེར་གསུངས་ཡོདཔ་བཟུམ་ ལཱ་ལེགས་ཤོམ་དང་ཟོགཔ་ ག་ཅི་རང་འབད་རུང་ དེའི་ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ ལུས་ནིའི་གོ་སྐབས་སྤུ་ལས་རང་ མེདཔ་ལས་བརྟེན་ ད་རེས་ང་བཅས་ར་ སྨྲ་ཤེས་ཤིང་དོན་གོ་བ་ མིའི་ལུས་རྟེན་ཐོབ་སྟེ་ ག་ཅི་ཡང་ཧ་གོ་ཚུགས་པའི་ མི་ཚེ་འདི་ནང་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་མྱོང་མ་དགོཔ་ཅིག་ འབད་ནིའི་མནོ་བསམ་བཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་སྤངས་ཞིན་ན་ ལེགས་ཤོམ་ཙང་ཙང་འབད་ནིའི་ མནོ་བསམ་གཏང་དགོཔ་ཨིན།

ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ སྲོག་གཅོད་པ་དང་ མ་བྱིན་པར་ལེན་པ་ལ་སོགས་པའི་ མི་དགེ་བ་བཅུ་སྤང་ནི་ རྐྱངམ་གཅིག་གིས་མ་དོ་བར་ དཔེར་ན་ གཞུང་གི་ཕྱག་ཞུ་མི་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ རང་གི་དབང་ཚད་ནང་ཡོད་པའི་ གཞུང་དང་མི་མང་གི་རྒྱུ་དངུལ་ཚུ་ རྒྱལ་ཁབ་དང་གཞུང་གི་ལཱ་དོན་ལུ་ འགྱོ་དགོཔ་བདེན་བདེན་དེ་རང་མ་གཏོགས། རང་དོན་ལུ་ གཞུང་གི་གནང་བ་ཡོད་མི་གིས་མ་ཚད་པའི་ གཡོ་སྒྱུ་ཁྲམ་གསུམ་དང་ སྦ་གསང་གི་ཐོག་ལས་ ཟ་སྤྱོད་འབད་ནི་དང་ ཐ་ན་གཞུང་གི་རྒྱུ་ལུ་ འཛེམ་ཟོན་བག་གསུམ་མེད་པར་ ག་མནོཝ་སྦེ་ འཕྲོ་བརླག་གཏང་ནི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ལཱ་ཨིན། དེ་ཚུ་སྤང་ནིའི་མནོ་བསམ་བཏང་སྟེ་ གཞུང་གི་རྒྱུ་ལུ་ རང་གི་སྒེར་གྱི་རྒྱུ་ལས་ ཕངས་པའི་བསམ་པ་བསྐྱེད་དེ་འབད་བ་ཅིན་ གཞུང་དང་རྒྱལ་ཁབ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་བསྟེན་ཏེ་ ཕྱག་ཞུ་མི་འབད་ བརྩིཝ་ཨིན།

དེ་བཟུམ་ཅིག་འབད་ རོགས་ཡོད་པ་ལུ་ མིག་ཏོ་ཚ་བའི་ཕྲག་དོག་དང་ དགའ་བའི་མི་ལུ་ གནོད་སེམས་བསྐྱེད་དེ་ ལཱ་བྱ་ངན་པ་བརྩམ་ནི་དང་ ཉེ་རིང་ཆགས་སྡང་ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ལཱ་དང་བྱ་བ་ཚུ་ནང་ལུ་ དགའ་མི་ཚུར་འཐེན་ མ་དགའ་མི་ཕར་ཕུད་རྐྱབ་སྟེ་ ཕྲང་སྟེ་མ་འབད་མི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ ལཱ་ཨིནམ་ལས་ སྤང་དགོཔ་ཨིན། གཞན་ཡང་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ཐ་ན་རང་གི་རྒྱུ་དངུལ་ ཟ་ཆས་ བཀབ་གོ་ཚུ་རང་ཨིན་རུང་ ཡོད་པ་གིས་ཕན་ མེད་པ་གིས་གནོད་ཟེར་བའི་ དཔེ་གཏམ་བཟུམ་ རང་བཞིན་བྱེལ་མེད་ཀྱི་ བར་གཏོར་དང་ཆུ་ཟོས་མ་བཏང་པར་ རང་གིས་མ་རྫོགས་པའི་ལྷག་མཇུག་འདི་གིས་ མི་གཞན་ལུ་ཕན་ནི་ཨིན་པའི་ མནོ་བསམ་གཏང་ནི་ཚུ་ ལས་རྒྱུ་འབྲས་བརྩི་བའི་ བློའོ་ཨིནམ་ལས་ ག་ར་འབད་རུང་ དུས་རྟག་པར་རྒྱུན་དུ་ དེ་བཟུམ་མའི་ མནོ་བསམ་བཏང་སྟེ་ ལཱ་འབད་ནི་དེ་ འབྲུག་ཆོས་ལྡན་རྒྱལ་ཁབ་ཀྱི་ མིང་དོན་མཐུན་པའི་ ཁྱད་ཆོས་ངོ་མ་ཅིག་ཨིན།

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༢- མི་ལ་ལུ་ཅིག་སྡིག་པའི་ལཱ་འབད་ཡི་རང་ ཡར་རྒྱས་འགྱོ་ཡོད་རུང་ ག་ཅི་འབད་སྡུག་བསྔལ་མ་མྱོངམ་ཨིན་ན?', 'ལས་ཀྱི་ འབྲས་བུ་ མྱོང་ཐངས་ལུ་ རིམ་པ་ གསུམ་ཡོད། མཐོང་ཆོས་མྱོང་འགྱུར་ (ཚེ་འདི་ར་ མྱོང་)། སྐྱེ་གནས་མྱོང་འགྱུར་ (ཚེ་ཕྱི་མ་ལུ)། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ (ཚེ་ གཅིག་ བར་ན་ བཞག་སྟེ)། དེ་འབདཝ་ལས་ སྡིག་པ་འབད་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཚུ་གི་ འབྲས་བུ་ ད་ལྟོ་ མ་སྨིན་པར་ཡོད། ལ་ཡོགས་ མ་འཁོརཝ་ མེན།', null, '[{"point": "ལས་ མྱོང་ཐངས་ཀྱི་ རིམ་པ་ གསུམ་ - མཐོང་ཆོས་མྱོང་འགྱུར་ (ཚེ་འདི)། སྐྱེ་གནས་མྱོང་འགྱུར་ (ཚེ་ཕྱི་མ)། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ (ཚེ་གཉིས་པའི་ཤུལ) - འབྲས་བུ་ ད་ལྟོ་ར་ མ་སྨིན་ཅི་ ཡོདཔ་ (༣)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2018r1-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར།

ལས་རྒྱུ་འབྲས་ཟེར་མི་གི་དོན་དག་འདི་ རང་གིས་རྒྱུ་སྡིག་པ་འབད་བ་ཅིན་ དེའི་ལས་ངན་པ་བསགས་ཏེ་ འབྲས་བུ་སྡུག་བསྔལ་མྱོང་ནི་དང་ རྒྱུ་དགེ་བ་འབད་བ་ཅིན་ དེའི་ལས་བཟང་པོ་བསགས་ཏེ་ འབྲས་བུ་བདེ་བ་མྱོང་མི་འདི་ལུ་ ལས་རྒྱུ་འབྲས་ཟེར་སླབ་ཨིནམ་ད་ རང་གིས་བསགས་པའི་ལས་དེ་ རང་གིས་རང་མྱོང་ནི་མ་གཏོགས་ གཞན་ལུ་འགྱོ་ས་མེདཔ་ལས་ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས་-
ཁྱོད་ཀྱིས་བྲམ་ཟེ་དགེ་སློང་ལྷ་དང་ནི། །མགྲོན་དང་ཡབ་ཡུམ་དག་དང་བཙུན་མོ་དང་། །འཁོར་གྱི་སླད་དུ་སྡིག་པ་མི་བགྱི་སྟེ། །དམྱལ་བའི་རྣམ་སྨིན་སྐལ་ནོད་འགའ་མ་མཆིས། །
ཟེར་གསུངས་དོ་བཟུམ་ རང་གིས་བསགས་པའི་ལས་ རང་གིས་མྱོང་དགོཔ་ཨིན། ཨིན་རུང་ མི་ལ་ལུ་ཅིག་ སྡིག་པའི་ལཱ་འབད་ཡི་རང་དོ་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཡང་ཡོད། དེ་ཡང་ ཁོང་ཚུ་ལུ་ ལ་ཡོགས་མ་འཁོརཝ་མེན་པར་ ལས་འདི་ལུ་ མྱོང་ཐངས་ཀྱི་རིམ་པ་མ་འདྲཝ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེ་གནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ གོ་རིམ་མ་འདྲཝ་གསུམ་འབད་ མྱོང་དགོཔ་ལས་བརྟེན་ཏེ་ཨིན།

ལ་ལུ་ཅིག་ སྡིག་པ་འབད་བའི་རྣམ་སྨིན་འདི་ འཕྲལ་ལས་རང་མྱོང་དགོཔ་ཐོན་རུང་ ལ་ལུ་ཅིག་ སྡིག་པའི་ཁ་མ་གང་ཚུན་ཚོད་ རྣམ་སྨིན་མ་མྱོང་པར་སྡོད་དེ་ ཚེ་སྨད་ལུ་མྱོང་དགོཔ་དང་ དེ་ལས་རིང་མི་ཚུ་ ཚེ་ཕྱི་མ་མར་ འདི་ལས་ཡང་རིང་མི་ཚུ་ མི་ཚེ་གཅིག་བར་ན་བཞག་སྟེ་ ཚེ་གཉིས་པའི་ནང་ མྱོང་དགོཔ་ཨིན། རྒྱུ་མ་བཏུབ་པའི་ལཱ་ཅིག་འབད་ཚར་ཞིན་ན་ འབྲས་བུ་སྡུག་བསྔལ་ཚར་གཅིག་ མ་མྱོང་པར་ སྤུ་ལས་རང་ མི་ལུས་ནི་ཨིན་མི་འདི་ཡང་ མདོ་སྡེ་བརྒྱ་པ་ལས་-
ལུས་ཅན་དག་གི་ལས་རྣམས་ནི། །བསྐལ་པ་བརྒྱར་ཡང་ཆུད་མི་ཟ། །ཚོགས་ཤིང་དུས་ལ་འབབ་པ་ན། །འབྲས་བུ་ཉིད་དུ་སྨིན་པར་འགྱུར། །
ཟེར་གསུངས་ཡོདཔ་བཟུམ་ ལཱ་ལེགས་ཤོམ་དང་ཟོགཔ་ ག་ཅི་རང་འབད་རུང་ དེའི་ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ ལུས་ནིའི་གོ་སྐབས་སྤུ་ལས་རང་ མེདཔ་ལས་བརྟེན་ ད་རེས་ང་བཅས་ར་ སྨྲ་ཤེས་ཤིང་དོན་གོ་བ་ མིའི་ལུས་རྟེན་ཐོབ་སྟེ་ ག་ཅི་ཡང་ཧ་གོ་ཚུགས་པའི་ མི་ཚེ་འདི་ནང་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་མྱོང་མ་དགོཔ་ཅིག་ འབད་ནིའི་མནོ་བསམ་བཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་སྤངས་ཞིན་ན་ ལེགས་ཤོམ་ཙང་ཙང་འབད་ནིའི་ མནོ་བསམ་གཏང་དགོཔ་ཨིན།

ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ སྲོག་གཅོད་པ་དང་ མ་བྱིན་པར་ལེན་པ་ལ་སོགས་པའི་ མི་དགེ་བ་བཅུ་སྤང་ནི་ རྐྱངམ་གཅིག་གིས་མ་དོ་བར་ དཔེར་ན་ གཞུང་གི་ཕྱག་ཞུ་མི་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ རང་གི་དབང་ཚད་ནང་ཡོད་པའི་ གཞུང་དང་མི་མང་གི་རྒྱུ་དངུལ་ཚུ་ རྒྱལ་ཁབ་དང་གཞུང་གི་ལཱ་དོན་ལུ་ འགྱོ་དགོཔ་བདེན་བདེན་དེ་རང་མ་གཏོགས། རང་དོན་ལུ་ གཞུང་གི་གནང་བ་ཡོད་མི་གིས་མ་ཚད་པའི་ གཡོ་སྒྱུ་ཁྲམ་གསུམ་དང་ སྦ་གསང་གི་ཐོག་ལས་ ཟ་སྤྱོད་འབད་ནི་དང་ ཐ་ན་གཞུང་གི་རྒྱུ་ལུ་ འཛེམ་ཟོན་བག་གསུམ་མེད་པར་ ག་མནོཝ་སྦེ་ འཕྲོ་བརླག་གཏང་ནི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ལཱ་ཨིན། དེ་ཚུ་སྤང་ནིའི་མནོ་བསམ་བཏང་སྟེ་ གཞུང་གི་རྒྱུ་ལུ་ རང་གི་སྒེར་གྱི་རྒྱུ་ལས་ ཕངས་པའི་བསམ་པ་བསྐྱེད་དེ་འབད་བ་ཅིན་ གཞུང་དང་རྒྱལ་ཁབ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་བསྟེན་ཏེ་ ཕྱག་ཞུ་མི་འབད་ བརྩིཝ་ཨིན།

དེ་བཟུམ་ཅིག་འབད་ རོགས་ཡོད་པ་ལུ་ མིག་ཏོ་ཚ་བའི་ཕྲག་དོག་དང་ དགའ་བའི་མི་ལུ་ གནོད་སེམས་བསྐྱེད་དེ་ ལཱ་བྱ་ངན་པ་བརྩམ་ནི་དང་ ཉེ་རིང་ཆགས་སྡང་ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ལཱ་དང་བྱ་བ་ཚུ་ནང་ལུ་ དགའ་མི་ཚུར་འཐེན་ མ་དགའ་མི་ཕར་ཕུད་རྐྱབ་སྟེ་ ཕྲང་སྟེ་མ་འབད་མི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ ལཱ་ཨིནམ་ལས་ སྤང་དགོཔ་ཨིན། གཞན་ཡང་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ཐ་ན་རང་གི་རྒྱུ་དངུལ་ ཟ་ཆས་ བཀབ་གོ་ཚུ་རང་ཨིན་རུང་ ཡོད་པ་གིས་ཕན་ མེད་པ་གིས་གནོད་ཟེར་བའི་ དཔེ་གཏམ་བཟུམ་ རང་བཞིན་བྱེལ་མེད་ཀྱི་ བར་གཏོར་དང་ཆུ་ཟོས་མ་བཏང་པར་ རང་གིས་མ་རྫོགས་པའི་ལྷག་མཇུག་འདི་གིས་ མི་གཞན་ལུ་ཕན་ནི་ཨིན་པའི་ མནོ་བསམ་གཏང་ནི་ཚུ་ ལས་རྒྱུ་འབྲས་བརྩི་བའི་ བློའོ་ཨིནམ་ལས་ ག་ར་འབད་རུང་ དུས་རྟག་པར་རྒྱུན་དུ་ དེ་བཟུམ་མའི་ མནོ་བསམ་བཏང་སྟེ་ ལཱ་འབད་ནི་དེ་ འབྲུག་ཆོས་ལྡན་རྒྱལ་ཁབ་ཀྱི་ མིང་དོན་མཐུན་པའི་ ཁྱད་ཆོས་ངོ་མ་ཅིག་ཨིན།

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༣- ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ལུས་ནིའི་གོ་སྐབས་ སྤུ་ལས་རང་མེད་མི་འདི་ མྱོང་མ་དགོཔ་ག་དེ་སྦེ་བཟོ་དགོཔ་ཨིན་ན?', 'ད་རེས་ སྨྲ་ཤེས་དོན་གོ་བའི་ མིའི་ལུས་ ཐོབ་པའི་ སྐབས་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་ མ་མྱོང་ནིའི་ མནོ་བསམ་ གཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་ སྤང་ ལཱ་ ལེགས་ཤོམ་ ཙང་ཙང་ འབད་བ་ཅིན་ སྡུག་བསྔལ་ མྱོང་མ་དགོཔ་ བཟོ་ཚུགས།', null, '[{"point": "ད་ལྟོ་ མིའི་ལུས་ ཐོབ་པའི་ སྐབས་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་ མ་མྱོང་ནིའི་ མནོ་བསམ་ གཏང་ (༡)། ལཱ་ཟོགཔ་ སྤང་ (༡)། ལེགས་ཤོམ་ ཙང་ཙང་ (དགེ་བ) འབད་ (༡)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2018r1-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར།

ལས་རྒྱུ་འབྲས་ཟེར་མི་གི་དོན་དག་འདི་ རང་གིས་རྒྱུ་སྡིག་པ་འབད་བ་ཅིན་ དེའི་ལས་ངན་པ་བསགས་ཏེ་ འབྲས་བུ་སྡུག་བསྔལ་མྱོང་ནི་དང་ རྒྱུ་དགེ་བ་འབད་བ་ཅིན་ དེའི་ལས་བཟང་པོ་བསགས་ཏེ་ འབྲས་བུ་བདེ་བ་མྱོང་མི་འདི་ལུ་ ལས་རྒྱུ་འབྲས་ཟེར་སླབ་ཨིནམ་ད་ རང་གིས་བསགས་པའི་ལས་དེ་ རང་གིས་རང་མྱོང་ནི་མ་གཏོགས་ གཞན་ལུ་འགྱོ་ས་མེདཔ་ལས་ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས་-
ཁྱོད་ཀྱིས་བྲམ་ཟེ་དགེ་སློང་ལྷ་དང་ནི། །མགྲོན་དང་ཡབ་ཡུམ་དག་དང་བཙུན་མོ་དང་། །འཁོར་གྱི་སླད་དུ་སྡིག་པ་མི་བགྱི་སྟེ། །དམྱལ་བའི་རྣམ་སྨིན་སྐལ་ནོད་འགའ་མ་མཆིས། །
ཟེར་གསུངས་དོ་བཟུམ་ རང་གིས་བསགས་པའི་ལས་ རང་གིས་མྱོང་དགོཔ་ཨིན། ཨིན་རུང་ མི་ལ་ལུ་ཅིག་ སྡིག་པའི་ལཱ་འབད་ཡི་རང་དོ་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཡང་ཡོད། དེ་ཡང་ ཁོང་ཚུ་ལུ་ ལ་ཡོགས་མ་འཁོརཝ་མེན་པར་ ལས་འདི་ལུ་ མྱོང་ཐངས་ཀྱི་རིམ་པ་མ་འདྲཝ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེ་གནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ གོ་རིམ་མ་འདྲཝ་གསུམ་འབད་ མྱོང་དགོཔ་ལས་བརྟེན་ཏེ་ཨིན།

ལ་ལུ་ཅིག་ སྡིག་པ་འབད་བའི་རྣམ་སྨིན་འདི་ འཕྲལ་ལས་རང་མྱོང་དགོཔ་ཐོན་རུང་ ལ་ལུ་ཅིག་ སྡིག་པའི་ཁ་མ་གང་ཚུན་ཚོད་ རྣམ་སྨིན་མ་མྱོང་པར་སྡོད་དེ་ ཚེ་སྨད་ལུ་མྱོང་དགོཔ་དང་ དེ་ལས་རིང་མི་ཚུ་ ཚེ་ཕྱི་མ་མར་ འདི་ལས་ཡང་རིང་མི་ཚུ་ མི་ཚེ་གཅིག་བར་ན་བཞག་སྟེ་ ཚེ་གཉིས་པའི་ནང་ མྱོང་དགོཔ་ཨིན། རྒྱུ་མ་བཏུབ་པའི་ལཱ་ཅིག་འབད་ཚར་ཞིན་ན་ འབྲས་བུ་སྡུག་བསྔལ་ཚར་གཅིག་ མ་མྱོང་པར་ སྤུ་ལས་རང་ མི་ལུས་ནི་ཨིན་མི་འདི་ཡང་ མདོ་སྡེ་བརྒྱ་པ་ལས་-
ལུས་ཅན་དག་གི་ལས་རྣམས་ནི། །བསྐལ་པ་བརྒྱར་ཡང་ཆུད་མི་ཟ། །ཚོགས་ཤིང་དུས་ལ་འབབ་པ་ན། །འབྲས་བུ་ཉིད་དུ་སྨིན་པར་འགྱུར། །
ཟེར་གསུངས་ཡོདཔ་བཟུམ་ ལཱ་ལེགས་ཤོམ་དང་ཟོགཔ་ ག་ཅི་རང་འབད་རུང་ དེའི་ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ ལུས་ནིའི་གོ་སྐབས་སྤུ་ལས་རང་ མེདཔ་ལས་བརྟེན་ ད་རེས་ང་བཅས་ར་ སྨྲ་ཤེས་ཤིང་དོན་གོ་བ་ མིའི་ལུས་རྟེན་ཐོབ་སྟེ་ ག་ཅི་ཡང་ཧ་གོ་ཚུགས་པའི་ མི་ཚེ་འདི་ནང་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་མྱོང་མ་དགོཔ་ཅིག་ འབད་ནིའི་མནོ་བསམ་བཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་སྤངས་ཞིན་ན་ ལེགས་ཤོམ་ཙང་ཙང་འབད་ནིའི་ མནོ་བསམ་གཏང་དགོཔ་ཨིན།

ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ སྲོག་གཅོད་པ་དང་ མ་བྱིན་པར་ལེན་པ་ལ་སོགས་པའི་ མི་དགེ་བ་བཅུ་སྤང་ནི་ རྐྱངམ་གཅིག་གིས་མ་དོ་བར་ དཔེར་ན་ གཞུང་གི་ཕྱག་ཞུ་མི་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ རང་གི་དབང་ཚད་ནང་ཡོད་པའི་ གཞུང་དང་མི་མང་གི་རྒྱུ་དངུལ་ཚུ་ རྒྱལ་ཁབ་དང་གཞུང་གི་ལཱ་དོན་ལུ་ འགྱོ་དགོཔ་བདེན་བདེན་དེ་རང་མ་གཏོགས། རང་དོན་ལུ་ གཞུང་གི་གནང་བ་ཡོད་མི་གིས་མ་ཚད་པའི་ གཡོ་སྒྱུ་ཁྲམ་གསུམ་དང་ སྦ་གསང་གི་ཐོག་ལས་ ཟ་སྤྱོད་འབད་ནི་དང་ ཐ་ན་གཞུང་གི་རྒྱུ་ལུ་ འཛེམ་ཟོན་བག་གསུམ་མེད་པར་ ག་མནོཝ་སྦེ་ འཕྲོ་བརླག་གཏང་ནི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ལཱ་ཨིན། དེ་ཚུ་སྤང་ནིའི་མནོ་བསམ་བཏང་སྟེ་ གཞུང་གི་རྒྱུ་ལུ་ རང་གི་སྒེར་གྱི་རྒྱུ་ལས་ ཕངས་པའི་བསམ་པ་བསྐྱེད་དེ་འབད་བ་ཅིན་ གཞུང་དང་རྒྱལ་ཁབ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་བསྟེན་ཏེ་ ཕྱག་ཞུ་མི་འབད་ བརྩིཝ་ཨིན།

དེ་བཟུམ་ཅིག་འབད་ རོགས་ཡོད་པ་ལུ་ མིག་ཏོ་ཚ་བའི་ཕྲག་དོག་དང་ དགའ་བའི་མི་ལུ་ གནོད་སེམས་བསྐྱེད་དེ་ ལཱ་བྱ་ངན་པ་བརྩམ་ནི་དང་ ཉེ་རིང་ཆགས་སྡང་ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ལཱ་དང་བྱ་བ་ཚུ་ནང་ལུ་ དགའ་མི་ཚུར་འཐེན་ མ་དགའ་མི་ཕར་ཕུད་རྐྱབ་སྟེ་ ཕྲང་སྟེ་མ་འབད་མི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ ལཱ་ཨིནམ་ལས་ སྤང་དགོཔ་ཨིན། གཞན་ཡང་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ཐ་ན་རང་གི་རྒྱུ་དངུལ་ ཟ་ཆས་ བཀབ་གོ་ཚུ་རང་ཨིན་རུང་ ཡོད་པ་གིས་ཕན་ མེད་པ་གིས་གནོད་ཟེར་བའི་ དཔེ་གཏམ་བཟུམ་ རང་བཞིན་བྱེལ་མེད་ཀྱི་ བར་གཏོར་དང་ཆུ་ཟོས་མ་བཏང་པར་ རང་གིས་མ་རྫོགས་པའི་ལྷག་མཇུག་འདི་གིས་ མི་གཞན་ལུ་ཕན་ནི་ཨིན་པའི་ མནོ་བསམ་གཏང་ནི་ཚུ་ ལས་རྒྱུ་འབྲས་བརྩི་བའི་ བློའོ་ཨིནམ་ལས་ ག་ར་འབད་རུང་ དུས་རྟག་པར་རྒྱུན་དུ་ དེ་བཟུམ་མའི་ མནོ་བསམ་བཏང་སྟེ་ ལཱ་འབད་ནི་དེ་ འབྲུག་ཆོས་ལྡན་རྒྱལ་ཁབ་ཀྱི་ མིང་དོན་མཐུན་པའི་ ཁྱད་ཆོས་ངོ་མ་ཅིག་ཨིན།

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༤- ཁྱོད་ཀྱིས་ ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར་ལས་ ཧ་གོ་མི་དང་ མ་གོ་མི་གཉིས་ལུ་ ཁྱད་པར་ག་དེ་སྦེ་ར་མཐོངམ་མས་གོ?', 'ལས་རྒྱུ་འབྲས་ ཧ་གོ་མི་ཚུ་གིས་ ལཱ་ཟོགཔ་ མི་འབད། གཞུང་གི་རྒྱུ་ལུ་ རང་གི་རྒྱུ་ལས་ ཕངས་ཏེ་ ཐ་དམ་ཚིག་ བསྟེན། ཕྲག་དོག་ མེད། མ་གོ་མི་ཚུ་གིས་ རང་དོན་ལུ་ ཉོ་ལོག་ ཕྲག་དོག་ ཕྱོགས་རིས་ འབད་དེ་ མི་གཞན་ལུ་ གནོད་པ་ སྐྱེལཝ་ཨིན། (རང་གི་ མཐོང་ཚུལ་ བཀོད།)', null, '[{"point": "ཧ་གོ་མི་ - ལཱ་ ཟོགཔ་ མི་འབད་ ཐ་དམ་ཚིག་ བསྟེན། བསམ་པ་ བཟང་། མ་གོ་མི་ - ཕྲག་དོག ཉོ་ལོག ཕྱོགས་རིས་ ལ་སོགས་པ་ ཟོགཔ་ འབད། རང་གི་ ཁ་ཐུག་ལས་ ཁྱད་པར་ གཉིས་/གསུམ་ (༣)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2018r1-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ལས་རྒྱུ་འབྲས་ཀྱི་སྐོར།

ལས་རྒྱུ་འབྲས་ཟེར་མི་གི་དོན་དག་འདི་ རང་གིས་རྒྱུ་སྡིག་པ་འབད་བ་ཅིན་ དེའི་ལས་ངན་པ་བསགས་ཏེ་ འབྲས་བུ་སྡུག་བསྔལ་མྱོང་ནི་དང་ རྒྱུ་དགེ་བ་འབད་བ་ཅིན་ དེའི་ལས་བཟང་པོ་བསགས་ཏེ་ འབྲས་བུ་བདེ་བ་མྱོང་མི་འདི་ལུ་ ལས་རྒྱུ་འབྲས་ཟེར་སླབ་ཨིནམ་ད་ རང་གིས་བསགས་པའི་ལས་དེ་ རང་གིས་རང་མྱོང་ནི་མ་གཏོགས་ གཞན་ལུ་འགྱོ་ས་མེདཔ་ལས་ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས་-
ཁྱོད་ཀྱིས་བྲམ་ཟེ་དགེ་སློང་ལྷ་དང་ནི། །མགྲོན་དང་ཡབ་ཡུམ་དག་དང་བཙུན་མོ་དང་། །འཁོར་གྱི་སླད་དུ་སྡིག་པ་མི་བགྱི་སྟེ། །དམྱལ་བའི་རྣམ་སྨིན་སྐལ་ནོད་འགའ་མ་མཆིས། །
ཟེར་གསུངས་དོ་བཟུམ་ རང་གིས་བསགས་པའི་ལས་ རང་གིས་མྱོང་དགོཔ་ཨིན། ཨིན་རུང་ མི་ལ་ལུ་ཅིག་ སྡིག་པའི་ལཱ་འབད་ཡི་རང་དོ་རུང་ ཡར་རྒྱས་འགྱོ་མི་ཡང་ཡོད། དེ་ཡང་ ཁོང་ཚུ་ལུ་ ལ་ཡོགས་མ་འཁོརཝ་མེན་པར་ ལས་འདི་ལུ་ མྱོང་ཐངས་ཀྱི་རིམ་པ་མ་འདྲཝ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེ་གནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ གོ་རིམ་མ་འདྲཝ་གསུམ་འབད་ མྱོང་དགོཔ་ལས་བརྟེན་ཏེ་ཨིན།

ལ་ལུ་ཅིག་ སྡིག་པ་འབད་བའི་རྣམ་སྨིན་འདི་ འཕྲལ་ལས་རང་མྱོང་དགོཔ་ཐོན་རུང་ ལ་ལུ་ཅིག་ སྡིག་པའི་ཁ་མ་གང་ཚུན་ཚོད་ རྣམ་སྨིན་མ་མྱོང་པར་སྡོད་དེ་ ཚེ་སྨད་ལུ་མྱོང་དགོཔ་དང་ དེ་ལས་རིང་མི་ཚུ་ ཚེ་ཕྱི་མ་མར་ འདི་ལས་ཡང་རིང་མི་ཚུ་ མི་ཚེ་གཅིག་བར་ན་བཞག་སྟེ་ ཚེ་གཉིས་པའི་ནང་ མྱོང་དགོཔ་ཨིན། རྒྱུ་མ་བཏུབ་པའི་ལཱ་ཅིག་འབད་ཚར་ཞིན་ན་ འབྲས་བུ་སྡུག་བསྔལ་ཚར་གཅིག་ མ་མྱོང་པར་ སྤུ་ལས་རང་ མི་ལུས་ནི་ཨིན་མི་འདི་ཡང་ མདོ་སྡེ་བརྒྱ་པ་ལས་-
ལུས་ཅན་དག་གི་ལས་རྣམས་ནི། །བསྐལ་པ་བརྒྱར་ཡང་ཆུད་མི་ཟ། །ཚོགས་ཤིང་དུས་ལ་འབབ་པ་ན། །འབྲས་བུ་ཉིད་དུ་སྨིན་པར་འགྱུར། །
ཟེར་གསུངས་ཡོདཔ་བཟུམ་ ལཱ་ལེགས་ཤོམ་དང་ཟོགཔ་ ག་ཅི་རང་འབད་རུང་ དེའི་ལས་ཀྱི་རྣམ་སྨིན་མ་མྱོང་པར་ ལུས་ནིའི་གོ་སྐབས་སྤུ་ལས་རང་ མེདཔ་ལས་བརྟེན་ ད་རེས་ང་བཅས་ར་ སྨྲ་ཤེས་ཤིང་དོན་གོ་བ་ མིའི་ལུས་རྟེན་ཐོབ་སྟེ་ ག་ཅི་ཡང་ཧ་གོ་ཚུགས་པའི་ མི་ཚེ་འདི་ནང་ལུ་ ཤུལ་མར་ ལས་ངན་པའི་ སྡུག་བསྔལ་མྱོང་མ་དགོཔ་ཅིག་ འབད་ནིའི་མནོ་བསམ་བཏང་སྟེ་ ལཱ་ཟོགཔ་ཚུ་སྤངས་ཞིན་ན་ ལེགས་ཤོམ་ཙང་ཙང་འབད་ནིའི་ མནོ་བསམ་གཏང་དགོཔ་ཨིན།

ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ སྲོག་གཅོད་པ་དང་ མ་བྱིན་པར་ལེན་པ་ལ་སོགས་པའི་ མི་དགེ་བ་བཅུ་སྤང་ནི་ རྐྱངམ་གཅིག་གིས་མ་དོ་བར་ དཔེར་ན་ གཞུང་གི་ཕྱག་ཞུ་མི་ཅིག་ལུ་ཆ་བཞག་པ་ཅིན་ རང་གི་དབང་ཚད་ནང་ཡོད་པའི་ གཞུང་དང་མི་མང་གི་རྒྱུ་དངུལ་ཚུ་ རྒྱལ་ཁབ་དང་གཞུང་གི་ལཱ་དོན་ལུ་ འགྱོ་དགོཔ་བདེན་བདེན་དེ་རང་མ་གཏོགས། རང་དོན་ལུ་ གཞུང་གི་གནང་བ་ཡོད་མི་གིས་མ་ཚད་པའི་ གཡོ་སྒྱུ་ཁྲམ་གསུམ་དང་ སྦ་གསང་གི་ཐོག་ལས་ ཟ་སྤྱོད་འབད་ནི་དང་ ཐ་ན་གཞུང་གི་རྒྱུ་ལུ་ འཛེམ་ཟོན་བག་གསུམ་མེད་པར་ ག་མནོཝ་སྦེ་ འཕྲོ་བརླག་གཏང་ནི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ལཱ་ཨིན། དེ་ཚུ་སྤང་ནིའི་མནོ་བསམ་བཏང་སྟེ་ གཞུང་གི་རྒྱུ་ལུ་ རང་གི་སྒེར་གྱི་རྒྱུ་ལས་ ཕངས་པའི་བསམ་པ་བསྐྱེད་དེ་འབད་བ་ཅིན་ གཞུང་དང་རྒྱལ་ཁབ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་བསྟེན་ཏེ་ ཕྱག་ཞུ་མི་འབད་ བརྩིཝ་ཨིན།

དེ་བཟུམ་ཅིག་འབད་ རོགས་ཡོད་པ་ལུ་ མིག་ཏོ་ཚ་བའི་ཕྲག་དོག་དང་ དགའ་བའི་མི་ལུ་ གནོད་སེམས་བསྐྱེད་དེ་ ལཱ་བྱ་ངན་པ་བརྩམ་ནི་དང་ ཉེ་རིང་ཆགས་སྡང་ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ལཱ་དང་བྱ་བ་ཚུ་ནང་ལུ་ དགའ་མི་ཚུར་འཐེན་ མ་དགའ་མི་ཕར་ཕུད་རྐྱབ་སྟེ་ ཕྲང་སྟེ་མ་འབད་མི་ཚུ་ ག་ར་ལས་རྒྱུ་འབྲས་མེད་པའི་ ལཱ་ཨིནམ་ལས་ སྤང་དགོཔ་ཨིན། གཞན་ཡང་ ལས་རྒྱུ་འབྲས་ཟེར་མི་འདི་ ཐ་ན་རང་གི་རྒྱུ་དངུལ་ ཟ་ཆས་ བཀབ་གོ་ཚུ་རང་ཨིན་རུང་ ཡོད་པ་གིས་ཕན་ མེད་པ་གིས་གནོད་ཟེར་བའི་ དཔེ་གཏམ་བཟུམ་ རང་བཞིན་བྱེལ་མེད་ཀྱི་ བར་གཏོར་དང་ཆུ་ཟོས་མ་བཏང་པར་ རང་གིས་མ་རྫོགས་པའི་ལྷག་མཇུག་འདི་གིས་ མི་གཞན་ལུ་ཕན་ནི་ཨིན་པའི་ མནོ་བསམ་གཏང་ནི་ཚུ་ ལས་རྒྱུ་འབྲས་བརྩི་བའི་ བློའོ་ཨིནམ་ལས་ ག་ར་འབད་རུང་ དུས་རྟག་པར་རྒྱུན་དུ་ དེ་བཟུམ་མའི་ མནོ་བསམ་བཏང་སྟེ་ ལཱ་འབད་ནི་དེ་ འབྲུག་ཆོས་ལྡན་རྒྱལ་ཁབ་ཀྱི་ མིང་དོན་མཐུན་པའི་ ཁྱད་ཆོས་ངོ་མ་ཅིག་ཨིན།

འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༥- ལཱ་ཟོགཔ་མ་འབད་ཟེརཝ་ད་ ཆོས་ཀྱི་ནང་ལས་ཐོན་མི་གི་ མི་དགེ་བ་བཅུ་སྤང་ནི་རྐྱངམ་གཅིག་གིས་མ་དོ་བའི་ ལཱ་ཟོགཔ་གཞན་ཡང་ ག་ཅི་ར་ཡོདཔ་ཨིན་ན་ བཅུད་བསྡུས་ཏེ་བཀོད།', 'ཀ༽ གཞུང་གི་ ཕྱག་ཞུ་མི་ཚུ་གིས་ གཞུང་དང་ མི་མང་གི་རྒྱུ་ རང་དོན་ལུ་ གཡོ་སྒྱུ་དང་ སྦ་གསང་ཐོག་ལས་ ཟ་སྤྱོད་ ཡང་ན་ འཕྲོ་བརླག་ གཏང་ནི། ཁ༽ མི་གཞན་ ཡར་རྒྱས་འགྱོ་མི་ལུ་ ཕྲག་དོག་ དང་ གནོད་སེམས་ བསྐྱེད་ནི། ག༽ ཉེ་རིང་ ཆགས་སྡང་ ཕྱོགས་རིས་འབད་དེ་ སྤྱི་དོན་གྱི་ ལཱ་ ཕྲང་སྟེ་ མ་འབད་ནི། (གཞན་ཡང་ རང་གི་ ཟ་ཆས་ བཀབ་གོ་ བར་གཏོར་ གཏང་ནི།)', null, '[{"point": "དཔེ་ ༣ - གཞུང་གི་རྒྱུ་ རང་དོན་ལུ་ ཟ་སྤྱོད་ / སྦ་གསང་ ཁྲམ། གཞུང་གི་རྒྱུ་ འཕྲོ་བརླག ཕྲག་དོག་དང་ གནོད་སེམས། ཉེ་རིང་ ཕྱོགས་རིས། རང་གི་ རྒྱུ་ ཟ་ཆས་ བར་གཏོར་ - ༡ རེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2018r1-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་ལིཤ་ནང་བཀོད་ཡོད་མི་དོན་ཚན་འདི་ རྫོང་ཁའི་ནང་ གོ་དོན་ཚངམ་འབད་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Reading habit among the Bhutanese in general has always been a wanting practice. Active reading habit among the population is not only desirable but also critical at a time when the economy is knowledge and information based. Lack of reading habit and skills in the students adversely affect their overall academic performance and acquisition of knowledge. Realising the importance of reading culture, and to promote it, among all sections of Bhutanese society, the National Reading Programme is envisioned to be launched. During the State of Nation Report to Parliament on 19th June, 2014, the Honourable Prime Minister highlighted various educational initiatives to be pursued one of which is "...developing a national reading strategy so that we can inculcate a healthy reading habit. I am pleased to declare 2015 as the National Reading Year to celebrate the 60th Birth Anniversary of His Majesty the Fourth Druk Gyalpo". Subsequently, Hon''ble Prime Minister Tshering Tobgay instructed the Royal Education Council, to frame a National Reading Programme.', 'ལན་གྱི་དཔེ།

སྤྱིར་བཏང་ འབྲུག་མི་ཚུ་ནང་ ལྷག་ནིའི་ གོམས་གཤིས་འདི་ ཨ་རྟག་ར་ མ་ལང་མི་ཅིག་ཨིན། དཔལ་འབྱོར་འདི་ ཤེས་རིག་དང་ བརྡ་དོན་ལུ་ གཞི་བཞག་སྟེ་ཡོད་པའི་ དུས་ཚོད་འདི་ནང་ མི་མང་ཚུ་ནང་ ལྷག་ནིའི་ གོམས་གཤིས་ ཤུགས་ཅན་ཅིག་ ཡོད་ནི་འདི་ དགོས་མཁོ་ཡོདཔ་རྐྱངམ་ཅིག་ མེན་པར་ ཁག་ཆེཝ་ཨིན། སློབ་ཕྲུག་ཚུ་ལུ་ ལྷག་ནིའི་ གོམས་གཤིས་དང་ ལྕོགས་གྲུབ་ མེདཔ་འདི་གིས་ ཁོང་གི་ སློབ་སྦྱོང་གི་ གྲུབ་འབྲས་དང་ ཤེས་ཡོན་ འཐོབ་ནི་ལུ་ གནོད་པ་ ཐོབ་ཨིན།

ལྷག་ནིའི་ ལམ་སྲོལ་གྱི་ ཁག་ཆེ་བ་ ཧ་གོ་སྟེ་ འབྲུག་གི་ སྤྱི་ཚོགས་ ཆ་ཤས་ ག་ར་ནང་ ཡར་དྲག་གཏང་ནིའི་དོན་ལུ་ རྒྱལ་ཡོངས་ལྷག་རིག་ལས་རིམ་ཅིག་ འགོ་བཙུགས་ནིའི་ འཆར་གཞི་ཡོད། སྤྱི་ཚེས་ ༡༩/༦/༢༠༡༤ ལུ་ རྒྱལ་ཡོངས་ཚོགས་འདུ་ལུ་ རྒྱལ་ཁབ་ཀྱི་ གནས་སྟངས་ སྙན་ཞུ་ ཕུལ་བའི་སྐབས་ བློན་ཆེན་མཆོག་གིས་ ཤེས་རིག་གི་ འཆར་གཞི་ སྣ་ཚོགས་ གསུངས་མི་ནང་ལས་ གཅིག་ "...ལྷག་ནིའི་ གོམས་གཤིས་ ལེགས་ཤོམ་ཅིག་ བཙུགས་ཚུགསཔ་ རྒྱལ་ཡོངས་ལྷག་རིག་གི་ ཐབས་བྱུས་ཅིག་ བཟོ་ནི། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ འབྲུག་རྒྱལ་བཞི་པ་མཆོག་གི་ འཁྲུངས་སྐར་ ལོ་ ༦༠ པའི་ དུས་དྲན་གྱི་དོན་ལུ་ སྤྱི་ལོ་ ༢༠༡༥ འདི་ རྒྱལ་ཡོངས་ལྷག་རིག་གི་ལོ་ འབད་ ཁྱབ་བསྒྲགས་ཞུ་ནི་ལུ་ དགའ་ཚོར་ཡོད།" ཟེར་ གསུངས་ཡི། དེའི་ཤུལ་ལས་ བློན་ཆེན་ ཚེ་རིང་སྟོབས་རྒྱས་མཆོག་གིས་ རྒྱལ་གཞུང་ཤེས་རིག་ལྷན་ཚོགས་ལུ་ རྒྱལ་ཡོངས་ལྷག་རིག་ལས་རིམ་ཅིག་ བཟོ་ཟེར་ བཀའ་རྒྱ་ གནང་ཡི།', null, '[{"point": "ཀློག་སྲོལ་ - འབྲུག་མི་ཚུ་ ལྷག་ནིའི་ གོམས་གཤིས་ མ་ལང་། ཤེས་རིག་དང་ བརྡ་དོན་ལུ་ གཞི་བཞག་པའི་ དཔལ་འབྱོར་ནང་ ལྷག་ནི་ དགོས་མཁོ་ ཆེ། སློབ་ཕྲུག་ཚུ་གི་ ཤེས་ཡོན་ཐད་ གནོད་པ།", "marks": 5}, {"point": "རྒྱལ་ཡོངས་ལྷག་རིག་ལས་རིམ་ འགོ་བཙུགས་ནིའི་ འཆར་གཞི། སྤྱི་ཚེས་ ༡༩/༦/༢༠༡༤ རྒྱལ་ཡོངས་ཚོགས་འདུ་ལུ་ རྒྱལ་ཁབ་ཀྱི་གནས་སྟངས་ སྙན་ཞུ། བློན་ཆེན་གྱིས་ ལྷག་ནིའི་ ཐབས་བྱུས།", "marks": 5}, {"point": "༢༠༡༥ རྒྱལ་ཡོངས་ལྷག་རིག་གི་ལོ། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་ སྐུ་བཞི་པ་མཆོག་གི་ འཁྲུངས་སྐར་ ལོ་ ༦༠ པ། རྒྱལ་གཞུང་ཤེས་རིག་ལྷན་ཚོགས་ལུ་ བཀའ་རྒྱ། ཚིག་སྦྱོར་དང་ ཞེ་ས་ གོ་དོན་ ཚངམ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired by hand against the page images) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "English text: ''Forth Druk Gyalpo'' corrected to ''Fourth''. The passage tells of 2014-2015 events (kept as a translation text)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2018, round 1", "source": {"title": "BCSE 2018 Main Examination, General category, Paper I (Dzongkha)", "year": 2018, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
commit;

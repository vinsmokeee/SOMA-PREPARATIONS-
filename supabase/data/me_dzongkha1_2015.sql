-- ME Paper I (Dzongkha category): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཁ༽ ཕ་རྒས་པ་བལྟ་སྟེ་བུ་གསོ་ཟེར་བའི་དཔེ་གཏམ་ལུ་གཞི་བཞག་སྟེ་ རང་གི་ཕ་མ་ལུ་དྲིན་ལན་འཇལ་དགོ་པའི་སྐོར་ལས་ འབྲི་རྩོམ་གཅིག་བྲིས། གལ་སྲིད་ རྟ་གསོ་བའི་དྲིན་ལན་རྡོག་པ་གིས་འཇལ་བ་ཅིན་ རང་ལུ་མ་བཏུབ་ག་ཅི་བཟུམ་རང་ འཁོར་འོང་ག ཆོས་དང་འཇིག་རྟེན་གཉིས་ཀྱིས་ཁ་ཐུག་ལས་ཁུངས་བཀལ་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: "ཕ་རྒས་པ་ བལྟ་སྟེ་ བུ་ གསོ" ཟེར་ བའི་ དཔེ་གཏམ་ འདི་གིས་ ཕ་མ་ གིས་ བུ་ཚ་ གསོ་མི་ འདི་ རྒས་པའི་ སྐབས་ ལུ་ རྒྱབ་རྟེན་ ཨིན་ ཟེར་ སྟོནམ་ཨིན།
ཕ་མའི་ བཀའ་དྲིན: ལུས་ བསྐྱེད་ ཡི། ཆུང་ཀུ་ ལས་ གསོ་སྐྱོང་ འབད་ཡི། ན་ཚ་ ཁུར། ཤེས་ཡོན་ གྱི་ མཐུན་རྐྱེན་ བྱིན། བསླབ་བྱ་ བྱིན།
དྲིན་ལན་ འཇལ་ཐངས: ཕ་མ་ རྒས་ཁར་ ཟས་གོས་ དང་ སྨན་བཅོས་ ཀྱི་ མཐུན་རྐྱེན། བསམ་པ་ དགའ་བ་ སྦེ་ བཞག ཁ་ཚིག་ མེདཔ་ བཀའ་ ལུ་ ཉན། ཆོས་ ལུ་ བཀོད་ཞིནམ་ལས་ ཕྱི་མའི་ དོན་ ཡང་ བསྒྲུབ།
རྟ་ གསོ་ བའི་ དྲིན་ལན་ རྡོག་པ་ གིས་ འཇལ་བ་ཅིན: ཆོས་ ཀྱི་ ཁ་ཐུག་ ལས - ལས་རྒྱུ་འབྲས་ ལྟར་ སྡིག་པ་ ཆེ། ཕ་མ་ ལུ་ གནོད་པ་ འདི་ ལས་ ངན་ ཆེ་ཤོས་ ཅིག་ ཨིན། འཇིག་རྟེན་ གྱི་ ཁ་ཐུག་ ལས - མི་སྡེ་ ནང་ ཁ་ཚིག་ དང་ ངོ་ཚ། རང་ གི་ བུ་ཚ་ ཡང་ དཔེ་ བལྟ་སྟེ་ དེ་བཟུམ་ འབད་ འོང་། རང་ རྒས་ཁར་ མགོན་མེད་ སྐྱབས་མེད།
མཇུག་བསྡུ: ཕ་མའི་ དྲིན་ ཤེས་ ཏེ་ དྲིན་ལན་ འཇལ་མི་ འདི་ མི་ ངོ་མ་ ཅིག་ གི་ ཁྱད་ཆོས་ ཨིན།', null, '[{"point": "དཔེ་གཏམ་ གི་ དོན་: ཕ་མ་ རྒས་པའི་ སྐབས་ བལྟ་སྐྱོང་ འབད་ནི་ གི་ དོན་ལུ་ བུ་ གསོ། ཕ་མའི་ བཀའ་དྲིན་ (བསྐྱེད་ གསོ་ སློབ་སྦྱོང) དང་ དྲིན་ལན་ འཇལ་ཐངས་ (ན་ཚ་ རྒས་ཁར་ བལྟ་སྐྱོང། བསམ་པ་ དགའ་བ། ཆོས་ ལུ་ བཀོད)", "marks": 6}, {"point": "དྲིན་ལན་ ལོག་སྟེ་ འཇལ་བ་ ཅིན་ - ཆོས་ ཀྱི་ ཁ་ཐུག་ (ལས་རྒྱུ་འབྲས། མ་ སེམས་ཅན་ ཐམས་ཅད་ གི་ དྲིན་ཅན། མཚམས་མེད་ ཀྱི་ སྡིག) འཇིག་རྟེན་ གྱི་ ཁ་ཐུག་ (མི་སྡེ་ ནང་ ཁ་ཚིག། རང་ གི་ བུ་ཚ་ ཡང་ དེ་བཟུམ་ འོང། རྒས་ཁར་ མགོན་མེད)", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ ཁྱོད་ཐིམ་ཕུག་རྫོང་ཁག་ ཅང་རྒེད་འོག་ གཡུས་ཧོང་ཚོ་ལས་ མི་ངོམ་ ནམ་རྒྱལ་རྡོ་རྗེ་ཨིནམ་བཟོ་སྟེ་ སྤྱི་ལོ་ ༢༠༡༡ ལོའི་རྒྱལ་ཡོངས་ས་ཆ་བསྐྱར་འཇལ་སྐབས་ལུ་ ཁྱོད་ཀྱི་ཁྲམ་ཨང་ ༢༢༢༢ ཅན་མའི་ནང་གི་ ས་མིང་ མཆོད་རྟེན་སྣང་ཞིང་ ཟེར་བའི་དབྱེ་བ་སྐམ་ཞིང་ ས་ཆ་དྲིས་ ༡༠.༥ ལེབ་གྲངས་གཅིག་ཡོད་མི་དེ་ ཁྲམ་ཨང་གསརཔ་ ༣༣༣༣ ཅན་མའི་ནང་ལུ་ ས་ཆ་དྲིས་ ༡༥ ལས་འགལ་ཐོན་མ་ཚུགསཔ་ལས་བརྟེན་ གོང་གི་ས་ཆ་དེ་ བསྐྱར་འཇལ་མཛད་དེ་ དུས་མཐུན་བཟོ་གནང་དགོ་པའི་སྐོར་ལས་ ཞུ་ཡིག་ལེགས་ལྡན་ཅིག་བྲིས། ཞུ་ཡིག་འདི་ནང་ ཞུ་ཡིག་ཕུལ་སའི་དབང་འཛིན་གྱི་གོ་གནས་དང་ ལྷན་ཁག་དང་ལས་ཁུངས་ཀྱི་མིང་ཚུ་ཚུད་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
ནམ་རྒྱལ་རྡོ་རྗེ། ངོ་སྤྲོད་ ལག་ཁྱེར་ ཨང་ ......
གཡུས་ ཧོང་ཚོ། ཅང་ རྒེད་འོག། ཐིམ་ཕུག་ རྫོང་ཁག
ཟླ་ཚེས: ......
དྲུང་ཆེན་ མཆོག
རྒྱལ་ཡོངས་ ས་ཆ་ ལྷན་ཚོགས་ ཀྱི་ ཡིག་ཚང། ཐིམ་ཕུག
དོན་ཚན: ཁྲམ་ཨང་ ༣༣༣༣ ནང་ ས་ཆ་ བསྐྱར་འཇལ་ མཛད་དེ་ དུས་མཐུན་ བཟོ་ གནང་དགོ་ པའི་ ཞུ་ཡིག།
ཞུ་དོན: ང་ ནམ་རྒྱལ་རྡོ་རྗེ་ གི་ ཁྲམ་ཨང་ ༢༢༢༢ ནང་ ས་མིང་ མཆོད་རྟེན་སྣང་ཞིང་ ཟེར་ སྐམ་ཞིང་ ས་ཆ་དྲིས་ ༡༠.༥ ལེབ་གྲངས་ གཅིག་ ཡོད་མི་ འདི་ སྤྱི་ལོ་ ༢༠༡༡ ལོའི་ རྒྱལ་ཡོངས་ ས་ཆ་ བསྐྱར་འཇལ་ སྐབས་ ཁྲམ་ཨང་ གསརཔ་ ༣༣༣༣ ནང་ ས་ཆ་དྲིས་ ༡༥ སྦེ་ ཐོན་ཡོདཔ་ལས་ ས་ཆ་ ལྷག་ ཐོན་ཏེ་ ཁྲམ་ འགལ་ཐོན་ འབད་ མ་ཚུགས་པར་ ཡོད། དེ་འབདཝ་ལས་ ས་ཆ་ དེ་ བསྐྱར་འཇལ་ མཛད་དེ་ ཁྲམ་ དུས་མཐུན་ བཟོ་ གནང་ ཟེར་ ཞུ་བ་ ཕུལ་ཨིན། ཁྲམ་ གཉིས་ཆ་ གི་ འདྲ་བཤུས་ དང་ ངོ་སྤྲོད་ ལག་ཁྱེར་ གི་ འདྲ་བཤུས་ མཉམ་སྦྲགས་ ཕུལ་ཡོད།
ཞུ་མི: ནམ་རྒྱལ་རྡོ་རྗེ། (མཚན་རྟགས)', null, '[{"point": "ཞུ་ཡིག་ གི་ བཀོད་རྣམ་: ཕུལ་མི་ གི་ ཁ་བྱང་ (མིང་ ངོ་སྤྲོད་ ལག་ཁྱེར་ ཨང་ གཡུས་ རྒེད་འོག་ རྫོང་ཁག) ཟླ་ཚེས། ཕུལ་ས་ - དྲུང་ཆེན་ / རྒྱལ་ཡོངས་ ས་ཆ་ ལྷན་ཚོགས་ ཀྱི་ ཡིག་ཚང་ (National Land Commission Secretariat) ཐིམ་ཕུག། དོན་ཚན (subject)། མཇུག་ - ཞུ་མི་ གི་ མིང་ དང་ མཚན་རྟགས།", "marks": 6}, {"point": "ཞུ་དོན་ ཁ་གསལ་: ཁྲམ་ཨང་ ༢༢༢༢ ས་མིང་ མཆོད་རྟེན་སྣང་ཞིང་ སྐམ་ཞིང་ ས་ཆ་དྲིས་ ༡༠.༥ - ༢༠༡༡ བསྐྱར་འཇལ་ ཤུལ་ ཁྲམ་ཨང་ ༣༣༣༣ ནང་ ས་ཆ་དྲིས་ ༡༥ ཐོན་ - ས་ཆ་ ལྷག་ (excess) གི་ དཀའ་ངལ། བསྐྱར་འཇལ་ མཛད་དེ་ ཁྲམ་ དུས་མཐུན་ བཟོ་ གནང་ ཞུ། ཡིག་ཆ་ མཉམ་སྦྲགས (ཁྲམ་ གི་ འདྲ་བཤུས་ ངོ་སྤྲོད་ ལག་ཁྱེར)།", "marks": 6}, {"point": "ཞེ་ས་ དང་ ཡིག་སྦྱོར་ - ཞུ་ཡིག་ གི་ ཚིག་ (ལེགས་ཤོམ་ ཞུ། ཞུ་བ་ ཕུལ།)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་ ཚོང་འབྲེལ་གྱི་མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་མི་ ཀུན་ལེགས་རྡོ་རྗེ་ཨིནམ་བཟོ་སྟེ་ འབྲུག་ཚོང་དང་བཟོ་གྲྭ་ཚོགས་སྡེའི་གཙོ་འཛིན་ལུ་ ཁྱོད་རའི་སྒེར་གྱི་ཚོང་ལཱ་གཅིག་འགོ་བཙུགས་ནི་ཨིན་མི་ལུ་ རྒྱབ་སྐྱོར་མཛད་གནང་དགོ་པའི་ ཞུ་ཡིག་གཅིག་བྲིས། ཞུ་ཡིག་ནང་ལུ་ ཚོང་འབྲེལ་གྱི་ཁ་གསལ་ རྒྱབ་སྐྱོར་ག་ཅི་བཟུམ་དགོ་ནི་ཨིན་ན་ རྒྱབ་སྐྱོར་འདི་ལས་བརྟེན་ ཁྱོད་ལུ་ཕན་ཐོགས་ཚུ་ག་ཅི་རང་འབྱུང་ཚུགས་ག་ ཁ་གསལ་ཚུད་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
ཀུན་ལེགས་རྡོ་རྗེ། (ཁ་བྱང་ ...) ཟླ་ཚེས: ......
གཙོ་འཛིན་ མཆོག འབྲུག་ ཚོང་ དང་ བཟོ་གྲྭ་ ཚོགས་སྡེ། ཐིམ་ཕུག
དོན་ཚན: སྒེར་ གྱི་ ཚོང་ལཱ་ འགོ་བཙུགས་ ནི་ ལུ་ རྒྱབ་སྐྱོར་ མཛད་ གནང་དགོ་ པའི་ ཞུ་ཡིག།
ཞུ་དོན: ང་ ཀུན་ལེགས་རྡོ་རྗེ་ ཚོང་འབྲེལ་ གྱི་ མཐོ་རིམ་ ཤེས་ཡོན་ མཐར་འཁྱོལ་ མི་ ཅིག་ ཨིན། ང་གིས་ ས་གནས་ ཀྱི་ སོ་ནམ་ ཐོན་སྐྱེད་ (དཔེར་ན་ ཆུ་ཚོད་ ཕྱེ་ ཟས་ བཟོ་ནི་) ཚོང་ཁང་ ཆུང་ཀུ་ ཅིག་ འགོ་བཙུགས་ནི་ ཨིན། དེ་ ལུ་ ༡. ཚོང་ ཆོག་ཐམ་ ལེན་ཐངས་ ཀྱི་ ལམ་སྟོན། ༢. ཚོང་ འཛིན་སྐྱོང་ གི་ སྦྱོང་བརྡར། ༣. དངུལ་ཁང་ ལས་ བུན་ཚབ་ ལེན་ནི་ ལུ་ ངོས་འཛིན་ ཡིག་ཆ། ༤. ཚོང་ ཁེ་ཕན་ ཅན་ ཚུ་ དང་ འབྲེལ་བ་ མཐུད་ནི་ ཚུ་ ལུ་ རྒྱབ་སྐྱོར་ ཞུ།
ཕན་ཐོགས: ང་ ལུ་ རང་ མགོ་ རང་ འདྲོང་ གི་ འཚོ་བ། གཡུས་ ཀྱི་ ཞིང་བདག་ ཚུ་ ལུ་ ཚོང་ ས། ན་གཞོན་ ལ་ལོ་ ལུ་ ལཱ་གཡོག། ཕྱི་ ལས་ ནང་འདྲེན་ ཉུང་སུ་ འགྱོ་ནི།
ཞུ་མི: ཀུན་ལེགས་རྡོ་རྗེ། (མཚན་རྟགས)', null, '[{"point": "ཞུ་ཡིག་ གི་ བཀོད་རྣམ་: ཕུལ་མི་ གི་ ཁ་བྱང་ ཟླ་ཚེས། ཕུལ་ས་ - གཙོ་འཛིན་ མཆོག འབྲུག་ ཚོང་ དང་ བཟོ་གྲྭ་ ཚོགས་སྡེ་ (BCCI) ཐིམ་ཕུག། དོན་ཚན། མཇུག་ཚིག་ དང་ མཚན་རྟགས།", "marks": 5}, {"point": "ཚོང་འབྲེལ་ གྱི་ ཁ་གསལ་ (ཚོང་ གི་ རིགས་ ས་གནས་ མ་རྩ་ ལཱ་ཤུལ་ ཚོང་ མཁོ་མངགས) དང་ དགོས་པའི་ རྒྱབ་སྐྱོར་ (ཚོང་ ཆོག་ཐམ་ གྱི་ ལམ་སྟོན། སྦྱོང་བརྡར། དངུལ་ ཁང་ ལས་ བུན་ཚབ་ ལུ་ ངོས་འཛིན་ ཡིག་ཆ། ཚོང་ཁང་ གཞན་ དང་ འབྲེལ་བ)", "marks": 6}, {"point": "ཕན་ཐོགས་: རང་ ལུ་ ལཱ་ཤུལ་ དང་ འབབ་ཁུངས། མི་གཞན་ ལུ་ ལཱ་གཡོག། ནང་འཁོད་ ཐོན་ཁུངས། རྒྱལ་ཁབ་ ཀྱི་ དཔལ་འབྱོར་ - ཞེ་ས་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

འབྲུག་རྒྱལ་ཁབ་ནང་འཁོད་ཀྱི་ཞི་གཡོགཔ་ག་ར་ ཡོངས་ཁྱབ་ཀྱི་བདག་སྐྱོང་འཐབ་ནིའི་དོན་ལུ་ སྤྱི་ལོ་ ༡༩༨༢ ཀྱི་ལོ་ལུ་ རྒྱལ་པོའི་བཀའ་ཁྲིམས་དང་འཁྲིལ་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་འགོ་བཙུགས་ཏེ་ ཞི་གཡོགཔ་ཚུ་ སྔེ་རིམ་ལམ་ལུགས་ཐོག་ལས་ འཛིན་སྐྱོང་འཐབ་སྟེ་ཡོད་རུང་ རྒྱལ་ཁབ་གོང་འཕེལ་དང་མི་མང་གི་ཕན་བདེའི་དོན་ལས་ ཞི་གཡོགཔ་ཚུ་གི་ལྕོགས་གྲུབ་དང་འཛིན་ཐངས་ཚུ་ཡར་དྲག་བཟོ་ཐབས་ལུ་ ཞི་གཡོག་ནང་ལུ་ ཞི་གཡོག་གོ་རིམ་ལམ་ལུགས་འདི་ སྲིད་བྱུས་དང་ ལག་ལེན་གྱི་འཆར་གཞི་ཚུ་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱིས་གནང་བ་གྲུབ་སྟེ་ སྤྱི་ལོ་ ༢༠༠༥ ཟླ་ ༡༢ པའི་ནང་ལུ་ འབྲུག་གཞུང་གིས་ཆ་འཇོག་མཛད་གནང་ཡོདཔ་ཨིན། འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོ་དང་ འབྲུག་གི་ཞི་གཡོག་བཅའ་ཁྲིམས་དང་འཁྲིལ་ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་འདི་ རྒྱལ་ཁབ་ནང་ གཞུང་སྐྱོང་ལེགས་ལྡན་གྱི་དམིགས་ཡུལ་འགྲུབ་ཐབས་ལུ་ ཞི་གཡོག་ནང་ལུ་འོས་འབབ་དང་ལྡན་པའི་ ལེགས་བཅོས་ཀྱི་འགྱུར་བ་རིམ་པ་བཞིན་དུ་ངེས་བརྟན་བཟོ་ཐབས་ལུ་ ཞི་གཡོག་གི་རྩ་དོན་དང་ སྲིད་བྱུས་ བྱ་སྒོའི་རིགས་ཚུ་དང་ འབྲུག་གི་ཞི་གཡོག་བཅའ་ཡིག་བརྩམ་ནི་ ཡང་ན་ བསྐྱར་བཅོས་འབད་ནི་ལ་སོགས་པ་ཚུའི་ ཚད་ལྡན་དབང་འཛིན་གཅིག་ཨིན།

འབྲུག་ལུ་ཞི་གཡོག་གི་རྩ་དོན་ཚུ་ཡང་ ཁྱད་རིག་ལམ་ལུགས་ཟེར་ ཞི་གཡོགཔ་ལུ་ རང་གི་གོ་གནས་ནང་འཁོད་ལུ་ གནས་ཚད་མཐོ་ཤོས་ཀྱི་ ལཱ་གཡོག་བྱིན་ཚུགས་པའི་ཤེས་ཡོན་དང་རིག་རྩལ་ཡོད་མི་དང་། གཟེངས་ཐོན་རིང་ལུགས་ཟེར་ ཞི་གཡོག་ནང་འཛུལ་ གསར་བཙུགས་དང་གོ་གནས་ཡར་སེང་ དེ་ལས་ དངུལ་ཕོགས་ཡར་སེང་གི་སྐབས་ གཡོག་གི་ལོ་གྲངས་ལས་ རང་སོའི་ལཱ་ཤུལ་དང་རིག་རྩལ་ ཁས་ལེན་དང་ལྕོགས་གྲུབ་ཚུ་ལུ་མང་སུ་གཙོ་བོར་བཏོན་ནི། འཇོན་ཐངས་ཟེར་ མི་སྟོབས་དོན་སྨིན་སྤྱོད་ནི་དང་ ལས་སྡེའི་རྒྱ་ཚད་འོས་ལྡན་བཞག་ནི་ ཟད་འགྲོ་ཚད་བཟུང་འབད་ནི་དང་ སྤུས་ཚད་དང་ལྡན་པའི་ཞི་གཡོག་གི་གྲུབ་འབྲས་བཏོན་ནི། དྲང་སྙོམས་ཟེར་ ཞི་གཡོགཔ་ག་ར་ལུ་ འདྲ་མཉམ་གྱི་དམིགས་ཡུལ་དང་མཐུན་པའི་བློ་ལས་ བརྩི་འཇོག་འབད་ནིའི་གནས་སྟངས་བཟོ་ནི། དྭངས་གསལ་ཟེར་ མི་སྟོབས་འཛིན་སྐྱོང་དང་གོང་འཕེལ་གྱི་བྱ་རིམ་ཚུ་ འབྲེལ་ཡོད་ག་ར་གིས་ཏ་གོཔ་སྦེ་ གྲོས་ཐག་བཅད་ནི་དང་། འགན་འཁྲི་ཟེར་ ཞི་གཡོགཔ་ཚུ་གིས་ རང་རང་སོ་སོའི་ལཱ་འགན་ག་ཅི་ཨིན་ན་ཏ་གོ་ནི་དང་ རང་གིས་འབད་བའི་ལཱ་ལུ་ ཞིབ་ལས་རྒྱབ་ཁུངས་བཀལ་ཚུགས་པའི་འགན་ཁུར་འབག་མི་ཚུ་ལུ་གོཔ་ཨིན།

ད་རེས་ ཞི་གཡོག་ནང་ལུ་ གོ་གནས་ཀྱི་རིམ་པ་ཚུ་ ལཱ་རིགས་གཙོ་བོ་ཁག་ ༡༩ འི་ནང་འཁོད་ལུ་ ནང་གསེས་སྡེ་ཚན་ ༧༠ སྐོར་ཅན་དང་ གོ་གནས་ཀྱི་རིགས་མ་འདྲཝ་ ༥༠༠ ལྷག་པ་ཅིག་སྦེ་ ཡོད་མི་ཚུ་ བཀོད་ཁྲབ་དང་མཁས་མཆོག ཁྱད་རིག་དང་འཛིན་སྐྱོང་ བརྡ་བཀོད་དང་རྒྱབ་སྐྱོར་ དེ་ལས་ ལག་ལེན་ཟེར་ དབྱེ་རིམ་བཞི་སྦེ་བགོ་སྟེ་ འཛིན་སྐྱོང་འཐབ་དོ་ཡོདཔ་ཨིན། ཞི་གཡོག་ནང་ལུ་ ལཱ་རིགས་གཙོ་བོའི་སྡེ་ཚན་ཁག་བཅུ་དགུ་ཡོད་མི་ཚུ་ཡང་ སོ་ནམ་དང་སྒོ་ནོར་ལཱ་རིགས་སྡེ་ཚན་དང་ བཟོ་བཀོད་དང་བཟོ་རིག་ལཱ་རིགས་སྡེ་ཚན་ སྒྱུ་རྩལ་དང་ལམ་སྲོལ་རྩོམ་རིག་ལཱ་རིགས་སྡེ་ཚན་ ཤེས་རིག་དང་སྦྱོང་བརྡར་ལཱ་རིགས་སྡེ་ཚན་ བཀོད་ཁྲབ་ལཱ་རིགས་སྡེ་ཚན་ དངུལ་རྩིས་དང་རྩིས་ཞིབ་ལཱ་རིགས་སྡེ་ཚན་ ཕྱི་འབྲེལ་ལཱ་རིགས་སྡེ་ཚན་ ནགས་ཚལ་དང་རང་བཞིན་གནས་སྟངས་ལཱ་རིགས་སྡེ་ཚན་ སྤྱིར་བཏང་བདག་སྐྱོང་དང་རྒྱབ་སྐྱོར་ལཱ་རིགས་སྡེ་ཚན་ མི་སྟོབས་གོང་འཕེལ་དང་འཛིན་སྐྱོང་ལཱ་རིགས་སྡེ་ཚན་ བརྡ་དོན་བརྒྱུད་འབྲེལ་དང་འཕྲུལ་རིག་ལཱ་རིགས་སྡེ་ཚན་ ཚན་རིགས་བརྟག་དཔྱད་དང་ཐབས་རིག་ལཱ་རིགས་སྡེ་ཚན་ ཁྲིམས་དོན་དང་དྲང་ཁྲིམས་ལཱ་རིགས་སྡེ་ཚན་ དཔེ་མཛོད་དང་གནད་མཛོད་འགྲེམ་སྟོན་ལཱ་རིགས་སྡེ་ཚན་ གསོ་བའི་ལཱ་རིགས་སྡེ་ཚན་ འཆར་གཞི་དང་ཞིབ་འཚོལ་ལཱ་རིགས་སྡེ་ཚན་ རྩེད་རིགས་དང་ན་གཞོན་ལཱ་རིགས་སྡེ་ཚན་ ཚོང་དང་བཟོ་གྲྭ་བལྟ་བཤལ་ལཱ་རིགས་སྡེ་ཚན་ སྐྱེལ་འདྲེན་དང་མཁའ་འགྲུལ་ལཱ་རིགས་སྡེ་ཚན་ཚུ་ཨིན།

ཁྱད་རིག་དང་འཛིན་སྐྱོང་དབྱེ་རིམ་གྱི་གོ་གནས་མཐོ་ཤོས་ནང་ཡོད་པའི་ མི་ངོམ་གཅིག་གིས་ བཀོད་ཁྲབ་དང་མཁས་མཆོག་གི་དབྱེ་རིམ་ནང་འགྱོ་ནི་ཨིན་རུང་ ཁྱད་རིག་དང་འཛིན་སྐྱོང་དབྱེ་རིམ་གྱི་ཞི་གཡོག་གོ་གནས་གཅིག་གི་དོན་ལུ་ མི་ངོམ་གཅིག་གིས་ ཉུང་མཐའ་ལུ་ གཙུག་ལག་མཐོ་རིམ་གྱི་ཤེས་ཚད་མཐར་འཁྱོལ་དགོ་པའི་ཁར་ བརྡ་བཀོད་དང་རྒྱབ་སྐྱོར་གྱི་གོ་གནས་དབྱེ་རིམ་དོན་ལུ་ཨིན་པ་ཅིན་ སློབ་རིམ་བཅུ་གཉིས་པ་མཐར་འཁྱོལ་ཏེ་ རང་སོའི་ལཱ་རིགས་དང་འབྲེལ་བའི་ ལོ་ངོ་གཅིག་དང་གཉིས་ཀྱི་གཙུག་ལག་འོག་མའི་ཤེས་ཚད་དགོ་ནི་དང་ ལག་ལེན་དབྱེ་རིམ་གྱི་དོན་ལུ་ཨིན་པ་ཅིན་ ཉུང་མཐའ་ལུ་ སློབ་རིམ་བཅུ་པ་དང་ ཡང་ན་ དེ་དང་དོ་མཉམ་གྱི་ཤེས་ཚད་ཚུ་ཚང་དགོཔ་ཨིན་པས།

ད་རེས་ ཞི་གཡོག་ནང་ལུ་ གོ་གནས་ཀྱི་གནས་རིམ་ ལག་ལེན་བཞི་པ་ལས་འགོ་བཙུགས་ཏེ་ བཀོད་ཁྲབ་དང་མཁས་མཆོག་གི་གནས་རིམ་ཚུན་ ཞི་གཡོགཔ་ག་ར་ རང་སོའི་ལཱ་འགན་དང་བསྟུན་པའི་ཤེས་ཚད་དང་ སྦྱོང་བརྡར་ དེ་ལས་ ཉམས་མྱོང་ལ་སོགས་པའི་ དགོས་མཁོའི་ཚད་གཞི་ཚུ་ འོས་འབབ་དང་ལྡནམ་སྦེ་བཟོ་ཡོདཔ་བཞིན་དུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ཀ་ཆེན་གཅིག་ཨིན་མི་ གཞུང་སྐྱོང་ལེགས་ལྡན་གྱི་དམིགས་ཡུལ་འགྲུབ་ནི་ལུ་ཕན་ཐོགས་ བྱུང་བཞིན་དུ་ཡོདཔ་ཨིན།

༡༽ ཞི་གཡོག་ནང་ལུ་ ཞི་གཡོག་གོ་རིམ་ལམ་ལུགས་ཀྱི་སྲིད་བྱུས་དེ་ དུས་ནམ་ལས་ ག་ཅིའི་དོན་ལུ་གཞི་བཙུགས་འབད་ཡོདཔ་ཨིན་ན། (སྐུགས་ ༣)', 'ཞི་གཡོག་ གོ་རིམ་ ལམ་ལུགས་ འདི་ སྤྱི་ལོ་ ༢༠༠༥ ཟླ་ ༡༢ པ་ ནང་ འབྲུག་གཞུང་ གིས་ ཆ་འཇོག་ མཛད་ཡི། རྒྱལ་ཁབ་ གོང་འཕེལ་ དང་ མི་མང་ གི་ ཕན་བདེ་ གི་ དོན་ལུ་ ཞི་གཡོགཔ་ ཚུ་གི་ ལྕོགས་གྲུབ་ དང་ འཛིན་ཐངས་ ཡར་དྲག་ བཟོ་ནི་ གི་ དོན་ལུ་ ཨིན།', null, '[{"point": "སྤྱི་ལོ་ ༢༠༠༥ ཟླ་ ༡༢ པ་ ལུ་ འབྲུག་གཞུང་ གིས་ ཆ་འཇོག", "marks": 1}, {"point": "ཞི་གཡོགཔ་ ཚུ་གི་ ལྕོགས་གྲུབ་ དང་ འཛིན་ཐངས་ ཡར་དྲག་ བཟོ་ནི་ - རྒྱལ་ཁབ་ གོང་འཕེལ་ དང་ མི་མང་ གི་ ཕན་བདེ་ གི་ དོན་ལུ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2015b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ཡིག་རྒྱུགས་འདི་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་ལུ་ཞི་གཡོག་གི་རྩ་དོན་ག་ཅི་རང་འདུག་ ཚངམ་སྦེ་བྲིས། (སྐུགས་ ༣)', 'རྩ་དོན་ དྲུག: ༡. ཁྱད་རིག་ ལམ་ལུགས་ (professionalism) ༢. གཟེངས་ཐོན་ རིང་ལུགས་ (meritocracy) ༣. འཇོན་ཐངས་ (efficiency) ༤. དྲང་སྙོམས་ (equity) ༥. དྭངས་གསལ་ (transparency) ༦. འགན་འཁྲི་ (accountability)།', null, '[{"point": "ཁྱད་རིག་ ལམ་ལུགས། གཟེངས་ཐོན་ རིང་ལུགས། འཇོན་ཐངས། དྲང་སྙོམས། དྭངས་གསལ། འགན་འཁྲི། (རྩ་དོན་ དྲུག - གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2015b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ ཞི་གཡོག་པའི་དབྱེ་རིམ་ག་དེམ་ཅིག་ཡོད་ རེ་རེ་སྦེ་བཀོད་འབད། (སྐུགས་ ༣)', 'དབྱེ་རིམ་ བཞི་ ཡོད: ༡. བཀོད་ཁྲབ་ དང་ མཁས་མཆོག ༢. ཁྱད་རིག་ དང་ འཛིན་སྐྱོང་ ༣. བརྡ་བཀོད་ དང་ རྒྱབ་སྐྱོར ༤. ལག་ལེན།', null, '[{"point": "དབྱེ་རིམ་ བཞི", "marks": 1}, {"point": "བཀོད་ཁྲབ་ དང་ མཁས་མཆོག། ཁྱད་རིག་ དང་ འཛིན་སྐྱོང་། བརྡ་བཀོད་ དང་ རྒྱབ་སྐྱོར། ལག་ལེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2015b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ལུ་དབང་ཚད་ག་ཅི་རང་འདུག་ བཅུད་བསྡུ་སྟེ་བྲིས། (སྐུགས་ ༣)', 'རྩ་ཁྲིམས་ཆེན་མོ་ དང་ ཞི་གཡོག་ བཅའ་ཁྲིམས་ དང་འཁྲིལ་ རྒྱལ་གཞུང་ ཞི་གཡོག་ ལྷན་ཚོགས་ འདི་ ཞི་གཡོག་ གི་ རྩ་དོན་ དང་ སྲིད་བྱུས་ བྱ་སྒོ་ ཚུ་ བཟོ་ནི། ཞི་གཡོག་ བཅའ་ཡིག་ བརྩམ་ནི་ ཡང་ན་ བསྐྱར་བཅོས་ འབད་ནི། ཞི་གཡོག་ ནང་ འོས་འབབ་ ཅན་ གྱི་ ལེགས་བཅོས་ ཀྱི་ འགྱུར་བ་ ངེས་བརྟན་ བཟོ་ནི་ གི་ ཚད་ལྡན་ དབང་འཛིན་ ཨིན།', null, '[{"point": "ཞི་གཡོག་ གི་ རྩ་དོན་ དང་ སྲིད་བྱུས་ བྱ་སྒོ་ ཚུ་ བཟོ་ནི།", "marks": 1}, {"point": "འབྲུག་གི་ ཞི་གཡོག་ བཅའ་ཡིག་ བརྩམ་ནི་ / བསྐྱར་བཅོས་ འབད་ནི།", "marks": 1}, {"point": "ཞི་གཡོག་ ནང་ ལེགས་བཅོས་ ཀྱི་ འགྱུར་བ་ ངེས་བརྟན་ བཟོ་ནི་ - ཚད་ལྡན་ དབང་འཛིན་ (རྩ་ཁྲིམས་ དང་ ཞི་གཡོག་ བཅའ་ཁྲིམས་ ལྟར)།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2015b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཞི་གཡོགཔ་ཚུ་ལུ་ག་ཅི་རང་ཚངཔ་ཅིན་ ག་ཅིའི་དམིགས་ཡུལ་འགྲུབ་ནི་ལུ་ཕན་ཐོགས་བྱུང་ནི་ཨིན་ན། (སྐུགས་ ༣)', 'ཞི་གཡོགཔ་ ཚུ་ ལུ་ ལཱ་འགན་ དང་ བསྟུན་པའི་ ཤེས་ཚད། སྦྱོང་བརྡར། ཉམས་མྱོང་ ཚུ་ ཚངཔ་ ཅིན་ རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ ཀ་ཆེན་ ཅིག་ ཨིན་མི་ གཞུང་སྐྱོང་ ལེགས་ལྡན་ གྱི་ དམིགས་ཡུལ་ འགྲུབ་ནི་ ལུ་ ཕན་ཐོགས་ འབྱུང་།', null, '[{"point": "ལཱ་འགན་ དང་ བསྟུན་པའི་ ཤེས་ཚད། སྦྱོང་བརྡར། ཉམས་མྱོང།", "marks": 2}, {"point": "གཞུང་སྐྱོང་ ལེགས་ལྡན་ (རྒྱལ་ཡོངས་ དགའ་སྐྱིད་ དཔལ་འཛོམས་ ཀྱི་ ཀ་ཆེན་ ཅིག) གི་ དམིགས་ཡུལ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2015b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཆོས་སྐད་ནང་བཀོད་ཡོད་པའི་དོན་མཚམས་དེ་རྫོང་ཁ་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༢༠)

གྲོང་ཁྱེར་རྒྱལ་པོའི་ཁབ་ཏུ་རྒྱལ་པོ་གཟུགས་ཅན་སྙིང་པོས་སྐྱེ་བོ་རྣམས་བཟོད་པ་བསྒོམ་པའི་ཁྲིམས་བཅས་པར། ཀུན་བློ་མི་དད་པའི་ཚེ། སྐབས་ཤིག་གྲོང་ཁྱེར་དུ་ནད་ཡམས་དང་། བུད་མེད་སྦྲུམ་མ་རྣམས་ཀྱི་བུ་བརླགས་པས་ཀུན་ཀྱང་སྡུག་བསྔལ་ལོ། དེ་ལས་འབངས་རྣམས་གྲོས་བྱས་ཏེ། རྒྱལ་པོའི་དྲུང་དུ་ཕྱིན་ནས། བདག་ཅག་ལ་འདི་ལྟ་བུའི་འཚེ་བ་མཆིས། རྒྱལ་པོ་ཀུན་གྱི་རྗེ་ཡིན་པས་འདི་ལ་ཕན་པའི་ཐབས་ཅི་ལགས། ཞུས་པས། རྒྱལ་པོ་འབངས་རྣམས་ལ་ཐུགས་བརྩེ་ཞིང་བྱམས་པས། ཁྱེད་ཀྱི་བུ་སྲུང་བའི་ཐབས་ངས་བསྒྲུབ། ཁྱོད་རྣམས་བཟོད་པ་དང་། བྱམས་པ་སྒོམས་ཤིག་གསུངས་པས་ཐམས་ཅད་རྒྱལ་པོ་ལ་དད་ཅིང་མགུ་ནས་མཆོད་པའི་ཡོ་བྱད་བཤམས་སོ། དེར་རྒྱལ་པོས་གྲོང་ཁྱེར་དུ་འབྱུང་པོ་རྣམས་ལ་མཆོད་པའི་རིམ་གྲོ་ཆེན་པོ་བསྒྲུབས་པས། གྲོང་ཁྱེར་གྱི་ལྷ་ཞིག་གིས་འདི་ནི་གནོད་སྦྱིན་མོ་འཕྲོག་མ་ཞེས་པས་གྲོང་ཁྱེར་གྱི་བུ་རྣམས་འཕྲོག་པ་ཡིན་ཟེར། དེ་ནས་རྒྱལ་པོ་འཁོར་བཅས་ཀ་ལན་ཏ་ཀའི་གནས་འོད་མའི་ཚལ་དུ་ཕྱིན་ནས་བཅོམ་ལྡན་འདས་ལ་སྐྱབས་ཞུས་པས། བཅོམ་ལྡན་འདས་ཀྱིས་ཆོས་གོས་དང་ལྷུང་བཟེད་བསྣམས་ནས་འཕྲོག་མའི་ཁྱིམ་དུ་བྱོན་ཏེ། བུ་ལྔ་བརྒྱའི་ནང་ནས་བུ་དགའ་བྱེད་ཅེས་པ་སྦས་སོ།

དེ་རྗེས་འཕྲོག་མ་སླེབས། བུ་དགའ་བྱེད་མེད་པ་ཤེས་ནས་སྙིང་བཙོན་པ་ལྟར་སྡུག་བསྔལ་གྱིས་ཕྱོགས་ཀུན་ཏུ་བཙལ་བས་མ་རྙེད། དེ་ལས་གླིང་བཞི་དང་། རྒྱ་མཚོ་ཆེན་པོ། རི་རབ་དང་། ལྷ་གནས་སོགས་ཀུན་ཏུ་ངའི་བུ་དགའ་བྱེད་ཅེས་ངུ་ཞིང་། དེའི་གདོང་ཡིད་ལ་མི་བཟོད་པར་རྒྱུག་ཅིང་འཚོལ་བའི་ཚེ། ལུས་ངན་གྱིས། བཅོམ་ལྡན་འདས་ནི་ཀུན་གྱི་ལེགས་ཉེས་སྟོན་པས་དེར་ཞུས། ཞེས་སྨྲས་པ་ལྟར། འཕྲོག་མས་སྨྲེ་སྔགས་བརྗོད་ནས་ཞུས་པས། ཞལ་འཛུམ་པ་མཛད་ནས་འཕྲོག་མ་ཁྱོད་ལ་བུ་ལྔ་བརྒྱ་ཡོད་པ་ལ། གཅིག་མེད་པར་དེ་ཙམ་གྱི་སྡུག་བསྔལ་མི་དགོས། གསུངས་པས། བཅོམ་ལྡན་འདས། བུ་སྟོར་བ་ལས་སྡུག་བསྔལ་ཆེ་བ་ཅི་ལ་འབྱུང་། བུ་འབུམ་ཡོད་ཀྱང་གཅིག་མེད་པའི་སྡུག་བསྔལ་བཟོད་གླགས་མ་མཆིས། ཞུས་པས། འོ་ན་སེམས་ཅན་ཐམས་ཅད་རང་དང་འདྲ་བས། ཁྱོད་ཀྱིས་སྔར་གྲོང་ཁྱེར་གྱི་བུ་དེ་ཙམ་བརྐུས། ད་གཞན་ལ་གནོད་པ་མི་བྱེད་ཅིང་བསླབ་པའི་གཞི་འཛིན་ན། བུ་དགའ་བྱེད་ཡོང་བ་བྱེད་དོ། གསུངས་པས། མོ་དགའ་ནས་ཁས་བླངས། བསླབ་གཞི་བཟུང་བས། བཅོམ་ལྡན་འདས་ཀྱིས་ལྷུང་བཟེད་ནས་བུ་གནང་ངོ་།', 'ལན་གྱི་དཔེ།
རྒྱལ་པོའི་ ཁབ་ ཟེར་ བའི་ གྲོང་ཁྱེར་ ནང་ རྒྱལ་པོ་ གཟུགས་ཅན་སྙིང་པོ་ གིས་ མི་ ཚུ་ ལུ་ བཟོད་པ་ སྒོམ་ ཟེར་ བའི་ ཁྲིམས་ བཙུགས་ཡི་ རུང་ མི་ ག་ར་ གིས་ ཡིད་ མ་ཆེས། ཚར་ཅིག་ གྲོང་ཁྱེར་ ནང་ ནད་ཡམས་ བྱུང་སྟེ་ སྦྲུམ་མ་ ཚུ་གི་ ཕྲུག་གུ་ ཤི་ སོཔ་ལས་ མི་ ག་ར་ སྡུག་བསྔལ་ ཡི། དེ་ལས་ མི་སེར་ ཚུ་གིས་ གྲོས་བསྡུར་ འབད་དེ་ རྒྱལ་པོ་ གི་ སར་ སོང་སྟེ་ "ང་བཅས་ ལུ་ དེ་བཟུམ་ གྱི་ གནོད་འཚེ་ ཡོདཔ་ཨིན། རྒྱལ་པོ་ ག་ར་ གི་ རྗེ་ ཨིནམ་ལས་ དེ་ ལུ་ ཕན་ཐབས་ ག་ཅི་ ཡོད་ག" ཟེར་ ཞུ་ཡི། རྒྱལ་པོ་ གིས་ མི་སེར་ ཚུ་ ལུ་ ཐུགས་བརྩེ་ བྱམས་ ཏེ་ "ཁྱོད་ཚུ་ གི་ ཕྲུག་གུ་ སྲུང་ཐབས་ ང་གིས་ འབད་ནི། ཁྱོད་ཚུ་གིས་ བཟོད་པ་ དང་ བྱམས་པ་ སྒོམ" ཟེར་ གསུངས་པས་ ག་ར་ རྒྱལ་པོ་ ལུ་ དད་དེ་ དགའ་སྟེ་ མཆོད་པ་ གི་ ཡོ་བྱད་ བཤམས་ཡི། རྒྱལ་པོ་ གིས་ གྲོང་ཁྱེར་ ནང་ འབྱུང་པོ་ ཚུ་ ལུ་ མཆོད་པ་ གི་ རིམ་གྲོ་ སྦོམ་ ཅིག་ འབད་ཞིནམ་ལས་ གྲོང་ཁྱེར་ གྱི་ ལྷ་ ཅིག་ གིས་ "འདི་ གནོད་སྦྱིན་མོ་ འཕྲོག་མ་ ཟེར་མི་ གིས་ གྲོང་ཁྱེར་ གྱི་ ཕྲུག་གུ་ ཚུ་ འཕྲོག་ནི་ ཨིན" ཟེར་ སླབ་ཡི། དེ་ལས་ རྒྱལ་པོ་ འཁོར་ དང་བཅས་ ཀ་ལན་ཏ་ཀའི་ གནས་ འོད་མའི་ཚལ་ ལུ་ སོང་སྟེ་ བཅོམ་ལྡན་འདས་ ལུ་ སྐྱབས་ ཞུ་ཡི། བཅོམ་ལྡན་འདས་ ཀྱིས་ ཆོས་གོས་ དང་ ལྷུང་བཟེད་ བསྣམས་ཏེ་ འཕྲོག་མ་ གི་ ཁྱིམ་ ལུ་ ཕེབས་ཏེ་ ཁོ་མོ་ གི་ ཕྲུག་གུ་ ལྔ་བརྒྱ་ གི་ ནང་ ལས་ བུ་ དགའ་བྱེད་ ཟེར་མི་ ཅིག་ སྦ་བཞག་ཡི།
ཤུལ་ལས་ འཕྲོག་མ་ ལོག་ སླེབས་ཏེ་ བུ་ དགའ་བྱེད་ མེདཔ་ ཤེས་ཞིནམ་ལས་ སྙིང་ ཁ་ བཏོག་ བཟུམ་ སྡུག་བསྔལ་ ཏེ་ ཕྱོགས་ ག་ར་ ལུ་ འཚོལ་ རུང་ མ་ཐོབ། དེ་ལས་ གླིང་བཞི། རྒྱ་མཚོ་ ཆེན་པོ། རི་རབ། ལྷ་ གི་ གནས་ ག་ར་ ལུ་ "ངེ་གི་ བུ་ དགའ་བྱེད" ཟེར་ ངུ་སྟེ་ ཁོ་ གི་ གདོང་ སེམས་ ལས་ མ་བཟོད་པར་ རྒྱུག་སྟེ་ འཚོལ་བའི་ སྐབས་ ལུས་ངན་ (ནོར་ལྷ) གིས་ "བཅོམ་ལྡན་འདས་ གིས་ ལེགས་ཉེས་ ག་ར་ སྟོན་ཚུགས་ཟེར་ ཁོང་ ལུ་ ཞུ" ཟེར་ སླབ་ཡི། འཕྲོག་མ་ གིས་ ངུ་ ཤུགས་ གིས་ ཞུ་ཡི་ཞིནམ་ལས་ བཅོམ་ལྡན་འདས་ ཀྱིས་ ཞལ་འཛུམ་ མཛད་དེ་ "འཕྲོག་མ་ ཁྱོད་ ལུ་ བུ་ ལྔ་བརྒྱ་ ཡོད་ས་ ལས་ གཅིག་ མེདཔ་ ལུ་ དེ་ཅིག་ སྡུག་བསྔལ་ མི་དགོ" ཟེར་ གསུངས། ཁོ་མོ་ གིས་ "བཅོམ་ལྡན་འདས། བུ་ སྟོར་མི་ ལས་ སྡུག་བསྔལ་ ཆེ་བ་ ག་ཅི་ ཡོད། བུ་ འབུམ་ ཡོད་ རུང་ གཅིག་ མེད་པའི་ སྡུག་བསྔལ་ བཟོད་ མི་ཚུགས" ཟེར་ ཞུ་ཡི། "དེ་འབད་བ་ཅིན་ སེམས་ཅན་ ག་ར་ ཁྱོད་ དང་ འདྲཝ་ ཨིན། ཁྱོད་ཀྱིས་ ཧེ་མ་ གྲོང་ཁྱེར་ གྱི་ ཕྲུག་གུ་ དེ་ཅིག་ བརྐུ་ཡི། ད་ལས་ མི་གཞན་ ལུ་ གནོད་པ་ མ་འབད་བར་ བསླབ་པའི་ གཞི་ བཟུང་ པ་ ཅིན་ བུ་ དགའ་བྱེད་ ལོག་ འོང་བ་ བཟོ་འོང" ཟེར་ གསུངས་པས་ ཁོ་མོ་ དགའ་སྟེ་ ཁས་བླངས་ཏེ་ བསླབ་གཞི་ བཟུང་ཞིནམ་ལས་ བཅོམ་ལྡན་འདས་ ཀྱིས་ ལྷུང་བཟེད་ ནང་ ལས་ ཕྲུག་གུ་ བྱིན་ནུག', null, '[{"point": "དོན་ཚན་ ཆ་ཚང་ མ་ལུས་པར་ དོན་ མ་འཛོལ་བར་ (རྒྱལ་པོ་ གཟུགས་ཅན་སྙིང་པོ་ གི་ ཁྲིམས། ནད་ཡམས་ དང་ བུ་ ཤི། འབངས་ ཀྱིས་ ཞུ་བ། རྒྱལ་པོ་ གིས་ རིམ་གྲོ། གནོད་སྦྱིན་མོ་ འཕྲོག་མ། སངས་རྒྱས་ ལུ་ སྐྱབས་ཞུ། བུ་ དགའ་བྱེད་ སྦས། འཕྲོག་མ་ གིས་ འཚོལ། བཅོམ་ལྡན་འདས་ ཀྱི་ བསླབ་བྱ། བསླབ་གཞི་ བཟུང་ཞིནམ་ལས་ བུ་ ལོག་ཐོབ)", "marks": 10}, {"point": "ཆོས་སྐད་ ཀྱི་ ཚིག་ (བརླགས། འཚེ་བ། མཆིས། ལགས། བསྒྲུབ། ལྷུང་བཟེད། སྨྲེ་སྔགས། བཟོད་གླགས་ མ་མཆིས) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར་ དང་ ཚིག་ ལྷུག་པ་ བཀྲ་ཤིས་ཏོག་ཏོ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཛམ་གླིང་དམག་ཆེན་གཉིས་པ་དུས་ནམ་ལས་ནམ་ཚུན་ཐོན་ཡི། (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༣༩ ལས་ ༡༩༤༥ ཚུན་ (ལོ་ ༦)།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༣༩ ལས་ ༡༩༤༥ ཚུན་ (ལོ་ ༦)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ཡོངས་ཚོགས་འདུ་དང་ཚོགས་སྡེའི་ཁྱད་པར་ག་ཅི་སྨོ། (སྐུགས་ ༢)', 'ཚོགས་འདུ་ (ཚོགས་ཁང་ འོག་མ) - འཐུས་མི་ ༤༧ སྲིད་དོན་ ཚོགས་པ་ ཐོག་ལས་ བཙག་འཐུ་ འབད་ཞིནམ་ལས་ གཞུང་ བཙུགསཔ་ཨིན། ཚོགས་སྡེ་ (ཚོགས་ཁང་ གོང་མ) - འཐུས་མི་ ༢༥ (རྫོང་ཁག་ རེ་ ལས་ ༢༠ ཚོགས་པ་ མེད་པར་ བཙག་འཐུ་ དང་ མི་དབང་ གིས་ བསྐོ་བཞག་ ༥) བསྐྱར་ཞིབ་ ཀྱི་ ཚོགས་ཁང་ ཨིན་ སྲིད་དོན་ ཚོགས་པ་ ལུ་ མ་འབྲེལ།', null, '[{"point": "ཚོགས་འདུ་ (ཚོགས་ཁང་ འོག་མ) - འཐུས་མི་ ༤༧ སྲིད་དོན་ ཚོགས་པ་ ཐོག་ལས་ བཙག་འཐུ་ འབད་ཞིནམ་ལས་ གཞུང་ བཙུགསཔ་ཨིན། ཚོགས་སྡེ་ (ཚོགས་ཁང་ གོང་མ) - འཐུས་མི་ ༢༥ (རྫོང་ཁག་ རེ་ ལས་ ༢༠ ཚོགས་པ་ མེད་པར་ བཙག་འཐུ་ དང་ མི་དབང་ གིས་ བསྐོ་བཞག་ ༥) བསྐྱར་ཞིབ་ ཀྱི་ ཚོགས་ཁང་ ཨིན་ སྲིད་དོན་ ཚོགས་པ་ ལུ་ མ་འབྲེལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལྷོ་ཨེ་ཤི་ཡ་ལུང་ཕྱོགས་མཐུན་འབྲེལ་ཚོགས་པའི་ཞལ་འཛོམས་ཐེངས་ ༡༣ པ་འདི་རྒྱལ་ཁབ་ག་ཏེ་ལུ་ཚོགས་ཅི། (སྐུགས་ ༢)', 'བྷང་ལ་དེཤ་ (དྷཱ་ཀ) ལུ་ སྤྱི་ལོ་ ༢༠༠༥ སྤྱི་ཟླ་ ༡༡ པ་ ལུ་ ཚོགས་ཅི།', null, '[{"point": "བྷང་ལ་དེཤ་ (དྷཱ་ཀ) ལུ་ སྤྱི་ལོ་ ༢༠༠༥ སྤྱི་ཟླ་ ༡༡ པ་ ལུ་ ཚོགས་ཅི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ནང་ འཐུས་མི་ག་དེམ་ཅིག་ཡོདཔ་སྨོ། (སྐུགས་ ༢)', 'འཐུས་མི་ ལྔ - ཁྲི་འཛིན་ ༡ དང་ འཐུས་མི་ ༤ (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༦ པ)།', null, '[{"point": "འཐུས་མི་ ལྔ - ཁྲི་འཛིན་ ༡ དང་ འཐུས་མི་ ༤ (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༦ པ)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལོ་ཨ་རྟག་ར་ འཛམ་གླིང་ཨེཌསི་གི་ཉིནམ་ནམ་བརྩི་སྲུང་ཞུཝ་སྨོ། (སྐུགས་ ༢)', 'སྤྱི་ཟླ་ ༡༢ པའི་ སྤྱི་ཚེས་ ༡ (December 1) ལུ་ བརྩི་སྲུང་ ཞུཝ་ཨིན།', null, '[{"point": "སྤྱི་ཟླ་ ༡༢ པའི་ སྤྱི་ཚེས་ ༡ (December 1) ལུ་ བརྩི་སྲུང་ ཞུཝ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་གནས་ཀྱི་གཞུང་ཟེར་མི་དེ་ག་ཅི་ལུ་སླབ་ཨིན་ན།', null, 'རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༢ ལྟར་ ས་གནས་ ཀྱི་ གཞུང་ ནང་ རྫོང་ཁག་ ཚོགས་འདུ། རྒེད་འོག་ ཚོགས་ཆུང། ཁྲོམ་སྡེ་ ཚོགས་སྡེ་ ཚུ་ ཚུད། འདི་ ནང་ ལས་ ང་ འདི་ ཕྲང་སྟེ་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཞུང་ལྟེ་བ་ལུ་སླབ་ཨིན།', false, 1), ('B', 'རྒེད་འོག་ལུ་སླབ་ཨིན།', false, 2), ('C', 'རྒེད་འོག་ཚོགས་ཆུང་དང་རྫོང་ཁག་ཚོགས་འདུ་ཚུ་ལུ་སླབ་ཨིན།', true, 3), ('D', 'རྫོང་ཁག་དང་དྲུང་ཁག་ལུ་སླབ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲིམས་བཟོ་ལྷན་སྡེ་ནང་ག་ཅི་རང་ཚུད།', null, 'ཁྲིམས་བཟོ་ ལྷན་སྡེ་ (Legislature) ནང་ མི་དབང་ འབྲུག་རྒྱལ། རྒྱལ་ཡོངས་ ཚོགས་འདུ་ དང་ ཚོགས་སྡེ་ ཚུད། (རྩ་ཚན་ ༡༠)། ལྷན་ཁག་ - བདག་སྐྱོང་ ལྷན་སྡེ། ཁྲིམས་ཁང་ - དྲང་ཁྲིམས་ ལྷན་སྡེ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་ཡོངས་ཚོགས་འདུ་དང་ཚོགས་སྡེ་གཉིས་ཚུད།', true, 1), ('B', 'རང་སྐྱོང་ལས་སྡེ་ཚུ་ཚུད།', false, 2), ('C', 'རྫོང་ཁག་ ༢༠ གི་ཁྲིམས་ཁང་ཚུ་ཚུད།', false, 3), ('D', 'ལྷན་ཁག་ ༡༠ ཚུད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་མི་ཚུ་ངོ་སྤྲོད་ལག་ཁྱེར་བཟོ་ནིའི་ལོ་ཚད་འདི།', null, 'ལོ་ ༡༥ ལངམ་ད་ ངོ་སྤྲོད་ ལག་ཁྱེར་ (CID) བཟོ་དགོ། (DCRC, Ministry of Home Affairs - https://dcrc.moha.gov.bt/?p=527)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Dzongkha category, Paper I", "year": 2015, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱེས་ལོ་ ༡༥ ལས།', true, 1), ('B', 'སྐྱེས་ལོ་ ༡༦ ལས།', false, 2), ('C', 'སྐྱེས་ལོ་ ༡༧ ལས།', false, 3), ('D', 'སྐྱེས་ལོ་ ༡༨ ལས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཀ༽ འབྲུག་ནང་ ལུང་ཕྱོགས་སོ་སོའི་ ཁ་སྐད་ ལེ་ཤ་ཡོད་རུང་ ད་རེས་ ན་གཞོན་ལེ་ཤ་གིས་ རང་སོའི་ཕ་མའི་ཁ་སྐད་ སླབ་མ་ཤེས་པར་ ཉམས་འགྱོ་ནིའི་ཉེན་ཁ་ཡོདཔ་ཨིན། དེ་གི་རྒྱུ་རྐྱེན་དང་ ཁ་སྐད་ཚུ་ སྲུང་སྐྱོབ་འབད་ཐབས་ཀྱི་སྐོར་ལས་ ཁྱོད་རའི་བསམ་འཆར་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་ནང་ ལུང་ཕྱོགས་ སོ་སོ་ ལུ་ ཁ་སྐད་ ལེ་ཤ་ ཡོད། ཁ་སྐད་ རེ་རེ་ ནང་ ལོ་རྒྱུས་ གཏམ་རྒྱུད་ དང་ ཤེས་རིག་ ཚུ་ ཚུད་དེ་ཡོདཔ་ལས་ རྒྱལ་ཁབ་ ཀྱི་ ནོར་བུ་ ཨིན།
རྒྱུ་རྐྱེན: ༡. གཡུས་ཁ་ ལས་ ཁྲོམ་ཁར་ སྤོ་སོང་ཞིནམ་ལས་ ཕྲུག་གུ་ ཚུ་ ཁ་སྐད་ མ་འདྲཝ་ ཅན་ དང་ ཕྱད་དེ་ རྫོང་ཁ་ དང་ ཨིང་ལིཤ་ རྐྱངམ་ཅིག་ སླབ། ༢. ཕ་མ་ ཚུ་གིས་ ཁྱིམ་ནང་ ཁ་སྐད་ མ་སླབ། ༣. བརྙན་འཕྲིན་ དང་ ཡོངས་འབྲེལ་ ནང་ ཁ་སྐད་ མེད། ༤. ཁ་སྐད་ ཀྱི་ ཡི་གུ་ མེདཔ་ལས་ ཐོ་བཀོད་ མེད།
ཐབས་ལམ: ༡. ཁྱིམ་ནང་ ཕ་མ་ གིས་ ཕྲུག་གུ་ དང་ ཁ་སྐད་ སླབ། ༢. རྒན་རྒས་ ཚུ་གི་ གཏམ་རྒྱུད་ གླུ་གཞས་ སྒྲ་ཐག་ དང་ བརྙན་ཐག་ ནང་ བཙུགས། ༣. ཞིབ་འཚོལ་ པ་ ཚུ་གིས་ ཚིག་མཛོད་ དང་ ཡིག་ཆ་ བཟོ། ༤. ས་གནས་ ཀྱི་ དུས་སྟོན་ ཚུ་ནང་ ཁ་སྐད་ ཐོག་ ལས་རིམ། ༥. ཁ་སྐད་ སྲུང་སྐྱོབ་ དང་ རྒྱལ་ཡོངས་ སྐད་ཡིག་ རྫོང་ཁ་ ཡར་རྒྱས་ གཉིས་ ཕན་ཚུན་ འགལ་བ་ མེད།
མཇུག་བསྡུ: ཁ་སྐད་ ཅིག་ ཉམས་པ་ཅིན་ ལོ་རྒྱུས་ དང་ ཤེས་རིག་ ཅིག་ ཡང་ ཉམས་འགྱོ་ནི་ ཨིནམ་ལས་ མི་ རེ་རེ་ གིས་ འགན་ཁུར་ བཞེས་དགོ།', null, '[{"point": "རྒྱུ་རྐྱེན་: ཁྲོམ་ཁར་ སྤོ་སོང་ཞིནམ་ལས་ ཁ་སྐད་ མ་འདྲཝ་ ཕྱད་དེ་ སྡོདཔ། སློབ་གྲྭ་ནང་ རྫོང་ཁ་ དང་ ཨིང་ལིཤ་ རྐྱངམ་ཅིག། ཕ་མ་གིས་ ཁྱིམ་ནང་ ཁ་སྐད་ མ་སླབ། བརྙན་འཕྲིན་ དང་ ཡོངས་འབྲེལ། ཁ་སྐད་ ཀྱི་ ཡི་གུ་ མེདཔ།", "marks": 6}, {"point": "སྲུང་སྐྱོབ་ ཐབས་ལམ་: ཁྱིམ་ནང་ ཕ་མ་གིས་ ཁ་སྐད་ སླབ། གཏམ་རྒྱུད་ གླུ་གཞས་ ཚིག་ཚོགས་ ཐོ་བཀོད་ (སྒྲ་ཐག་ བརྙན་ཐག)། ཞིབ་འཚོལ་ (ཚིག་མཛོད)། ལོ་རྒྱུས་ དང་ སྲོལ་ལུགས་ ཀྱི་ གཅེས་ཆ། རྫོང་ཁ་ དང་ མཉམ་སྦྲེལ་ - རྒྱལ་ཡོངས་ སྐད་ཡིག་ ཡང་ ཉམས་ མ་ཚུགས།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་ རྩ་ཁྲིམས་ཆེན་མོ་ ལྟར་ བཙག་འཐུ་ ནང་ ཚོགས་ཐོ་ (vote) བཀོད་ཆོག་ པའི་ ན་ཚོད་ ཉུང་མཐའ་ ག་དེམ་ཅིག་ ཨིན་ན? (སྐུགས་ ༢)', 'ལོ་ ༡༨ དང་ དེ་ལས་ལྷག་ (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༣ པ) - འབྲུག་མི་ ཨིནམ་ དང་ ངོ་སྤྲོད་ ལག་ཁྱེར་ ཡོདཔ།', null, '[{"point": "ལོ་ ༡༨ དང་ དེ་ལས་ལྷག་ (རྩ་ཁྲིམས་ཆེན་མོའི་ རྩ་ཚན་ ༢༣ པ) - འབྲུག་མི་ ཨིནམ་ དང་ ངོ་སྤྲོད་ ལག་ཁྱེར་ ཡོདཔ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཐིམ་ཕུག་ ལུ་ ཡོད་པའི་ རྒྱལ་ཡོངས་ རྗེས་དྲན་ མཆོད་རྟེན་ འདི་ སྤྱི་ལོ་ ག་དེམ་ཅིག་ ནང་ ག་གི་ རྗེས་དྲན་ ལུ་ བཞེངས་ཡི? (སྐུགས་ ༢)', 'སྤྱི་ལོ་ ༡༩༧༤ ལུ་ མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་ མཆོག་ གི་ རྗེས་དྲན་ ལུ་ (ཡུམ་ ཨ་ཞེ་ ཕུན་ཚོགས་ཆོས་སྒྲོན་ མཆོག་ གིས་) བཞེངས་ཡི།', null, '[{"point": "སྤྱི་ལོ་ ༡༩༧༤ ལུ་ མི་དབང་ འབྲུག་རྒྱལ་ གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་ མཆོག་ གི་ རྗེས་དྲན་ ལུ་ (ཡུམ་ ཨ་ཞེ་ ཕུན་ཚོགས་ཆོས་སྒྲོན་ མཆོག་ གིས་) བཞེངས་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཕགས་པའི་ བདེན་པ་ བཞི་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'སྡུག་བསྔལ་ གྱི་ བདེན་པ། ཀུན་འབྱུང་ གི་ བདེན་པ། འགོག་པའི་ བདེན་པ། ལམ་ གྱི་ བདེན་པ། (གཉིས་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "སྡུག་བསྔལ་ གྱི་ བདེན་པ། ཀུན་འབྱུང་ གི་ བདེན་པ། འགོག་པའི་ བདེན་པ། ལམ་ གྱི་ བདེན་པ། (གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ སྔོན་འཇུག་ ལྔ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'ག། ད། བ། མ། འ། (ག་ད་བ་མ་འ་ སྔོན་འཇུག་ ལྔ - DDC Dictionary p.224 སྔོན་འཇུག = prefix)', null, '[{"point": "ག། ད། བ། མ། འ། (ག་ད་བ་མ་འ་ སྔོན་འཇུག་ ལྔ - DDC Dictionary p.224 སྔོན་འཇུག = prefix)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཕར་ཕྱིན་ དྲུག་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'སྦྱིན་པ། ཚུལ་ཁྲིམས། བཟོད་པ། བརྩོན་འགྲུས། བསམ་གཏན། ཤེས་རབ། (གསུམ་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "སྦྱིན་པ། ཚུལ་ཁྲིམས། བཟོད་པ། བརྩོན་འགྲུས། བསམ་གཏན། ཤེས་རབ། (གསུམ་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "མིག" གི་ ཞེ་ས་ འདི་ ...', null, 'མིག་ གི་ ཞེ་ས་ སྤྱན (DDC p.543)། ཞལ་ - ཁ/གདོང་། སྙན་ - རྣམ་ཅོ། ཕྱག་ - ལགཔ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙན་ ཨིན།', false, 1), ('B', 'སྤྱན་ ཨིན།', true, 2), ('C', 'ཕྱག་ ཨིན།', false, 3), ('D', 'ཞལ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ གསལ་བྱེད་ ...', null, 'གསལ་བྱེད་ སུམ་ཅུ་ (ཀ་ ལས་ ཨ་ ཚུན) དང་ དབྱངས་ བཞི་ ཡོད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉི་ཤུ་རྩ་ལྔ་ ཡོད།', false, 1), ('B', 'སུམ་ཅུ་ ཡོད།', true, 2), ('C', 'ཉི་ཤུ་ ཡོད།', false, 3), ('D', 'སོ་བཞི་ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་དབང་ དབང་ཕྱུག་ རྒྱལ་བརྒྱུད་ ཀྱི་ ཕ་མེས་ ཀྱི་ ཡུལ་ (དུང་དཀར་ ནག་ཚང) འདི་ རྫོང་ཁག་ ...', null, 'དུང་དཀར་ ནག་ཚང་ ལྷུན་རྩེ་ རྫོང་ཁག་ (ཀུར་སྟོད) ལུ་ ཡོད། འཇིགས་མེད་རྣམ་རྒྱལ་ སྤྱི་ལོ་ ༡༨༢༥ ལུ་ དེ་ ལུ་ འཁྲུངས། (lhuentse.gov.bt)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀྲོང་གསར་ ལུ་ ཡོད།', false, 1), ('B', 'བུམ་ཐང་ ལུ་ ཡོད།', false, 2), ('C', 'སྤུ་ན་ཁ་ ལུ་ ཡོད།', false, 3), ('D', 'ལྷུན་རྩེ་ ལུ་ ཡོད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དབང་འདུས་ཕོ་བྲང་ དང་ ཀྲོང་གསར་ གཉིས་ཀྱི་ བར་ན་ ཡོད་པའི་ ལ་ འདི་ ...', null, 'པེ་ལེ་ལ་ དབང་འདུས་ དང་ ཀྲོང་གསར་ གི་ བར་ན་ ཡོད། རྡོ་སྐྱོང་ལ་ - ཐིམ་ཕུག་ དང་ སྤུ་ན་ཁ། ཆེ་ལེ་ལ་ - སྤ་རོ་ དང་ ཧཱ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'པེ་ལེ་ལ་ ཨིན།', true, 1), ('B', 'ཐ་རུམ་ལ་ ཨིན།', false, 2), ('C', 'ཆེ་ལེ་ལ་ ཨིན།', false, 3), ('D', 'རྡོ་སྐྱོང་ལ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཛམ་གླིང་ སྤྱི་ཚོགས་ ཀྱི་ ཤེས་རིག་ ཚན་རིག་ དང་ ལམ་སྲོལ་ ཚོགས་པ་ (UNESCO) གི་ ཡིག་ཚང་ ལྟེ་བ་ ...', null, 'UNESCO གི་ ཡིག་ཚང་ ལྟེ་བ་ ཕ་རཱན་སི་ གི་ པེ་རིས་ ལུ་ ཡོད། (unesco.org)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནིའུ་ཡོཀ་ ལུ་ ཡོད།', false, 1), ('B', 'ལཎ་ཌཎ་ ལུ་ ཡོད།', false, 2), ('C', 'པེ་རིས་ ལུ་ ཡོད།', true, 3), ('D', 'ཇི་ནི་བ་ ལུ་ ཡོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནེ་པཱལ་ རྒྱལ་ཁབ་ ཀྱི་ རྒྱལ་ས་ ...', null, 'ནེ་པཱལ་ གི་ རྒྱལ་ས་ ཀཱཋ་མཎྜུ། དྷཱ་ཀ - བྷང་ལ་དེཤ། ཀོ་ལོམ་བོ - ཤྲི་ལངྐ། མཱ་ལེ - མཱལ་དིབས།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཱ་ལེ་ ཨིན།', false, 1), ('B', 'ཀཱཋ་མཎྜུ་ ཨིན།', true, 2), ('C', 'དྷཱ་ཀ་ ཨིན།', false, 3), ('D', 'ཀོ་ལོམ་བོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "འགྱོ" ཟེར་ བའི་ བྱ་ཚིག་ གི་ ཞེ་ས་ འདི་ ...', null, 'འགྱོ་ གི་ ཞེ་ས་ འབྱོན་ (DDC p.159; ཕེབས་ ཟེར་ཡང་ སླབ)། བཞུགས - སྡོད། གསོལ - ཟ། གསུང - སླབ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཞུགས་ ཨིན།', false, 1), ('B', 'གསུང་ ཨིན།', false, 2), ('C', 'གསོལ་ ཨིན།', false, 3), ('D', 'འབྱོན་ ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
commit;

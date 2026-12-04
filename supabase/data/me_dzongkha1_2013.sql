-- ME Paper I (Dzongkha category): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཀ༽ ཆོས་ལྡན་གྱི་རྒྱལ་ཁབ་འདི་ རང་མགོ་རང་འདྲོངས་བཟོ་ནིའི་དོན་ལུ་ ཕགཔ་དང་ ཉ་ གསོ་སྐྱོང་འབད་ནི་ཚུ་ གོང་འཕེལ་གཏང་དགོཔ་འདུག ། ཟེར་བའི་དོན་ཚན་གྱི་ཐོག་ལས་ དགག་སྒྲུབ་ཀྱི་བསམ་འཆར་ བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་ ནང་པའི་ ཆོས་ལྡན་ རྒྱལ་ཁབ་ ཨིན་རུང་ ཤ་ དང་ ཉ་ ཕྱི་རྒྱལ་ ལས་ ནང་འདྲེན་ འབདཝ་ཨིན། རང་མགོ་རང་འདྲོངས་ ཀྱི་ དོན་ལུ་ ཕགཔ་ དང་ ཉ་ གསོ་སྐྱོང་ གོང་འཕེལ་ གཏང་དགོ་ག་ མི་དགོ་ག།
རྒྱབ་སྐྱོར་ (སྒྲུབ): ༡. ནང་འདྲེན་ ཉུང་སུ་ འགྱོཝ་ད་ རྒྱལ་ཁབ་ ཀྱི་ དངུལ་ ཕྱིར་ མ་ཐོན། ༢. ཞིང་བདག་ དང་ ན་གཞོན་ ལུ་ འབབ་ཁུངས་ དང་ ལཱ་གཡོག། ༣. ཟས་ ཉེན་སྲུང་ - བཅའ་སྒྲིག་ ཅན་ གྱི་ གཙང་སྦྲ་ ཅན་ གྱི་ ཤ།
རྒྱབ་འགལ་ (དགག): ༡. སེམས་ཅན་ གསོད་ནི་ ནང་པའི་ ཆོས་ དང་ རྒྱལ་ཁབ་ ཀྱི་ ལམ་སྲོལ་ ལུ་ འགལ། ༢. ཤ་ ཟ་ནི་ ཡར་སེང་ འགྱོ། ༣. ཐབས་ལམ་ གཞན་ - ཞོ་ མར་ དང་ ཚོད་བསྲེ་ ཐོན་སྐྱེད་ ཡར་དྲག།
མཇུག་བསྡུ: རང་ གི་ བསམ་འཆར་ (དཔེར་ན་ ཆོས་ དང་ འཚོ་བ་ གཉིས་ ཆ་སྙོམས་ - སྒོ་ནོར་ ཞོ་ མར་ ཡར་དྲག་ གཏང་སྟེ་ ཤ་ ཉུང་སུ་ ཟ་ནི) ཁུངས་ དང་བཅས་ བཀོད།', null, '[{"point": "རྒྱབ་སྐྱོར་ གྱི་ ཁུངས་: ཤ་ དང་ ཉ་ ཕྱི་རྒྱལ་ ལས་ ནང་འདྲེན་ ལུ་ དངུལ་ ཕྱིར་ཐོན (rupee outflow)། ཞིང་བདག་ ལུ་ འབབ་ཁུངས། ན་གཞོན་ ལུ་ ལཱ་གཡོག། ཟས་ཀྱི་ ཉེན་སྲུང་ དང་ བཅའ་སྒྲིག་ ཅན་ གྱི་ གཙང་སྦྲ།", "marks": 6}, {"point": "རྒྱབ་འགལ་ / ཆོས་ ཀྱི་ ཁ་ཐུག་: སེམས་ཅན་ གསོད་ནི་ ནང་པའི་ ཆོས་ ལུ་ འགལ། ཚེ་ཐར། ཤ་ ཉུང་སུ་ ཟ་ནི་ དང་ ཚོད་བསྲེ་ ཐོན་སྐྱེད། ཐབས་ལམ་ བར་ལམ་ (ཞོ་ མར་ སྒོང་ ཚོད་བསྲེ) - མཇུག་ལུ་ རང་ གི་ བསམ་འཆར་ ཁུངས་ དང་བཅས།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ བུ་མཁས་རུང་ ཕ་མའི་བསླབ་བྱ་དགོ། ཟེར་བའི་དཔྱེ་གཏམ་དང་། བུ་རང་གི་ཁོང་ལས་མ་ཤར་ན། །ཡུམ་ཨ་མའི་སྐོར་གཏམ་དོན་མེད་ཨིན།། ཟེར་བའི་ དཔྱེ་གཏམ་གཉིས་ འགལ་བ་མེད་པར་བསྒྲུབ་པའི་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: དཔྱེ་གཏམ་ གཉིས་ མཐོང་ཚོད་ ལུ་ འགལ་ བཟུམ་ འདུག་ རུང་ དོན་ ལུ་ ཕན་ཚུན་ ཁ་སྐོང་ ཨིན།
དཔྱེ་གཏམ་ དང་པ: བུ་ ཤེས་ཡོན་ ཅན་ ཨིན་ རུང་ ཕ་མ་ ལུ་ མི་ཚེ་ གི་ ཉམས་མྱོང་ ཡོདཔ་ལས་ ཁོང་ གི་ བསླབ་བྱ་ དགོ།
དཔྱེ་གཏམ་ གཉིས་པ: ཕ་མ་ གིས་ ག་ཅི་ སླབ་ རུང་ བུ་ རང་ གི་ སེམས་ ནང་ ལས་ ཤར་ཏེ་ ལག་ལེན་ མ་འཐབ་ པ་ཅིན་ དོན་ མེད།
འགལ་བ་ མེདཔ: ཕ་མའི་ བསླབ་བྱ་ ས་བོན་ དང་ འདྲཝ། བུ་ གི་ སེམས་ ས་ཞིང་ དང་ འདྲཝ། གཉིས་ཆ་ མ་འཛོམས་ པར་ འབྲས་བུ་ མི་འབྱུང། དེ་འབདཝ་ལས་ ཕ་མ་ གིས་ བསླབ་བྱ་ བྱིན་ནི། བུ་ གིས་ གུས་ཞབས་ དང་ བཅས་ ཉན་ཏེ་ རང་ གི་ བློ་ ནང་ བཞག་ ནི།
མཇུག་བསྡུ: དཔྱེ་གཏམ་ གཉིས་ ཀྱིས་ བསླབ་བྱ་ དང་ རང་ གི་ བརྩོན་འགྲུས་ གཉིས་ཆ་ དགོཔ་ སྟོནམ་ཨིན།', null, '[{"point": "དཔྱེ་གཏམ་ གཉིས་ ཀྱི་ དོན་: ༡. བུ་ མཁས་ རུང་ ཕ་མའི་ ཉམས་མྱོང་ ལྡན་པའི་ བསླབ་བྱ་ དགོ། ༢. བུ་ རང་ གི་ སེམས་ ནང་ ལས་ མ་ཤར་བ་ཅིན་ ཕ་མའི་ བསླབ་བྱ་ ག་ཅི་ སླབ་ རུང་ དོན་ མེད།", "marks": 6}, {"point": "འགལ་བ་ མེདཔ་ བསྒྲུབ་ཐངས་: བསླབ་བྱ་ (ཕྱི་རྐྱེན) དང་ རང་ གི་ བློ་ ཁ་ ཕྱོགས་ (ནང་རྒྱུ) གཉིས་ཆ་ དགོ - ཕ་མ་ གིས་ སླབ་ བུ་ གིས་ ཉན་ཏེ་ ཤེས་རྟོགས། དཔེ་ (ས་བོན་ དང་ ས་ཞིང)", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ ཁྱོད་མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ དབང་རྒྱལ་ ཨིནམ་བཟོ་སྟེ་ ཁྱོད་རའི་ཕམ་གཉིས་ལུ་ འཕྲལ་རང་ ཁྱོད་ ཞི་གཡོག་གི་ཆོས་རྒྱུགས་ ཕུལ་ནི་ཨིནམ་ལས་ དེ་གི་དོན་ལུ་ གཡུས་ཁའི་ལྷ་ཁང་དགོན་སྡེ་ཚུ་ནང་ སྙན་དར་དང་གསེར་སྐྱེམས་ཚུ་ ཕུལ་གནང་ཟེར་བའི་ གཏང་ཡིག་ཅིག་བྲིས། གཏང་ཡིག་ནང་ལུ་ ཁྱོད་རའི་ཆོས་རྒྱུགས་ཀྱི་ཚེས་གྲངས་དང་ ཆོས་རྒྱུགས་ག་དེ་ཅིག་ཕུལ་དགོཔ་ཨིན་ན། ཆོས་རྒྱུགས་ག་ཏེ་ལུ་ཕུལཝ་ཨིན་ན། ཆོས་རྒྱུགས་ཕུལ་ཐངས་དང་། སྨོན་ལམ་བཏབ་སྟེ་ བཙུགས་ཡོད་པའི་ སྙན་དར་ཚུ་གི་སྐོར་ལས་ཡང་ ཚུད་དགོ་པའི་ཁར་ སྔར་སྲོལ་གྱི་ལམ་ལུགས་ཀྱི་ གཏང་ཡིག་འབྲི་ཐངས་ ཁྱད་ཆོས་ཚུ་ ཚངམ་འབད་འབྲི་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
བཀའ་དྲིན་ ཟླ་མེད་ ཕ་ཡུལ་ ...... གཡུས་ ལུ་ བཞུགས་པའི་ གཅེས་པའི་ ཕམ་ གཉིས་ མཆོག་ ལུ།
ཕམ་ གཉིས་ སྐུ་ཁམས་ བཟང་ ཡོད་ག། ང་ ཐིམ་ཕུག་ ལུ་ བདེ་ཏོག་ཏོ་ སྡོད་ཡོད།
བར་དོན: ང་གིས་ སྤྱི་ཟླ་ ...... པའི་ ཚེས་ ...... ལས་ འགོ་བཙུགས་ཏེ་ རྒྱལ་གཞུང་ ཞི་གཡོག་ ལྷན་ཚོགས་ ཀྱི་ ཞི་གཡོག་ ཆོས་རྒྱུགས་ ཕུལ་ནི་ ཨིན། ཆོས་རྒྱུགས་ ཡོངས་བསྡོམས་ གསུམ་ (Paper I, II, III) ཕུལ་དགོ། ཐིམ་ཕུག་ གི་ ཡིག་རྒྱུགས་ ལྟེ་བ་ ནང་ ཉིནམ་ རེ་ལུ་ ཆུ་ཚོད་ གསུམ་ རེ་ ལན་ཤོག་ ནང་ འབྲི་ནི་ ཨིན། ཕམ་ གཉིས་ཀྱིས་ གཡུས་ཁའི་ ལྷ་ཁང་ དང་ དགོན་སྡེ་ ཚུ་ནང་ སྙན་དར་ དང་ གསེར་སྐྱེམས་ ཕུལ་ཏེ་ ང་ ཆོས་རྒྱུགས་ ནང་ ལེགས་ཤོམ་ སྦེ་ མཐར་འཁྱོལ་ཚུགས་པ་ སྨོན་ལམ་ བཏབ་ གནང། ང་གིས་ ཡང་ ས་སྒང་ ལུ་ ཀླུང་རྟ་ དང་ སྨོན་ལམ་ བཏབ་སྟེ་ སྙན་དར་ བཙུགས་ཡོད།
མཇུག་ཚིག: ཕམ་ གཉིས་ སྐུ་ཚེ་ རིང་ སྟེ་ བཞུགས་ ཟེར་ སྨོན་ལམ་ ཞུ།
བུ་ དབང་རྒྱལ། ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ གཏང་ཡིག་ གི་ ཁྱད་ཆོས་: མགོ་ཡིག། ཞེ་ས་ ཅན་ གྱི་ ཁ་བྱང་ (ཕམ་ གཉིས་ ལུ) སྐུ་ཁམས་ དྲིས་ནི། བར་དོན། མཇུག་ཚིག་ སྨོན་ལམ། ཟླ་ཚེས་ དང་ བུ་ དབང་རྒྱལ།", "marks": 5}, {"point": "ཆོས་རྒྱུགས་ ཀྱི་ ཁ་གསལ་: ཚེས་གྲངས། ཆོས་རྒྱུགས་ ག་དེམ་ཅིག (Paper I, II, III) ས་གནས་ (ཡིག་རྒྱུགས་ ལྟེ་བ) ཕུལ་ཐངས་ (ལན་ཤོག། ཆུ་ཚོད ༣) སྙན་དར་ དང་ གསེར་སྐྱེམས་ ཞུ་ནི་ ལྷ་ཁང་ དགོན་སྡེ་ ཚུ་ནང་ / ཀླུང་རྟ།", "marks": 6}, {"point": "ཞེ་ས་ དང་ ཡིག་སྦྱོར་ ཚད་ལྡན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ དབང་རྒྱལ་ ཨིནམ་བཟོ་སྟེ་ ཁྱོད་ཀྱིས་ ཞི་གཡོག་གི་ཆོས་རྒྱུགས་ནང་ལས་ དྲག་ཤོས་ ༣ གྱི་གྲལ་ཁར་ མཐར་འཁྱོལ་ཏེ་ཡོད་པའི་སྐོར་ལས་ ཁྱོད་རའི་ སློབ་གྲྭའི་ སློབ་དཔོན་དང་ ཆ་རོགས་ཚུ་ལུ་ བཀའ་དྲིན་དགའ་ཚོར་གྱི་ གནས་ཚུལ་བཙུགས་ཏེ་ གཏང་ཡིག་ཅིག་བྲིས། གཏང་ཡིག་ནང་ལུ་ ཁྱོད་ཀྱིས་སྐུགས་ཚད་ག་དེ་ཅིག་ཐོབ་ཅི་ག་དང་། ཁྱོད་སློབ་གྲྭ་ནང་ལུ་ སྡོད་པའི་སྐབས་ལུ་ སློབ་སྦྱོང་འབད་མི་ཚུ་གི ཕན་ཐོགས་ཡོད་ལུགས་དང་ གཞན་ཡང་ སློབ་དཔོན་དང་ ཆ་རོགས་ སློབ་གྲྭའི་ཁོངས་ལས་ ག་དེ་འབད་རང་ རྒྱབ་སྐྱོར་འབད་ཡི་ག་ཚུ་ བཀོད་དེ་ བཀའ་དྲིན་ལེགས་སོའི་ཚིག་ཚུ་ ཚུདཔ་འབད་བཀོད་དེ་ ད་རེས་ནངས་པའི་ལམ་ལུགས་ཀྱི་ཐོག་ལས་འབྲི་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
དབང་རྒྱལ། (ཁ་བྱང་ ......) ཟླ་ཚེས: ......
སློབ་དཔོན་ མཆོག་ དང་ ཆ་རོགས་ ཚུ། ...... མཐོ་རིམ་ སློབ་གྲྭ།
དོན་ཚན: ཞི་གཡོག་ ཆོས་རྒྱུགས་ ནང་ མཐར་འཁྱོལ་ མི་ ལུ་ བཀའ་དྲིན་ དགའ་ཚོར་ ཞུ་བ།
ཁ་གསལ: ང་ ཞི་གཡོག་ ཆོས་རྒྱུགས་ ནང་ ལས་ དྲག་ཤོས་ ༣ གི་ གྲལ་ཁར་ སྐུགས་ ...... ཐོབ་སྟེ་ མཐར་འཁྱོལ་ ཡོདཔ་ ཞུ་ནི་ ལུ་ དགའ་ཚོར་ ཆེཝ་ཨིན། སློབ་གྲྭ་ ནང་ སྡོད་པའི་ སྐབས་ སློབ་སྦྱོང་ འབད་མི་ - རྫོང་ཁའི་ བརྡ་སྤྲོད། འབྲི་རྩོམ། ལོ་རྒྱུས་ དང་ ཤེས་བྱ་ སྤྱིར་བཏང་ - ཚུ་ ཆོས་རྒྱུགས་ ནང་ ལུ་ ཕན་ཐོགས་ སྦོམ་ ཡོད། སློབ་དཔོན་ ཚུ་གིས་ དུས་ཚོད་ ལས་ ལྷག་པར་ ཁྲིད་ གནང་ཡི། ཆ་རོགས་ ཚུ་གིས་ དཔེ་དེབ་ དང་ ཟིན་བྲིས་ བགོ་བཤའ་ རྐྱབ་སྟེ་ མཉམ་སྦྱོང་ འབད་ཡི།
མཇུག་ཚིག: ཁྱེད་ཚུ་ ག་ར་ ལུ་ བཀའ་དྲིན་ ལེགས་སོ་ ཞུ། ལཱ་ ལེགས་ཤོམ་ སྦེ་ འབད་ཞིནམ་ལས་ དྲིན་ལན་ འཇལ་ནི།
དབང་རྒྱལ། (མཚན་རྟགས)', null, '[{"point": "ད་རེས་ནངས་པའི་ གཏང་ཡིག་ གི་ བཀོད་རྣམ་: ཡིག་སྐུར་མི་ གི་ ཁ་བྱང་ ཟླ་ཚེས། ཡིག་འབྱོར་མི་ (སློབ་དཔོན་ དང་ ཆ་རོགས་ ཚུ) དོན་ཚན། ཁ་གསལ། མཇུག་ཚིག་ མིང་ དང་ མཚན་རྟགས།", "marks": 5}, {"point": "གནས་ཚུལ་: དྲག་ཤོས་ ༣ ནང་ མཐར་འཁྱོལ། སྐུགས་ཚད་ (དཔེ། ༧༥%) སློབ་སྦྱོང་ གི་ ཕན་ཐོགས་ (རྫོང་ཁ། ཤེས་ཡོན་ སྤྱིར་བཏང) སློབ་དཔོན་ དང་ ཆ་རོགས་ ཀྱི་ རྒྱབ་སྐྱོར་ (ཆོས་རྒྱུགས་ གྲ་སྒྲིག། དཔེ་དེབ། སྤྲོ་བ)", "marks": 6}, {"point": "བཀའ་དྲིན་ དགའ་ཚོར་ གྱི་ ཚིག་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

ཞབས་དྲུང་རིན་པོ་ཆེ་ གདན་ས་ལྕགས་རི་ལས་ དགེ་འདུན་འདུས་པའི་སྡེ་དང་བཅསཔ་འབད་ ཐེད་ཀྱི་ལུང་ཕྱོགས་ཚུ་ནང་ ཞབས་བསྐོར་ལུ་བྱོན་ནུག། འདི་བསྒང་ གནད་དོན་གཙོ་བོ་རང་ གཅིག་ ལྷོ་འབྲུག་པ་བཀའ་བརྒྱུད་པའི་བསྟན་པའི་རྩ་བ་ བཙུགས་སའི་གནས་གཞི་ ག་ཏེ་བཏབ་པ་ཅིན་ དྲག་ག་ ས་དཔྱད་གཟིགས་ནི་གི་དོན་ལུ་ཨིན་མས།

གཟིགས་བསྐོར་དེ་ དང་པ་རང་ འཛམ་གླིང་རི་ར་ལས་འབད་ དགོན་ཁ་སད་ ཁ་ཐུག་བྱོན་ཏེ་ གུ་རུའི་སྒྲུབ་གནས་ དགོན་ཚེ་ཕུག་ལུ་ ཆིབས་བསྒྱུར་གནངམ་ད་ དེ་བསྒང་ དགོན་ཚེ་ཕུག་གི་གནས་དང་ ས་ཁོངས་ཚུ་ ག་ར་ཤངས་པའི་བརྒྱུད་འཛིན་པ་ཚུ་གིས་ དབང་འོག་ལུ་ ཡོདཔ་ཨིན་མས། དགོན་མང་འདུས་ཁའི་ བླ་མ་ཤངས་པའི་བརྒྱུད་འཛིན་པ་ཚུ་ ཧེ་མ་ ཞབས་དྲུང་ བོད་ལས་བྱོནམ་ད་ དགོན་ལས་མར་ སྤུ་ན་ཁ་ལུ་ བལྟ་སྟེ་འབྱོན་ནི་ལུ་ བཀག་དམ་རྐྱབ་མིའི་གྲངས་སུ་ཡོད་ནི་འདི་གིས་ རང་སྐྱོན་རང་གིས་རིག་སྟེ་ ཞབས་དྲུང་རིན་པོ་ཆེ་ ཚེ་ཕུག་ལུ་བལྟ་སྟེ་བྱོནམ་ད་ ཁོང་ཆ་ཁྱབ་ རང་གི་དགོན་གནས་ཁར་ བཞུགས་མ་ཚུགས་པར་ གཡུས་ཐོན་ཏེ་ སོང་ཚར་བའི་ཤུལ་ལུ་ ཞབས་དྲུང་རིན་པོ་ཆེ་བྱོན་ཏེ་ བཞུགས་ནུག །

......

དེ་ལས་ ཞབས་དྲུང་རིན་པོ་ཆེ་ རིམ་པ་བཞིན་དུ་ ཆུ་སྦུགས་དང་ ཤེལ་རྔ་ གླིང་མུ་ཁ་ཚུ་ནང་ བྱོན་ཏེ་ ས་དཔྱད་གཟིགས་བཞིན་དུ་ དབང་ཡོན་འབུལ་བ་བཞེས་ནིའི་ མཛད་པ་ཚུ་ རིམ་པ་བཞིན་དུ་སྐྱོང་སྟེ་ སྤུ་ན་ཁར་ཕེབསཔ་ད་ སྔོན་ ཞབས་དྲུང་རིན་པོ་ཆེ་ ཁོ་རའི་ སྐུ་ཚེ་སྔ་མ་ རྒྱལ་དབང་རྗེ་འབད་བཞུགསཔ་ད་གི་ རྩ་བའི་བླ་མ་ པཎ་ཆེན་ནགས་ཀྱི་རིན་ཆེན་གྱིས་ བཞེངས་གནང་བའི་ པུ་ཎ་ལྷ་ཁང་ ད་རེས་ རྫོང་ཆུང་ནང་ ཟེར་མི་དེ་ནང་ བཞུགས་སྒར་ཕབ་སྟེ་ བཞུགས་ནུག །

ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ གདན་ས་ཆགས་ནིའི་ལུང་བསྟན་དེ་ རྡོ་རྗེ་གླིང་པའི་གཏེར་ལུང་ལས། ཆུ་གཉིས་བར་དུ་འབྲུག་པའི་སྲོག་རྫོང་འཆའ། ། ཟེར་བའི་ལུང་བསྟན་དུས་ལུ་བབས་ཏེ་ ཕོ་ཆུ་དང་ མོ་ཆུ་ཐབས་ཤེས་གཉིས་འཛོམས་ཀྱི་དཀྱིལ་ ད་རེས་ སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ ཆགས་སའི་ ས་གནས་དེ་ གུ་རུ་རིན་པོ་ཆེ་གིས། རི་བོ་གླང་ཆེན་འགྱིང་འདྲའི་སྣ་སྟེང་ན། །སྐྱེས་བུ་རྣམ་རྒྱལ་བྱ་བའི་མཚན་ཅན་བྱོན། ། ཟེར་ གསུངས་གནང་མི་དང་མཐུན་པར་ བྱི་ལི་སྒང་གི་ རི་བརྒྱུད་ཀྱི་མགུ་ བོད་རྭ་ལུང་ལས་ བར་མ་ཆད་པའི་ རི་མཇུག་ གླང་པོ་ཆེ་ སྣ་ཞགས་རྐྱང་པ་ལྟ་བུ་དེ་ནང་ འཕགས་པ་སྤྱན་རས་གཟིགས་ རང་བྱོན་ ཁརྶ་པ་ཎི་ བཞུགས་སའི་འཕགས་པའི་ཞིང་ཁམས། ཆོས་སྐྱོང་ཡེ་ཤེས་མགོན་པོ་ ལྕམ་དྲལ་འཁོར་དང་བཅས་པའི་ གནས་གཞི་ཆོས་ཀྱི་རྫོང་ དགེ་འདུན་འདུས་པའི་ཀུན་དགའ་ར་བ་ ལུགས་གཉིས་འཁོར་ལོ་བསྒྱུར་བའི་རྒྱལ་ས་ དཔལ་བདེ་མཆོག་འཁོར་ལོ་སྡོམ་པའི་ཕོ་བྲང་དེ་ གདན་ས་ སྤུངས་ཐང་ཁ་ལུ་ ཆགས་ནིའི་ཐུགས་ཐག་བཅད་གནང་ནུག།

དེ་བསྒང་ རྫོང་བཞེངས་མི་ བཟོ་བོ་ཅིག་ ག་དྲག་ག་ཟེར་ ཐུགས་བཞེད་གནང་བཞུགསཔ་ད་ སྤུ་ན་ཁ་ བ་ལིང་ཁ་ལས་ བཟོ་བོ་བ་ལིང་པ་ཟེར་ ག་བ་ཡང་ དྲག་མི་ཅིག་ཡོད་ཟེར་ གསན་ཆིཝ་ལས་ དེ་འབོ་པར་བཏང་སྟེ་ ཕྱག་དབང་བཅརཝ་ད་ ཕྱག་མཇལ་ ཨོམ་ ཟོ་གང་དང་ སྦྱི་ ལག་ཅུང་གང་ ཕུལཝ་ལས་ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ བསྟན་པ་ཨོམ་མའི་ཞོ་འདེ་ ཆགས་ དགེ་འདུན་འདུས་པའི་སྡེ་ སྦྱི་འདེ་ གོང་འཕེལ་འོང་ནི་གི་ རྟེན་འབྲེལ་བཟང་ཡི་ཟེར་ གསུངས་ཏེ་ ག་ཅི་འདེ་ ཐུགས་མཉེས་ནུག།

བཟོ་བོ་དེ་ ནུབམོ་གསུམ་ སྐུ་མདུན་ལུ་ ཉལ་བཅུག་ཞིན་ན་ ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ དགོངས་པ་གིས་ བྱིན་གྱིས་བརླབས་ཏེ་ སྤུ་ན་ཁ་རྫོང་གི་ལུང་བསྟན་ གཉིད་ལམ་བསྒུག་བཅུག་ནུག ། བཟོ་བོ་ བ་ལིང་པ་གིས་ ནུབ་གཉིས་པ་ལུ་ གདན་ས་ རྭ་ལུང་ལུ་ལྷོད་དེ་ དེ་ནང་གི་ གཙུག་ལག་ཁང་གི་བཀོད་པ་ག་ར་ བློ་ལུ་ཚུད། ནུབ་གསུམ་པ་ལུ་ ཟངས་མདོག་དཔལ་རིར་ལྷོད་དེ་ ཕོ་བྲང་བཀྲ་ཤིས་སྒོ་མང་གི་ བཀོད་པ་ག་ར་ བློ་ལུ་ཚུད་དེ་ དེའི་ནངས་པ་དྲོ་པ་ ཁོའི་གཉིད་ལམ་ནང་ མཐོང་མི་ཚུ་ ག་ར་ ཞབས་དྲུང་རིན་པོ་ཆེ་ལུ་ཞུ་སྟེ་ འབདཝ་ད་ ཞབས་དྲུང་རིན་པོ་ཆེའི་ཞབས་ལས་ ངེའི་སྤུ་ན་ཁའི་གདན་ས་དེ་ རྭ་ལུང་དང་འདྲ་བར་བཞེངས་དགོ་ཟེར་ གསུངས་གནང་སྟེ་ སྦུགས་ལུ་དབུ་རྩེ་དང་ དགེ་འདུན་པའི་འདུ་ཁང་ ཟུར་བཞིར་ལྕོག་བཞི་དང་ ཕྱོགས་བཞིའི་ཤག་སྐོར། སྒོ་ཁང་དང་བཅས་པ་ འཁོར་ས་རིམ་པ་གསུམ་འབད་ བཞེངས་ནི་གི་ འཆར་གཞི་བཏིངས་ཏེ་ སྤྱི་ལོ་ ༡༦༣༧ གནམ་ལོ་ མེ་གླང་ ཟླ་ ༨ པའི་ཚེས་ ༨ ཀྱི་ཉིན་མར་ འགྱམ་བཙུགས་ཏེ་ བཞེངས་ནི་ འགོ་བཙུགས་གནང་ནུག །

[ཡིག་རྒྱུགས་ཀྱི་འབྱུང་ཁུངས། དཔལ་ལྡན་འབྲུག་པ་རིན་པོ་ཆེ་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱི་རྣམ་ཐར། རྩོམ་སྒྲིག་པ་ དྲག་ཤོས་ སངས་རྒྱས་རྡོ་རྗེ།]

༡༽ བཟོ་བོ་ བ་ལིང་པ་གིས་ ཕྱག་མཇལ་ ག་ཅི་རང་ཕུལ་ནུག? ཞབས་དྲུང་རིན་པོ་ཆེ་གིས་ རྟེན་འབྲེལ་ག་ཅི་རང་ འབྱུང་ནི་གི་ ལུང་བསྟན་གཟིགས་ནུག་གོ? (སྐུགས་ ༣)', 'བཟོ་བོ་ བ་ལིང་པ་ གིས་ ཨོམ་ ཟོ་གང་ ཅིག་ དང་ སྦྱི་ ལག་ཅུང་གང་ ཕུལ་ནུག། ཞབས་དྲུང་ གིས་ བསྟན་པ་ ཨོམ་མའི་ ཞོ་ བཟུམ་ ཆགས་ཏེ་ དར་ནི་ དང་ དགེ་འདུན་ འདུས་པའི་ སྡེ་ སྦྱི་ བཟུམ་ གོང་འཕེལ་ འོང་ནི་ གི་ རྟེན་འབྲེལ་ བཟང་པོ་ གཟིགས་ནུག།', null, '[{"point": "ཕྱག་མཇལ་ - ཨོམ་ ཟོ་གང་ དང་ སྦྱི་ ལག་ཅུང་གང་ ཕུལ།", "marks": 1}, {"point": "རྟེན་འབྲེལ་: བསྟན་པ་ ཨོམ་མའི་ ཞོ་ བཟུམ་ ཆགས་ཏེ་ དར་ནི། དགེ་འདུན་ གྱི་ སྡེ་ སྦྱི་ བཟུམ་ གོང་འཕེལ་ འོང་ནི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2013b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ རྒྱལ་དབང་རྗེ་གི་ སྤྲུལ་པ་ག་ཨིན་པས་གོ? དེ་ལས་ བཟོ་བོ་ བ་ལིང་པ་ ཟེར་ མིང་ ག་ཅི་ལས་བརྟེན་ཏེ་ བཏགས་བཏགསཔ་ བཟུམ་ཅིག་འདུག་གོ? (སྐུགས་ ༣)', 'ཞབས་དྲུང་ རིན་པོ་ཆེ་ ཁོ་ར་ རྒྱལ་དབང་རྗེ་ གི་ སྤྲུལ་པ་ ཨིན་ (ཡིག་ཚང་ ནང་ ''ཁོ་རའི་ སྐུ་ཚེ་ སྔ་མ་ རྒྱལ་དབང་རྗེ་'' ཟེར་ ཡོད)། བཟོ་བོ་ འདི་ སྤུ་ན་ཁ་ བ་ལིང་ཁ་ ལས་ ཨིནམ་ལས་ བ་ལིང་པ་ ཟེར་ བཏགས་ཡོདཔ་ བཟུམ་ འདུག།', null, '[{"point": "རྒྱལ་དབང་རྗེ་ (ཀུན་དགའ་དཔལ་འབྱོར) གི་ སྤྲུལ་པ་ - ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ ཨིན།", "marks": 1}, {"point": "སྤུ་ན་ཁ་ བ་ལིང་ཁ་ ལས་ ཨིནམ་ལས་ བ་ལིང་པ་ ཟེར་ མིང་ བཏགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2013b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ གདན་ས་ སྤུངས་ཐང་ཁ་ལུ་ ག་ཅི་ ཆགས་ནིའི་ཐུགས་ཐག་བཅད་གནང་ནུག? (སྐུགས་ ༣)', 'སྤུངས་ཐང་ཁ་ ལུ་ ཆོས་ཀྱི་ རྫོང་། དགེ་འདུན་ འདུས་པའི་ ཀུན་དགའ་ར་བ། ལུགས་གཉིས་ འཁོར་ལོ་ བསྒྱུར་བའི་ རྒྱལ་ས། དཔལ་ བདེ་མཆོག་ འཁོར་ལོ་ སྡོམ་པའི་ ཕོ་བྲང་ - སྤུངས་ཐང་ བདེ་བ་ཆེན་པོའི་ ཕོ་བྲང་ (རྫོང) ཆགས་ནི་ གི་ ཐུགས་ཐག་ བཅད་ནུག།', null, '[{"point": "གདན་ས་ སྤུངས་ཐང་ བདེ་བ་ཆེན་པོའི་ ཕོ་བྲང་ (རྫོང) ཆགས་ནི།", "marks": 2}, {"point": "ཁྱད་ཆོས་ ཅིག་ གཉིས་ - ཆོས་ཀྱི་ རྫོང། དགེ་འདུན་ གྱི་ ཀུན་དགའ་ར་བ། ལུགས་གཉིས་ ཀྱི་ རྒྱལ་ས། བདེ་མཆོག་ གི་ ཕོ་བྲང།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2013b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ཞབས་དྲུང་རིན་པོ་ཆེ་ ཚེ་ཕུག་ལུ་བལྟ་སྟེ་བྱོནམ་ད་ དགོན་མང་འདུས་ཁའི་ བླ་མ་ཤངས་པའི་བརྒྱུད་འཛིན་པ་ཚུ་ ཁོང་རང་གི་ དགོན་གནས་ཁར་ མ་བཞུགས་པར་ ག་ཅི་འབད་ གཡུས་ཐོན་ཏེ་འགྱོ་འགྱོཝ་ཨིན་པས? (སྐུགས་ ༣)', 'ཁོང་ཚུ་ ཧེ་མ་ ཞབས་དྲུང་ བོད་ ལས་ བྱོནམ་ད་ སྤུ་ན་ཁ་ ལུ་ འབྱོན་ནི་ ལུ་ བཀག་དམ་ རྐྱབ་མི་ གི་ གྲངས་ སུ་ ཡོདཔ་ལས་ རང་ སྐྱོན་ རང་གིས་ རིག་སྟེ་ དགོན་གནས་ ཁར་ སྡོད་ མ་ཚུགས་པར་ གཡུས་ ཐོན་ སོང་ནུག།', null, '[{"point": "ཧེ་མ་ ཞབས་དྲུང་ བོད་ ལས་ བྱོནམ་ད་ སྤུ་ན་ཁ་ ལུ་ འབྱོན་ནི་ ལུ་ བཀག་དམ་ རྐྱབ་མི་ ཚུ་ ཨིནམ་ལས།", "marks": 2}, {"point": "རང་ སྐྱོན་ རང་གིས་ རིག་སྟེ་ (བློ་ ཉེས་ ཏེ) གཡུས་ ཐོན་ སོང།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2013b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ རི་བོ་གླང་ཆེན་འགྱིང་འདྲའི་སྣ་སྟེང་ན། །སྐྱེས་བུ་རྣམ་རྒྱལ་ཞེས་བྱའི་མཚན་ཅན་བྱོན། ། ཟེར་བའི་ཚིག་གི་གོ་དོན་བྲིས། (སྐུགས་ ༣)', 'གླང་པོ་ཆེ་ གིས་ སྣ་ རྐྱང་ བཟུམ་ ཡོད་པའི་ རི་ གི་ སྣ་ ཁར་ (ཕོ་ཆུ་ མོ་ཆུ་ ཕྲད་སའི་ སྤུངས་ཐང) རྣམ་རྒྱལ་ ཟེར་ བའི་ མཚན་ ཅན་ གྱི་ སྐྱེས་བུ་ ཅིག་ བྱོན་འོང་ ཟེར་ བའི་ གུ་རུ་ གི་ ལུང་བསྟན་ - ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ བྱོན་ཏེ་ རྫོང་ བཞེངས་ནི་ ཨིན།', null, '[{"point": "རི་བོ་ གླང་ཆེན་ (གླང་པོ་ཆེ) བཟུམ་ ཡོད་པའི་ རི་ གི་ སྣ་ (མཇུག) - ཕོ་ཆུ་ མོ་ཆུ་ ཕྲད་ས་ སྤུངས་ཐང།", "marks": 1}, {"point": "སྐྱེས་བུ་ རྣམ་རྒྱལ་ - ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ བྱོན་ནི་ གི་ ལུང་བསྟན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2013b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ (ཀ) དོན་མཚམས་དང་ (ཁ) ཚིགས་བཅད་གཉིས་ རྫོང་ཁའི་ངག་གཤིས་ནང་ལུ་ སྐད་སྒྱུར་འབད། (ཀ་ སྐུགས་ ༡༠། ཁ་ སྐུགས་ ༡༠། ཡོངས་བསྡོམས་ སྐུགས་ ༢༠)

ཀ༽ ཞབས་དྲུང་རིན་པོ་ཆེ་ སྲིན་མོ་རྡོ་ཁར་ རྫོང་རྒྱབ་སྟེ་ བཞུགས་པའི་སྐབས་ སྤྱི་ལོ་ ༡༦༣༡ ལོར་ ཡུམ་ཁྲི་ལྕམ་ གོས་དཀར་སྒྲོལ་མ་ ཞུ་བ་ལས་ རྒྱལ་སྲས་རིན་པོ་ཆེ་འཁྲུངས་ཏེ་ མཚན་ངག་དབང་འཇམ་དཔལ་རྡོ་རྗེར་གསོལ། རིམ་གྱིས་བསྐྱེད་བསྲིངས་ཏེ་ སྐུ་ཡོན་གསན་སྦྱོངས་ལེགས་པར་མཛད་དེ་ མཁས་པའི་རྩེར་སོན་ཡང་ གྲིབ་རྐྱེན་གྱིས་ སྙུན་བཞེས་ཞིག་གིས་ རྒྱུན་དུ་མནར་བ་ལྟ་བུས་ ཆོས་སྲིད་ཀྱི་ འགན་བཞེས་མ་གནང་བར་ ཐུགས་དམ་ཁོ་ན་ མཛད་དེ་ བཞུགས་བཞིན་པ་ནས་ ཞིང་བརྗེ་བའི་ཚུལ་བསྟན། སྐུ་གདུང་ ད་ལྟ་སྤུངས་ཐང་དབུ་རྩེའི་ཕོ་བྲང་ནང་ བཞུགས་པ་ རྩེ་དམར་ཆེན་ཟེར་བ་དེ་ཡིན།
[ཡིག་རྒྱུགས་ཀྱི་འབྱུང་ཁུངས། འབྲུག་དཀར་པོ། འབྲི་མི་ སློབ་དཔོན་གནག་མདོག།]

ཁ༽ (ཚིགས་བཅད་ཚུ་གི་འགྲེལ་པ་ རྫོང་ཁའི་ནང་ལུ་ སྐད་སྒྱུར་འབད་དེ་བྲིས།)
༡. བློ་རིག་སྟོབས་དང་རྩལ་ཆེ་ཡང་། །དུས་ཀྱི་ཕོ་ཉས་དབང་མེད་འཆིང་། །ཆུ་ཆེན་རླབས་ཀྱི་གར་མཁན་མ། །དགུན་དུས་འཁྱགས་པའི་སྦུབས་སུ་ཚུད། །
༢. བློ་གྲོས་རྩལ་དང་མི་ལྡན་ན། །གོ་ས་མཐོ་ཡང་ཁྲེལ་བའི་གཞི། །ཤིང་ལས་བྱས་པའི་སེངྒེ་དེ། །འཇིགས་འཇིགས་འདྲ་ཡང་སྙིང་པོ་མེད། །
[ཡིག་རྒྱུགས་ཀྱི་འབྱུང་ཁུངས། ཆུ་དང་ཤིང་གི་བསྟན་བཅོས། འབྲི་མི། དཀོན་མཆོག་བསྟན་པའི་སྒྲོན་མེ།]', 'ལན་གྱི་དཔེ།
ཀ༽ ཞབས་དྲུང་ རིན་པོ་ཆེ་ སྲིན་མོ་རྡོ་ཁ་ ལུ་ རྫོང་ བཞེངས་ཏེ་ བཞུགས་པའི་ སྐབས་ སྤྱི་ལོ་ ༡༦༣༡ ལུ་ ཡུམ་ ཁྲི་ལྕམ་ གོས་དཀར་སྒྲོལ་མ་ ལས་ རྒྱལ་སྲས་ རིན་པོ་ཆེ་ འཁྲུངས་ཏེ་ མཚན་ ངག་དབང་འཇམ་དཔལ་རྡོ་རྗེ་ ཟེར་ གསོལ་ཡི། རིམ་གྱིས་ ཆེར་ བསྐྱེད་དེ་ སློབ་སྦྱོང་ ལེགས་ཤོམ་ མཛད་ཞིནམ་ལས་ མཁས་པ་ ཅིག་ ལུ་ གྱུར་ རུང་ གྲིབ་ ཀྱི་ རྐྱེན་ ལས་ ན་ཚ་ ཅིག་ གིས་ ཨ་རྟག་ར་ གནོད་ ཞིནམ་ལས་ ཆོས་སྲིད་ ཀྱི་ འགན་ མ་བཞེས་པར་ ཐུགས་དམ་ རྐྱངམ་ཅིག་ མཛད་དེ་ བཞུགས་བཞུགསཔ་ད་ སྐུ་ འདས་སོ་ནུག། སྐུ་གདུང་ ད་ལྟོ་ སྤུངས་ཐང་ དབུ་རྩེའི་ ཕོ་བྲང་ ནང་ བཞུགས་མི་ རྩེ་དམར་ཆེན་ ཟེར་མི་ དེ་ ཨིན།
ཁ༽ ༡. བློ་རིག་ དང་ སྟོབས་ཤུགས་ རྩལ་ ཆེ་ རུང་ དུས་ (འཆི་བདག) ཀྱི་ ཕོ་ཉ་ གིས་ ཟུང་ པ་ཅིན་ དབང་ མེདཔ་ འགྱོཝ་ཨིན། དཔེར་ན་ ཆུ་ཆེན་ གྱི་ རླབས་ གར་ འཆམ་ བཟུམ་ འགྱུ་ རུང་ དགུན་ཁ་ འཁྱགས་ཏེ་ སྦུབས་ ནང་ ཚུད་དེ་ སྡོདཔ་ཨིན།
༢. བློ་གྲོས་ དང་ རྩལ་ མེད་པ་ ཅིན་ གོ་གནས་ མཐོ་ རུང་ ངོ་ཚ་ བའི་ གཞི་ ཨིན། དཔེར་ན་ ཤིང་ ལས་ བཟོ་བའི་ སེངྒེ་ འཇིགས་སྣང་ ཅན་ བཟུམ་ མཐོང་ རུང་ ནང་ ན་ སྙིང་པོ་ (ནུས་པ) མེད།', null, '[{"point": "ཀ༽ དོན་ ཆ་ཚང་ (སྲིན་མོ་རྡོ་ཁ་ རྫོང། ༡༦༣༡ ཡུམ་ གོས་དཀར་སྒྲོལ་མ་ ལས་ རྒྱལ་སྲས་ འཇམ་དཔལ་རྡོ་རྗེ་ འཁྲུངས། སློབ་སྦྱོང་ མཁས་པ། སྙུན་ གྱིས་ འགན་ མ་བཞེས། ཐུགས་དམ། ཞིང་བརྗེ། སྐུ་གདུང་ སྤུངས་ཐང་ རྩེ་དམར་ཆེན)", "marks": 10}, {"point": "ཁ༽ ཚིགས་བཅད་ གཉིས་ ཀྱི་ དོན་ (༡. བློ་རིག་ ཡོད་ རུང་ འཆི་བ་ ལས་ མི་ཐར - ཆུ་ རླབས་ དགུན་ ཁར་ འཁྱགས། ༢. བློ་གྲོས་ མེད་པ་ ཅིན་ གོ་ས་ མཐོ་ རུང་ ངོ་ཚ - ཤིང་ གི་ སེངྒེ)", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ ཡིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF.", "Two parts (prose 10 + verses 10) merged into one item to follow the 2025 layout."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཐིམ་ཕུག་ ཚེས་བཅུ་འགོ་བཙུགས་གནང་མི་ག་སྨོ? (སྐུགས་ ༢)', 'འབྲུག་ སྡེ་སྲིད་ བཞི་པ་ རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ མཆོག་ གིས་ (དུས་རབས་ ༡༧ པ) འགོ་བཙུགས་ གནང་ཡི།', null, '[{"point": "འབྲུག་ སྡེ་སྲིད་ བཞི་པ་ རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ མཆོག་ གིས་ (དུས་རབས་ ༡༧ པ) འགོ་བཙུགས་ གནང་ཡི།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'K3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཐིམ་ཕུག་ ཀུན་གསལ་ཕོ་བྲང་ལུ་བཞེངས་པའི་བཞུགས་ཡོད་མི་ སྟོན་པའི་མཚན་བྲིས། (སྐུགས་ ༢)', 'སྟོན་པ་ རྡོ་རྗེ་གདན་མ་ (Buddha Dordenma) ཨིན།', null, '[{"point": "སྟོན་པ་ རྡོ་རྗེ་གདན་མ་ (Buddha Dordenma) ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'K6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལུགས་གཉིས་ཁྲིམས་ཀྱིས་མཛེས་པའི་ལྷོ་ཡི་ལྗོངས།། ཟེར་བའི་སྐབས་ ལུགས་གཉིས་ཁྲིམས་ཀྱི་དོན་འཛིན་བྲིས། (སྐུགས་ ༢)', 'ལུགས་གཉིས་ ཀྱི་ ཁྲིམས་ ཟེར་མི་ ཆོས་ཁྲིམས་ (ཆོས་ ཀྱི་ ཁྲིམས་ - དར་གྱི་ མདུད་པ་ བཟུམ་ འཇམ) དང་ རྒྱལ་ཁྲིམས་ (སྲིད་ ཀྱི་ ཁྲིམས་ - གསེར་ གྱི་ གཉའ་ཤིང་ བཟུམ་ ལྗིད) ཨིན། ཞབས་དྲུང་ གིས་ གཞི་ བཙུགས་ གནང་མི་ ཆོས་སྲིད་ ཀྱི་ ལམ་ལུགས་ ཨིན།', null, '[{"point": "ལུགས་གཉིས་ ཀྱི་ ཁྲིམས་ ཟེར་མི་ ཆོས་ཁྲིམས་ (ཆོས་ ཀྱི་ ཁྲིམས་ - དར་གྱི་ མདུད་པ་ བཟུམ་ འཇམ) དང་ རྒྱལ་ཁྲིམས་ (སྲིད་ ཀྱི་ ཁྲིམས་ - གསེར་ གྱི་ གཉའ་ཤིང་ བཟུམ་ ལྗིད) ཨིན། ཞབས་དྲུང་ གིས་ གཞི་ བཙུགས་ གནང་མི་ ཆོས་སྲིད་ ཀྱི་ ལམ་ལུགས་ ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་ཁྲིམས་ཅན་གྱི་གོ་གནས་འཆང་མི་མེན་མི་འདི་', null, 'རྩ་ཁྲིམས་ཆེན་མོ་ (རྩ་ཚན་ ༢༤-༢༧) ལྟར་ བཙག་འཐུ་ ལྷན་ཚོགས། རྩིས་ཞིབ་ དབང་འཛིན། ཞི་གཡོག་ ལྷན་ཚོགས། ངན་ལྷད་ བཀག་སྡོམ་ ལྷན་ཚོགས་ ཚུ་ རྩ་ཁྲིམས་ཅན་ གྱི་ འདུས་ཚོགས་ ཨིན། མཐའ་འཁོར་ ལྷན་ཚོགས་ མེན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་གཞུང་ཞི་གཡོག་ལྷན་ཚོགས་ཀྱི་ལྷན་འཛིན་ཨིན།', false, 1), ('B', 'མཐའ་འཁོར་ལྷན་ཚོགས་ཀྱི་ལྷན་འཛིན་ཨིན།', true, 2), ('C', 'བཙག་འཐུ་ལྷན་ཚོགས་ཀྱི་ལྷན་འཛིན་ཨིན།', false, 3), ('D', 'ངན་ལྷད་བཀག་སྡོམ་ལྷན་ཚོགས་ཀྱི་ལྷན་འཛིན་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་དང་པའི་ཡུམ་གྱི་མཚན་', null, 'འབྲུག་རྒྱལ་ དང་པ་ ཨོ་རྒྱན་དབང་ཕྱུག་ མཆོག་ གི་ ཡབ་ འཇིགས་མེད་རྣམ་རྒྱལ་ དང་ ཡུམ་ ཨ་ཞེ་ པདྨ་ཆོས་སྐྱིད་ ཨིན། (ཨ་ཞེ་ པདྨ་བདེ་ཆེན་ - འབྲུག་རྒྱལ་ གཉིས་པ་ གི་ བཙུན་མོ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand (Q5(a) read from the page image): compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Dzongkha category, Paper I", "year": 2013, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཨ་ཞེ་པདྨ་བདེ་ཆེན་ཨིན།', false, 1), ('B', 'ཨ་ཞེ་ལྷ་མོ་ཨིན།', false, 2), ('C', 'ཨ་ཞེ་བརྩོན་འགྲུས་ལྷ་མོ་ཨིན།', false, 3), ('D', 'ཨ་ཞེ་པདྨ་ཆོས་སྐྱིད་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ རྗེས་འཇུག་ བཅུ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'ག། ང། ད། ན། བ། མ། འ། ར། ལ། ས། (ལྔ་ ལུ་ སྐུགས་ ༡ - DDC Dictionary p.275 རྗེས་འཇུག = suffix)', null, '[{"point": "ག། ང། ད། ན། བ། མ། འ། ར། ལ། ས། (ལྔ་ ལུ་ སྐུགས་ ༡ - DDC Dictionary p.275 རྗེས་འཇུག = suffix)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ མགོ་ཅན་ (superscript) གསུམ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'ར་མགོ། ལ་མགོ། ས་མགོ། (དཔེ: རྐ། ལྐ། སྐ - Grammar of Dzongkha p.16)', null, '[{"point": "ར་མགོ། ལ་མགོ། ས་མགོ། (དཔེ: རྐ། ལྐ། སྐ - Grammar of Dzongkha p.16)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མཐུན་པ་ སྤུན་བཞི་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'གླང་པོ་ཆེ། སྤྲེའུ། རི་བོང། ཤང་ཤང་ཏེའུ་ (བྱ)། (གཉིས་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "གླང་པོ་ཆེ། སྤྲེའུ། རི་བོང། ཤང་ཤང་ཏེའུ་ (བྱ)། (གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བཀྲ་ཤིས་ རྟགས་ བརྒྱད་ ལས་ བཞི་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'གདུགས། གསེར་ཉ། བུམ་པ། པདྨ། དུང་དཀར། དཔལ་བེའུ། རྒྱལ་མཚན། འཁོར་ལོ། (ག་འབད་རུང་ བཞི - གཉིས་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "གདུགས། གསེར་ཉ། བུམ་པ། པདྨ། དུང་དཀར། དཔལ་བེའུ། རྒྱལ་མཚན། འཁོར་ལོ། (ག་འབད་རུང་ བཞི - གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དུག་ ལྔ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'འདོད་ཆགས། ཞེ་སྡང། གཏི་མུག ང་རྒྱལ། ཕྲག་དོག (གཉིས་ ལུ་ སྐུགས་ ༡ - ལྔ་ཆ་ར་ ལུ་ སྐུགས་ ༢)', null, '[{"point": "འདོད་ཆགས། ཞེ་སྡང། གཏི་མུག ང་རྒྱལ། ཕྲག་དོག (གཉིས་ ལུ་ སྐུགས་ ༡ - ལྔ་ཆ་ར་ ལུ་ སྐུགས་ ༢)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཁོར་བ་ ནང་ གི་ འགྲོ་བ་ རིགས་ དྲུག་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'ལྷ། ལྷ་མ་ཡིན། མི། དུད་འགྲོ། ཡི་དྭགས། དམྱལ་བ། (གསུམ་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "ལྷ། ལྷ་མ་ཡིན། མི། དུད་འགྲོ། ཡི་དྭགས། དམྱལ་བ། (གསུམ་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ དབྱངས་ བཞི་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'གི་གུ། ཞབས་ཀྱུ། འགྲེང་བུ། ན་རོ། (དབྱངས་ ཨི་ ཨུ་ ཨེ་ ཨོ)', null, '[{"point": "གི་གུ། ཞབས་ཀྱུ། འགྲེང་བུ། ན་རོ། (དབྱངས་ ཨི་ ཨུ་ ཨེ་ ཨོ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ལོ" (ན་ཚོད) གི་ ཞེ་ས་ འདི་ ...', null, 'ལོ་ (ན་ཚོད) གི་ ཞེ་ས་ དགུང་ལོ (DDC p.142, p.966)། དཔེ: དགུང་ལོ་ ག་དེམ་ཅིག་ ལང་ཡི?', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐུགས་ལོ་ ཨིན།', false, 1), ('B', 'དགུང་ལོ་ ཨིན།', true, 2), ('C', 'ཞལ་ལོ་ ཨིན།', false, 3), ('D', 'སྐུ་ལོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་ ཡི་གུ་ ཚུ་ ལས་ རྗེས་འཇུག་ མེན་མི་ འདི་ ...', null, 'རྗེས་འཇུག་ བཅུ: ག ང ད ན བ མ འ ར ལ ས། ཀ་ རྗེས་འཇུག་ མེན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ ཨིན།', true, 1), ('B', 'ན་ ཨིན།', false, 2), ('C', 'ག་ ཨིན།', false, 3), ('D', 'ས་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "སེམས" གི་ ཞེ་ས་ འདི་ ...', null, 'སེམས་ གི་ ཞེ་ས་ ཐུགས (DDC p.359, p.1011)། སྤྱན - མིག། སྐུ - ལུས། གསུང - ཁ / ཚིག།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐུགས་ ཨིན།', true, 1), ('B', 'སྐུ་ ཨིན།', false, 2), ('C', 'གསུང་ ཨིན།', false, 3), ('D', 'སྤྱན་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལོ་རྟགས་ བཅུ་གཉིས་ ནང་ བྱི་ལོ་ གི་ ཤུལ་ལས་ འོང་མི་ ལོ་ འདི་ ...', null, 'ལོ་རྟགས་ ཀྱི་ གོ་རིམ: བྱི། གླང། སྟག། ཡོས། འབྲུག། སྦྲུལ། རྟ། ལུག། སྤྲེལ། བྱ། ཁྱི། ཕག། བྱི་ལོ་ ཤུལ་ལས་ གླང་ལོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡོས་ལོ་ ཨིན།', false, 1), ('B', 'གླང་ལོ་ ཨིན།', true, 2), ('C', 'ཕག་ལོ་ ཨིན།', false, 3), ('D', 'སྟག་ལོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལོ་ཐོ་ ནང་ ལག་ལེན་ འཐབ་མི་ ཁམས་ ལྔ་ (ཤིང་ མེ་ ས་ ...) གི་ ནང་ ལས་ མ་ཚུད་མི་ འདི་ ...', null, 'ལོ་ཐོའི་ ཁམས་ ལྔ: ཤིང། མེ། ས། ལྕགས། ཆུ། རླུང་ མ་ཚུད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་ ཨིན།', true, 1), ('B', 'ལྕགས་ ཨིན།', false, 2), ('C', 'ས་ ཨིན།', false, 3), ('D', 'ཆུ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔེ་དེབ་ ཚུ་ བཞག་སྟེ་ མི་ཚུ་གིས་ ལྷག་ས་ (library) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'library = དཔེ་མཛོད (DDC p.533)། སྨན་ཁང - hospital (p.714)། ཚོང་ཁང - shop། ཡིག་ཚང - office།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡིག་ཚང་ ཟེར།', false, 1), ('B', 'ཚོང་ཁང་ ཟེར།', false, 2), ('C', 'དཔེ་མཛོད་ ཟེར།', true, 3), ('D', 'སྨན་ཁང་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐད་ཡིག་ ཅིག་ གི་ ཚིག་ ཚུ་ དང་ དེའི་ དོན་ བཀོད་ཡོད་པའི་ དཔེ་དེབ་ (dictionary) ལུ་ ...', null, 'dictionary = ཚིག་མཛོད (DDC p.760)། ལོ་ཐོ - calendar། གསར་ཤོག - newspaper། རྣམ་ཐར - biography།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་ཐོ་ ཟེར།', false, 1), ('B', 'རྣམ་ཐར་ ཟེར།', false, 2), ('C', 'ཚིག་མཛོད་ ཟེར།', true, 3), ('D', 'གསར་ཤོག་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ལུས" གི་ ཞེ་ས་ འདི་ ...', null, 'ལུས་ གི་ ཞེ་ས་ སྐུ (DDC p.961: ལུས hon. སྐུ་ལུས)། དབུ - མགོ། ཞབས - རྐངམ། སྙན - རྣམ་ཅོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབུ་ ཨིན།', false, 1), ('B', 'ཞབས་ ཨིན།', false, 2), ('C', 'སྙན་ ཨིན།', false, 3), ('D', 'སྐུ་ ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
commit;

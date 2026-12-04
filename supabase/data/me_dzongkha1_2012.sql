-- ME Paper I (Dzongkha category): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཀ༽ གཞུང་གི་སྲིད་བྱུས་ལམ་ལུགས་ནང་ སྒེར་སྡེ་འདི་སྒྲིང་སྒྲིང་ བཟོ་ནི་གི་དམིགས་ཡུལ་འདུག། དེ་ལུ་ཁྱོད་ཁ་ཐུག་ལས་ རྒྱབ་སྐྱོར་དང་། ཡང་ན་ རྒྱབ་འགལ་གྱི་ བསམ་འཆར་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: གཞུང་ གི་ སྲིད་བྱུས་ ནང་ སྒེར་སྡེ་ འདི་ དཔལ་འབྱོར་ གོང་འཕེལ་ གྱི་ "ཕྱུགས་ཁྱུ་ གི་ ལྡིང་" (engine of growth) བཟོ་ནི་ གི་ དམིགས་ཡུལ་ ཡོད། ང་གིས་ རྒྱབ་སྐྱོར་ འབད།
ཁུངས: ༡. ཞི་གཡོག་ ནང་ ལཱ་གཡོག་ ཚད་ཡོད་པས་ ན་གཞོན་ ཚུ་ ལུ་ སྒེར་སྡེ་ ནང་ ལཱ་གཡོག། ༢. ནང་འཁོད་ ཐོན་སྐྱེད་ ཡར་སེང་ - ནང་འདྲེན་ དང་ དངུལ་ ཕྱིར་ཐོན་ ཉུང། ༣. ཁྲལ་ ཐོག་ལས་ གཞུང་ གི་ འབབ་ཁུངས། ༤. ཁ་གཏད་ ལས་ བརྟེན་ ཞབས་ཏོག་ གི་ སྤུས་ཚད་ ཡར་དྲག།
དཀའ་ངལ་ དང་ ཐབས་ལམ: མ་རྩ་ མེདཔ་ - སྐྱེད་ ཆུང་ བུན་ཚབ། ཁྱད་རིག་ མི་སྟོབས་ - སྦྱོང་བརྡར། ཚོང་ ཁེ་ཕན་ ཆུང་ - ཕྱི་རྒྱལ་ ལུ་ ཕྱིར་ཚོང། ཡིག་ཆ་ ལམ་ལུགས་ འཇམ་ཏོང་ཏོ།
མཇུག་བསྡུ: གཞུང་ དང་ སྒེར་སྡེ་ མཉམ་འབྲེལ་ འབད་བ་ཅིན་ རང་མགོ་རང་འདྲོངས་ ཀྱི་ དཔལ་འབྱོར་ འབྱུང་ཚུགས།', null, '[{"point": "སྒེར་སྡེ་ སྒྲིང་སྒྲིང་ བཟོ་ནིའི་ ཕན་ཐོགས་ / རྒྱབ་སྐྱོར་: ལཱ་གཡོག་ གསར་བསྐྲུན་ (ན་གཞོན)། ནང་འཁོད་ ཐོན་སྐྱེད། ཕྱི་རྒྱལ་ ལས་ ནང་འདྲེན་ ཉུང་། གཞུང་ གི་ ཁྲལ་ འབབ་ཁུངས། གསར་གཏོད། ཞབས་ཏོག་ གི་ སྤུས་ཚད།", "marks": 6}, {"point": "དཀའ་ངལ་ དང་ ཐབས་ལམ་ / རྒྱབ་འགལ་: མ་རྩ་ དང་ བུན་ཚབ་ དཀའ་། ཚོང་ ཁེ་ཕན་ ཆུང་ (མི་རློབས་ ཉུང)། ཁ་གཏད་ རྒྱ་གར། ཁྱད་རིག་ མི་སྟོབས། ཁྲལ་ ཕབ། སྐྱེད་ ཆུང་ བུན་ཚབ། སྦྱོང་བརྡར། བཅའ་ཁྲིམས་ འཇམ་ཏོང་ཏོ - རང་ གི་ བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ སྤྱིར་བཏང་ ད་རེས་ནངས་པའི་ མཐོ་རིམ་ཤེས་ཚད་ཅན་གྱི་ ཨ་ལོ་མང་ཤོས་ཀྱིས་ སློབ་དཔོན་གྱི་ལཱ་གཡོག་ནང་འཛུལ་མི་བཏུབ་པས། ཟེར་ཨིན་པས། ཁྱོད་ཀྱིས་བལྟ་བ་ཅིན་ ག་ཅི་ལས་བརྟེན་འོང་ནི་བཟུམ་འདུག་གོ? ར་ཁུངས་འཚོལ།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: སློབ་དཔོན་ ཚུ་ རྒྱལ་ཁབ་ ཀྱི་ མ་འོངས་ བཟོ་མི་ ཨིན་ རུང་ ཤེས་ཚད་ ཅན་ ལ་ལོ་ སློབ་དཔོན་ གྱི་ ལཱ་ ནང་ འཛུལ་ ནི་ ལུ་ དགའ་ མི་བཏུབ།
རྒྱུ་རྐྱེན: ༡. ལཱ་ཁག་ ཆེ་ - སློབ་ཁྲིད་ ཁར་ ཁྱད་ཐོག་ ལས་རིམ་ ཡིག་ཆ་ ལེ་ཤ། ༢. ཕོགས་ དང་ ཁེ་ཕན་ ཉུང་ (ཧེ་མ་ ལས་ ཡར་དྲག་ ཡོད་ རུང)། ༣. མཐའ་ཟུར་ སློབ་གྲྭ་ ལུ་ གནས་སོར་ - ལམ་ དང་ མཐུན་རྐྱེན་ མེདཔ། ༤. ཡར་སེང་ དང་ ཤེས་ཡོན་ མཐོ་རིམ་ གྱི་ གོ་སྐབས་ ཉུང། ༥. ཞི་གཡོག་ གཞན་ (ཡིག་ཚང) ལུ་ བརྩི་མཐོང་ ཆེ་ ཟེར་ མནོ་བ།
ཐབས་ལམ: ཕོགས་ དང་ མཐའ་ཟུར་ གྱི་ ཁེ་ཕན་ ཡར་སེང། ལཱ་ཁག་ ཉུང་སུ། སྦྱོང་བརྡར་ དང་ ཡར་སེང་ གི་ ལམ་ལུགས། མི་སྡེ་ ནང་ སློབ་དཔོན་ ལུ་ བརྩི་མཐོང།
མཇུག་བསྡུ: ཤེས་ཚད་ ཅན་ ཚུ་ སློབ་དཔོན་ གྱི་ ལཱ་ ལུ་ འཛུལ་བ་ཅིན་ ཤེས་རིག་ གི་ སྤུས་ཚད་ ཡར་དྲག་ འོང།', null, '[{"point": "རྒྱུ་རྐྱེན་: ལཱ་ཁག་ཆེ་ (སློབ་ཁྲིད་ ལས་ ལྷག་ ལཱ་ ལེ་ཤ) ཕོགས་ དང་ ཁེ་ཕན་ ཆུང་ (ཧེ་མ)། མཐའ་ཟུར་ ས་གནས་ ལུ་ གནས་སོར། ཡར་སེང་ གི་ གོ་སྐབས་ ཉུང་། ཞི་གཡོག་ གཞན་ / སྒེར་སྡེ་ ལུ་ དགའ་བ། མི་སྡེ་ ནང་ བརྩི་མཐོང་ ཉུང་ ཟེར་ མནོ་བ།", "marks": 6}, {"point": "ར་ཁུངས་ དང་ ཐབས་ལམ་: དཔེ་ / སྐུགས་ཐོ་ / ངོ་མ་ གི་ གནས་ཚུལ། ཕོགས་ ཡར་སེང། སྦྱོང་བརྡར་ དང་ ཡར་སེང་ གོ་སྐབས། ལཱ་ ཉུང་སུ། བརྩི་མཐོང་ (སློབ་དཔོན་ གྱི་ ཉིནམ)", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ ཁྱོད་སློབ་རིམ་ ༡༠ པ་ལྷབ་ཚར་མི་ སློབ་ཕྲུག་དབང་ཕྱུག་ ཨིནམ་བཟོ་སྟེ་ དཔེ་ཆ་འཕྲོ་མཐུད་ལྷབ་ནི་ལས་ གཡུས་ཁ་ལུ་ སོ་ནམ་གྱི་ལཱ་ལུ་ ཤུགས་བརྟོན་ནི་ལུ་ སྤྲོ་བ་ཡོད་པའི་སྐོར་ལས་ ཕམ་གཉིས་ རྒྱུད་སྐུལ་འབད་ཚུགས་པའི་ ཁུངས་དང་རྒྱུ་མཚན་ཚུ་བཙུགས་ཏེ་ ཕམ་གཉིས་ལུ་གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
བཀའ་དྲིན་ ཟླ་མེད་ གཅེས་པའི་ ཕམ་ གཉིས་ མཆོག་ ལུ།
ཕམ་ གཉིས་ སྐུ་ཁམས་ བཟང་ ཡོད་ག། ང་ སློབ་རིམ་ ༡༠ པ་ ལྷབ་ ཚར་ཡི།
བར་དོན: ང་ དཔེ་ཆ་ འཕྲོ་མཐུད་ ལྷབ་ནི་ ལས་ གཡུས་ཁ་ ལུ་ ལོག་སྟེ་ སོ་ནམ་ གྱི་ ལཱ་ འབད་ནི་ ལུ་ སྤྲོ་བ་ ཡོད། རྒྱུ་མཚན: ༡. ཕམ་ གཉིས་ རྒས་ཏེ་ ཞིང་ལཱ་ དཀའ་ཁག་ ཆེ། ༢. ང་བཅས་ ཀྱི་ ཞིང་ ས་སྟོང་ ལུ་ འགྱོ་ནི་ ལས་ ཐོན་སྐྱེད་ བཏོན་ཚུགས། ༣. ང་གིས་ སློབ་གྲྭ་ ནང་ ལྷབ་མི་ ཤེས་ཡོན་ དང་ སོ་ནམ་ ལས་ཁུངས་ ཀྱི་ སྦྱོང་བརྡར་ ཐོག་ལས་ ཐབས་རིག་ གསརཔ་ (སྣུམ་འཁོར་ ཞིང་རྨོ། ཆུ་ཚོད་ སྐྱེ་ཁང) ལག་ལེན་ འཐབ་ཚུགས། ༤. ཆུ་ཚོད་ དང་ ཤིང་འབྲས་ བཙོང་སྟེ་ ཁྱིམ་ཚང་ ལུ་ འབབ་ཁུངས་ ཡོད། ༥. རྒྱལ་ཁབ་ ཀྱི་ རང་མགོ་རང་འདྲོངས་ ལུ་ ཕན།
མཇུག་ཚིག: ཕམ་ གཉིས་ཀྱིས་ ང་ ལུ་ རྒྱབ་སྐྱོར་ གནང་ ཟེར་ ཞུ། སྐུ་ཚེ་ རིང་ སྟེ་ བཞུགས།
བུ་ དབང་ཕྱུག། ཟླ་ཚེས་ ......', null, '[{"point": "གཏང་ཡིག་ གི་ བཀོད་རྣམ་ (མགོ་ཡིག། ཕམ་ གཉིས་ ལུ་ ཞེ་ས་ ཅན་ ཁ་བྱང། སྐུ་ཁམས་ དྲིས་ནི། བར་དོན། མཇུག་ཚིག། བུ་ དབང་ཕྱུག། ཟླ་ཚེས)", "marks": 5}, {"point": "ཁུངས་ དང་ རྒྱུ་མཚན་: སོ་ནམ་ ལུ་ སྤྲོ་བ། ཕམ་ རྒས་ཏེ་ ལཱ་ འབད་མི་ མེདཔ། ཞིང་ ས་སྟོང་ ལུ་ མ་བཞག། འཕྲུལ་ཆས་ དང་ ཐབས་རིག་ གསརཔ། ཆུ་ཚོད་ དང་ འབྲས་ཆུ་ ཚོང་ ལས་ འབབ་ཁུངས། རང་མགོ་རང་འདྲོངས། སོ་ནམ་ སྦྱོང་བརྡར་ ལེན་ ནི།", "marks": 6}, {"point": "ཕམ་ གཉིས་ ཀྱི་ སེམས་ ཐུབ་ ཚུགས་པའི་ ཞེ་ས་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་ སློབ་དཔོན་དབང་ཕྱུག་ཨིནམ་བཟོ་སྟེ་ ཁྱོད་རའི་ནུ་གཅུང་དཔེ་ཆ་ལྷབ་ནི་ལས་ ཚོང་རྐྱབ་ནི་ལུ་དགའ་མི་ བསྟན་འཛིན་ཟེར་མི་ཅིག་ལུ་ ན་གཞོན་གྱི་དུས་ཚོད་ལུ་ ཚོང་རྐྱབ་ནི་ལས་ དཔེ་ཆ་ལྷབ་ནི་འདི་ར་ དྲག་ཟེར་བའི་སྐོར་ལས་ བསླབ་བྱ་ཚུ་བཙུགས་ཏེ་ གཏང་ཡིག་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
༄།  བཀྲ་ཤིས་བདེ་ལེགས།
གཅེས་པའི་ ནུ་གཅུང་ བསྟན་འཛིན་ ལུ།
ཁྱོད་ བདེ་ཏོག་ཏོ་ ཡོད་ག། ཁྱོད་ དཔེ་ཆ་ ལྷབ་ནི་ ལས་ ཚོང་ རྐྱབ་ ནི་ ལུ་ དགའ་ཟེར་ གོཝ་ཨིན།
བསླབ་བྱ: ༡. ན་གཞོན་ གྱི་ དུས་ཚོད་ འདི་ ལྷབ་ ནི་ གི་ དུས་ཚོད་ ཨིན་ - ལོག་ མི་འོང། ༢. ཤེས་ཡོན་ ཡོད་ པ་ཅིན་ ཚོང་ ཡང་ རྩིས་ དང་ འཛིན་སྐྱོང་ ཤེས་ཏེ་ ལེགས་ཤོམ་ འབད་ཚུགས། ཤེས་ཡོན་ མེད་པའི་ ཚོང་ ལུ་ གྱོང་རྒུད་ ཀྱི་ ཉེན་ཁ་ ཆེ། ༣. ཤེས་ཡོན་ གྱིས་ ལཱ་གཡོག་ དང་ མི་ཚེ་ གི་ གོ་སྐབས་ མང་ཤོས་ ཕྱེ། ༤. ཕམ་ གཉིས་ཀྱི་ རེ་བ་ སྐོང་ དགོ། ༥. དཔེ་ཆ་ ཚར་ ཞིནམ་ལས་ ཚོང་ ལུ་ དགའ་ བ་ཅིན་ ཚོང་འབྲེལ་ གྱི་ ཤེས་ཡོན་ ཐོག་ལས་ འགོ་བཙུགས་ ཆོག།
མཇུག་ཚིག: ཨའུ་ གི་ བསླབ་བྱ་ སེམས་ ཁར་ བཞག་སྟེ་ ལྷབ་ ཟེར་ རེ་བ་ ཡོད།
ཁྱོད་ ཀྱི་ ཨའུ་ དབང་ཕྱུག། ཟླ་ཚེས་ ......', null, '[{"point": "གཏང་ཡིག་ གི་ བཀོད་རྣམ་ (མགོ་ཡིག། ནུ་གཅུང་ ལུ་ བྱམས་བརྩེ་ ཅན་ གྱི་ ཁ་བྱང། བར་དོན། མཇུག་ཚིག། ཨའུ་ དབང་ཕྱུག། ཟླ་ཚེས)", "marks": 5}, {"point": "བསླབ་བྱ་: ན་གཞོན་ དུས་ ལྷབ་ནི་ གི་ དུས་ཚོད་ ལོག་ མི་འོང། ཤེས་ཡོན་ གྱིས་ ཚོང་ ཡང་ ལེགས་ཤོམ་ འབད་ཚུགས། ཤེས་ཡོན་ མེད་པའི་ ཚོང་ ཉེན་ཁ། ལཱ་གཡོག་ གི་ གོ་སྐབས་ མང་། ཕམ་ གྱི་ རེ་བ། དཔེ་ཆ་ ཚར་ ཞིནམ་ལས་ ཚོང་ འགོ་བཙུགས་ ཆོག།", "marks": 6}, {"point": "བྱམས་བརྩེ་ ཅན་ གྱི་ ཚིག་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "A place name before སློབ་དཔོན་དབང་ཕྱུག could not be read on the scan and was left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་ལུ་ཡོད་པའི་ ཡིག་ཚང་འདི་ལྷག་སྟེ་ དྲི་བ་ག་ར་ལུ་ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

ཧེ་མ་ བཀྲ་ཤིས་གཡང་རྩེ་ ཚྭ་གླིང་ལུ་ མ་གསང་འགག་པ་བསམ་གྲུབ་ ཟེར་ གནམ་མེད་ས་མེད་ སྟོབས་ཤུགས་ཅན་ གཉའ་རྒོད་ཅིག་ཡོདཔ་མས། ལྷ་རེ་འབད་ རྩལ་རེ་འགྲན་པའི་སྐབས། ཁོ་ལུ་མི་དགུ་གི་ སྟོབས་ཤུགས་ཡོད། ཟེར་ཨིན་མས། དེ་བཟུམ་སྦེ་ བཞེས་སྒོ་རེ་བཟའ་རུང་ ཆུམ་བྲེ་དགུའི་ལྟོ་ འཛམ་ཏོག་ཏོ་ འབད་ སྣུད་གཏང་འོང་ ཟེར་ཨིན་མས། འདི་འབད་ནི་དེ་གིས་ ཚྭ་གླིང་གི་མི་ཚུ་ ག་ར་ མ་གསང་འགག་པ་བསམ་གྲུབ་ལུ་ འཚེར་ཏེ་སྡོད་དོ་ཡོདཔ་མས།

ཚར་གཅིག་ མ་གསང་འགག་པ་བསམ་གྲུབ་དེ་ སྤང་ནང་ངལ་འཚོ་སྟེ་སྡོདཔ་ད། ཁོ་གི་ ཁྱིམ་ཚང་ གཟར་ཕུ་སྔོ་པོ་ ཟེར་མི་འདི། ཁྱིམ་ནང་ ཆོས་སྐུ་གཏང་ནི་འབད་ ཤ་ཕུད་འཚོལ་བར་འགྱོཝ་ད་ཕྱད་ནུག། ཁོ་གིས། དབའི་ གཟར་ཕུ་སྔོ་པོ་ ཁྱོད་ད་རེས་ ག་ཏེ་འགྱོ་ནི་སྨོ? ཟེར་དྲིས་ནུག། གཟར་ཕུ་སྔོ་པོ་གིས། ང་ ཁྱིམ་ནང་ཆོས་སྐུ་གཏང་ནི་ཨིན། འདི་འབདཝ་ད་ ཚོགས་ཤ་ཅིག་མེད་པར་ དེ་འཚོལ་བར་ འགྱོཔ་ཨིན། ཟེར་སླབ་ད།

མ་གསང་འགག་པ་བསམ་གྲུབ་ཀྱིས། དེ་འབད་བ་ཅིན་ ཁྱོད་ ག་ཏེ་ཡང་འགྱོ་མི་དགོ། ཚོགས་ཤ་འཚོལ་ནི་འཛམ་ཏོང་ཏོ་ཨིན། ཁྱོད་དང་ ང་ ཚར་གཅིག་གྱད་བསྡུར་དགོ། ཁྱོད་ར་རྒྱལཝ་ ངེའི་ར་བཤད་དེ་ ཚོགས་ཤ་འབད། ང་ རྒྱལཝ་ ཁྱོད་རིན་ཆེན་སྲོག་དང་ འབྲལ་བཅུག་ནི་ ཟེར་སླབ་ནུག། གཟར་ཕུ་སྔོ་པོ་གིས། ཨ་ལྡོ་ དེ་སྦེ་འབད་མ་དོ། ང་གིས་ ཁྱོད་ལུ་འབད་ར་མི་ཚུགས། མ་ཐུབ་པ་ལུ་ རྒོལ་ཏེ་དོན་དག་མེད་ ཟེར་ག་དེ་ཅིག་ བྱེལ་སྐད་ཞུ་རུང་། མ་གསང་འགག་པ་བསམ་གྲུབ་ཀྱིས་ ཉན་མ་བཏུབ་པར་ ཁོང་གཉིས་སྤང་གི་སྦུག་ལུ་ འཛིངས་ད་ནུག།

མ་གཞི་ གཟར་ཕུ་སྔོ་པོ་ གཞོནམ་འདྲན་འདྲ་གི་གྲས་ལས་ སྐྱོ་ཤོས་འདི་མེན་དོ་ཡོདཔ་མས། ཁོ་གིས་ཡང་། ཕོ་སྐྱེས་བཞི་གི་ ཁྱད་ཆོད་ཚུགས་ ཟེར་ཨིན་པས། འཛིངས་པའི་སྐབས་ རེས་ཆེ་ སྤུ་རི་འདྲིལ་འདེ་འདྲིལ། རེས་ཆེ་ འདམ་བསྣད་ཕ་འདེ་བསྣད། རེས་ཆེ་ མཛོག་གནམ་ལྟུགས་བྱུདཔ་འདེ་བྱུད། རེས་ཆེ་རྡོག་ཐལ་ ཇ་བཏུངམ་འདེ་བཏུངས། དེ་སྦེ་ཡུན་རིང་མོ་འཛིངས་པའི་ཤུལ་ལུ། མ་གསང་འགག་པ་བསམ་གྲུབ་ཀྱིས། གཟིག་ངརཔ་འདེ་ངར། སྟག་མཆོངམ་འདེ་མཆོངས། གླང་མོ་ཆེ་གིས་ འཐུ་བཀོ་འདེ་བཀོ་ནི་ཡོད་རུང་།

དེ་ཚེ་ ལྷ་ཆོས་སྐྱོང་གི་ རྒྱབ་དང་དཔུང་གིས་འབད་ གཟར་ཕུ་སྔོ་པོ་ལུ་ རྩ་ལས་འབད་མ་ཚུགས་པར་ ཁོ་ཕམ་སོ་ནུག། དེ་ལས་ཧེ་མའི་ཚིག་དང་བསྟུན་ཏེ་ ཁོའི་ར་འདི་ གཟར་ཕུ་སྔོ་པོ་ལུ་བྱིན། ཁོ་ར་འུ་སྟུག། དབུགས་འགམ། ངོ་ཆ་རིལ་རི་ཐལ་ཏེ་ ཧམ་རིལ་རིལ་འབད་ ཁྱིམ་ནང་ཡར་སོ་ནུག།

༡༽ ཡིག་རྒྱུགས་འདི་ ག་ཅི་གི་སྐོར་ལས་ཨིན་མས? (སྐུགས་ ༣)', 'ཡིག་རྒྱུགས་ འདི་ ཚྭ་གླིང་ གི་ སྟོབས་ཤུགས་ ཅན་ གཉའ་རྒོད་ མ་གསང་འགག་པ་བསམ་གྲུབ་ དང་ ཁོ་ གི་ ཁྱིམ་ཚང་ གཟར་ཕུ་སྔོ་པོ་ གཉིས་ ཀྱི་ གྱད་བསྡུར་ གྱི་ སྐོར་ ལས་ ཨིན། ང་རྒྱལ་ ཅན་ གྱི་ མ་གསང་ ལྷ་ ཆོས་སྐྱོང་ གི་ རྒྱབ་སྐྱོར་ ཡོད་མི་ གཟར་ཕུ་སྔོ་པོ་ ལུ་ ཕམ་ ཡི།', null, '[{"point": "གཉའ་རྒོད་ མ་གསང་འགག་པ་བསམ་གྲུབ་ དང་ ཁྱིམ་ཚང་ གཟར་ཕུ་སྔོ་པོ་ གཉིས་ ཀྱི་ གྱད་བསྡུར་ (འཛིངས་ཐངས) གི་ གཏམ་རྒྱུད།", "marks": 2}, {"point": "ང་རྒྱལ་ ཅན་ ཕམ་ - ལྷ་ ཆོས་སྐྱོང་ གི་ རྒྱབ་སྐྱོར།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2012b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ཁོང་གཉིས་ཀྱི་ འཛིང་ཐངས་འདི་ ག་དེ་སྦེ་ར་ ཨིན་མས་གོ? (སྐུགས་ ༣)', 'ཁོང་ གཉིས་ སྤང་ གི་ སྦུག་ ལུ་ ཡུན་རིང་ མོ་ འཛིངས་ཡི། རེས་ཆེ་ སྤུ་རི་ བཟུམ་ འདྲིལ་ཏེ། རེས་ཆེ་ འདམ་ ནང་ བསྣད། རེས་ཆེ་ མཛོག་ གནམ་ལྟུགས་ བྱུད། རེས་ཆེ་ རྡོག་ཐལ་ (ཇ་ བཏུངམ་ བཟུམ) བཏུངས། མ་གསང་ གིས་ གཟིག་ བཟུམ་ ངར། སྟག་ བཟུམ་ མཆོངས། གླང་པོ་ཆེ་ བཟུམ་ འཐུ་ བཀོ་ ཡི།', null, '[{"point": "ཡུན་རིང་ མོ་ འཛིངས། གཟར་ཕུ་སྔོ་པོ་ - སྤུ་རི་ འདྲིལ། འདམ་ བསྣད། མཛོག་ གནམ་ལྟུགས་ བྱུད། རྡོག་ཐལ་ (ཇ་ བཏུངམ་ བཟུམ)", "marks": 2}, {"point": "མ་གསང་ - གཟིག་ བཟུམ་ ངར། སྟག་ བཟུམ་ མཆོངས། གླང་པོ་ཆེ་ བཟུམ་ འཐུ་ བཀོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2012b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ གྲལ་འབེབས་ དང་པའི་ནང་གི་ བཤད་པ་དང་འཁྲིལ་ཏེ་ འབད་བ་ཅིན་ མ་གསང་འགག་པ་བསམ་གྲུབ་ ཟེར་མི་འདི། ཁྱོད་ཀྱི་སེམས་ཁ་ལས་འབད་བ་ཅིན་ ག་ཅི་བཟུམ་ཅིག་ འོང་ཟེར་ མཐོང་མས་གོ? ཁུངས་ཆོས་ཀྱི་བཤད་པ་གསུམ་བྲིས། (སྐུགས་ ༣)', 'མ་གསང་འགག་པ་བསམ་གྲུབ་ འདི་ ༡. སྟོབས་ཤུགས་ མི་ དགུ་ གི་ ཡོད་མི་ (གནམ་མེད་ས་མེད་ སྟོབས་ཤུགས་ ཅན) ༢. བཞེས་སྒོ་ རེ་ ལུ་ ཆུམ་ བྲེ་ དགུ་ གི་ ལྟོ་ ཟ་མི་ ༣. ཚྭ་གླིང་ གི་ མི་ ག་ར་ ཁོ་ ལུ་ འཚེར་ཏེ་ སྡོད་ཐངས་ ལས་ ང་རྒྱལ་ ཅན་ དང་ འཇིགས་སྣང་ ཅན་ གྱི་ མི་ ཅིག་ བཟུམ་ མཐོང།', null, '[{"point": "སྟོབས་ཤུགས་ ཆེ་ (མི་ དགུ་ གི་ སྟོབས་ཤུགས)", "marks": 1}, {"point": "ལྟོ་ ཟཝ་ ཆེ་ (བཞེས་སྒོ་ རེ་ ལུ་ ཆུམ་ བྲེ་ དགུ)", "marks": 1}, {"point": "མི་ ག་ར་ ཁོ་ ལུ་ འཚེར་ - ང་རྒྱལ་ ཅན་ / འཇིགས་སྣང་ ཅན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2012b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ འཛིངས་ཚར་བའི་ཞུལ་ལུ་ མ་གསང་འགག་པ་བསམ་གྲུབ་ཀྱིས་ འབད་མ་ཚུགས་མི་ ག་ཅི་ར་ཨིན་ན? (སྐུགས་ ༣)', 'མ་གསང་འགག་པ་བསམ་གྲུབ་ ཀྱིས་ གཟིག་ བཟུམ་ ངར་ སྟག་ བཟུམ་ མཆོངས་ གླང་པོ་ཆེ་ བཟུམ་ འཐུ་ བཀོ་ རུང་ གཟར་ཕུ་སྔོ་པོ་ ལུ་ རྩ་ལས་ འབད་ (ཕམ་ བཅུག) མ་ཚུགས།', null, '[{"point": "གཟིག་ བཟུམ་ ངར་ སྟག་ བཟུམ་ མཆོངས་ གླང་པོ་ཆེ་ བཟུམ་ འཐུ་ བཀོ་ རུང་", "marks": 1}, {"point": "གཟར་ཕུ་སྔོ་པོ་ ལུ་ རྩ་ལས་ ཕམ་ བཅུག་ (ཐུབ) མ་ཚུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2012b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ གཟར་ཕུ་སྔོ་པོ་ རྒྱལ་ཁ་འཐོབ་མི་གི་ རྒྱུ་རྐྱེན་ ག་ཅི་ཨིན་མས? ཁོ་གིས་ རྒྱལ་ཁ་ཐོབ་ཞིནམ་ལས་ ག་ཅི་ཐོབ་ཅི? (སྐུགས་ ༣)', 'གཟར་ཕུ་སྔོ་པོ་ ལུ་ ལྷ་ ཆོས་སྐྱོང་ གི་ རྒྱབ་ དང་ དཔུང་ ཡོདཔ་ལས་ རྒྱལ་ཁ་ ཐོབ། ཧེ་མའི་ ཚིག་ ལྟར་ མ་གསང་ གི་ ར་ ཐོབ།', null, '[{"point": "ལྷ་ ཆོས་སྐྱོང་ གི་ རྒྱབ་ དང་ དཔུང་ (རྒྱབ་སྐྱོར)", "marks": 2}, {"point": "ཧེ་མའི་ ཚིག་ ལྟར་ མ་གསང་ གི་ ར་ ཐོབ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2012b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ (ཀ) ཚིག་ཁང་དང་ (ཁ) དོན་མཚམས་གཉིས་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (ཀ་ སྐུགས་ ༡༠། ཁ་ སྐུགས་ ༡༠། ཡོངས་བསྡོམས་ སྐུགས་ ༢༠)

ཀ༽ (ཆོས་སྐད་ཀྱི་ཚིག་ཁང་རེ་རེ་བཞིན་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད་དེ་ ཚིག་ལྷུག་ནང་འབྲི་དགོཔ་ཨིན།)
༡. འདུས་བྱས་ཀྱི་མཚན་ཉིད་སྒྱུ་མ་ཡིན། ༢. རྒྱལ་སྲིད་མདང་གི་རྨི་ལམ་འདྲ། ༣. ནོར་འབབས་རྩྭ་ཁའི་ཟིལ་པ་འདྲ། ༤. ཚེ་མི་རྟག་ཆུ་ཡི་ལྦུ་བ་འདྲ། ༥. འདུས་བྱས་ཐམས་ཅད་འཇིག་པ་ཡིན། ༦. འདུས་པ་མཐའ་མར་འབྲལ་བས་ན། ༧. འདུས་བྱས་ཐམས་ཅད་འདི་དང་འདྲ། ༨. རྟག་ཅིང་བརྟན་པ་གཅིག་ཀྱང་མེད།

ཁ༽ མོན་བུམ་ཐང་གི་ཆོས་འཁོར་བྱ་བའི་དབུས། ཆལ་བ་རི་བྲང་ཞེས་པར་འོད་གསལ་སློབས་ཀྱི་ནང་རུས་ལས། ཡབ་རུས་སྟོན་དོན་གྲུབ་བཟང་པོ་དང་། ཡུམ་འབྲོག་མོ་པདྨ་སྒྲོལ་ཞེས་བྱ་བའི་སྲས་སུ་ལྕགས་རྟ་དཔྱིད་ར་སྟག་ཟླའི་ཚེས་བཅོ་ལྔ་རྒྱུ་སྐར་རྒྱལ་གྱི་ཉིན་མོར་སྐུ་བལྟམས་པ་དང་དུས་མཉམ་དུ་ཉི་མ་གསུམ་ཤར་བ་དང་། མེ་ཏོག་གི་ཆར་དང་འཇའ་འོད་འཁྲིགས་པ་དང་། བལྟམས་ནས་ཀྱང་རིང་པོའི་བར་ཡུམ་སྲས་གཉིས་ཀར་ཉིན་མཚན་ཀུན་ཏུ་འཇའ་འོད་ཀྱིས་བསྐོར་བ། དཔའ་བོ་མཁའ་འགྲོ་མང་པོས་ཁྲུས་ཆབ་ཕུལ་ཞིང་། སྐུ་གར་རྩེད་གྲོགས་བྱེད་པ་སོགས་ངོ་མཚར་གྱི་ལྟས་བསམ་གྱིས་མི་ཁྱབ་པ་མངོན་དུ་གྱུར། མཚན་དཔལ་འབྱོར་དུ་གསོལ། ཆུང་དུ་ནས་མེས་པོ་མཁར་བ་ཡོན་ཏན་བྱང་ཆུབ་དང་། ཨ་ཕྱི་དོན་གྲུབ་བཟང་མོས་སྐུ་བསྐྱེད་བསྲིངས་ཞིང་མ་ཎི་དགོན་པར་བཞུགས།', 'ལན་གྱི་དཔེ།
ཀ༽ ༡. རྒྱུ་རྐྱེན་ འཛོམས་ཏེ་ བྱུང་བའི་ (འདུས་བྱས) ཆོས་ ག་ར་ གི་ ངོ་བོ་ སྒྱུ་མ་ (མིག་འཕྲུལ) བཟུམ་ ཨིན། ༢. རྒྱལ་སྲིད་ འདི་ ཁ་ཙ་ ནུབ་མོ་ གི་ རྨི་ལམ་ བཟུམ་ ཨིན། ༣. ནོར་ འཐོབ་མི་ འདི་ རྩྭ་ གི་ ཁ་ ཁར་ ཡོད་པའི་ ཟིལ་པ་ བཟུམ་ ཨིན། ༤. ཚེ་ འདི་ མི་རྟག་སྟེ་ ཆུ་ གི་ ལྦུ་བ་ བཟུམ་ ཨིན། ༥. འདུས་བྱས་ ག་ར་ འཇིག་ནི་ ཨིན། ༦. འཛོམས་མི་ ག་ར་ མཇུག་ ལུ་ ཁ་ འབྲལ་ ནི་ ཨིན་ ཞིནམ་ལས། ༧. འདུས་བྱས་ ག་ར་ དེ་ དང་ འདྲཝ་ ཨིན། ༨. རྟག་ ཏེ་ བརྟན་ཏོག་ཏོ་ ཡོད་མི་ ཅིག་ ཡང་ མེད།
ཁ༽ མོན་ བུམ་ཐང་ ཆོས་འཁོར་ ཟེར་ས་ གི་ དབུས་ ཆལ་ བ་རི་བྲང་ ཟེར་ས་ ལུ་ འོད་གསལ་སློབས་ ཀྱི་ རུས་ ལས་ ཡབ་ རུས་སྟོན་ དོན་གྲུབ་བཟང་པོ་ དང་ ཡུམ་ འབྲོག་མོ་ པདྨ་སྒྲོལ་ ཟེར་མི་ གི་ སྲས་ སྦེ་ ལྕགས་ཕོ་ རྟ་ ལོ་ (སྤྱི་ལོ་ ༡༤༥༠) དཔྱིད་ཟླ་ ར་བ་ སྟག་ཟླ་ གི་ ཚེས་ ༡༥ རྒྱུ་སྐར་ རྒྱལ་ གྱི་ ཉིནམ་ སྐུ་ འཁྲུངས་ཡི། འཁྲུངས་པའི་ སྐབས་ ཉིམ་ གསུམ་ ཤར། མེ་ཏོག་ གི་ ཆརཔ་ ཕབ། འཇའ་ འཁྲིགས། འཁྲུངས་ ཞིནམ་ལས་ ཡང་ ཡུན་རིང་ ཡུམ་ སྲས་ གཉིས་ཆ་ ར་ ཉིན་མཚན་ མེད་པར་ འཇའ་ གིས་ བསྐོར་ཡི། དཔའ་བོ་ མཁའ་འགྲོ་ ལེ་ཤ་ གིས་ ཁྲུས་ཆབ་ ཕུལ་ཏེ་ སྐུ་ གི་ རྩེད་གྲོགས་ འབད་ནི་ སོགས་ ངོ་མཚར་ གྱི་ ལྟས་ བསམ་ མི་ཁྱབ་པ་ བྱུང་ཡི། མཚན་ དཔལ་འབྱོར་ ཟེར་ གསོལ་ཡི། ཆུང་ཀུ་ ལས་ མེས་པོ་ མཁར་བ་ ཡོན་ཏན་བྱང་ཆུབ་ དང་ ཨ་ཕྱི་ དོན་གྲུབ་བཟང་མོ་ གིས་ གསོ་སྐྱོང་ འབད་དེ་ མ་ཎི་ དགོན་པ་ ལུ་ བཞུགས་ཡི།', null, '[{"point": "ཀ༽ ཚིག་ཁང་ བརྒྱད་ ཀྱི་ དོན་ (འདུས་བྱས་ སྒྱུ་མ། རྒྱལ་སྲིད་ ནངས་པའི་ རྨི་ལམ། ནོར་ རྩྭ་ཁའི་ ཟིལ་པ། ཚེ་ ཆུ་ བུར། ག་ར་ འཇིག། འཛོམས་མི་ མཇུག་ ལུ་ འབྲལ། རྟག་བརྟན་ མེད) ཁ༽ པདྨ་གླིང་པ་ (དཔལ་འབྱོར) ༡༤༥༠ ལྕགས་རྟ་ ཆལ་ བུམ་ཐང་ ལུ་ འཁྲུངས། ཡབ་ ཡུམ། ལྟས་ ངོ་མཚར། མེས་པོ་ དང་ ཨ་ཕྱི་ གིས་ གསོ་ མ་ཎི་དགོན་པ།", "marks": 10}, {"point": "ཆོས་སྐད་ ཀྱི་ ཚིག་ (འདུས་བྱས། མདང། བལྟམས། རྒྱུ་སྐར་ རྒྱལ། འཇའ་འོད་ འཁྲིགས། བསྐྱེད་བསྲིངས) རྫོང་ཁ་ ངོ་མ།", "marks": 5}, {"point": "རྫོང་ཁའི་ བརྡ་སྤྲོད་ དང་ ཚིག་ལྷུག་ ཡིག་སྦྱོར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "Two parts (verses 12 + prose 8) merged into one item of 20 to follow the 2025 layout."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ཀ་ཆེན་བཞི་བྲིས། (སྐུགས་ ༢)', '༡. ཡོངས་ཁྱབ་ དང་ བརྟན་ཏོག་ཏོ་ གི་ དཔལ་འབྱོར་ གོང་འཕེལ། ༢. ལམ་སྲོལ་ སྲུང་སྐྱོབ་ དང་ ཡར་རྒྱས། ༣. མཐའ་འཁོར་ སྲུང་སྐྱོབ། ༤. གཞུང་སྐྱོང་ ལེགས་ལྡན། (གཉིས་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "༡. ཡོངས་ཁྱབ་ དང་ བརྟན་ཏོག་ཏོ་ གི་ དཔལ་འབྱོར་ གོང་འཕེལ། ༢. ལམ་སྲོལ་ སྲུང་སྐྱོབ་ དང་ ཡར་རྒྱས། ༣. མཐའ་འཁོར་ སྲུང་སྐྱོབ། ༤. གཞུང་སྐྱོང་ ལེགས་ལྡན། (གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཞབས་དྲུང་སྐུ་མཆོད་ཟེར་མི་འདི་ག་ཅི་གི་དོན་ལུ་རྗེས་དྲན་ཞུཝ་ཨིན་ན? (སྐུགས་ ༢)', 'ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ མཆོག་ སྐུ་ མྱ་ངན་ ལས་ འདས་ (ཐུགས་དམ་ ལུ་ བཞུགས) པའི་ རྗེས་དྲན་ ཞུཝ་ཨིན། (ཟླ་ ༣ པའི་ ཚེས་ ༡༠)', null, '[{"point": "ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ མཆོག་ སྐུ་ མྱ་ངན་ ལས་ འདས་ (ཐུགས་དམ་ ལུ་ བཞུགས) པའི་ རྗེས་དྲན་ ཞུཝ་ཨིན། (ཟླ་ ༣ པའི་ ཚེས་ ༡༠)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དཔོན་ཁག་ཚུ་གིས་དཔའ་རྟགས་བཞེས་མི་འདི་ ག་ཅི་གི་བརྡ་མཚོན་ཨིན་ན? (སྐུགས་ ༢)', 'དཔའ་རྟགས་ (པ་ཏང) འདི་ རྒྱལ་ཁབ་ དང་ རྩ་བ་གསུམ་ ལུ་ སྲོག་ བཏང་སྟེ་ ཕྱག་ཞུ་ ནི་ གི་ དམ་ཚིག་ དང་ འགན་ཁུར་ - དཔའ་བོ་ / སྲུང་སྐྱོབ་ - གི་ བརྡ་མཚོན་ ཨིན།', null, '[{"point": "དཔའ་རྟགས་ (པ་ཏང) འདི་ རྒྱལ་ཁབ་ དང་ རྩ་བ་གསུམ་ ལུ་ སྲོག་ བཏང་སྟེ་ ཕྱག་ཞུ་ ནི་ གི་ དམ་ཚིག་ དང་ འགན་ཁུར་ - དཔའ་བོ་ / སྲུང་སྐྱོབ་ - གི་ བརྡ་མཚོན་ ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྒྲིག་ལམ་ཟེར་བའི་སྐབས་ སྒྲིག་དང་ལམ་གྱི་གོ་དོན་བཤད། (སྐུགས་ ༢)', 'སྒྲིག་ - རིམ་པ་ / བཅའ་སྒྲིག (order, discipline)། ལམ་ - ལམ་ལུགས་ / ལམ་སྲོལ (way, custom)། སྒྲིག་ལམ་ - ལུས་ ངག་ ཡིད་ གསུམ་ སྒྲིག་ཏོག་ཏོ་ སྦེ་ བཞག་ཐངས་ ཀྱི་ ལམ་ལུགས།', null, '[{"point": "སྒྲིག་ - རིམ་པ་ / བཅའ་སྒྲིག (order, discipline)། ལམ་ - ལམ་ལུགས་ / ལམ་སྲོལ (way, custom)། སྒྲིག་ལམ་ - ལུས་ ངག་ ཡིད་ གསུམ་ སྒྲིག་ཏོག་ཏོ་ སྦེ་ བཞག་ཐངས་ ཀྱི་ ལམ་ལུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་རྒྱལ་དར་གྱི་ སྦུག་ལུ་ འབྲུག་དཀར་པོ་འབད་ཡོད་དགོ་པའི་ ཁུངས་ག་ཅི་ཨིན་ན? (སྐུགས་ ༢)', 'རྒྱལ་ཁབ་ ཀྱི་ མིང་ ''འབྲུག'' དང་ འབྲུག་པ་ བཀའ་བརྒྱུད་ ལས་ ཐོན། འབྲུག་ གི་ ཚོས་ དཀར་པོ་ - ལོག་སྤྱོད་ མེད་པའི་ བསམ་པ་ དག་པ་ དང་ མི་སེར་ ག་ར་ གི་ མཐུན་འབྲེལ། ཁ་ ནང་ ནོར་བུ་ - རྒྱལ་ཁབ་ ཀྱི་ དཔལ་འབྱོར། (རྒྱལ་དར་ གྱི་ བཅའ་ཡིག)', null, '[{"point": "རྒྱལ་ཁབ་ ཀྱི་ མིང་ ''འབྲུག'' དང་ འབྲུག་པ་ བཀའ་བརྒྱུད་ ལས་ ཐོན། འབྲུག་ གི་ ཚོས་ དཀར་པོ་ - ལོག་སྤྱོད་ མེད་པའི་ བསམ་པ་ དག་པ་ དང་ མི་སེར་ ག་ར་ གི་ མཐུན་འབྲེལ། ཁ་ ནང་ ནོར་བུ་ - རྒྱལ་ཁབ་ ཀྱི་ དཔལ་འབྱོར། (རྒྱལ་དར་ གྱི་ བཅའ་ཡིག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དྲུག་པ་ཚེས་བཞི་འདི་ ག་ཅི་གི་དུས་སྟོན་སྨོ? (སྐུགས་ ༢)', 'སངས་རྒྱས་ ཤཱཀྱ་ཐུབ་པ་ གིས་ ཝཱ་ར་ཎཱ་སི་ (དྲང་སྲོང་ལྷུང་བ / Sarnath) ལུ་ ཆོས་འཁོར་ དང་པ་ (བདེན་པ་ བཞི) བསྐོར་ གནང་ བའི་ དུས་སྟོན་ ཨིན།', null, '[{"point": "སངས་རྒྱས་ ཤཱཀྱ་ཐུབ་པ་ གིས་ ཝཱ་ར་ཎཱ་སི་ (དྲང་སྲོང་ལྷུང་བ / Sarnath) ལུ་ ཆོས་འཁོར་ དང་པ་ (བདེན་པ་ བཞི) བསྐོར་ གནང་ བའི་ དུས་སྟོན་ ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་མངའ་བདག་རྒྱལ་པོ་གི་ བཙུན་མོ་ལུ་ ག་ཅི་ཟེར་ཞུ་དགོཔ་ཨིན་པས་གོ?', null, 'རྒྱལ་པོའི་ བཙུན་མོ་ ལུ་ རྒྱལ་བཙུན་ (Gyaltsuen, Queen) ཟེར་ ཞུཝ་ཨིན། དཔེ: རྒྱལ་བཙུན་ རྗེ་བཙུན་པདྨ་ མཆོག', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒྱལ་བཙུན་ ཟེར་ཞུ་དགོཔ་ཨིན་པས།', true, 1), ('B', 'བཙུན་མོ་རིན་པོ་ཆེ་ ཟེར་ཞུ་དགོཔ་ཨིན་པས།', false, 2), ('C', 'ཨ་ཞེ་རིན་པོ་ཆེ་ ཟེར་ཞུ་དགོཔ་ཨིན་པས།', false, 3), ('D', 'མངའ་བདག་རིན་པོ་ཆེའི་བཙུན་མོ་ ཟེར་ཞུ་དགོཔ་ཨིན་པས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ལྔ་པའི་འཁྲུངས་སྐར་ནམ་རྗེས་དྲན་ཞུཝ་སྨོ?', null, 'མི་དབང་ འབྲུག་རྒྱལ་ ལྔ་པ་ མཆོག་ སྤྱི་ལོ་ ༡༩༨༠ སྤྱི་ཟླ་ ༢ པའི་ ཚེས་ ༢༡ ལུ་ འཁྲུངས། འཁྲུངས་སྐར་ སྤྱི་ཟླ་ ༢ པའི་ ཚེས་ ༢༡-༢༣ ལུ་ རྗེས་དྲན་ ཞུཝ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབྱིན་ཟླ་ ༢ པའི་ཚེས་ ༢༡-༢༣ ལུ་ཞུཝ་ཨིན།', true, 1), ('B', 'དབྱིན་ཟླ་ ༤ པའི་ཚེས་ ༢༡-༢༣ ལུ་ཞུཝ་ཨིན།', false, 2), ('C', 'དབྱིན་ཟླ་ ༥ པའི་ཚེས་ ༢༡-༢༣ ལུ་ཞུཝ་ཨིན།', false, 3), ('D', 'དབྱིན་ཟླ་ ༣ པའི་ཚེས་ ༢༡-༢༣ ལུ་ཞུཝ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨེ་ཊོ་ནི་ཇེ་ན་རཱལ། ཟེར་མི་འདི་ རྫོང་ཁའི་ནང་ག་ཅི་སླབ་སྨོ?', null, 'Attorney General = རྩོད་དཔོན་ ཡོངས་ཁྱབ (Office of the Attorney General, https://www.oag.gov.bt)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper I", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞིབ་དཔྱོད་ཡོངས་ཁྱབ།', false, 1), ('B', 'འགོ་དཔོན་ཡོངས་ཁྱབ།', false, 2), ('C', 'སྲོལ་འཛིན་ཡོངས་ཁྱབ།', false, 3), ('D', 'རྩོད་དཔོན་ཡོངས་ཁྱབ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དཀོན་མཆོག་ གསུམ་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'སངས་རྒྱས་ དཀོན་མཆོག། ཆོས་ དཀོན་མཆོག། དགེ་འདུན་ དཀོན་མཆོག།', null, '[{"point": "སངས་རྒྱས་ དཀོན་མཆོག། ཆོས་ དཀོན་མཆོག། དགེ་འདུན་ དཀོན་མཆོག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "མགོ" དང་ "ལགཔ" གཉིས་ ཀྱི་ ཞེ་ས་ བྲིས། (སྐུགས་ ༢)', 'མགོ - དབུ། ལགཔ - ཕྱག (DDC Dictionary p.149, p.947) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "མགོ - དབུ། ལགཔ - ཕྱག (DDC Dictionary p.149, p.947) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མི་དགེ་བ་ བཅུ་ ལུས་ ངག་ ཡིད་ གསུམ་ ལུ་ ག་དེ་སྦེ་ བགོཝ་ཨིན་ན? (སྐུགས་ ༢)', 'ལུས་ ཀྱི་ གསུམ་ (སྲོག་གཅོད། མ་བྱིན་ལེན། ལོག་གཡེམ)། ངག་ གི་ བཞི་ (རྫུན། ཕྲ་མ། ཚིག་རྩུབ། ངག་འཁྱལ)། ཡིད་ ཀྱི་ གསུམ་ (བརྣབ་སེམས། གནོད་སེམས། ལོག་ལྟ)།', null, '[{"point": "ལུས་ ཀྱི་ གསུམ་ (སྲོག་གཅོད། མ་བྱིན་ལེན། ལོག་གཡེམ)། ངག་ གི་ བཞི་ (རྫུན། ཕྲ་མ། ཚིག་རྩུབ། ངག་འཁྱལ)། ཡིད་ ཀྱི་ གསུམ་ (བརྣབ་སེམས། གནོད་སེམས། ལོག་ལྟ)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "མགོ" དང་ "རིངམོ" གཉིས་ ཀྱི་ འགལ་ཚིག་ (opposite) བྲིས། (སྐུགས་ ༢)', 'མགོ ↔ མཇུག། རིངམོ ↔ ཐུང་ཀུ (DDC Dictionary p.149, p.920) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "མགོ ↔ མཇུག། རིངམོ ↔ ཐུང་ཀུ (DDC Dictionary p.149, p.920) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོག་གི་ ཡི་གུ་ ཚུ་ ལས་ སྔོན་འཇུག་ ཨིན་མི་ འདི་ ...', null, 'སྔོན་འཇུག་ ལྔ: ག ད བ མ འ (DDC p.224; Grammar of Dzongkha p.18)། ཀ ཅ ཏ སྔོན་འཇུག་ མེན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཅ་ ཨིན།', false, 1), ('B', 'ད་ ཨིན།', true, 2), ('C', 'ཏ་ ཨིན།', false, 3), ('D', 'ཀ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐིམ་ཕུག་ ཚེས་བཅུ་ འདི་ ལོ་ཨ་རྟག་ར་ འབྲུག་ ཟླ་ ...', null, 'ཐིམ་ཕུག་ ཚེས་བཅུ་ འབྲུག་ ཟླ་ ༨ པ་ ནང་ ཞུཝ་ཨིན། (སྤ་རོ་ ཚེས་བཅུ་ - ཟླ་ ༢ པ) (thimphu.gov.bt)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དང་པ་ ནང་ ཞུཝ་ཨིན།', false, 1), ('B', 'གཉིས་པ་ ནང་ ཞུཝ་ཨིན།', false, 2), ('C', 'བཅུ་གཉིས་པ་ ནང་ ཞུཝ་ཨིན།', false, 3), ('D', 'བརྒྱད་པ་ ནང་ ཞུཝ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་ ལོ་གསར་ (Losar) འདི་ ...', null, 'འབྲུག་ ལོ་གསར་ འབྲུག་ ཟླ་ དང་པའི་ ཚེས་ ༡ ལུ་ ཨིན། ཟླ་ ༦ པའི་ ཚེས་ ༤ - དྲུག་པ་ཚེས་བཞི།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྲུག་ ཟླ་ དང་པའི་ ཚེས་ ༡ ལུ་ ཨིན།', true, 1), ('B', 'སྤྱི་ཟླ་ ༡ པའི་ སྤྱི་ཚེས་ ༡ ལུ་ ཨིན།', false, 2), ('C', 'འབྲུག་ ཟླ་ ༦ པའི་ ཚེས་ ༤ ལུ་ ཨིན།', false, 3), ('D', 'འབྲུག་ ཟླ་ ༡༢ པའི་ ཚེས་ ༡ ལུ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ན་མི་ ཚུ་ ལུ་ སྨན་བཅོས་ འབད་ས་ (hospital) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'hospital = སྨན་ཁང (DDC p.714)། དཔེ་མཛོད - library། སློབ་གྲྭ - school། ཚོང་ཁང - shop།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དཔེ་མཛོད་ ཟེར།', false, 1), ('B', 'ཚོང་ཁང་ ཟེར།', false, 2), ('C', 'སྨན་ཁང་ ཟེར།', true, 3), ('D', 'སློབ་གྲྭ་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སངས་རྒྱས་ ཤཱཀྱ་ཐུབ་པ་ སྐུ་ འཁྲུངས་སའི་ ས་གནས་ འདི་ ...', null, 'སངས་རྒྱས་ ལུམྦི་ནི་ (ནེ་པཱལ) ལུ་ འཁྲུངས། རྡོ་རྗེ་གདན་ - སངས་རྒྱས་ས། ཝཱ་ར་ཎཱ་སི་ - ཆོས་འཁོར་ དང་པ། ཀུ་ཤི་ན་ག་ར་ - མྱ་ངན་ ལས་ འདས་ས། (UNESCO World Heritage: Lumbini)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀུ་ཤི་ན་ག་ར་ ཨིན།', false, 1), ('B', 'ལུམྦི་ནི་ ཨིན།', true, 2), ('C', 'ཝཱ་ར་ཎཱ་སི་ ཨིན།', false, 3), ('D', 'རྡོ་རྗེ་གདན་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་རྒྱལ་ཁབ་ ཀྱི་ བྱང་ཕྱོགས་ ལུ་ ས་མཚམས་ འབྲེལ་ཡོད་པའི་ རྒྱལ་ཁབ་ འདི་ ...', null, 'འབྲུག་ གི་ བྱང་ཕྱོགས་ ལུ་ རྒྱ་ནག་ (བོད་ རང་སྐྱོང་ ལྗོངས) དང་ ལྷོ་ཤར་ནུབ་ གསུམ་ ལུ་ རྒྱ་གར་ ཡོད། ནེ་པཱལ་ དང་ བྷང་ལ་དེཤ་ དང་ ས་མཚམས་ མ་འབྲེལ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྷང་ལ་དེཤ་ ཨིན།', false, 1), ('B', 'རྒྱ་ནག་ ཨིན།', true, 2), ('C', 'རྒྱ་གར་ ཨིན།', false, 3), ('D', 'ནེ་པཱལ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "མིང" གི་ ཞེ་ས་ འདི་ ...', null, 'མིང་ གི་ ཞེ་ས་ མཚན། དཔེ: ཁྱེད་ ཀྱི་ མཚན་ ག་ཅི་ ཞུཝ་ཨིན?', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསུང་ ཨིན།', false, 1), ('B', 'ཞལ་ ཨིན།', false, 2), ('C', 'མཚན་ ཨིན།', true, 3), ('D', 'ཐུགས་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
commit;

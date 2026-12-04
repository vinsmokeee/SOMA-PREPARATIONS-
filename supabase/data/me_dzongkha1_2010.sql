-- ME Paper I (Dzongkha category): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཀ༽ བརྡ་བརྒྱུད་དང་བརྡ་དོན་འཕྲུལ་རིག་གིས་ རང་གི་ལམ་ལུགས་བཟང་པོ་ཚུ་ མི་ཉམས་རྒྱུན་སྐྱོང་འབད་ནི་ལུ་ གྲོགས་རམ་འབད་འོང་ཟེར་མི་ དོན་ཚན་འདི་ལུ་ དགག་པ་དང་ ཡང་ན་ སྒྲུབ་པའི་བསམ་འཆར་ཅིག་བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ད་རེས་ནངས་པ་ རྒྱང་མཐོང་ རླུང་འཕྲིན་ ཁ་པར་ དང་ ཡོངས་འབྲེལ་ ཚུ་ འབྲུག་ ནང་ ཁྱབ་ ཡོད། ང་གིས་ "ལམ་ལུགས་ རྒྱུན་སྐྱོང་ ལུ་ གྲོགས་རམ་ འབདཝ་ཨིན" ཟེར་ བའི་ ཕྱོགས་ ལུ་ རྒྱབ་སྐྱོར་ འབད།
ཁུངས: ༡. རྫོང་ཁ་ ནང་ གི་ ལས་རིམ། གསར་ཤོག། ཡིག་ཆ་ ཚུ་ གིས་ སྐད་ཡིག་ ཡར་འཕེལ། ༢. ཚེས་བཅུ། ལོ་གསར། རྒྱལ་ཡོངས་དུས་ཆེན་ ཚུ་ ཁྱིམ་ ནང་ ལས་ ར་ བལྟ་ ཚུགས། ༣. སྒྲིག་ལམ་རྣམ་གཞག། སྒྲ་གཞས། ལོ་རྒྱུས་ ཚུ་ བརྙན་འཕྲིན་ དང་ ཡོངས་འབྲེལ་ ནང་ ཉར་ ཚུགས། ༤. ཕྱི་རྒྱལ་ ལུ་ ཡོད་ མི་ འབྲུག་མི་ ཚུ་ ལུ་ ཡང་ ལམ་སྲོལ་ ཁྱབ།
ཉེན་ཁ་ དང་ ཐབས་ལམ: ཕྱི་རྒྱལ་ གྱི་ ལམ་ལུགས་ ཀྱི་ ཤུགས་རྐྱེན་ ཡང་ ཡོད་ - རང་ གི་ སྐད་ ནང་ ལས་རིམ་ ལེགས་ཤོམ་ བཟོ། ཕམ་ དང་ སློབ་གྲྭ་ གིས་ ལམ་སྟོན་ འབད།
མཇུག་བསྡུ: བརྡ་བརྒྱུད་ འདི་ ལག་ཆ་ ཅིག་ ཨིན། ལེགས་ཤོམ་ ལག་ལེན་ འཐབ་ པ་ ཅིན་ ལམ་ལུགས་ རྒྱུན་སྐྱོང་ ལུ་ ཕན་ཐོགས་ ཆེ།', null, '[{"point": "སྒྲུབ་པ་: རྒྱང་མཐོང། རླུང་འཕྲིན། གསར་ཤོག། ཡོངས་འབྲེལ་ བརྒྱུད་དེ་ ལམ་སྲོལ། སྐད་ཡིག། དུས་ཆེན། གཞས་ཚིག། སྒྲིག་ལམ་རྣམ་གཞག་ ཚུ་ མི་སེར་ ག་ར་ལུ་ ཁྱབ། ན་གཞོན་ ལུ་ ཤེས་ཡོན། ཡིག་ཐོག་ ལུ་ བཀོད་ དེ་ ཉར།", "marks": 6}, {"point": "དགག་པ་ / ཉེན་ཁ་: ཕྱི་རྒྱལ་ གྱི་ ལམ་ལུགས། གྱོན་ཆས། གཞས། ཟ་འཐུང་ ཚུ་གི་ ཤུགས་རྐྱེན་ ཆེ་ - རང་ གི་ ལམ་སྲོལ་ ཉམས་ ཉེན། ཐབས་ལམ་: རང་ གི་ སྐད་ ནང་ ལས་རིམ། ཕམ་ དང་ སློབ་གྲྭ་ གི་ ལམ་སྟོན། རང་ གི་ བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "Original asked for at least 300 words; 2025 instructions used."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ ཤ་སྙིང་རྗེ་ཅན་གྱིས་ཟ། ཆང་དམ་ཚིག་ཅན་གྱིས་འཐུང་། ཟེར་སླབ་སྲོལ་ཡོད་མི་འདི་ ནང་པའི་ཆོས་དང་ གསོ་བ་རིག་པའི་ལྟ་བ་དང་ མཐུན་པ་ཅིན་ མཐུན་པའི་བདེན་ཁུངས་བཀལ་ནི་དང་ མ་མཐུན་པ་ཅིན་ མ་མཐུན་པའི་བདེན་ཁུངས་བཀལ་ཏེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: "ཤ་ སྙིང་རྗེ་ཅན་ གྱིས་ ཟ། ཆང་ དམ་ཚིག་ཅན་ གྱིས་ འཐུང" ཟེར་ བའི་ དཔེ་ཚིག་ འདི་ ཆོས་ དང་ གསོ་རིག་ གཉིས་ཆ་ ར་ གི་ ལྟ་བ་ ལས་ དཔྱད་ ཞིབ་ འབད།
ཆོས་ ཀྱི་ ལྟ་བ: སྲོག་ཆགས་ ལུ་ བྱམས་སྙིང་རྗེ་ དང་ སྲོག་གཅོད་ སྤང་ དགོ། ཤ་ ཟ་ པ་ ཅིན་ སེམས་ཅན་ དེ་ ལུ་ སྙིང་རྗེ་ དང་ སྨོན་ལམ་ གྱི་ སེམས་ ཡོད་ དགོ། ཆང་ - དགེ་བསྙེན་ གྱི་ སྡོམ་པ་ ནང་ སྤང་ བྱ་ ཨིན། གསང་སྔགས་ ནང་ ཚོགས་ ཀྱི་ དམ་རྫས་ སྦེ་ ཚད་ ལྡན་ ལག་ལེན་ འཐབ་ ཟེར་ བཤད།
གསོ་རིག་ གི་ ལྟ་བ: ཤ་ གིས་ ལུས་ ལུ་ སྟོབས་ བྱིན་ ཏེ་ རླུང་ གི་ ནད་ ལུ་ ཕན། ཆང་ ཉུང་ཀུ་ ཅིག་ གིས་ མེ་དྲོད་ སྐྱེད་ རུང་ ལྷག་པར་ འཐུང་ ན་ མཆིན་པ་ དང་ སེམས་ ལུ་ གནོད།
མཇུག་བསྡུ: དཔེ་ཚིག་ འདི་གིས་ ཟ་ འཐུང་ འབད་ མི་ འདི་ སྙིང་རྗེ་ དང་ ཚད་ ལྡན་ གྱི་ ཐོག་ ལས་ འབད་ དགོ་ ཟེར་ སྟོན་ - ཆོས་ དང་ གསོ་རིག་ གཉིས་ཆ་ ར་ དང་ ཆ་ཤས་ ཅིག་ ལུ་ མཐུན།', null, '[{"point": "ནང་པའི་ ཆོས་ ཀྱི་ ལྟ་བ་: སྲོག་ཆགས་ ལུ་ བྱམས་སྙིང་རྗེ། སྲོག་གཅོད་ སྤང་། ཤ་ ཟ་ རུང་ སྨོན་ལམ་ དང་ སྙིང་རྗེ་ གི་ སེམས་ ཡོད་ དགོ། ཆང་ - དགེ་བསྙེན་ གྱི་ སྡོམ་པ་ ནང་ ཆང་ སྤང་; གསང་སྔགས་ ནང་ ཚོགས་ ཀྱི་ དམ་རྫས་ སྦེ་ ཚད་ ལྡན། (ཁུངས་ ཅན་ གྱི་ བསམ་འཆར་ ག་འབད་ རུང་ ཆོག)", "marks": 6}, {"point": "གསོ་བ་རིག་པ་: ཤ་ - ལུས་ ལུ་ སྟོབས་ཤུགས། རླུང་ ནད་ ལུ་ ཕན; ཆང་ ཚད་ ལྡན་ ཏེ་ ཉུང་ཀུ་ - མེ་དྲོད་ སྐྱེད; ལྷག་པར་ འཐུང་ ན་ མཆིན་པ་ དང་ སེམས་ ལུ་ གནོད། ཐ་མ་ རང་ གི་ བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "Original asked for at least 300 words; 2025 instructions used."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཀ༽ ཁྱོད་ མཐོ་རིམ་ཤེས་ཚད་མཐར་འཁྱོལ་ཚར་བའི་ཤུལ་ལུ་ གཞུང་མིན་ཚོགས་པ་ཅིག་ནང་ ལས་བླངས་ཀྱི་སྒོ་ལས་ ལཱ་འབད་ནིའི་ དང་འདོད་ཡོད་པའི་སྐོར་ལས་ ཕམ་ ༢ ལུ་ཡི་གུ་ཅིག་བྲིས། ཡི་གུ་ནང་ དང་འདོད་བསྐྱེད་དགོ་པའི་རྒྱུ་མཚན་ལྔ་ལས་མ་ཉུངམ་ཅིག་ ཁ་གསལ་འབད་བཀོད་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
ཐིམ་ཕུག། ཟླ་ཚེས་ ......
དྲིན་ཅན་ ཕམ་ གཉིས་ ཀྱི་ དྲུང་ ལུ།
ཕམ་ གཉིས་ སྐུ་ཁམས་ བཟང་ ཡོད་ག། ང་ ཡང་ བདེ་ཏོག་ཏོ་ ཡོད།
བར་དོན: ང་ མཐོ་རིམ་ ཤེས་ཚད་ མཐར་འཁྱོལ་ ཞིནམ་ལས་ གཞུང་མིན་ཚོགས་པ་ ཅིག་ ནང་ ལས་བླངས་ སྦེ་ ཟླ་ངོ་ དྲུག་ ཀྱི་ རིང་ ལཱ་ འབད་ ནི་ ལུ་ དང་འདོད་ ཡོད། རྒྱུ་མཚན: ༡. མི་སྡེ་ དང་ དཀའ་ངལ་ ཅན་ གྱི་ མི་ ཚུ་ ལུ་ ཞབས་ཏོག་ ཞུ་ ཚུགས། ༢. ལག་ཤེས་ དང་ ལཱ་ གི་ ཉམས་མྱོང་ ཐོབ། ༣. ཤུལ་ མ་ ལཱ་ཐོབ་ ནི་ ལུ་ ཕན། ༤. དུས་ཚོད་ སྟོངམ་ སྦེ་ མ་སྡོད་ པར་ ལེགས་ཤོམ་ ལག་ལེན་ འཐབ། ༥. རྒྱལ་ཁབ་ ཀྱི་ གོང་འཕེལ་ ལུ་ ཆ་ཤས་ བསྣམ།
མཇུག: ཕམ་ གཉིས་ ཀྱིས་ གནང་བ་ དང་ བསླབ་བྱ་ གནང་ ཟེར་ ཞུ། ཁྱོད་ ཀྱི་ བུ་ / བུམོ་ ......', null, '[{"point": "གཏང་ཡིག་ བཀོད་རྣམ་ (ཁ་བྱང་ དང་ ཟླ་ཚེས། ཕམ་ ལུ་ བརྩི་བཀུར་ གྱི་ ཁ་བྱང། འཚམས་འདྲི། བར་དོན། མཇུག་ཚིག། མིང)", "marks": 4}, {"point": "ལས་བླངས་ ཀྱི་ ལཱ་ དང་ གཞུང་མིན་ཚོགས་པ་ གི་ ངོ་སྤྲོད; རྒྱུ་མཚན་ ལྔ་ (མི་སྡེ་ ལུ་ ཞབས་ཏོག། ལག་ཤེས་ དང་ ཉམས་མྱོང། ལཱ་ཐོབ་ ནིའི་ གོ་སྐབས། རང་ གི་ སྤྲོ་བ། རྒྱལ་ཁབ་ ལུ་ ཕན) - རེ་ལུ་ ༡", "marks": 7}, {"point": "ཕམ་ ལུ་ ཞེ་ས་ དང་ བརྩི་བཀུར་ གྱི་ ཚིག་སྦྱོར། ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྤྱི་ཟླ་ ༡༡ པའི་ཚེས་ ༡ འདི་ ག་ཅིའི་ཉིནམ་འབད་བརྩི་སྲུང་ཞུཝ་སྨོ? (སྐུགས་ ༢)', 'མི་དབང་ འབྲུག་རྒྱལ་ ལྔ་པ་ འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་ མཆོག་ གི་ མངའ་གསོལ་ དུས་ཆེན་ གྱི་ ཉིནམ། (སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༡༡ པའི་ ཚེས་ ༡ ལུ་ མངའ་གསོལ་ གནང)', null, '[{"point": "མི་དབང་ འབྲུག་རྒྱལ་ ལྔ་པ་ འཇིགས་མེད་གེ་སར་རྣམ་རྒྱལ་དབང་ཕྱུག་ མཆོག་ གི་ མངའ་གསོལ་ དུས་ཆེན་ གྱི་ ཉིནམ། (སྤྱི་ལོ་ ༢༠༠༨ སྤྱི་ཟླ་ ༡༡ པའི་ ཚེས་ ༡ ལུ་ མངའ་གསོལ་ གནང)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "Source: https://en.wikipedia.org/wiki/Public_holidays_in_Bhutan (Coronation Day, 1 November)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ཀྱི་གོང་འཕེལ་གྱི་ལྟ་བའམ་གཞི་རྩ་གཙོ་བོ་ ག་ཅི་ལུ་བཞག་པ་སྨོ? (སྐུགས་ ༢)', 'རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ (Gross National Happiness) - མི་དབང་ འབྲུག་རྒྱལ་ བཞི་པ་ མཆོག་ གིས་ གསུངས་ མི་ ལྟ་བ།', null, '[{"point": "རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ (Gross National Happiness) - མི་དབང་ འབྲུག་རྒྱལ་ བཞི་པ་ མཆོག་ གིས་ གསུངས་ མི་ ལྟ་བ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "Source: https://en.wikipedia.org/wiki/Gross_National_Happiness ."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་དུས་ད་ལྟ་བ་སྟོན་པའི་བྱ་ཚིག་གི་ཚིག་གྲོགས་ ག་ཅི་རང་སྨོ? (སྐུགས་ ༢)', 'བྱ་ཚིག་ གི་ རྗེས་ ལུ་ "དོ" / "དོ་བས" (དཔེར་ན་ ཟ་དོ། ལྷབ་དོ) དང་ "ཨིན" / "ཨིན་པས" (དཔེར་ན་ ཟཝ་ཨིན་པས) ཚུ་ སྦྱར། (Grammar of Dzongkha pp.179, 186) - ཚིག་གྲོགས་ ༡ དཔེ་ ༡', null, '[{"point": "བྱ་ཚིག་ གི་ རྗེས་ ལུ་ \"དོ\" / \"དོ་བས\" (དཔེར་ན་ ཟ་དོ། ལྷབ་དོ) དང་ \"ཨིན\" / \"ཨིན་པས\" (དཔེར་ན་ ཟཝ་ཨིན་པས) ཚུ་ སྦྱར། (Grammar of Dzongkha pp.179, 186) - ཚིག་གྲོགས་ ༡ དཔེ་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Typed from a scan - compare with the RCSC PDF.", "The question allows more than one present-tense form; any correct ending with an example earns the marks - editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper I", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'K10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁ༽ ཁྱོད་རའི་ ནུ་ཆུང་ བསྟན་འཛིན་ མཐོ་རིམ་སློབ་གྲྭ་ནང་ ལྷབ་དོ་ཡོདཔ་ལས་ ཆ་རོགས་ལ་ལོ་ཅིག་ སྨྱོ་རྫས་དང་ ཆང་ལུ་ འཛུལ་ཡོད་པའི་ གནས་ཚུལ་ ཐོས་ཏེ་ སེམས་ཁར་ བཅངས་ཏེ་ཡོད་པའི་ སྐོར་ལས་ ཁོ་ལུ་ ད་རིས་ནངས་པའི་ ལམ་ལུགས་ཐོག་ལུ་ གཏང་ཡིག་ཅིག་བྲིས། ཡི་གུ་ནང་ སྨྱོ་རྫས་ཀྱི་གནོད་པ་ དང་ དེ་ལས་ ཡུད་སྡོད་ཐབས་ ལྔ་ལས་ མ་ཉུངམ་ཅིག་ བཀོད་དགོ།', 'ལན་གྱི་དཔེ་ (outline)
ཀརྨ། ཐིམ་ཕུག། ཟླ་ཚེས་ ......
གཅེས་པའི་ ནུ་ཆུང་ བསྟན་འཛིན།
ཁྱོད་ བདེ་ཏོག་ཏོ་ ཡོད་ག། ང་ དང་ ཕམ་ ཚུ་ ཡང་ བདེ་ཏོག་ཏོ་ ཡོད།
བར་དོན: ཁྱོད་ ཀྱི་ ཆ་རོགས་ ལ་ལོ་ ཅིག་ སྨྱོ་རྫས་ དང་ ཆང་ ལུ་ འཛུལ་ ཡོད་ ཟེར་ ཐོས་ ཏེ་ ང་ སེམས་ཁར་ བཅངས་ ཡི། སྨྱོ་རྫས་ ཀྱིས་ ལུས་ སེམས་ ལུ་ གནོད་ ཞིནམ་ལས་ སློབ་སྦྱོང་ ཉམས། ཁྲིམས་ ཀྱི་ ཉེས་པ་ ཕོག་ ཚུགས། ཁྱིམ་ཚང་ ལུ་ ཡང་ སྡུག་བསྔལ་ འབྱུང།
ཡུད་སྡོད་ ཐབས: ༡. ཆ་རོགས་ ལེགས་ཤོམ་ གདམ། ༢. ཆ་རོགས་ གིས་ སྟེར་ རུང་ "མེདཔ" ཟེར་ སླབ་ ནི་ གི་ སྙིང་སྟོབས་ བསྐྱེད། ༣. རྩེད་འགྲན་ དང་ ལས་བླངས་ ཀྱི་ ལཱ་ ནང་ འཛུལ། ༤. སློབ་སྦྱོང་ ལུ་ ཤུགས་ བསྐྱེད། ༥. དཀའ་ངལ་ ཡོད་ པ་ ཅིན་ ང་ ཡང་ན་ ཕམ་ སློབ་དཔོན་ གྲོས་སྟོན་པ་ ལུ་ སླབ།
མཇུག: ཁྱོད་ ལུ་ ཡིད་ཆེས་ ཡོད། ལན་ རེ་སྒུག་ འབད་ སྡོད་ ནི། ཁྱོད་ ཀྱི་ ཨ་ཞེ / ཨ་ཅོ་ ཀརྨ།', null, '[{"point": "ད་རིས་ནངས་ པའི་ གཏང་ཡིག་ བཀོད་རྣམ་ (གཏང་མི་ གི་ ཁ་བྱང་ དང་ ཟླ་ཚེས། ནུ་ཆུང་ བསྟན་འཛིན་ ལུ་ ཁ་བྱང། འཚམས་འདྲི། བར་དོན། མཇུག་ཚིག། མིང)", "marks": 4}, {"point": "སྨྱོ་རྫས་ ཀྱི་ གནོད་པ་ (ལུས་ སེམས། སློབ་སྦྱོང། ཁྲིམས། ཁྱིམ་ཚང) དང་ ཡུད་སྡོད་ ཐབས་ ལྔ་ (ཆ་རོགས་ ལེགས་ཤོམ་ གདམ། རྩེད་འགྲན་ / ལས་བླངས། སློབ་སྦྱོང་ ལུ་ ཤུགས། ཕམ་ / སློབ་དཔོན་ / གྲོས་སྟོན་ པ་ ལུ་ སླབ། མེདཔ་ཟེར་ སླབ་ ནི) - རེ་ལུ་ ༡", "marks": 7}, {"point": "ནུ་ཆུང་ ལུ་ བརྩེ་བ་ དང་ ཉེ་ཏོག་ཏོ་ གི་ ཚིག་སྦྱོར། ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "Replaces the 2010 thank-you letter to a teacher (repeat of a live letter; several words also unreadable)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

༉ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ས་གནས་མང་ཤོས་ཅིག་ནང་ ཀེ་ཧང་འདི་ ཞིང་ཁ་དང་ ལམ་འགྲམ་ ཁྱིམ་གྱི་མཐའ་འཁོར་ཚུ་ནང་ རང་བཞིན་གྱིས་སྐྱེས་ཏེ་ཡོདཔ་ཨིན། སྔར་ཡུན་རིང་ཅིག་ལས་ར་ གཡུས་ཁའི་མི་ཚུ་གིས་ ཀེ་ཧང་གི་ལོ་མ་དང་ ཡལ་ག་ཚུ་ བཏོག་སྟེ་ ཕག་ཟས་སྦེ་ བསྐོལ་ཏེ་ ཕགཔ་ལུ་སྟེར་སྲོལ་ཡོདཔ་ཨིན། དེ་བསྒང་ ཀེ་ཧང་འདི་ སྨྱོ་རྫས་ཅིག་ཨིན་ཟེར་ ཤེས་མི་ཡང་ ཉུང་ཤས་ཅིག་ལས་མེདཔ་ཨིན།

ད་རེས་ནངས་པ་ ཕྱི་རྒྱལ་གྱི་ལམ་ལུགས་དང་འབྲེལ་བ་ ཡར་འཕེལ་འགྱོཝ་ད་ ན་གཞོན་ལ་ལོ་ཅིག་གིས་ ཀེ་ཧང་འདི་ ཏམ་ཁུ་བཟུམ་སྦེ་འཐེན་ཏེ་ བཟི་ནིའི་དོན་ལུ་ ལག་ལེན་འཐབ་མི་ མཐོང་དོ། ཀེ་ཧང་འཐེན་ཏེ་ བཟི་སྟེ་ཡོད་པའི་སྐབས་ མི་དེ་གི་ དྲན་ཤེས་ཉམས་ཏེ་ མ་འོས་པའི་ལཱ་ཚུ་ འབད་ནི་དང་ སྣུམ་འཁོར་བཏང་བ་ཅིན་ འཐུག་རྐྱེན་ཡང་ འབྱུང་ཉེན་ཡོདཔ་ཨིན། ཡུན་རིང་ཅིག་ ལག་ལེན་འཐབ་པ་ཅིན་ དྲན་ཤེས་ཉམས་ནི་ སེམས་ཀྱི་ནད་ཕོག་ནི་ གློ་བའི་ནད་ཕོག་ནི་ ལ་སོགས་པའི་ ལུས་སེམས་ཀྱི་གནོད་པ་ཚུ་ འབྱུང་ཉེན་ཡོདཔ་ཨིན། དེ་མ་ཚད་ སློབ་སྦྱོང་དང་ ལཱ་ཚུ་ཡང་ ཉམས་ཏེ་ ཁྱིམ་ཚང་དང་མི་སྡེ་ལུ་ ཉེས་སྐྱོན་ཡང་ འབྱུངམ་ཨིན།

ན་གཞོན་ཚུ་ སྨྱོ་རྫས་ལུ་འཛུལ་བའི་ རྒྱུ་རྐྱེན་ཚུ་ཡང་ མ་འདྲཝ་སྦེ་ཡོདཔ་ཨིན། ཆ་རོགས་ངན་པའི་ཤུགས་རྐྱེན་ ལཱ་གཡོག་མེད་པར་ དུས་ཚོད་སྟོངམ་སྦེ་སྡོདཔ་ ཁྱིམ་ཚང་ནང་ ཕམ་གྱི་བརྩེ་བ་དང་ ལྟ་རྟོག་མ་ལྡངམ་ ཡང་ན་ སེམས་ཁར་ སྐྱོ་བ་དང་ ཁོང་ཁྲོ་ཡོདཔ་ ཚུ་ཨིན།

སྨྱོ་རྫས་ཀྱི་ཉེན་ཁ་ལས་ ན་གཞོན་ཚུ་ སྲུང་སྐྱོབ་འབད་ནིའི་དོན་ལུ་ ཕམ་ཚུ་གིས་ ཁྱིམ་ཚང་ནང་ བརྩེ་བ་དང་ ལྟ་རྟོག་ལེགས་ཤོམ་འབད་ནི་ སློབ་གྲྭ་ཚུ་ནང་ སྨྱོ་རྫས་ཀྱི་གནོད་པའི་སྐོར་ལས་ ཤེས་ཡོན་བྱིན་ནི་ རྩེད་འགྲན་དང་ ལས་བླངས་ཀྱི་ལཱ་ཚུ་ནང་ ན་གཞོན་ཚུ་ བཅུག་ནི་ ལ་སོགས་པ་ གལ་ཆེ། ལམ་འགྲམ་ཚུ་ནང་ སྐྱེས་ཡོད་པའི་ ཀེ་ཧང་ཚུ་ མི་སྡེ་གིས་ མཉམ་འབྲེལ་འབད་ བཏོན་ཏེ་ མེར་བསྲེག་ནི་ཡང་ ཐབས་ལམ་ཅིག་ཨིན།

༡༽ སྔར་ གཡུས་ཁའི་མི་ཚུ་གིས་ ཀེ་ཧང་འདི་ ག་ཅི་ལུ་ ལག་ལེན་འཐབ་ཨིན་ན་ དེ་བསྒང་ ཀེ་ཧང་གི་སྐོར་ལས་ ག་ཅི་བཟུམ་སྦེ་ ཤེས་ཡོདཔ་ཨིན་ན? (སྐུགས་ ༣)', 'སྔར་ གཡུས་ཁ་ གི་ མི་ ཚུ་གིས་ ཀེ་ཧང་ གི་ ལོ་མ་ དང་ ཡལ་ག་ བཏོག་ སྟེ་ བསྐོལ་ ཞིནམ་ལས་ ཕག་ཟས་ སྦེ་ ཕགཔ་ ལུ་ སྟེར་ སྲོལ་ ཡོདཔ་ཨིན། དེ་བསྒང་ ཀེ་ཧང་ འདི་ སྨྱོ་རྫས་ ཅིག་ ཨིན་ ཟེར་ ཤེས་ མི་ ཉུང་ཤས་ ཅིག་ ལས་ མེདཔ་ཨིན།', null, '[{"point": "ཕག་ཟས་ སྦེ་ - ལོ་མ་ དང་ ཡལ་ག་ བཏོག་ སྟེ་ བསྐོལ་ ཏེ་ ཕགཔ་ ལུ་ སྟེར།", "marks": 2}, {"point": "དེ་བསྒང་ སྨྱོ་རྫས་ ཅིག་ ཨིན་ ཟེར་ ཤེས་ མི་ ཉུང་ཤས་ ཅིག་ ལས་ མེད།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "New passage on the same topic as the 2010 passage (cannabis and drug abuse), which could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-dzongkha-1-2010b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ ཀེ་ཧང་ ཡུན་རིང་ཅིག་ ལག་ལེན་འཐབ་པ་ཅིན་ ལུས་སེམས་ལུ་ གནོད་པ་ ག་ཅི་ར་ འབྱུང་ཉེན་ཡོད་ག་ གསུམ་བྲིས། (སྐུགས་ ༣)', 'ཀེ་ཧང་ ཡུན་རིང་ ཅིག་ ལག་ལེན་ འཐབ་ པ་ ཅིན་ ༡. དྲན་ཤེས་ ཉམས་ ནི། ༢. སེམས་ ཀྱི་ ནད་ ཕོག་ ནི། ༣. གློ་བའི་ ནད་ ཕོག་ ནི་ ཚུ་ འབྱུང་ ཉེན་ ཡོདཔ་ཨིན།', null, '[{"point": "ཡིག་རྒྱུགས་ ནང་ ལས་ གསུམ་ (རེ་ལུ་ ༡): དྲན་ཤེས་ ཉམས། སེམས་ ཀྱི་ ནད་ ཕོག། གློ་བའི་ ནད་ ཕོག། (སློབ་སྦྱོང་ དང་ ལཱ་ ཉམས་ ཡང་ ཆོག)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "New passage on the same topic as the 2010 passage (cannabis and drug abuse), which could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-dzongkha-1-2010b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ ཡིག་རྒྱུགས་ནང་ལྟར་ ན་གཞོན་ཚུ་ སྨྱོ་རྫས་ལུ་འཛུལ་བའི་ རྒྱུ་རྐྱེན་ གསུམ་བྲིས། (སྐུགས་ ༣)', '༡. ཆ་རོགས་ ངན་པ་ གི་ ཤུགས་རྐྱེན། ༢. ལཱ་གཡོག་ མེད་ པར་ དུས་ཚོད་ སྟོངམ་ སྦེ་ སྡོདཔ། ༣. ཁྱིམ་ཚང་ ནང་ ཕམ་ གྱི་ བརྩེ་བ་ དང་ ལྟ་རྟོག་ མ་ལྡངམ། (ཡང་ན་ སེམས་ཁར་ སྐྱོ་བ་ དང་ ཁོང་ཁྲོ་ ཡོདཔ)', null, '[{"point": "གསུམ་ (རེ་ལུ་ ༡): ཆ་རོགས་ ངན་པའི་ ཤུགས་རྐྱེན། ལཱ་གཡོག་ མེད་ པར་ དུས་ཚོད་ སྟོངམ་ སྦེ་ སྡོདཔ། ཕམ་ གྱི་ བརྩེ་བ་ དང་ ལྟ་རྟོག་ མ་ལྡངམ། སེམས་ཁར་ སྐྱོ་བ་ / ཁོང་ཁྲོ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "New passage on the same topic as the 2010 passage (cannabis and drug abuse), which could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-dzongkha-1-2010b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ ན་གཞོན་ཚུ་ སྨྱོ་རྫས་ལས་ སྲུང་སྐྱོབ་འབད་ནི་ལུ་ ཁྱོད་ཀྱིས་ ག་ཅི་འབད་ཚུགས་ག་ ཁྱོད་རའི་བསམ་འཆར་བྲིས། (སྐུགས་ ༣)', 'ང་གིས་ ༡. ཆ་རོགས་ ཚུ་ ལུ་ སྨྱོ་རྫས་ ཀྱི་ གནོད་པ་ སླབ་ ཏེ་ ཤེས་ཡོན་ བྱིན་ ནི། ༢. རང་ ཡང་ སྨྱོ་རྫས་ སྟེར་ རུང་ མེདཔ་ ཟེར་ སླབ་ ནི། ༣. རྩེད་འགྲན་ དང་ ལས་བླངས་ ཀྱི་ ལཱ་ ནང་ ཆ་རོགས་ ཚུ་ ཡང་ བཅུག་ ནི། ༤. ལམ་འགྲམ་ ལུ་ སྐྱེས་ ཡོད་ པའི་ ཀེ་ཧང་ བཏོན་ ཏེ་ བསྲེག་ ནི་ ལུ་ མཉམ་འབྲེལ་ འབད་ ནི། (བསམ་འཆར་ ཁུངས་ ཅན་ ཆོག)', null, '[{"point": "ཐབས་ལམ་ ཁུངས་ ཅན་ གཉིས་ (ཆ་རོགས་ ལུ་ སྨྱོ་རྫས་ ཀྱི་ གནོད་པ་ སླབ། རྩེད་འགྲན་ / ལས་བླངས་ ནང་ བཅུག། མེདཔ་ཟེར་ སླབ་ ནི། ཕམ་ སློབ་དཔོན་ ལུ་ སླབ། ཀེ་ཧང་ བཏོན་ ཏེ་ བསྲེག་ ནི་ ལུ་ མཉམ་འབྲེལ)", "marks": 2}, {"point": "རང་ གི་ བསམ་འཆར་ གསལ་ཏོག་ཏོ་ (ཡིག་རྒྱུགས་ ལས་ ལྷག་ པའི་ བསམ་འཆར་ ཆོག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "New passage on the same topic as the 2010 passage (cannabis and drug abuse), which could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-dzongkha-1-2010b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ཡིག་རྒྱུགས་འདི་ལུ་ མཚན་བྱང་ (title) འོས་ཤོམ་ཅིག་བཙུགས་ཏེ་ དེ་གི་རྒྱུ་མཚན་ བཀོད་དེ་བྲིས། (སྐུགས་ ༣)', 'མཚན་བྱང: "ཀེ་ཧང་ - ཕག་ཟས་ ལས་ སྨྱོ་རྫས་ ལུ"། རྒྱུ་མཚན: ཡིག་རྒྱུགས་ ནང་ ཀེ་ཧང་ སྔར་ ཕག་ཟས་ སྦེ་ ལག་ལེན་ འཐབ་ མི་ ལས་ ད་རེས་ ན་གཞོན་ ཚུ་གིས་ སྨྱོ་རྫས་ སྦེ་ འཐེན་ མི་ དང་ དེ་ གི་ གནོད་པ། རྒྱུ་རྐྱེན། ཐབས་ལམ་ ཚུ་ བཀོད་ ཡོདཔ་ ལས་ མཚན་བྱང་ འདི་གིས་ དོན་ཚན་ ག་ར་ སྟོན།', null, '[{"point": "མཚན་བྱང་ འོས་ཤོམ་ (དཔེར་ན་ \"ཀེ་ཧང་ དང་ ན་གཞོན\"། \"སྨྱོ་རྫས་ ཀྱི་ ཉེན་ཁ\")", "marks": 1}, {"point": "རྒྱུ་མཚན: ཡིག་རྒྱུགས་ ཀྱི་ དོན་ཚན་ གཙོ་བོ་ (ཀེ་ཧང་ ཕག་ཟས་ ལས་ སྨྱོ་རྫས་ ལུ་ འགྱུར། གནོད་པ། རྒྱུ་རྐྱེན། ཐབས་ལམ) ཚུད་ ཡོདཔ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "New passage on the same topic as the 2010 passage (cannabis and drug abuse), which could not be read with certainty."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-dzongkha-1-2010b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ ཆོས་སྐད་ཀྱི་ཚིགས་བཅད་ཚུ་ རྫོང་ཁའི་ངག་གཤིས་ནང་ལུ་ སྐད་སྒྱུར་འབད། (ཚིགས་བཅད་རེ་ལུ་ སྐུགས་ ༥ རེ་ ཡོངས་བསྡོམས་ ༢༠)

(རྒྱལ་སྲས་ཐོགས་མེད་བཟང་པོའི་ རྒྱལ་སྲས་ལག་ལེན་སོ་བདུན་མ་ནང་ལས)
ཀ༽ དལ་འབྱོར་གྲུ་ཆེན་རྙེད་དཀའ་ཐོབ་དུས་འདིར། །བདག་གཞན་འཁོར་བའི་མཚོ་ལས་བསྒྲལ་བྱའི་ཕྱིར། །ཉིན་དང་མཚན་དུ་གཡེལ་བ་མེད་པར་ནི། །ཐོས་བསམ་སྒོམ་པ་རྒྱལ་སྲས་ལག་ལེན་ཡིན། །

ཁ༽ ཡུལ་ངན་སྤངས་པས་ཉོན་མོངས་རིམ་གྱིས་འགྲིབ། །རྣམ་གཡེང་མེད་པས་དགེ་སྦྱོར་ངང་གིས་འཕེལ། །རིག་པ་དྭངས་པས་ཆོས་ལ་ངེས་ཤེས་སྐྱེ། །དབེན་པ་བསྟེན་པ་རྒྱལ་སྲས་ལག་ལེན་ཡིན། །

ག༽ ཡུན་རིང་འགྲོགས་པའི་མཛའ་བཤེས་སོ་སོར་འབྲལ། །འབད་པས་བསྒྲུབས་པའི་ནོར་རྫས་ཤུལ་དུ་ལུས། །ལུས་ཀྱི་མགྲོན་ཁང་རྣམ་ཤེས་མགྲོན་པོས་བོར། །ཚེ་འདི་བློས་བཏང་རྒྱལ་སྲས་ལག་ལེན་ཡིན། །

ང༽ གང་དང་འགྲོགས་ན་དུག་གསུམ་འཕེལ་འགྱུར་ཞིང་། །ཐོས་བསམ་སྒོམ་པའི་བྱ་བ་ཉམས་འགྱུར་ལ། །བྱམས་དང་སྙིང་རྗེ་མེད་པར་བྱེད་གྱུར་པའི། །སྡིག་གྲོགས་སྤོང་བ་རྒྱལ་སྲས་ལག་ལེན་ཡིན། །', 'ལན་གྱི་དཔེ།
ཀ༽ རྙེད་ དཀའ་ བའི་ དལ་འབྱོར་ གྱི་ མི་ལུས་ གྲུ་ཆེན་ བཟུམ་ ཅིག་ ཐོབ་ ཡོད་ པའི་ ད་རེས་ནངས་པ་ རང་ དང་ གཞན་ ཚུ་ འཁོར་བའི་ རྒྱ་མཚོ་ ནང་ ལས་ སྒྲོལ་ ནིའི་ དོན་ ལུ་ ཉིན་ དང་ མཚན་ ལེ་ལོ་ མ་བཞག་ པར་ ཐོས་ བསམ་ སྒོམ་ གསུམ་ འབད་ ནི་ འདི་ རྒྱལ་སྲས་ (བྱང་ཆུབ་སེམས་དཔའ) གི་ ལག་ལེན་ ཨིན།
ཁ༽ ཉེས་པ་ ཅན་ གྱི་ ས་གནས་ སྤངས་ པ་ ཅིན་ ཉོན་མོངས་ རིམ་བཞིན་ ཉུང་སུ་ འགྱོཝ་ཨིན། སེམས་ གཡེང་བ་ མེད་ པ་ ཅིན་ དགེ་བའི་ ལཱ་ རང་བཞིན་ གྱིས་ ཡར་འཕེལ་ འགྱོཝ་ཨིན། སེམས་ དྭངས་ ཏེ་ ཡོད་ པ་ ཅིན་ ཆོས་ ལུ་ ངེས་ཤེས་ སྐྱེཝ་ཨིན། དེ་འབདཝ་ ལས་ དབེན་ས་ ལུ་ བསྟེན་ ཏེ་ སྡོད་ ནི་ འདི་ རྒྱལ་སྲས་ ཀྱི་ ལག་ལེན་ ཨིན།
ག༽ ཡུན་རིང་ མཉམ་ སྡོད་ པའི་ ཆ་རོགས་ ཚུ་ ཡང་ སོ་སོ་ འབྲལ་ འགྱོ། འབད་བརྩོན་ གྱིས་ བསགས་ པའི་ ནོར་ཟོག་ ཚུ་ ཡང་ ཤུལ་ ལུ་ ལུས། ལུས་ ཟེར་ མི་ མགྲོན་ཁང་ འདི་ ལས་ རྣམ་ཤེས་ ཟེར་ མི་ མགྲོན་པོ་ འདི་ ཡང་ བཀོ་ སྟེ་ འགྱོ། དེ་འབདཝ་ ལས་ ཚེ་འདི་ གི་ ཞེན་པ་ བཏང་ ནི་ འདི་ རྒྱལ་སྲས་ ཀྱི་ ལག་ལེན་ ཨིན།
ང༽ མི་ ག་ཅི་ཅིག་ དང་ མཉམ་ སྡོད་ པ་ ཅིན་ དུག་གསུམ་ (འདོད་ཆགས། ཞེ་སྡང། གཏི་མུག) ཡར་འཕེལ་ འགྱོ་ ཞིནམ་ལས་ ཐོས་ བསམ་ སྒོམ་ པའི་ ལཱ་ ཉམས་ ཏེ་ བྱམས་པ་ དང་ སྙིང་རྗེ་ ཡང་ མེད་ པར་ བཟོ་ མི་ ཆ་རོགས་ ངན་པ་ དེ་ སྤངས་ ནི་ འདི་ རྒྱལ་སྲས་ ཀྱི་ ལག་ལེན་ ཨིན།', null, '[{"point": "ཀ༽ རྙེད་དཀའ་བའི་ དལ་འབྱོར་ མི་ལུས་ (གྲུ་ཆེན) ཐོབ། རང་ གཞན་ འཁོར་བའི་ རྒྱ་མཚོ་ ལས་ སྒྲོལ་ ནིའི་ དོན་ ལུ། ཉིན་མཚན་ ལེ་ལོ་ མེད་ པར། ཐོས་བསམ་སྒོམ་གསུམ། རྒྱལ་སྲས་ ཀྱི་ ལག་ལེན།", "marks": 5}, {"point": "ཁ༽ ཉེས་པ་ ཅན་ གྱི་ ས་གནས་ སྤངས་ ན་ ཉོན་མོངས་ རིམ་བཞིན་ ཉུང་། གཡེང་བ་ མེད་ ན་ དགེ་བ་ རང་བཞིན་ གྱིས་ འཕེལ། སེམས་ དྭངས་ ན་ ཆོས་ ལུ་ ངེས་ཤེས་ སྐྱེ། དབེན་ས་ བསྟེན།", "marks": 5}, {"point": "ག༽ ཡུན་རིང་ མཉམ་ སྡོད་ མི་ ཆ་རོགས་ སོ་སོ་ འབྲལ། འབད་བརྩོན་ གྱིས་ བསགས་ པའི་ ནོར་ ཤུལ་ ལུ་ ལུས། ལུས་ (མགྲོན་ཁང) ལས་ རྣམ་ཤེས་ (མགྲོན་པོ) འགྱོ། ཚེ་འདི་ གི་ ཞེན་པ་ བཏང།", "marks": 5}, {"point": "ང༽ མཉམ་ སྡོད་ ན་ དུག་གསུམ་ འཕེལ། ཐོས་བསམ་སྒོམ་ ཉམས། བྱམས་པ་ དང་ སྙིང་རྗེ་ མེད་ པར་ བཟོ་ མི་ ཆ་རོགས་ ངན་པ་ སྤངས།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "Replaces the 2010 translation (Sowa Rigpa prose + two verses), which had several unreadable syllables.", "Text: Gyalse Thogme Zangpo, 37 Practices of a Bodhisattva, verses 1, 3, 4, 5 (https://www.lotsawahouse.org/tibetan-masters/gyalse-thogme-zangpo/37-practices-all-bodhisattvas); model translation to be checked by a Dzongkha teacher."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "ཁ" དང་ "ཉལ" གཉིས་ ཀྱི་ ཞེ་ས་ བྲིས། (སྐུགས་ ༢)', 'ཁ - ཞལ། ཉལ - གཟིམ། (DDC Dictionary p.55, p.286) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "ཁ - ཞལ། ཉལ - གཟིམ། (DDC Dictionary p.55, p.286) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "དགའ་ཏོག་ཏོ" དང་ "ཡར" གཉིས་ ཀྱི་ འགལ་ཚིག་ (opposite) བྲིས། (སྐུགས་ ༢)', 'དགའ་ཏོག་ཏོ ↔ སྐྱོ་སི་སི། ཡར ↔ མར། (DDC Dictionary p.139, p.873) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "དགའ་ཏོག་ཏོ ↔ སྐྱོ་སི་སི། ཡར ↔ མར། (DDC Dictionary p.139, p.873) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', '"Constitution" དང་ "National Parliament" ཟེར་ མི་ ཚིག་ གཉིས་ རྫོང་ཁ་ ནང་ ག་ཅི་ ཟེར་ སླབ་ ནི་ ཨིན་ན? (སྐུགས་ ༢)', 'Constitution - རྩ་ཁྲིམས་ཆེན་མོ། National Parliament - རྒྱལ་ཡོངས་ཚོགས་ཁང། (DDC Dictionary p.731, p.179) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "Constitution - རྩ་ཁྲིམས་ཆེན་མོ། National Parliament - རྒྱལ་ཡོངས་ཚོགས་ཁང། (DDC Dictionary p.731, p.179) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ ཡང་འཇུག་ གཉིས་ ག་ཅི་ དང་ ག་ཅི་ ཨིན་ན? (སྐུགས་ ༢)', 'ཡང་འཇུག་ གཉིས - ད་ དང་ ས། (དཔེར་ན་ བརྟགས། སྐབས) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "ཡང་འཇུག་ གཉིས - ད་ དང་ ས། (དཔེར་ན་ བརྟགས། སྐབས) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing.", "Classical grammar (Sum cu pa) as taught in Dzongkha schools; modern Dzongkha uses mainly ས (Grammar of Dzongkha p.646): editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', '"Computer" དང་ "Hospital" ཟེར་ མི་ ཚིག་ གཉིས་ རྫོང་ཁ་ ནང་ ག་ཅི་ ཟེར་ སླབ་ ནི་ ཨིན་ན? (སྐུགས་ ༢)', 'Computer - གློག་རིག། Hospital - སྨན་ཁང། (DDC Dictionary p.136, p.714) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "Computer - གློག་རིག། Hospital - སྨན་ཁང། (DDC Dictionary p.136, p.714) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', '"Bank" དང་ "Book" ཟེར་ མི་ ཚིག་ གཉིས་ རྫོང་ཁ་ ནང་ ག་ཅི་ ཟེར་ སླབ་ ནི་ ཨིན་ན? (སྐུགས་ ༢)', 'Bank - དངུལ་ཁང། Book - དེབ། (DDC Dictionary p.212, p.399) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "Bank - དངུལ་ཁང། Book - དེབ། (DDC Dictionary p.212, p.399) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "མིག་ཆུ" དང་ "ལྟོ" གཉིས་ ཀྱི་ ཞེ་ས་ བྲིས། (སྐུགས་ ༢)', 'མིག་ཆུ - སྤྱན་ཆབ། ལྟོ - གསོལ་ཚོགས། (DDC Dictionary p.684, p.336) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "མིག་ཆུ - སྤྱན་ཆབ། ལྟོ - གསོལ་ཚོགས། (DDC Dictionary p.684, p.336) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "རྐང་པ" གི་ ཞེ་ས་ འདི་ ...', null, 'རྐང་པ [HON] ཞབས (DDC p.22)། ཕྱག - ལག་པ། དབུ - མགོ། སྐུ - ལུས།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞབས་ ཨིན།', true, 1), ('B', 'དབུ་ ཨིན།', false, 2), ('C', 'སྐུ་ ཨིན།', false, 3), ('D', 'ཕྱག་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"གཟའ་ཕུརཔ" ཟེར་ མི་ འདི་ བདུན་ཕྲག་ གི་ ཉིནམ་ ...', null, 'གཟའ་ཕུརཔ - Thursday (Latin Jovis dies; Grammar of Dzongkha p.365)། Monday - གཟའ་ཟླཝ། Wednesday - གཟའ་ལྷགཔ། Saturday - གཟའ་སྤེནམ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wednesday ཨིན།', false, 1), ('B', 'Thursday ཨིན།', true, 2), ('C', 'Monday ཨིན།', false, 3), ('D', 'Saturday ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཁལ་གཅིག" ཟེར་ མི་ འདི་ ...', null, 'ཁལ་གཅིག = ༢༠ (ཉི་ཤུ)། ཁལ་གཉིས = ༤༠། (Grammar of Dzongkha p.138 - vigesimal counting; e.g. རྫོང་ཁག་ ཁལ་གཅིག = 20 dzongkhags)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུ་ ཨིན།', false, 1), ('B', 'ཉི་ཤུ་ ཨིན།', true, 2), ('C', 'སུམ་ཅུ་ ཨིན།', false, 3), ('D', 'བརྒྱ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁའི་ གསལ་བྱེད་ སུམ་ཅུ་ ནང་ ལས་ མཇུག་ ར་ ཡོད་ མི་ ཡི་གུ་ འདི་ ...', null, 'ཀ་ ལས་ འགོ་བཙུགས་ ཏེ་ ... ཤ ས ཧ ཨ - གསལ་བྱེད་ སུམ་ཅུ་ པ་ ཨ་ ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ས་ ཨིན།', false, 1), ('B', 'ཤ་ ཨིན།', false, 2), ('C', 'ཨ་ ཨིན།', true, 3), ('D', 'ཧ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཕྱི" གི་ འགལ་ཚིག་ འདི་ ...', null, 'ཕྱི [OPP] ནང (DDC p.576)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནང་ ཨིན།', true, 1), ('B', 'མར་ ཨིན།', false, 2), ('C', 'རྒྱབ་ ཨིན།', false, 3), ('D', 'སྟོད་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཆེ" གི་ འགལ་ཚིག་ འདི་ ...', null, 'ཆེ [OPP] ཆུང (DDC p.256)། སྦོམ - ཆེ་ གི་ མཚུངས་ཚིག།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རིངམོ་ ཨིན།', false, 1), ('B', 'སྦོམ་ ཨིན།', false, 2), ('C', 'མཐོནམ་ ཨིན།', false, 3), ('D', 'ཆུང་ ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཁེ" (profit) གི་ འགལ་ཚིག་ འདི་ ...', null, 'ཁེ [OPP] རྒུད / གྱོང (DDC p.71)། ཁེ་གྱོང = profit and loss།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚོང་ ཨིན།', false, 1), ('B', 'གྱོང་ ཨིན།', true, 2), ('C', 'སྐྱིད་ ཨིན།', false, 3), ('D', 'ཕན་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དཔེ་དེབ་ ཚུ་ ཉར་ ཏེ་ ལྷག་ ས་ (library) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'library = དཔེ་མཛོད (DDC p.533)། ཡིག་ཚང - office། ཚོང་ཁང - shop།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚོང་ཁང་ ཟེར།', false, 1), ('B', 'སློབ་ཁང་ ཟེར།', false, 2), ('C', 'དཔེ་མཛོད་ ཟེར།', true, 3), ('D', 'ཡིག་ཚང་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གླ་ཆ་ མ་ལེན་ པར་ རང་ གི་ དང་འདོད་ ཐོག་ ལས་ ལཱ་ འབད་ མི་ (volunteer) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'volunteer = དང་ལེན་པ (DDC p.427)། ལས་བྱེད - employee/worker།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དང་ལེན་པ་ ཟེར།', true, 1), ('B', 'གཡོག་པ་ ཟེར།', false, 2), ('C', 'ཚོང་པ་ ཟེར།', false, 3), ('D', 'ལས་བྱེད་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་ ཅིག་ ས་གནས་ ག་ཏེ་ ལུ་ ཡང་ ཁྱབ་ ཏེ་ མི་ ལེ་ཤ་ ལུ་ ཕོག་ མི་ (epidemic) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'epidemic = ནད་ཡམས (DDC p.487)། ནད་གཞི - disease། སྨན་བཅོས - treatment། ནད་པ - patient།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, unreadable, uncertain or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནད་གཞི་ ཟེར།', false, 1), ('B', 'སྨན་བཅོས་ ཟེར།', false, 2), ('C', 'ནད་པ་ ཟེར།', false, 3), ('D', 'ནད་ཡམས་ ཟེར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
commit;

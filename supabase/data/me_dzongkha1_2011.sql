-- ME Paper I (Dzongkha category): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ཀ༽ དུས་བཟང་གི་སྐབས་ལུ་ ཤ་ཉོ་བཙོང་འཐབ་མ་ཆོག་པའི་ ཁྲིམས་ལུགས་བཟོ་ཡོད་མི་དེ་ ལེགས་ཤོམ་ཅིག་ཨིན་པས། ཟེར་བའི་བརྗོད་དོན་ལུ་ དགག་སྒྲུབ་ཀྱི་བསམ་འཆར་ གང་རུང་ཅིག་བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: འབྲུག་ ནང་ དུས་བཟང་ (དཔེར་ན་ ཟླ་ ༤ པ་ ས་ག་ཟླ་བ། ཚེས་ ༨། ༡༥། ༣༠) ལུ་ ཤ་ ཉོ་ཚོང་ འབད་ མ་ཆོག་ པའི་ ལམ་ལུགས་ ཡོད། ང་གིས་ རྒྱབ་སྐྱོར་ འབད།
ཁུངས: ༡. དུས་བཟང་ ལུ་ དགེ་བ་ འབད་བ་ ཅིན་ བསོད་ནམས་ འཕེལ་ ཟེར་ ཆོས་ ནང་ གསུངས། ༢. སྲོག་ཆགས་ ལུ་ བྱམས་སྙིང་རྗེ་ དང་ སྲོག་ སྐྱབས། ༣. ཆོས་ལྡན་ རྒྱལ་ཁབ་ ཀྱི་ ངོ་རྟགས་ དང་ ལམ་སྲོལ་ སྲུང་སྐྱོབ། ༤. མི་སེར་ ལུ་ ཤ་ ཉུང་སུ་ ཟ་ ནིའི་ དྲན་སྐུལ་ - འཕྲོད་བསྟེན་ ལུ་ ཡང་ ཕན།
དཀའ་ངལ་ དང་ ཐབས་ལམ: ཤ་ ཚོང་པ་ ཚུ་ གི་ འབབ་ཁུངས་ ཉམས་ - ཉིན་གྲངས་ ཚད་ཡོད་ ཨིན་པས་ ཉེན་ཁ་ ཆུང་། མི་ ལ་ལོ་ གིས་ ཧེ་མ་ལས་ ཉོ་ བཞག་ ནི་ - ཁྲིམས་ ཁར་ ཤེས་ཡོན་ དང་ རང་ གི་ སེམས་ ཀྱི་ བློ་ཐག་ གལ་ཆེ།
མཇུག་བསྡུ: ཁྲིམས་ འདི་ ཆོས་ དང་ བྱམས་སྙིང་རྗེ་ གི་ ལམ་ལུགས་ ལུ་ གཞི་བཞག་ ཡོདཔ་ལས་ ལེགས་ཤོམ་ ཨིན།', null, '[{"point": "སྒྲུབ་པ་ (རྒྱབ་སྐྱོར): དུས་བཟང་ (ཟླ་ ༡ པ། ཟླ་ ༤ པ་ ས་ག་ཟླ་བ། ཚེས་ ༨/༡༥/༣༠) ལུ་ དགེ་བ་ འཕེལ། སྲོག་ཆགས་ ལུ་ བྱམས་སྙིང་རྗེ། ནང་པའི་ ཆོས་ དང་ ལམ་སྲོལ་ དང་ མཐུན། མི་སེར་ ལུ་ དྲན་སྐུལ།", "marks": 6}, {"point": "དགག་པ་ / དཀའ་ངལ་: ཤ་ ཉོ་ཚོང་པ་ གི་ འབབ་ཁུངས་ ཉམས། ཤ་ ཧེ་མ་ལས་ ཉོ་བཞག་ ནི། ཕྱི་རྒྱལ་ ལས་ ནང་འདྲེན། ཁྲིམས་ རྐྱངམ་གཅིག་ གིས་ སེམས་ མི་འགྱུར་ - ཤེས་ཡོན་ དང་ རང་གི་ བློ་ཐག་ གལ་ཆེ། རང་ གི་ བསམ་འཆར་ གསལ་ཏོག་ཏོ།", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ གང་རུང་ཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༤༥༠-༥༠༠ གི་ནང་འཁོད་ལུ་བཅུད་བསྡུ་བའི་འབྲི་རྩོམ་ཅིག་བྲི། (སྐུགས་ ༢༠)

ཁ༽ ལོ་ན་གཞོན་པའི་དུས་ཚོད་འདི་ ག་ནི་བ་ཁག་ཆེ་དྲགས་ཅིག་ཨིནམ་ལས་ འདི་འཕྲོ་བརླག་མ་བཏང་པར་ གྲུབ་འབྲས་ཅན་ཅིག་བཟོ་དགོ། ཟེར་བའི་བརྗོད་དོན་ལུ་ རྒྱབ་སྐྱོར་གྱི་ལུང་རིག་བསམ་འཆར་ཚུ་བཀོད་དེ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
འགོ་བཙུགས: ན་གཞོན་ གྱི་ དུས་ཚོད་ འདི་ མི་ཚེ་ གི་ ནམ་དྲོ་ བཟུམ་ ཨིན། ཡར་ ལོག་ མི་འོང་ ཟེར་ བའི་ བསམ་འཆར་ ལུ་ ང་གིས་ རྒྱབ་སྐྱོར་ འབད།
ལུང་རིག: ༡. ཆོས་ ནང་ "མི་ལུས་ དལ་འབྱོར་ རྙེད་དཀའ" ཟེར་ གསུངས། ༢. ན་གཞོན་ དུས་ ལུས་ སེམས་ ཀྱི་ སྟོབས་ཤུགས་ ཆེ་ - ཤེས་ཡོན་ དང་ ལག་ཤེས་ སྦྱང་ ནི་ ལུ་ ཕན། ༣. ད་ལྟོ་ བཙུགས་ མི་ གཞི་རྩ་ གུ་ མི་ཚེ་ ག་ར་ བརྟེན།
ཐབས་ལམ: ཤེས་ཡོན་ ལེགས་ཤོམ་ སྦྱང་། ལག་ཤེས་ དང་ སྦྱོང་བརྡར། དུས་ཚོད་ འཆར་གཞི་ བཟོ། སྨྱོ་རྫས་ དང་ ཉེས་སྤྱོད་ ལས་ ཡུད་ སྡོད། མི་སྡེ་ ལུ་ ལས་བླངས་ ཞབས་ཏོག། ཕམ་ དང་ སློབ་དཔོན་ གྱི་ བསླབ་བྱ་ ཉན།
མཇུག་བསྡུ: ན་གཞོན་ ཚུ་གིས་ རང་ གི་ དུས་ཚོད་ ལེགས་ཤོམ་ ལག་ལེན་ འཐབ་ པ་ ཅིན་ རང་ དང་ རྒྱལ་ཁབ་ གཉིས་ཆ་ ར་ ལུ་ གྲུབ་འབྲས་ ཐོན།', null, '[{"point": "ན་གཞོན་ དུས་ཚོད་ ཁག་ཆེ་ བའི་ ཁུངས་: ལུས་ སེམས་ སྟོབས་ཤུགས་ ཆེ། ལྷབ་ ནི་ དང་ ལག་ཤེས་ སྦྱང་ ནི་ ལུ་ འཇོན། མི་ཚེ་ གི་ གཞི་རྩ་ བཙུགས་ ས། དུས་ཚོད་ ལོག་ མི་འོང། (ཆོས་ ཀྱི་ ལུང་: མི་ལུས་ རྙེད་དཀའ། མི་རྟག་པ)", "marks": 6}, {"point": "གྲུབ་འབྲས་ ཅན་ བཟོ་ ཐབས་: ཤེས་ཡོན། ལག་ཤེས། རང་ ལས་ ལཱ་ འབད། ཉེས་སྤྱོད་ དང་ སྨྱོ་རྫས་ ལས་ ཡུད། མི་སྡེ་ ལུ་ ཞབས་ཏོག (ལས་བླངས)། དུས་ཚོད་ ཐབས་ཤེས་ (འཆར་གཞི)", "marks": 6}, {"point": "འབྲི་བཀོད་ (འགོ་བཙུགས། ནང་དོན་ དོན་ཚན་ རིམ་པ་བཞིན། མཇུག་བསྡུ)", "marks": 4}, {"point": "སྐད་ཡིག་ ཡིག་སྦྱོར་ ཚིག་སྦྱོར་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁྱོད་ མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ཀརྨ་ ཨིནམ་བཟོ་སྟེ་ བྲིས།

ཀ༽ ཁྱོད་མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་པའི་ཤུལ་ལུ་ ལཱ་གཡོག་ག་ཅི་བཟུམ་ཅིག་ནང་ འཛུལ་བ་ཅིན་དྲག་ག་ཟེར་ ཁྱོད་ར་དང་ སྔོན་མ་ལས་ར་ ཆོས་ཀྱི་འབྲེལ་བ་སྦོམ་ར་ཡོད་པའི་ བླམ་ཅིག་ལུ་ ཐུགས་བརྟག་གཟིགས་གནང་ཟེར་བའི་ གཏང་ཡིག་ཅིག་བྲིས། གཏང་ཡིག་ནང་ལུ་ ཁྱོད་རའི་གཡོག་གི་གདམ་ཁ་ ག་ཅི་ར་ཡོདཔ་ཨིན་ན་ དེ་ཚུ་ཚུད་དགོ་པའི་ཁར་ གཏང་ཡིག་འབྲི་ཐངས་དེ་ཡང་ སྔར་སྲོལ་ལམ་ལུགས་ཐོག་ལུ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
༄། སྐྱབས་གནས་ དམ་པ་ བླ་མ་ རིན་པོ་ཆེ་ མཆོག་ གི་ ཞབས་ དྲུང་ དུ།
ཞུ་དོན: བླམ་ གི་ སྐུ་ཁམས་ བཟང་ ཞིང་ ཕྱག་ལཱ་ ལྷུན་གྱིས་ གྲུབ་ ཟེར་ སྨོན་ཞུ། ང་ ཀརྨ་ མཐོ་རིམ་ སློབ་གྲྭ་ ལས་ མཐར་འཁྱོལ་ ཡི།
ལཱ་གཡོག་ གི་ གདམ་ཁ: ༡. ཞི་གཡོག་ གི་ ཆོས་རྒྱུགས་ ཕུལ་ ཏེ་ ཞི་གཡོག་ ནང་ འཛུལ་ ནི། ༢. སློབ་དཔོན་ གྱི་ ལཱ། ༣. སྒེར་སྡེ་ ནང་ ལཱ་ འབད་ ནི། ༤. རང་ གི་ ཚོང་ ལཱ་ འགོ་བཙུགས་ ནི། ག་ཅི་ དྲག་ ག་ ཟེར་ ཐུགས་བརྟག་ གཟིགས་ གནང་ ཟེར་ ཞུ།
རྟེན: ཞུ་ཡིག་ གི་ རྟེན་ ལུ་ ཁ་བཏགས་ དང་ གསེར་སྐྱེམས་ ཕུལ།
མཇུག: བླམ་ གི་ ཐུགས་རྗེ་ དང་ བྱིན་རླབས་ ཀྱིས་ སྐྱོང་ གནང་ ཟེར་ ཞུ། སློབ་མ་ ཀརྨ་ གིས། ཟླ་ཚེས་ ......', null, '[{"point": "སྔར་སྲོལ་ གྱི་ གཏང་ཡིག་ བཀོད་རྣམ་ (མགོ་ཡིག། བླམ་ ལུ་ ཞེ་ས་ ཅན་ གྱི་ ཁ་བྱང་ དང་ བསྟོད་ཚིག། སྐུ་ཁམས་ ཞུ། བར་དོན། མཇུག་ཚིག། མིང་ ཀརྨ། ཟླ་ཚེས)", "marks": 5}, {"point": "བར་དོན་: མཐར་འཁྱོལ་ མི་ གནས་ཚུལ། ལཱ་གཡོག་ གི་ གདམ་ཁ་ (དཔེར་ན་ ཞི་གཡོག། སློབ་དཔོན། སྒེར་སྡེ། རང་ ལཱ) ཁ་གསལ། ཐུགས་བརྟག་ གཟིགས་ གནང་ ཟེར་ ཞུ། མཎྜལ་ / ཕྱག་རྟེན་ ཕུལ།", "marks": 6}, {"point": "ཞེ་ས་ དང་ བརྩི་བཀུར་ གྱི་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་དྲི་བ་ ཀ་དང་ཁ་སྦེ་ གཉིས་ཡོད་ས་ལས་ ག་འབད་རུང་ཅིག་གདམ་ཁ་རྐྱབ་ཞིནམ་ལས་ ཚིག་སྦྱོར་ཕུན་སུམ་ཚོགས་པའི་ཁར་དོན་གྱི་གནད་འགག་ཚངམ་སྦེ་ཡོད་པའི་ ཡི་གུ་ཚད་ལྡན་ཅིག་བྲི་དགོ། (སྐུགས་ ༡༥)

ཁྱོད་ མཐོ་རིམ་སློབ་གྲྭ་ མཐར་འཁྱོལ་མི་ ངོ་མིང་ཀརྨ་ ཨིནམ་བཟོ་སྟེ་ བྲིས།

ཁ༽ ཁྱོད་ཀྱིས་ ཧིང་དྭང་མའི་དཀྱིལ་ལས་ར་དགའ་བའི་ མི་ཅིག་དང་མཉམ་ གཉེན་རྐྱབ་ནི་འབད་དོ་ཟེར་ བཀང་ལུང་མཐོ་རིམ་སློབ་གྲྭ་ནང་ཡོད་པའི་ ཁྱོད་རའི་ཆ་རོགས་པདྨ་ལུ་ གནས་ཚུལ་བྱིན་པའི་ གཏང་ཡིག་ཅིག་བྲིས། གཏང་ཡིག་ནང་ལུ་ ཁྱོད་ཀྱིས་དགའ་བའི་མི་དེ་གི་སྐོར་ལས་ ངོ་སྤྲོད་དང་བཤད་པ། དེ་ལས་གཉེན་ནམ་རྐྱབ་ནི་ཨིན་ན་ཚུ་ འབྲི་དགོ་པའི་ཁར་ འབྲི་ཐངས་དེ་ཡང་ ད་རིས་ནངས་པའི་ལམ་ལུགས་ཐོག་ལུ་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
ཀརྨ། ཐིམ་ཕུག། ཟླ་ཚེས་ ......
གཅེས་པའི་ ཆ་རོགས་ པདྨ། བཀང་ལུང་ མཐོ་རིམ་ སློབ་གྲྭ། བཀྲ་ཤིས་སྒང་།
ཁྱོད་ བདེ་ཏོག་ཏོ་ ཡོད་ག། ང་ ཡང་ བདེ་ཏོག་ཏོ་ ཡོད།
བར་དོན: ང་གིས་ ཁྱོད་ ལུ་ དགའ་ བའི་ གནས་ཚུལ་ ཅིག་ སླབ་ ནི་ ཨིན། ང་ བཀྲ་ཤིས་ ཟེར་ མི་ ཅིག་ དང་ མཉམ་ གཉེན་ རྐྱབ་ ནི་ ཨིན། ཁོ་ སྤ་རོ་ ལས་ ཨིན་ ཏེ་ ད་ལྟོ་ ཐིམ་ཕུག་ ལུ་ སློབ་དཔོན་ གྱི་ ལཱ་ འབདཝ་ཨིན། ཁོ་ སེམས་ བཟང་ ཞིང་ ལཱ་ ལུ་ འཇོན། ང་བཅས་ ལོ་ གསུམ་ ཧེ་མ་ ལས་ ཤེས་ ཏེ་ ཕམ་ གཉིས་ ཀྱིས་ ཡང་ གནང་བ་ གནང་ ཡི།
གཉེན་ རྐྱབ་ ནིའི་ ཚེས་གྲངས: ཟླ་ ༡༢ པའི་ ཚེས་ ༥ ལུ་ ཐིམ་ཕུག་ ལུ་ ཨིན། ཁྱོད་ ངེས་པར་ དུ་ འོང་ ཟེར་ མགྲོན་ ལུ་ འབོད།
མཇུག: ཁྱོད་ ཀྱི་ ལན་ རེ་སྒུག་ འབད་ སྡོད་ ནི། ཁྱོད་ ཀྱི་ ཆ་རོགས་ ཀརྨ།', null, '[{"point": "ད་རིས་ནངས་ པའི་ གཏང་ཡིག་ བཀོད་རྣམ་ (གཏང་མི་ གི་ ཁ་བྱང་ དང་ ཟླ་ཚེས། ཆ་རོགས་ པདྨ་ ལུ་ ཁ་བྱང། འཚམས་འདྲི། བར་དོན། མཇུག་ཚིག། ཀརྨ)", "marks": 5}, {"point": "བར་དོན་: དགའ་ མི་ གི་ ངོ་སྤྲོད་ (མིང་ ས་གནས་ ལཱ་ ཡོན་ཏན) དང་ དགའ་ བའི་ རྒྱུ་མཚན། གཉེན་ རྐྱབ་ ནིའི་ ཚེས་གྲངས་ / ས་གནས། ཆ་རོགས་ ལུ་ འབྱོན་ ཟེར་ མགྲོན་འབོད།", "marks": 6}, {"point": "ཆ་རོགས་ ཀྱི་ བར་ ན་ ཉེ་ཏོག་ཏོ་ གི་ ཚིག་སྦྱོར་ དང་ ཡིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 4.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས། (དྲི་བ་རེ་ལུ་སྐུགས་ ༣ རེ་ ཡོངས་བསྡོམས་ ༡༥)

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ ཆོས་ཀྱི་བསྟན་པའི་བདག་པོ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་ སྤྱི་ལོ་མ་ཐོན་གོང་གི་ལོ་༦༢༤ལུ་ ནེ་པཱལ་གྱི་ས་གནས་ ལུམྦི་ནི་ཟེར་ས་ལུ་ ཡབ་རྒྱལ་པོ་ཟས་གཙང་དང་ ཡུམ་སྒྱུ་མ་ལྷ་མཛེས་གཉིས་ཀྱི་སྲས་ལུ་ ཟླཝ་བཞི་པའི་ཚེས་བཅོ་ལྔ་ལུ་ ངོ་མཚར་བའི་ལྟས་དང་བཅསཔ་སྦེ་ སྐུ་འཁྲུངས་ནུག། དེའི་སྐབས་ལུ་ ཡབ་རྒྱལ་པོ་གི་ཐུགས་དོན་ག་ར་འགྲུབ་ནི་དེ་གིས་ སྲས་ཀྱི་མཚན་ལུ་ཡང་ རྒྱལ་བུ་དོན་གྲུབ་ཟེར་ གསོལ་ནུག། སྐུ་འཁྲུངས་ཏེ་ ཞག་བཞི་གི་རྒྱབ་ལས་ ཡུམ་སྒྱུ་མ་ལྷ་མཛེས་བཤགས་སོངམ་ལས་ ཨམ་ཅུངམ་སྐྱེ་དགུའི་བདག་མོ་གིས་ གསོ་སྐྱོང་མཛད་གནང་ནུག།

རྒྱལ་བུ་དོན་གྲུབ་ དགུང་ལོ་༡༧ བཞེསཔ་ད་ གྲགས་འཛིན་མ་ ས་འཚོ་མ་ རི་དྭགས་སྐྱེས་ གསུམ་གྱིས་གཙོས་པའི་ བཙུན་མོའི་འཁོར་དྲུག་ཁྲི་བཞེས་ཏེ་ རྒྱལ་སྲིད་བཟུང་བཞུགས་ནུག། ནམ་ཅིག་འབདཝ་ད་ཕོ་བྲང་གི་ཕྱི་ཁར་ ཁམས་སངས་བྱོན་པའི་ལམ་ཁར་མི་ཚུ་ སྐྱེ་བ་ རྒ་བ་ ན་བ་དང་ འཆི་བའི་སྡུག་བསྔལ་ཚུ་ མྱོང་སར་གཟིགས་ནུག

དེ་ལས་འགོ་བཟུང་སྟེ་ འཛམ་གླིང་གི་མི་ཚུ་ སྐྱེ་རྒ་ན་འཆིའི་སྡུག་བསྔལ་ལས་ ཐར་ནིའི་ཐབས་ཤེས་ལུ་ བདེན་པའི་ལམ་ཅིག་འཚོལ་དགོ་པས་ཟེར་ ཐུགས་བཞེད་གནངམ་གནང་ས་རང་བཞུགས་ནུག། དུས་ཡུན་མ་རིངམོ་ཅིག་ལས་ རྒྱལ་སྲིད་ཡང་བཀོ་བཞག་སྟེ་ བདེན་པའི་ལམ་འཚོལ་བར་བྱོན་སོང་ནུག། སངས་རྒྱས་ཀྱིས་ དེ་བསྒང་སློབ་དཔོན་དྲག་ཤོས་ཅིག་ཨིན་མི་ བྲམ་ཟེ་དང་དྲང་སྲོང་ལེ་ཤཱ་ཅིག་ལས་ ཆོས་གསན་རུང་ ཐུགས་འདོད་མ་ཚིམས་པར་ དེ་ལས་ལྷག་པའི་བདེན་པའི་ལམ་ཅིག་ ཁོ་ར་གིས་འཚོལ་ནིའི་ ཐུགས་བཞེད་གནང་སྟེ་ ཆུ་བོ་ནེ་ར་ཛ་ནིའི་འགྲམ་ལུ་ དཀའ་ཐུབ་སྤྱད་དེ་བཞུགས་ནུག།

ལོ་དྲུག་ལངམ་ད་ དཀའ་ཐུབ་ལས་བཞེངས་ཏེ་ རྒྱ་གར་གྱི་གནས་ཆེན་ རྡོ་རྗེ་གདན་གྱི་ བྱང་ཆུབ་ཤིང་གི་དྲུང་དུ་བྱོན་ཏེ་ ཟླཝ་བཞི་པའི་ཚེས་བཅོ་ལྔའི་ སྲོད་ལུ་བདུད་བཏུལ་ དགུང་ལུ་མཉམ་པར་བཞག་ ཐོ་རངས་ལུ་ མངོན་པར་རྫོགས་པར་སངས་རྒྱས་སོ་ནུག། དེ་བསྒང་སངས་རྒྱས་ཀྱི་སྙན་གྲགས་ འཛམ་གླིང་གི་རྒྱལ་ཁབ་ ག་ཏེ་ལུ་ཡང་ཁྱབ་ལས་ ཕྱི་རོལ་མུ་སྟེགས་པའི་སྟོན་པ་ཚུ་ ཕྲག་དོག་བསྐྱེད་དེ་ འགྲན་ཟླ་འབད་མི་ཡང་ ལེ་ཤཱ་ཅིག་རང་ཐོན་ནུག།

སངས་རྒྱས་ཀྱི་སྦྱིན་བདག་ རྒྱལཔོ་ཚུ་གིས་རྩ་བོ་འབད་དེ་ མུ་སྟེགས་པའི་སྟོན་པ་ཚུ་དང་གཅིག་ཁར་ རྫུ་འཕྲུལ་གྱི་འགྲན་བསྡུར་མཛད་དགོཔ་སྦེ་ཞུཝ་ད་ སངས་རྒྱས་ཀྱིས་ ཞལ་གྱིས་བཞེས་ནུག། དེ་ལས་ཟླཝ་དང་པའི་ཚེས་གཅིག་ལས་ བཅོ་ལྔའི་བར་ན་ རྫུ་འཕྲུལ་འགྲནམ་ད་ མུ་སྟེགས་པའི་སྟོན་པ་དྲུགཔོ་ཆ་རང་ ཕམ་སོངམ་ལས་ སངས་རྒྱས་ཀྱི་རྗེས་འཇུག་པ་ཚུ་གིས་ ཟླཝ་དང་པ་འདི་ཆོ་འཕྲུལ་དུས་ཆེན་སྦེ་ངོས་འཛིན་ཞུ་ནུག

སངས་རྒྱས་ཀྱི་ཡུམ་ སྒྱུ་མ་ལྷ་མཛེས་ ལྷ་ཡུལ་ལུ་སྐྱེ་བ་བཞེས་ཏེ་ བཞུགས་ཡོདཔ་ལས་ ཡུམ་གྱི་དྲིན་ལན་འཇལ་ནི་གི་དོན་ལུ་ སངས་རྒྱས་དགུང་ལོ་ཞེ་གཉིས་བཞེསཔ་ད་ ལྷ་ཡུལ་ལུ་བྱོན་ཞིནམ་ལས་ ཟླཝ་གསུམ་གྱི་རིང་ ལྷ་ཡུལ་ལུ་བཞུགས་ཏེ་ ཡུམ་དང་ལྷ་ཚུ་ལུ་ ཆོས་གསུངས་ཏེ་བཞུགས་ནུག། དེ་བསྒང་ མི་ཡུལ་ལུ་ཡོད་མི་ སངས་རྒྱས་ཀྱི་སློབ་མ་དང་ སྦྱིན་བདག་ཚུ་གིས་ ལོག་འབྱོན་དགོཔ་འབད་ཞུ་དགོ་པའི་སྐོར་ལས་ སངས་རྒྱས་ཀྱི་སློབ་མ་ མོའུ་འགལ་གྱི་བུ་ལུ་ཞུ་ནུག། མོའུ་འགལ་གྱི་བུ་གིས་ ལྷ་ཡུལ་ལུ་བྱོན་ཏེ་ གསོལཝ་བཏབ་བཞིན་དུ་སངས་རྒྱས་ཀྱིས་ ཟླཝ་དགུ་པའི་ཉེར་གཉིས་ལུ་ ལྷ་ཡུལ་ལས་ལོག་བྱོན་གནང་ནུག། ཉིནམ་དེ་ལུ་ ད་ལྟོ་ཡང་ ལྷ་བབས་དུས་ཆེན་ཟེར་བརྩི་སྲུང་ཞུ་སྲོལ་ཡོདཔ་ཨིན།

༡༽ རྒྱལ་བུ་དོན་གྲུབ་ རྒྱལ་སྲིད་བཟུང་བཞུགས་པའི་སྐབས་ བཙུནམོ་ག་དང་ག་ར་བཞེས་ནུག་གོ? (སྐུགས་ ༣)', 'རྒྱལ་བུ་ དོན་གྲུབ་ ཀྱིས་ གྲགས་འཛིན་མ་ ས་འཚོ་མ་ རི་དྭགས་སྐྱེས་ གསུམ་ གྱིས་ གཙོས་ པའི་ བཙུན་མོའི་ འཁོར་ དྲུག་ཁྲི་ བཞེས་ནུག།', null, '[{"point": "གྲགས་འཛིན་མ།", "marks": 1}, {"point": "ས་འཚོ་མ།", "marks": 1}, {"point": "རི་དྭགས་སྐྱེས། (གསུམ་ གྱིས་ གཙོས་ པའི་ བཙུན་མོའི་ འཁོར་ དྲུག་ཁྲི)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2011b1-q3', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༢༽ རྒྱལ་བུ་དོན་གྲུབ་སངས་རྒྱས་པའི་སྐབས་ལུ་ མུ་སྟེགས་པ་ཚུ་ ག་ཅི་འབད་ ཕྲག་དོགས་བསྐྱེད་དགོཔ་ཨིན་ན? (སྐུགས་ ༣)', 'རྒྱལ་བུ་ དོན་གྲུབ་ སངས་རྒྱས་ ཞིནམ་ལས་ སངས་རྒྱས་ ཀྱི་ སྙན་གྲགས་ འཛམ་གླིང་ གི་ རྒྱལ་ཁབ་ ག་ཏེ་ ལུ་ ཡང་ ཁྱབ་ སོང་ མི་ ལས་ བརྟེན་ ཕྱི་རོལ་ མུ་སྟེགས་ པའི་ སྟོན་པ་ ཚུ་ ཕྲག་དོག་ བསྐྱེད་ དེ་ འགྲན་ཟླ་ འབད་ མི་ ལེ་ཤ་ ཐོན་ ཡི།', null, '[{"point": "སངས་རྒྱས་ ཀྱི་ སྙན་གྲགས་ འཛམ་གླིང་ ག་ཏེ་ ལུ་ ཡང་ ཁྱབ་ སོང་།", "marks": 2}, {"point": "དེ་ལས་ བརྟེན་ ཕྱི་རོལ་ མུ་སྟེགས་ པའི་ སྟོན་པ་ ཚུ་ ཕྲག་དོག་ བསྐྱེད་ དེ་ འགྲན་ཟླ་ འབད་ ཡི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2011b1-q3', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༣༽ ད་རིས་ནངས་པར་རྒྱ་གར་ལུ་ སངས་རྒྱས་ཀྱི་མཛད་རྣམ་ལུ་བརྟེན་ཏེ་ འོང་འབབ་ག་དེ་སྦེ་རང་འབྱུང་དོ་གོ? (སྐུགས་ ༣)', 'སངས་རྒྱས་ ཀྱི་ མཛད་པ་ འབྱུང་ ས་ རྡོ་རྗེ་གདན། ཝཱ་ར་ཎཱ་སི། ཀུ་ཤི་ན་ག་ར་ ལ་སོགས་ པའི་ གནས་ཆེན་ ཚུ་ ལུ་ འཛམ་གླིང་ ག་ར་ ལས་ ཆོས་པ་ དང་ ཡུལ་སྐོར་བ་ ལེ་ཤ་ འོངམ་ ལས་ བརྟེན་ གཞུང་ ལུ་ ཁྲལ་ དང་ ས་གནས་ ཀྱི་ མི་ ཚུ་ ལུ་ མགྲོན་ཁང་ ཟ་ཁང་ འགྲུལ་འཁོར་ དང་ ཚོང་ ལས་ འབབ་ཁུངས་ དང་ ལཱ་གཡོག་ འབྱུང་ དོ།', null, '[{"point": "གནས་སྐོར་ / ཡུལ་སྐོར་ (རྡོ་རྗེ་གདན། ཝཱ་ར་ཎཱ་སི། ཀུ་ཤི་ན་ག་ར་ སོགས) ལུ་ འཛམ་གླིང་ ག་ར་ ལས་ ཆོས་པ་ དང་ ཡུལ་སྐོར་བ་ འོང།", "marks": 2}, {"point": "མགྲོན་ཁང། འགྲུལ་འཁོར། ཟ་ཁང། ཚོང་ (མཆོད་ཆས་ དཔེ་ཆ) ལས་ ས་གནས་ ཀྱི་ མི་ ཚུ་ ལུ་ འབབ་ཁུངས་ དང་ ལཱ་གཡོག། (བསམ་འཆར་ གཞན་ འཐད་ཅན་ ཡང་ ཆོག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2011b1-q3', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༤༽ རྒྱལ་བུ་དོན་གྲུབ་ཀྱིས་ ཕ་ཡུལ་སྤངས་ཏེ་ ཆོས་ལུ་འབྱོནམ་ད་ བཙུནམོ་དང་སྲས་ཚུ་ སྡུག་བསྔལ་གྱི་ངང་ལུ་བཀོ་བཞག་མི་འདི་ སྐྱོན་འབད་ ག་ཅི་འབད་མ་བརྩིཝ་ཨིན་ན? བསམ་འཆར་བྲིས། (སྐུགས་ ༣)', 'རྒྱལ་བུ་ དོན་གྲུབ་ རང་ རྐྱངམ་ གཅིག་ གི་ བདེ་སྐྱིད་ ཀྱི་ དོན་ ལུ་ མེན་པར་ བཙུན་མོ་ དང་ སྲས་ ཚུད་དེ་ འཛམ་གླིང་ གི་ སེམས་ཅན་ ག་ར་ སྐྱེ་རྒ་ན་འཆི་ གི་ སྡུག་བསྔལ་ ལས་ ཐར་ ནིའི་ ལམ་ འཚོལ་ བར་ བྱོན་ ཡི། ཤུལ་ལས་ སྲས་ (སྒྲ་གཅན་འཛིན) དང་ ཁྱིམ་ཚང་ ཚུ་ ཡང་ ཆོས་ ལུ་ འཛུལ་ ཏེ་ ཕན་ཐོགས་ ཐོབ། དེ་འབདཝ་ ལས་ གཞན་དོན་ ཆེ་ བའི་ མཛད་པ་ ཨིནམ་ ལས་ སྐྱོན་ འབད་ མ་བརྩིཝ་ ཨིན།', null, '[{"point": "ཁོ་ ཉག་རྐྱང་ གི་ བདེ་སྐྱིད་ ཀྱི་ དོན་ ལུ་ མེན་པར་ འཛམ་གླིང་ གི་ སེམས་ཅན་ ག་ར་ (བཙུནམོ་ སྲས་ ཚུད་དེ) སྐྱེ་རྒ་ན་འཆི་ གི་ སྡུག་བསྔལ་ ལས་ ཐར་ ནིའི་ ལམ་ འཚོལ་ བར་ བྱོན།", "marks": 2}, {"point": "ཤུལ་ལས་ བཙུན་མོ་ སྲས་ ཚུ་ ཡང་ ཆོས་ ལུ་ འཛུལ་ ཏེ་ ཕན་ཐོགས་ ཐོབ་ - རང་དོན་ ལས་ གཞན་དོན་ ཆེ། (བསམ་འཆར་ ཁུངས་ ཅན་ ཆོག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2011b1-q3', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༥༽ ༡-བལ་པོ། ༢-ཡོན་བདག། ༣-རྩ་བར། ༤-རྫུ་འཕྲུལ། ༥-ངལ་མ་རངསམ། ༦-ཁལ་གཉིས་དང་ལེབ་གཉིས། ཟེར་བའི་ཚིག་ཚུ་གི་ དོན་དག་ཆ་འདྲ་བའི་མིང་ཚིག་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༣)', '༡ བལ་པོ - ནེ་པཱལ། ༢ ཡོན་བདག - སྦྱིན་བདག། ༣ རྩ་བར - རྩ་བོ། ༤ རྫུ་འཕྲུལ - ཆོ་འཕྲུལ། ༥ ངལ་མ་རངསམ - ཐུགས་འདོད་མ་ཚིམས། ༦ ཁལ་གཉིས་དང་ལེབ་གཉིས - ཞེ་གཉིས (༢༠ x ༢ + ༢ = ༤༢)།', null, '[{"point": "༡ བལ་པོ = ནེ་པཱལ། ༢ ཡོན་བདག = སྦྱིན་བདག། ༣ རྩ་བར = རྩ་བོ།", "marks": 1.5}, {"point": "༤ རྫུ་འཕྲུལ = ཆོ་འཕྲུལ། ༥ ངལ་མ་རངསམ = ཐུགས་འདོད་མ་ཚིམས། ༦ ཁལ་གཉིས་དང་ལེབ་གཉིས = ཞེ་གཉིས (༤༢)། (རེ་ལུ་ ཕྱེད)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, 'me-dzongkha-1-2011b1-q3', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ (ཀ) དོན་མཚམས་དང་ (ཁ) (ག) ཚིག་ཚུ་ སྐད་སྒྱུར་འབད། (ཀ་ སྐུགས་ ༡༠། ཁ་ སྐུགས་ ༥། ག་ སྐུགས་ ༥། ཡོངས་བསྡོམས་ སྐུགས་ ༢༠)

ཀ༽ འོག་གི་དོན་མཚམས་འདི་ རྫོང་ཁའི་ངག་གཤིས་ནང་ལུ་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༠)
བདག་ནི་མིའམ་ཅིའི་བུ་མོ་ཡིན་པས་ རིགས་བཟང་སྐྱེས་བུ་ ཁྱད་པར་ཅན་མ་གཏོགས་ རིགས་ངན་པས་རེག་ན་ ད་ལྟ་འཆི་བས་ བདག་ཐོངས་ལ། རིགས་འོས་པའི་ གནས་སུ་ཁྲིད་ན་ ཁྱེད་ལ་གཏམ་དང་ནོར་གྱི་ བརྔན་པ་ཆེན་པོ་འོང་། ཁྱེད་གར་འགྲོ་བའི་རྗེས་སུ་ བདག་རང་འོང་གིས། བདག་གི་བླར་གནས་པའི་ གཙུག་རྒྱན་ནོར་བུ་འདི་ ཁྱེད་ཀྱིས་བཟུང་ན། བདག་ནམ་མཁའ་ལ་འཕུར་མི་ཐུབ་བོ། ཞེས་གཙུག་རྒྱན་བཀྲོལ་ཏེ་ རྔོན་པའི་ལག་ཏུ་སྤྲད་པས། རྔོན་པ་ཡང་ དེ་ལ་དགའ་ཞིང་སྙིང་རྗེ་དང་བཅས་ རེག་མ་ནུས་པར་ ཞགས་པ་བཀྲོལ་ནས་ འཁྲིད་པའི་རྗེས་སུ་ ཡིད་འཕྲོག་འོངས་སོ། (ཆོས་རྒྱལ་ནོར་བཟང་རྣམ་ཐར་ནས)

ཁ༽ འོག་གི་རྫོང་ཁའི་ཚིག་ཚུ་ ཆོས་སྐད་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༥)
༡- ལྷོད་ཞིནམ་ལས། ༢- ལག་པར་བཤེད། ༣- བྱ་ཧིང་ནང་ཚུད། ༤- ཞིབ་ཞིབ་འབད་སླབ། ༥- མིག་ཆུ་བུད།

ག༽ འོག་གི་ཆོས་སྐད་ཀྱི་ཚིག་ཚུ་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༥)
༡- ཁྲོད་ནས། ༢- སྨྱོན་པ། ༣- མྱུར་དུ། ༤- ཆུང་མ། ༥- ཅུང་ཟད།', 'ལན་གྱི་དཔེ།
ཀ༽ ང་ མིའམ་ཅི་ གི་ བུམོ་ ཨིན་ མི་ ལས་ རིགས་ བཟང་ ཞིང་ ཁྱད་པར་ ཅན་ གྱི་ མི་ མ་གཏོགས་ རིགས་ ངན་ པ་ ཅིག་ གིས་ ང་ ལུ་ རེག་ པ་ ཅིན་ ད་ལྟོ་ ར་ ཤི་ འོང་ ཟེར་ ང་ ཐོང་ གནང། ང་ རིགས་ དང་ འོས་ པའི་ ས་ ཅིག་ ལུ་ ཁྲིད་ པ་ ཅིན་ ཁྱོད་ ལུ་ གཏམ་ དང་ ནོར་ གྱི་ བརྔན་པ་ སྦོམ་ ཐོབ་ འོང། ཁྱོད་ ག་ཏེ་ འགྱོ་ རུང་ ང་ ཁྱོད་ ཀྱི་ རྗེས་ ལས་ འོང་ འོང། ངེའི་ མགོ་ ཁར་ ཡོད་ པའི་ གཙུག་རྒྱན་ ནོར་བུ་ འདི་ ཁྱོད་ ཀྱིས་ བཟུང་ པ་ ཅིན་ ང་ ནམ་མཁའ་ ལུ་ འཕུར་ མི་ཚུགས་ ཟེར་ གཙུག་རྒྱན་ ཕྱི་སྟེ་ རྔོན་པ་ གི་ ལག་པ་ ནང་ སྤྲོད་ ཡི། རྔོན་པ་ ཡང་ མོ་ ལུ་ དགའ་ ཞིང་ སྙིང་རྗེ་ སྐྱེས་ ཏེ་ རེག་ མ་ཚུགས་ པར་ ཞགས་པ་ བཀྲོལ་ ཞིནམ་ལས་ ཁྲིད་ ཡི། ཡིད་འཕྲོག་ མ་ ཡང་ ཁོ་ གི་ རྗེས་ ལས་ འོང་ ཡི།
ཁ༽ ༡ སླེབས་ནས། ༢ ལག་ཏུ་བཟུང་། ༣ ཞགས་པར་ཚུད། ༤ ཞིབ་ཏུ་བཤད། ༥ མཆི་མ་ཤོར།
ག༽ ༡ ནང་ལས། ༢ བཟི་བཟིཝ། ༣ མགྱོགས་པ་ར། ༤ ཨམ། ༥ ཨ་ཙི་ཅིག', null, '[{"point": "ཀ༽ དོན་ (ཡིད་འཕྲོག་ མིའམ་ཅི་ གི་ བུམོ། རིགས་ ངན་ གིས་ རེག་ པ་ ཅིན་ ཤི། ཐོང། འོས་ པའི་ ས་ ལུ་ ཁྲིད་ པ་ ཅིན་ གཏམ་ དང་ ནོར་ གྱི་ བརྔན་པ། ཁྱོད་ ག་ཏེ་ འགྱོ་ རྗེས་ ལུ་ འོང། གཙུག་རྒྱན་ ནོར་བུ་ བཟུང་ པ་ ཅིན་ འཕུར་ མི་ཚུགས། རྔོན་པ་ ལུ་ སྤྲོད། རྔོན་པ་ གིས་ ཞགས་པ་ བཀྲོལ་ ཏེ་ ཁྲིད། ཁོ་ གི་ རྗེས་ ལུ་ འོང)", "marks": 10}, {"point": "ཁ༽ ༡ སླེབས་ནས། ༢ ལག་ཏུ་བཟུང་། ༣ ཞགས་པར་ཚུད། (རྒྱར་ཚུད) ༤ ཞིབ་ཏུ་བཤད། ༥ མཆི་མ་ཤོར། (རེ་ལུ་ ༡)", "marks": 5}, {"point": "ག༽ ༡ ཁྲོད་ནས - ནང་ལས་ / བར་ལས། ༢ སྨྱོན་པ - བཟི་བཟིཝ་ / འཆོལ་ལོ། ༣ མྱུར་དུ - མགྱོགས་པ་ར། ༤ ཆུང་མ - ཨམ། ༥ ཅུང་ཟད - ཨ་ཙི་ཅིག་ / དུམ་གྲ་ཅིག (རེ་ལུ་ ༡)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF.", "Three parts (prose 10 + Dzongkha to Chöke 5 + Chöke to Dzongkha 5) merged into one item of 20 to follow the 2025 layout.", "Part kha 3: བྱ་ཧིང་ནང་ཚུད = caught in a (bird) snare (DDC Dictionary p.1066 ཧིང་ནང་ཚུད་པ entrap); editor to confirm the Chöke key."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'དམངས་གཙོའི་གཞུང་ནང་ལུ་ རྒྱལ་ཡོངས་འོས་འདེམས་ཟེར་མི་འདི་ ག་ཅི་ལུ་སླབ་ཨིན་ན? (སྐུགས་ ༢)', 'རྒྱལ་ཁབ་ ནང་ ལོ་ ༡༨ ལོན་ མི་ འོས་འདེམས་ པ་ ག་ར་ གིས་ རྒྱལ་ཡོངས་ ཚོགས་ཁང་ (ཚོགས་འདུ་ / ཚོགས་སྡེ) གི་ འཐུས་མི་ (མི་ཚབ) གདམ་ ནིའི་ བཙག་འཐུ་ - ལོ་ ལྔ་ རེ་ ལུ་ འབདཝ་ཨིན།', null, '[{"point": "རྒྱལ་ཁབ་ ནང་ ལོ་ ༡༨ ལོན་ མི་ འོས་འདེམས་ པ་ ག་ར་ གིས་ རྒྱལ་ཡོངས་ ཚོགས་ཁང་ (ཚོགས་འདུ་ / ཚོགས་སྡེ) གི་ འཐུས་མི་ (མི་ཚབ) གདམ་ ནིའི་ བཙག་འཐུ་ - ལོ་ ལྔ་ རེ་ ལུ་ འབདཝ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་ལུ་ རྫོང་ཁ་ཟེར་ ག་ཅི་འབད་སླབ་ཨིན་ན? (སྐུགས་ ༢)', 'སྔར་ ཆོས་སྲིད་ ཀྱི་ ལྟེ་བ་ རྫོང་ ནང་ ལཱ་ འབད་ མི་ ཚུ་ གིས་ སླབ་ མི་ སྐད་ - རྫོང་ གི་ ཁ་སྐད་ - ཨིནམ་ ལས་ རྫོང་ཁ་ ཟེར་ སླབ་ཨིན།', null, '[{"point": "སྔར་ ཆོས་སྲིད་ ཀྱི་ ལྟེ་བ་ རྫོང་ ནང་ ལཱ་ འབད་ མི་ ཚུ་ གིས་ སླབ་ མི་ སྐད་ - རྫོང་ གི་ ཁ་སྐད་ - ཨིནམ་ ལས་ རྫོང་ཁ་ ཟེར་ སླབ་ཨིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྒྱལ་ས་ཐེད་ཐིམ་གཉིས་ཟེར་མི་འདི་ ག་ཏེ་དང་ག་ཏེ་སྨོ? (སྐུགས་ ༢)', 'ཐེད་ - སྤུ་ན་ཁ་ (སྤུངས་ཐང) དང་ ཐིམ་ - ཐིམ་ཕུག། (སྔར་ དགུན་ ས་ སྤུ་ན་ཁ། དབྱར་ ས་ ཐིམ་ཕུག)', null, '[{"point": "ཐེད་ - སྤུ་ན་ཁ་ (སྤུངས་ཐང) དང་ ཐིམ་ - ཐིམ་ཕུག། (སྔར་ དགུན་ ས་ སྤུ་ན་ཁ། དབྱར་ ས་ ཐིམ་ཕུག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF.", "Close to a live short answer (capital before Thimphu); kept because it asks a different thing - editor to judge."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་བརྒྱུད་འཛིན་རྒྱལཔོ་ཚུ་གིས་ དབུ་ཞྭ་ བྱ་རོག་གདོང་ཅན་བཞེས་དགོ་པའི་ ཁུངས་བཅུད་བསྡུས་ཏེ་བྲིས། (སྐུགས་ ༢)', 'བྱ་རོག་ འདི་ འབྲུག་ གི་ སྲུང་མ་ ལེགས་ལྡན་ བྱ་རོག་གདོང་ཅན་ (མགོན་པོ་ / Mahakala) གི་ རྣམ་པ་ ཨིན། ལོ་རྒྱུས་ ལྟར་ ཞབས་དྲུང་ ལུ་ འབྲུག་ ལུ་ ལམ་སྟོན་ མི་ ཡང་ ཨིན། དཔོན་ འཇིགས་མེད་རྣམ་རྒྱལ་ གྱིས་ དབུ་ཞྭ་ འགོ་དང་པ་ བཞེས། རྒྱལ་པོ་ དང་པ་ ཨོ་རྒྱན་དབང་ཕྱུག་ མཆོག་ གིས་ (༡༩༠༧) རྒྱལ་ཐབས་ ཀྱི་ ངོ་རྟགས་ སྦེ་ བཞེས། མཚོན་དོན: སྲུང་མ་ གི་ སྐྱབས་ དང་ རྒྱལ་ཁབ་ སྲུང་སྐྱོབ་ ཀྱི་ འགན་ཁུར།', null, '[{"point": "བྱ་རོག་ འདི་ འབྲུག་ གི་ སྲུང་མ་ ལེགས་ལྡན་ བྱ་རོག་གདོང་ཅན་ (མགོན་པོ་ / Mahakala) གི་ རྣམ་པ་ ཨིན། ལོ་རྒྱུས་ ལྟར་ ཞབས་དྲུང་ ལུ་ འབྲུག་ ལུ་ ལམ་སྟོན་ མི་ ཡང་ ཨིན། དཔོན་ འཇིགས་མེད་རྣམ་རྒྱལ་ གྱིས་ དབུ་ཞྭ་ འགོ་དང་པ་ བཞེས། རྒྱལ་པོ་ དང་པ་ ཨོ་རྒྱན་དབང་ཕྱུག་ མཆོག་ གིས་ (༡༩༠༧) རྒྱལ་ཐབས་ ཀྱི་ ངོ་རྟགས་ སྦེ་ བཞེས། མཚོན་དོན: སྲུང་མ་ གི་ སྐྱབས་ དང་ རྒྱལ་ཁབ་ སྲུང་སྐྱོབ་ ཀྱི་ འགན་ཁུར།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF.", "Close to a live short answer (name of the crown); kept because it asks why it is worn - editor to judge."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འབྲུག་རྒྱལ་ཁབ་ནང་ ཆོས་སྲིད་གཉིས་ཀྱི་གཞུང་ འགོ་བཙུགསཔ་ད་ སྡེ་སྲིད་དང་ རྗེ་མཁན་པོ་དང་པ་ ག་དང་ག་གིས་ མཛད་ནུག་གོ? (སྐུགས་ ༢)', 'སྡེ་སྲིད་ དང་པ་ - དབུ་མཛད་ བསྟན་འཛིན་འབྲུག་རྒྱས། རྗེ་མཁན་པོ་ དང་པ་ - པད་དཀར་འབྱུང་གནས། (རེ་ལུ་ སྐུགས་ ༡)', null, '[{"point": "སྡེ་སྲིད་ དང་པ་ - དབུ་མཛད་ བསྟན་འཛིན་འབྲུག་རྒྱས། རྗེ་མཁན་པོ་ དང་པ་ - པད་དཀར་འབྱུང་གནས། (རེ་ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF.", "Spelling of the first Desi''s name varies in sources (Tenzin Drugye / Drukgye / Drugyal): editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བྱ་བའི་ཁྱད་ཚིག་ཟེར་མི་འདི་ ག་ཅི་བཟུམ་ཅིག་ལུ་སླབ་ཨིན་ན་ དཔེ་བཞི་བྲིས། (སྐུགས་ ༢)', 'བྱ་ཚིག་ (ལཱ) འདི་ ག་དེ་སྦེ་ / ནམ་ / ག་ཏེ་ འབད་ ཟེར་ ཁྱད་པར་ སྟོན་ མི་ ཚིག་ (adverb)། དཔེ: མགྱོགས་པ་ར་ (འགྱོ)། ལེགས་ཤོམ་འབད་ (ལྷབ)། ཀྲིག་ཀྲི་འབད་ (བཞག)། ཨ་རྟག་ར་ (འོང)། (Grammar of Dzongkha pp.188, 292-295) - གོ་དོན་ སྐུགས་ ༡ དཔེ་ བཞི་ སྐུགས་ ༡', null, '[{"point": "བྱ་ཚིག་ (ལཱ) འདི་ ག་དེ་སྦེ་ / ནམ་ / ག་ཏེ་ འབད་ ཟེར་ ཁྱད་པར་ སྟོན་ མི་ ཚིག་ (adverb)། དཔེ: མགྱོགས་པ་ར་ (འགྱོ)། ལེགས་ཤོམ་འབད་ (ལྷབ)། ཀྲིག་ཀྲི་འབད་ (བཞག)། ཨ་རྟག་ར་ (འོང)། (Grammar of Dzongkha pp.188, 292-295) - གོ་དོན་ སྐུགས་ ༡ དཔེ་ བཞི་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ལྷོ་མོན་ཁ་བཞི་ཟེར་མི་འདི་ ག་དེ་སྦེ་བརྩི་ནི་སྨོ? (སྐུགས་ ༢)', 'ལྷོ་མོན་ (འབྲུག) གི་ འཛུལ་སྒོ་ ཁ་ བཞི: ཤར་ གདུང་བསམ་ཁ། ལྷོ་ དཔག་བསམ་ཁ། ནུབ་ ད་གླིང་ཁ། བྱང་ སྟག་རྩེ་ཁ། (གཉིས་ ལུ་ སྐུགས་ ༡)', null, '[{"point": "ལྷོ་མོན་ (འབྲུག) གི་ འཛུལ་སྒོ་ ཁ་ བཞི: ཤར་ གདུང་བསམ་ཁ། ལྷོ་ དཔག་བསམ་ཁ། ནུབ་ ད་གླིང་ཁ། བྱང་ སྟག་རྩེ་ཁ། (གཉིས་ ལུ་ སྐུགས་ ༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF.", "Standard list of the four approaches used (texts.mandala.library.virginia.edu); one oral tradition reads it differently - editor to confirm spellings."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འབྲུག་གི་རྒྱལ་ཁབ་ནང་ལུ་ རྒྱལ་བརྒྱུད་ཀྱི་གཞུང་འདི་ སྤྱི་ལོ་ནམ་ལས་ དབུ་བརྙེས་ནུག་གོ?', null, 'སྤྱི་ལོ་ ༡༩༠༧ ཟླ་ ༡༢ པའི་ ཚེས་ ༡༧ ལུ་ གོང་ས་ ཨོ་རྒྱན་དབང་ཕྱུག་ མཆོག་ རྒྱལ་པོ་ དང་པ་ སྦེ་ མངའ་གསོལ་ གནང་ སྟེ་ རྒྱལ་བརྒྱུད་ ཀྱི་ གཞུང་ དབུ་བརྙེས། ༢༠༠༨ - རྩ་ཁྲིམས་ ཅན་ གྱི་ དམངས་གཙོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "Real RCSC text from the PDF''s text layer (checked against the page image where it looked damaged): compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper I", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྤྱི་ལོ་༢༠༠༨ ལས་དབུ་བརྙེས་ནུག།', false, 1), ('B', 'སྤྱི་ལོ་༡༨༠༥ ལས་དབུ་བརྙེས་ནུག།', false, 2), ('C', 'སྤྱི་ལོ་༡༩༠༥ ལས་དབུ་བརྙེས་ནུག།', false, 3), ('D', 'སྤྱི་ལོ་༡༩༠༧ ལས་དབུ་བརྙེས་ནུག།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ བཏགས་ཅན་ (subscript) བཞི་ གི་ མིང་ བྲིས། (སྐུགས་ ༢)', 'ཡ་བཏགས། ར་བཏགས། ལ་བཏགས། ཝ་ཟུར། (Grammar of Dzongkha pp.76-78) - གཉིས་ ལུ་ སྐུགས་ ༡', null, '[{"point": "ཡ་བཏགས། ར་བཏགས། ལ་བཏགས། ཝ་ཟུར། (Grammar of Dzongkha pp.76-78) - གཉིས་ ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "ཨཔ" དང་ "ཨ་མ" གཉིས་ ཀྱི་ ཞེ་ས་ བྲིས། (སྐུགས་ ༢)', 'ཨཔ - ཡབ། ཨ་མ - ཡུམ། (DDC Dictionary p.873, p.1083) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "ཨཔ - ཡབ། ཨ་མ - ཡུམ། (DDC Dictionary p.873, p.1083) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྫོང་ཁ་ ནང་ "སྦོམ" དང་ "གསརཔ" གཉིས་ ཀྱི་ འགལ་ཚིག་ (opposite) བྲིས། (སྐུགས་ ༢)', 'སྦོམ ↔ ཆུང་ཀུ / ཕྲ། གསརཔ ↔ རྙིངམ། (DDC Dictionary p.653, p.1045) - རེ་ལུ་ སྐུགས་ ༡', null, '[{"point": "སྦོམ ↔ ཆུང་ཀུ / ཕྲ། གསརཔ ↔ རྙིངམ། (DDC Dictionary p.653, p.1045) - རེ་ལུ་ སྐུགས་ ༡", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'K6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement), logical order and paragraphs.', 0.5, 2 from me_q where key = 'K6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 0.5, 3 from me_q where key = 'K6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "བུ" གི་ ཞེ་ས་ འདི་ ...', null, 'བུ - སྲས (DDC p.1028)། ཡབ - ཨཔ་ གི་ ཞེ་ས། སྐུ - ལུས་ གི་ ཞེ་ས། ཞབས - རྐང་པ་ གི་ ཞེ་ས།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐུ་ ཨིན།', false, 1), ('B', 'སྲས་ ཨིན།', true, 2), ('C', 'ཞབས་ ཨིན།', false, 3), ('D', 'ཡབ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གནམ་གྲུ་ འབབ་ ས་ (airport) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'airport = གནམ་གྲུ་ཐང (DDC p.497)། འགྲེམས་ཁང - post office། ཚོང་ཁང - shop། དངུལ་ཁང - bank།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གནམ་གྲུ་ཐང་ ཟེར།', true, 1), ('B', 'ཚོང་ཁང་ ཟེར།', false, 2), ('C', 'འགྲེམས་ཁང་ ཟེར།', false, 3), ('D', 'དངུལ་ཁང་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡི་གུ་ དང་ ཐུམ་སྒྲིལ་ གཏང་ ས་ (post office) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'post office = འགྲེམས་ཁང (DDC p.163)། སྨན་ཁང - hospital། དཔེ་མཛོད - library།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འགྲེམས་ཁང་ ཟེར།', true, 1), ('B', 'སྨན་ཁང་ ཟེར།', false, 2), ('C', 'དཔེ་མཛོད་ ཟེར།', false, 3), ('D', 'གནམ་གྲུ་ཐང་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་དབང་ འབྲུག་རྒྱལ་ མཆོག་ དང་ སྐྱབས་རྗེ་ རྗེ་མཁན་པོ་ གིས་ གསོལ་ མི་ བཀབ་ནེ་ གི་ ཚོས་ འདི་ ...', null, 'མི་དབང་ འབྲུག་རྒྱལ་ མཆོག་ དང་ རྗེ་མཁན་པོ་ གིས་ བཀབ་ནེ་ སེརཔོ་ གསོལཝ་ཨིན། མི་སེར་ ཕོ་ ཚུ་ གིས་ དཀརཔོ། (Kabney, https://en.wikipedia.org/wiki/Kabney)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དམརཔོ་ ཨིན།', false, 1), ('B', 'སེརཔོ་ ཨིན།', true, 2), ('C', 'སྔོནམོ་ ཨིན།', false, 3), ('D', 'དཀརཔོ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཚ་ཏོག་ཏོ" གི་ འགལ་ཚིག་ འདི་ ...', null, 'ཚ་ཏོག་ཏོ (hot) [OPP] ཁོད་སི་སི (cold); ཚ་ཏོམ་ མཚུངས་ཚིག (DDC p.750)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁོད་སི་སི་ ཨིན།', true, 1), ('B', 'ཚ་ཏོམ་ ཨིན།', false, 2), ('C', 'དགའ་ཏོག་ཏོ་ ཨིན།', false, 3), ('D', 'སྦོམ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"ཨོཾ་མ་ཎི་པདྨེ་ཧཱུྃ" ཟེར་ བའི་ སྔགས་ འདི་ ཡི་གེ་ ...', null, 'ཨོཾ། མ། ཎི། པདྨེ། ཧཱུྃ - ཡི་གེ་ དྲུག་ ཨིནམ་ ལས་ ཡི་གེ་དྲུག་པ་ ཟེར། (སྤྱན་རས་གཟིགས་ ཀྱི་ སྙིང་པོ)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བདུན་ ཨིན།', false, 1), ('B', 'ལྔ་ ཨིན།', false, 2), ('C', 'དྲུག་ ཨིན།', true, 3), ('D', 'བཞི་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁ་ ནང་ "ཁྱིམ" གི་ ཞེ་ས་ འདི་ ...', null, 'ཁྱིམ [HON] གཟིམ་ཅུང (DDC p.79)། གཟིམ་ཁྲི - ཉལ་ཁྲི་ གི་ ཞེ་ས (p.847)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གཟིམ་ཁྲི་ ཨིན།', false, 1), ('B', 'གཟིམ་ཅུང་ ཨིན།', true, 2), ('C', 'ལྷ་ཁང་ ཨིན།', false, 3), ('D', 'ཕོ་བྲང་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉིན་བསྟར་ / བདུན་བསྟར་ གནས་ཚུལ་ དཔར་བསྐྲུན་ འབད་ མི་ ཤོག་ (newspaper) ལུ་ རྫོང་ཁ་ ནང་ ...', null, 'newspaper = གསར་ཤོག (DDC p.1044)། ཡིག་སྒྲོམ - letter box (p.878)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དེབ་ ཟེར།', false, 1), ('B', 'ཤོག་བུ་ ཟེར།', false, 2), ('C', 'གསར་ཤོག་ ཟེར།', true, 3), ('D', 'ཡིག་སྒྲོམ་ ཟེར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྫོང་ཁའི་ ཡི་གུ་ ནང་ ཚིག་འབྲུ་ རེ་ རེ་ གི་ བར་ ན་ བཙུགས་ མི་ ཐིག་ལེ་ (་) ལུ་ ...', null, 'ཚིག་འབྲུ་ ཕྱེ་ མི་ ཐིག་ལེ་ - ཚེག (Grammar: ཚག་ tshâ)། ཤད (།) - ཚིག་ མཇུག། (Grammar of Dzongkha p.18)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha-language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha-language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-dzongkha-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check the question wording, model answer and marking guide before publishing.", "New question written by Claude to replace a real one that was out of date, flawed, missing or a repeat: check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Dzongkha category): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤད་ ཟེར།', false, 1), ('B', 'མགོ་ཡིག་ ཟེར།', false, 2), ('C', 'དབྱངས་ ཟེར།', false, 3), ('D', 'ཚེག་ ཟེར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
commit;

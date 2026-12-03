-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar', 'Grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-mcq', 'Grammar MCQ' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-in-use', 'Grammar in use' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ ལྷགཔ་ཅིག་ནང་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ལུ་ རྫོང་ཁའི་འབྲི་ལྷག་ཤེས་ཡོན་འདི་ ག་དེ་སྦེ་བྱུང་ཡོད་ག་དང་ ག་དེ་སྦེ་དར་ཁྱབ་སོང་ཡོད་ག་ དེའི་སྐོར་ལས་གནད་དོན་ཚུ་བཙུགས་ཏེ་ ལོ་རྒྱུས་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། རྫོང་ཁ་འདི་ འབྲུག་གི་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིན། འབྲི་ལྷག་ཤེས་ཡོན་ཟེར་མི་འདི་ རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས་དང་ རང་བཙན་གྱི་ གཞི་རྟེན་ཨིན།
བྱུང་རིམ། ༡. ཧེ་མ་ རྫོང་ཁའི་ ཡི་གུ་འདི་ ཆོས་སྐད་ (ཆོས་ཀྱི་ ཡི་གེ) ལས་ འབྱུང་སྟེ་ ཆོས་ཀྱི་ དཔེ་ཆ་དང་ ཡིག་ཚང་གི་ ཡི་གུ་ཚུ་ ཆོས་སྐད་ལུ་ བྲི་སྲོལ་ཡོདཔ་ཨིན། ༢. སྤྱི་ལོ་ ༡༩༦༡ ལས་ ༡༩༧༡ ཚུན་ སློབ་གྲྭ་ནང་ རྫོང་ཁ་ ཟེར་ ལྷབ་སྟོན་འབད་མི་འདི་ ཆོས་སྐད་ར་ཨིན། ༣. སྤྱི་ལོ་ ༡༩༧༡ ལུ་ ཤེས་རིག་ལས་ཁུངས་འོག་ལུ་ རྫོང་ཁ་ཡར་རྒྱས་སྡེ་ཚན་ གཞི་བཙུགས་ཏེ་ སློབ་དེབ་ བཟོ་ནི་དང་ ཡི་གུ་འདི་ ཁ་སྐད་དང་ ཉེ་བར་ བཟོ་ནི་ འགོ་བཙུགས། ༤. སྤྱི་ལོ་ ༡༩༨༦ ལུ་ རྫོང་ཁ་གོང་འཕེལ་གྲོས་ཚོགས་ གཞི་བཙུགས་ཏེ་ ཚིག་མཛོད་ ཡིག་སྡེབ་ ཚུ་ གཞི་ཆ་ བཟོ་ཡི། (ད་ལྟོ་ རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས)
དར་ཁྱབ། སློབ་གྲྭ་ ག་ར་ནང་ ལྷབ་སྟོན་ གསར་ཤོག་ རླུང་འཕྲིན་ བརྙན་འཕྲིན་ནང་ ལག་ལེན་ གློག་རིག་ནང་ ཡིག་གཟུགས་ ཚུ་ལུ་ བརྟེན་ ད་རེས་ནངས་པ་ རྒྱལ་ཁབ་ ཆ་མཉམ་ནང་ དར་ཁྱབ་སོང་ཡོདཔ་ཨིན།
མཇུག་བསྡུ། འབྲི་ལྷག་ཤེས་ཡོན་འདི་ མ་འོངས་པ་ལུ་ཡང་ ཉམས་མ་བཅུག་པར་ ང་བཅས་ ག་ར་གིས་ ལག་ལེན་འཐབ་དགོ། (Dates: The Grammar of Dzongkha, pp. 5-7.)', null, '[{"point": "མགོ་བཙུགས། རྫོང་ཁ་ རྒྱལ་ཡོངས་སྐད་ཡིག་ཨིནམ་དང་ འབྲི་ལྷག་གི་ གལ་གནད།", "marks": 4}, {"point": "བྱུང་རིམ་ (དཔེ། ཆོས་སྐད་ ཡི་གེ་ བོད་ཡིག་ལས་ འབྱུང་། ཆོས་ཀྱི་གཞུང་ ཡིག་ཚང་ ཞུ་ཡིག་ཚུ་ ཆོས་སྐད་ལུ་ བྲི་སྲོལ། ༡༩༦༡ ལས་ སློབ་གྲྭ་ནང་ ལྷབ་སྟོན། ༡༩༧༡ ལུ་ རྫོང་ཁ་ཡར་རྒྱས་སྡེ་ཚན། ༡༩༨༦ ལུ་ རྫོང་ཁ་གོང་འཕེལ་གྲོས་ཚོགས) ལོ་རྒྱུས་ ངེས་བདེན།", "marks": 12}, {"point": "དར་ཁྱབ་ཐབས་ (སློབ་གྲྭ་ནང་ ལྷབ་སྟོན། ཚིག་མཛོད་ བརྡ་སྤྲོད་ཀྱི་དཔེ་དེབ། གསར་ཤོག་ རླུང་འཕྲིན་ བརྙན་འཕྲིན། གློག་རིག་ཡིག་གཟུགས) དང་ ད་ལྟོའི་ གནས་སྟངས།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The other essay printed this year (the teacher''s job is better than other jobs) repeats the live 2015 essay and was left out."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) (New question) ཞེ་ས་བྲིས། ཡིད། མཐོང་། (2 marks)', 'a) ཡིད་ - ཐུགས། (DDC Dzongkha-English Dictionary, p. 880) མཐོང་ - གཟིགས། (p. 377)', null, '[{"point": "ཡིད་ - ཐུགས། མཐོང་ - གཟིགས། (DDC p. 880, 377)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), c) and e) are new (the real parts were left out: answers not confirmed, or part b) repeats a live part). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) (New question) འགལ་ཚིག་བྲིས། གསརཔ། ཕན། (2 marks)', 'b) གསརཔ་ - རྙིངམ། (DDC p. 1045) ཕན་ - གནོད། (p. 559)', null, '[{"point": "གསརཔ་ - རྙིངམ། ཕན་ - གནོད། (DDC p. 1045, 559)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), c) and e) are new (the real parts were left out: answers not confirmed, or part b) repeats a live part). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) (New question) བླམ་ ________ ཆོས་གསུང་ཡི། ཁོ་ ________ ཡི་གུ་བྲིས་ཅི། ཟེར་བའི་ སྟོང་ས་ནང་ བྱེད་སྒྲ་ ངོ་མ་བཙུགས་ཏེ་ རྒྱུ་མཚན་བྲིས། (2 marks)', 'c) བླམ་གྱིས་ ཆོས་གསུང་ཡི། - བླམ་ ཟེར་མི་ མ་ མཐའ་ཨིནམ་ལས་ གྱིས་ འཇུག (ན་ མ་ ར་ ལ་ གི་མཐའ་ལུ་ གྱིས)། ཁོ་གིས་ ཡི་གུ་བྲིས་ཅི། - རྫོང་ཁ་ནང་ ཁོ་ ལུ་ གིས་ འཇུག (The Grammar of Dzongkha, p. 169; p. 98 ཁོ་གིས)', null, '[{"point": "བླམ་གྱིས (མ་ མཐའ) ཁོ་གིས (ཁོ་ - ཁོ་གིས) (Grammar p. 169, p. 98)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), c) and e) are new (the real parts were left out: answers not confirmed, or part b) repeats a live part). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) སྦྱར་བྱ་ཡི་གེའི་རྣམ་གཞག་ཟེར་མི་འདི་ ག་ཅི་ལུ་གོཝ་ཨིན་ན? (2 marks)', 'd) སྦྱར་བྱ་ཡི་གེའི་རྣམ་གཞག་ ཟེར་མི་འདི་ ཕྲད་ཚུ་ སྦྱར་བྱ་ (སྦྱོར་སའི) ཡི་གེ་ཚུ་གི་ རྣམ་གཞག་ - དབྱངས་ཡིག་ ༤ དང་ གསལ་བྱེད་ ༣༠ དེ་ལས་ ཡི་གེ་ཚུ་ མིང་གཞི་ སྔོན་འཇུག་ རྗེས་འཇུག་ ཡང་འཇུག་ མགོ་ཅན་ བཏགས་ཅན་ ཚུ་ ག་དེ་སྦེ་ སྦྱོར་ཐངས་ཀྱི་ སྐོར་ལུ་ གོཝ་ཨིན། དེ་གི་ འགལ་ཟླ་ སྦྱོར་བྱེད་ཕྲད་ (ཚིག་ཕྲད) ཀྱི་ རྣམ་གཞག་ཨིན། (Claude''s answer: check)', null, '[{"point": "ཕྲད་ཚུ་ སྦྱར་སའི་ ཡི་གེ་ (དབྱངས་ གསལ་བྱེད་ སྔོན་འཇུག་ རྗེས་འཇུག་ ཡང་འཇུག་ མགོ་ཅན་ བཏགས་ཅན) གི་ རྣམ་གཞག (Claude: check)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), c) and e) are new (the real parts were left out: answers not confirmed, or part b) repeats a live part). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་༥ བཀོད་ཡོད་མི་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) (New question) འོག་གི་མིང་ཚིག་ཚུ་ལས་ རྗོད་སྒྲ་མཆུ་བཙུམ་སྟེ་སླབ་དགོཔ་ (bilabial-palatal) དང་ མཆུ་བཙུམ་མ་དགོ་པར་སླབ་དགོཔ་ དབྱེ་བ་སོ་སོར་བཏོན། ཕྱུགཔོ། སྤྱོད་པ། ཕྱགམ། སྦྱིན་བདག (2 marks)', 'e) མཆུ་བཙུམ་སྟེ་ (bilabial-palatal) སླབ་དགོཔ - ཕྱུགཔོ (pchup) ཕྱགམ (pchâm)། མཆུ་བཙུམ་མ་དགོ་པར་ (palatal) སླབ་དགོཔ - སྤྱོད་པ (cöba) སྦྱིན་བདག (jinda)། (The Grammar of Dzongkha, p. 63 and p. 79)', null, '[{"point": "མཆུ་བཙུམ - ཕྱུགཔོ (pchup) ཕྱགམ (pchâm)། མཆུ་མ་བཙུམ - སྤྱོད་པ (cöba) སྦྱིན་བདག (jinda) (Grammar p. 63, 79)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), b), c) and e) are new (the real parts were left out: answers not confirmed, or part b) repeats a live part). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལ་ཁར་ ཁཝ་མིན་འདུག། ཟེར་མི་འདི་', null, 'ལ་ཁར་ - ཁཝ་ ཡོད་ས་ (ས་གནས) སྟོནམ་ལས་ བརྟེན་གནས་ཀྱི་ དཔེར་བརྗོད་ཨིན། ཁར་ - locative suffix (The Grammar of Dzongkha, p. 104).', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགོས་ཆེད་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 1), ('B', 'བརྟེན་གནས་ཀྱི་དཔེར་བརྗོད་ཨིན།', true, 2), ('C', 'ལས་སུ་བྱ་བའི་དཔེར་བརྗོད་ཨིན།', false, 3), ('D', 'ཚེ་སྐབས་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) མིང་གི་ནང་ལས་ ཚོགས་མིང་གི་དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'a) དམག (army) ཁྱུ (herd, flock - The Grammar of Dzongkha, p. 50 ཁྱུ)། དཔེ། རྒྱལ་ཁབ་ཀྱི་ དམག་ སྟོབས་ཅན་ཨིན། ར་གི་ ཁྱུ་ ལ་ཁར་ ཡོད།', null, '[{"point": "ཚོགས་མིང་ ༢ (དཔེ། དམག ཁྱུ། ཚོགས་པ། སྡེ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part c) is new: the real part 3 (words with ya-btags read as if without it) was left out because the expected rule could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) དུས་གསུམ་ལུ་ ཡིག་སྡེབ་འགྱུར་བ་མེད་པའི་ བྱ་ཚིག་གི་དཔེ་༢ བྲིས། (1 mark)', 'b) ཤེས། (ཤེས་ - ཤེས་ - ཤེས) དགའ། (དགའ་ - དགའ་ - དགའ) - དུས་གསུམ་ཆ་ར་ལུ་ ཡིག་སྡེབ་ གཅིག་ར་ཨིན། (DDC p. 989 ཤེས "fut., prs., pst." Claude: check)', null, '[{"point": "དཔེ། ཤེས། དགའ། (Claude: check)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part c) is new: the real part 3 (words with ya-btags read as if without it) was left out because the expected rule could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) (New question) ཞེ་ས་བྲིས། སྐད། ལོ། (1 mark)', 'c) སྐད་ - གསུང་སྐད། (DDC p. 26) ལོ་ - དགུང་ལོ། (p. 966)', null, '[{"point": "སྐད་ - གསུང་སྐད། ལོ་ - དགུང་ལོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part c) is new: the real part 3 (words with ya-btags read as if without it) was left out because the expected rule could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) བྱེད་སྒྲའི་དཔེར་བརྗོད་ལས་ བྱེད་སྒྲ་རྒྱུ་མཚན་སྟོན་པའི་ དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'd) ཆརཔ་གིས་ ལམ་ ཆག་སོ། ན་ཚ་གིས་ སྡུག་བསྔལ་ མྱོང་ཡི། - གིས་ ཟེར་མི་ བྱེད་སྒྲ་གིས་ རྒྱུ་མཚན་ སྟོནམ་ཨིན།', null, '[{"point": "རྒྱུ་མཚན་ (དཔེ། ཆརཔ་གིས་ ལམ་ཆག ན་ཚ་གིས་ སྡུག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part c) is new: the real part 3 (words with ya-btags read as if without it) was left out because the expected rule could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་གི་དཔེར་བརྗོད་ཀྱི་ དྲི་བ་༥ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) བླམ། ཕམ། ཟེར་བའི་མིང་གི་མཐའ་མར་ འབྲེལ་སྒྲའི་ཕྲད་བཙུགས་ཏེ་ དཔེར་བརྗོད་༢ བྲིས། (1 mark)', 'e) བླམ་གྱི་ གསུང་ཆོས་ ཉན་ཡི། ཕམ་གྱི་ བཀའ་དྲིན་ ཆེ། (མ་ མཐའ་ཨིནམ་ལས་ གྱི - The Grammar of Dzongkha, p. 103)', null, '[{"point": "བླམ་གྱི་ ... ཕམ་གྱི་ ... (མ་ མཐའ་ལུ་ གྱི)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Part c) is new: the real part 3 (words with ya-btags read as if without it) was left out because the expected rule could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ཁ་ག་ང་ བཞི་བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས།

༉ རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་འགྱུར་བ་དང་ མིའི་བསམ་སྤྱོད་ཀྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་ ལམ་ལུགས་སྲོལ་ཚུ་ཡང་ རིམ་གྱིས་འབད་འགྱུར་བ་འགྱོཝ་ཨིན་མས། དེ་འབདཝ་ལས་ འབྲུག་གཞུང་ཤེས་རིག་ལྷན་ཁག་གིས་ཡང་ སློབ་གྲྭ་ཚུ་ནང་ལུ་ ལྷབ་དགོ་པའི་རྩ་གཞུང་ཚུ་ཡང་ སྔོན་མའི་ལམ་ལུགས་ག་ཨིནམ་འབད་མ་བཞག་པར་ རིམ་གྱིས་འབད་ ལེགས་བཅོས་ཀྱི་ཐོག་ལས་ དུས་མཐུན་བཟོ་བཞིན་དུ་ཡོད་པའི་ནང་ལས་ རྫོང་ཁའི་རྩ་གཞུང་དེ་ཡང་ སྤྱི་ལོ་༢༠༠༦ དེ་ཅིག་ལས་བརྩམས་ཏེ་ སྤྱི་ལོ་༢༠༠༧ ལས་འགོ་བཟུང་ སློབ་རིམ་༡༡ པ་དང་སློབ་རིམ་༩ པའི་ནང་ སྟོན་ནི་འགོ་བཙུགས་ཡོདཔ་ཨིན།

རྫོང་ཁའི་རྩ་གཞུང་བཟོ་བའི་སྐབས་ལུ་ཡང་ དང་པ་རྒྱལ་ཁབ་ནང་ལུ་ ལཱ་གཡོག་གི་གོ་སྐབས་དང་འཁྲིལ་ཏེ་ ལྷབ་དགོཔ་ག་ཅི་ཡོད་ག་དང་། རྒྱལ་ཁབ་ཀྱི་རང་བཙན་དང་གོང་འཕེལ་གྱི་དོན་ལུ་ ལྷབ་དགོཔ་ག་ཅི་ཡོད་ག། དེ་ལས་ སློབ་ཕྲུག་ཚུ་གི་དྭང་འདོད་ག་ཅི་ཡོད་ག་ཚུ་ག་ར་ ཞིབ་འཚོལ་ལེགས་ཤོམ་འབད་འབད་ཞིནམ་ལས་ རྩ་གཞུང་མཁས་མཆོག་དང་ འབྲེལ་ཡོད་ཆོས་ཚན་མཁས་མཆོག་ཚུ་ མཉམ་འབྲེལ་ཐོག་ལས་ སློབ་དེབ་མ་བརྩམས་པའི་ཧེ་མར་ རྩ་གཞུང་གི་བཀོད་རིས་ཅིག་བཟོ་ཞིནམ་ལས་ དེ་དང་འཁྲིལ་ཏེ་ སློབ་དེབ་ཚུ་ ལེགས་བཅོས་དང་འཕྲི་སྣོན་གྱི་ཐོག་ལས་ རྩོམ་སྒྲིག་འབད་ཡི་ར་ དུས་མཐུན་བཟོཝ་ཨིན་མས།

རྩ་གཞུང་གསརཔ་དེ་ནང་ལུ་ སློབ་རིམ་རེ་རེ་བཞིན་གྱི་ ཤེས་ཚད་ཚུ་ འབྲི་ནི་ ལྷག་ནི་ ཉན་ནི་ སླབ་ནི་དང་བཅས་ དབྱེ་བ་ཁག་བཞི་འབད་ཕྱེས་ཏེ་ རྩ་གཞུང་བཀོད་རིས་དང་ འབྲེལ་ཡོད་སློབ་དེབ་ཚུ་ནང་བཀོད་ཡོདཔ་ལས་ ཕམ་དང་སློབ་དཔོན་སློབ་ཕྲུག་ཚུ་ག་གིས་ར་བལྟ་སྟེ་འབད་རུང་ ཤེས་ཚད་ཚུ་ལེགས་ཤོམ་འབད་ ཧ་གོ་ཚུགསཔ་འབད་ཡོདཔ་མ་ཚད། སློབ་རིམ་ག་རའི་ནང་ སློབ་དེབ་ཚུ་ སྟོན་ནིའི་དོན་ལུ་ སློབ་དཔོན་གྱི་ལམ་སྟོན་ཚུ་ཡང་ དཔེ་དེབ་ཀྱི་ཐོག་ལུ་ཡོདཔ་ལས་ སློབ་སྟོན་འབད་ནི་དེ་ བྱ་སྟབས་བདེ་ཏོག་ཏོ་འབད་ཡོདཔ་དང་། སློབ་དེབ་མེད་དེ་འབད་རུང་ རྩ་གཞུང་བཀོད་རིས་ནང་གི་ གནས་ཚད་དང་སློབ་སྦྱོང་ལས་དོན་ཚུ་ལུ་བལྟ་སྟེ་ དཔེ་ཆ་སྟོན་ཚུགསཔ་འབད་ བཟོ་ཡོདཔ་ཨིན་མས།

སློབ་དེབ་ཚུ་ཡང་ རྫོང་ཁ་དང་པའི་དོན་ལུ་ སྐད་ཡིག་དང་ བརྡ་གཞུང་ ཡིག་འགྲུལ་གྱི་རིགས་ཚུ་ ལྷབ་སྟོན་གྱི་དོན་ལུ་ སྐད་ཡིག་དང་ཡི་གུའི་སྦྱོར་བ། ཟེར་བའི་སློབ་དེབ་ཅིག་བཟོ་ཡོདཔ་དང་། རྫོང་ཁ་གཉིས་པའི་དོན་ལུ་ འབྲི་རྩོམ་ སྙན་རྩོམ་ སྲུང་དང་ལག་ལེན་བཤེས་སྤྲིངས་ཚུ་ ལྷབ་ནིའི་དོན་ལུ་ ལྷག་རིག་དང་རྩོམ་རིག། ཟེར་བའི་སློབ་དེབ་ཅིག་ བཟོ་སྟེ་ཡོདཔ་ཨིན་མས།

ཤེས་རིག་གི་ཁ་ཐུག་ལས་ དེ་བཟུམ་མའི་ རྩ་གཞུང་ལེགས་བཅོས་ཀྱི་ལཱ་ཚུ་འབདཝ་མ་ཚད་ སློབ་དཔོན་ཚུ་ལུ་ རྩ་གཞུང་དང་འབྲེལ་བའི་སྦྱོང་བརྡར་ཚུ་ཡང་ འགོ་འདྲེན་འཐབ་བཞིན་དུ་ཡོདཔ་ཨིན་རུང་ མི་ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ རྩ་གཞུང་རྙིངམ་དེ་ར་དྲག་པའི་སྐོར་ལས་ སླབ་དོ་ཡོདཔ་དང་། ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ རྩ་གཞུང་གསརཔ་དེ་ར་དྲག་པའི་ བསམ་འཆར་བཀོདཔ་ཨིན་མས། དེ་ལས་ ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ རྩ་གཞུང་ལེགས་ཤོམ་ཡོད་རུང་ སློབ་དཔོན་ཚུ་ ཚགས་ཀར་མ་ཚུད་པའི་སྐོར་ལས་ སླབ་དོ་ཡོདཔ་དང་། ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ སློབ་དཔོན་ལེགས་ཤོམ་ཡོད་རུང་ རྩ་གཞུང་དེ་ སྟོན་གོ་མ་བདེཝ་འབད་ཡོད་པའི་སྐོར་ལས་སླབ་ཨིན་མས། ད་རུང་ལ་ལུ་ཅིག་གིས་འབད་བ་ཅིན་ རྩ་གཞུང་དང་ སློབ་དཔོན་གཉིས་ཆ་ར་ལེགས་ཤོམ་ཡོད་རུང་ སློབ་ཕྲུག་ཚུ་གིས་ རྫོང་ཁ་ལུ་ དྭང་འདོད་བསྐྱེད་མ་བཏུབ་ལས་ དཀའ་ངལ་འདུག་ཟེར་བའི་ བསམ་འཆར་ཁག་མ་འདྲཝ་ ལེ་ཤ་ཅིག་ར་ བཤད་ནི་འདུག་ཟེར་ཞུ་ནི་ཨིན།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) རྩ་གཞུང་གསརཔ་དེ་ སློབ་རིམ་༡༠ དང་ ༡༢ པའི་ནང་ ཀ སྤྱི་ལོ་༢༠༠༦ ལས་སྟོན་ནི་འགོ་བཙུགས་ནུག། ཁ སྤྱི་ལོ་༢༠༠༧ ལས་སྟོན་ནི་འགོ་བཙུགས་ནུག། ག སྤྱི་ལོ་༢༠༠༩ ལས་སྟོན་ནི་འགོ་བཙུགས་ནུག། ང སྤྱི་ལོ་༢༠༠༨ ལས་སྟོན་ནི་འགོ་བཙུགས་ནུག།
༢) སློབ་སྦྱོང་ལས་དོན་ཟེར་མི་འདི་ ཀ སློབ་སྦྱོང་འབད་ནིའི་འཆར་གཞི་ལུ་སླབ་ཨིན། ཁ སློབ་སྦྱོང་འབད་ནིའི་དོན་ཚན་ལུ་སླབ་ཨིན། ག སློབ་སྦྱོང་འབད་ཚརཝ་ད་ ཤེས་དགོ་པའི་ དོན་ཚན་ལུ་སླབ་ཨིན། ང སློབ་སྦྱོང་འབད་ནིའི་ ཐབས་ལམ་ཅིག་ལུ་གོཝ་ཨིན།
༣) ཞུ་ཡིག་ གཏང་ཡིག་ གན་རྒྱ་ཚུ་ ཀ ལྷག་རིག་དང་རྩོམ་རིག་ནང་སྟོནམ་ཨིན། ཁ སྐད་ཡིག་དང་ཡི་གུའི་སྦྱོར་བ་ནང་སྟོནམ་ཨིན། ག སློབ་དཔོན་གྱི་ལམ་སྟོན་ནང་སྟོནམ་ཨིན། ང རྩ་གཞུང་བཀོད་རིས་ནང་སྟོནམ་ཨིན།
༤) རྩ་གཞུང་གསརཔ་དེ་བཟོཝ་ད་ དང་པ་ར་ ཀ སློབ་དཔོན་ཚུ་གི་ལག་དེབ་བརྩམས་ནུག། ཁ རྩ་གཞུང་བཀོད་རིས་ཅིག་བརྩམས་ནུག། ག སྐད་ཡིག་དང་ཡི་གུའི་སྦྱོར་བ་བརྩམས་ནུག། ང ལྷག་རིག་དང་རྩོམ་རིག་བརྩམས་ནུག།
༥) རྫོང་ཁའི་རྩ་གཞུང་གསརཔ་བཟོ་དགོ་མི་འདི་ ཀ རྩ་གཞུང་རྙིངམ་འདི་ ཁུངས་མེད་ནི་དེ་གིས་ཨིན་མས། ཁ རིག་གསར་གྱི་ལམ་ལུགས་ཤེས་བཅུག་ནིའི་དོན་ལུ་ཨིན་མས། ག དུས་ཀྱི་འགྱུར་བ་འགྱོཝ་ལས་ དུས་མཐུན་བཟོ་ནིའི་དོན་ལུ་ཨིན་མས། ང མི་ཚུ་གིས་ རྩ་གཞུང་གསར་སྒྱུར་འབད་དགོཔ་འབད་ སླབ་ལས་བརྟེན་ཏེ་ཨིན། (སྐུགས་ 5)', '༡) ང (༢༠༠༧ ལུ་ སློབ་རིམ་ ༩ དང་ ༡༡ ནང་ འགོ་བཙུགས་ཡོདཔ་ལས་ ལོ་ཤུལ་མ་ ༢༠༠༨ ལུ་ ༡༠ དང་ ༡༢ ནང་ - Claude''s inference: check)  ༢) ག  ༣) ཁ (ཡིག་འགྲུལ་གྱི་རིགས - སྐད་ཡིག་དང་ཡི་གུའི་སྦྱོར་བ)  ༤) ཁ (སློབ་དེབ་མ་བརྩམས་པའི་ཧེ་མར་ རྩ་གཞུང་གི་བཀོད་རིས)  ༥) ག', null, '[{"point": "༡) ང (Claude: check - ༢༠༠༧ ལུ་ ༩ དང་ ༡༡ ཨིན་པས་ ༢༠༠༨ ལུ་ ༡༠ དང་ ༡༢)", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ཁ", "marks": 1}, {"point": "༤) ཁ", "marks": 1}, {"point": "༥) ག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) ཆོས་ཚན་རྩ་གཞུང་ཚུ་བཟོཝ་ད་ ག་ཅི་ལུ་ར་ གཞི་བཞག་སྟེ་བཟོཝ་ཨིན་ན? (སྐུགས་ 4)', 'རྩ་གཞུང་ བཟོཝ་ད་ དང་པ་ རྒྱལ་ཁབ་ནང་ ལཱ་གཡོག་གི་ གོ་སྐབས་དང་འཁྲིལ་ཏེ་ ལྷབ་དགོཔ་ ག་ཅི་ཡོད་ག། རྒྱལ་ཁབ་ཀྱི་ རང་བཙན་དང་ གོང་འཕེལ་གྱི་ དོན་ལུ་ ལྷབ་དགོཔ་ ག་ཅི་ཡོད་ག། དེ་ལས་ སློབ་ཕྲུག་ཚུ་གི་ དྭང་འདོད་ ག་ཅི་ཡོད་ག་ ཚུ་ ཞིབ་འཚོལ་ ལེགས་ཤོམ་འབད་དེ་ རྩ་གཞུང་མཁས་མཆོག་དང་ ཆོས་ཚན་མཁས་མཆོག་ཚུ་ མཉམ་འབྲེལ་ཐོག་ལས་ བཟོཝ་ཨིན།', null, '[{"point": "རྒྱལ་ཁབ་ནང་ ལཱ་གཡོག་གི་ གོ་སྐབས་ལུ་ ལྷབ་དགོཔ། རྒྱལ་ཁབ་ཀྱི་ རང་བཙན་དང་ གོང་འཕེལ་གྱི་ དོན་ལུ་ ལྷབ་དགོཔ།", "marks": 2}, {"point": "སློབ་ཕྲུག་ཚུ་གི་ དྭང་འདོད། མཁས་མཆོག་ཚུ་ མཉམ་འབྲེལ་ ཞིབ་འཚོལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) རྫོང་ཁའི་རྩ་གཞུང་གསརཔ་དེ་ནང་ལུ་ སློབ་རིམ་རེ་རེ་བཞིན་གྱི་ཤེས་ཚད་ཚུ་ རིག་རྩལ་ག་ཅིའི་ཐོག་ལས་ར་ ཤེས་ཚུགསཔ་འབད་འདུག་གོ? (སྐུགས་ 4)', 'རྩ་གཞུང་གསརཔ་ནང་ སློབ་རིམ་རེ་རེ་བཞིན་གྱི་ ཤེས་ཚད་ཚུ་ འབྲི་ནི་ ལྷག་ནི་ ཉན་ནི་ སླབ་ནི་ ཟེར་ རིག་རྩལ་ ཁག་བཞི་ལུ་ དབྱེ་བ་ཕྱེ་སྟེ་ རྩ་གཞུང་བཀོད་རིས་དང་ སློབ་དེབ་ཚུ་ནང་ བཀོད་ཡོདཔ་ལས་ ཕམ་ སློབ་དཔོན་ སློབ་ཕྲུག་ ག་གིས་ བལྟ་རུང་ ལེགས་ཤོམ་འབད་ ཧ་གོ་ཚུགསཔ་ བཟོ་ཡོདཔ་ཨིན།', null, '[{"point": "རིག་རྩལ་ ༤ - འབྲི་ནི་ ལྷག་ནི་ ཉན་ནི་ སླབ་ནི།", "marks": 2}, {"point": "རྩ་གཞུང་བཀོད་རིས་དང་ སློབ་དེབ་ནང་ བཀོད་ཡོདཔ་ལས་ ཕམ་ སློབ་དཔོན་ སློབ་ཕྲུག་ ག་གིས་ཡང་ ཧ་གོ་ཚུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) སྙན་རྩོམ་ ཟེར་བའི་གོ་དོན་ཁ་གསལ་བྲིས། (སྐུགས་ 4)', 'སྙན་རྩོམ་ཟེར་མི་འདི་ ཚིག་དང་ དོན་གྱི་ རྒྱན་ (མཛེས་ཆ) དང་ལྡནམ་སྦེ་ ཚིག་འབྲུ་ གྲངས་ངེས་ཅན་གྱི་ ཚིགས་བཅད་ནང་ བྲིས་ཏེ་ ཉན་མི་ ལྷག་མི་ཚུ་གི་ རྣ་བ་ལུ་ སྙན་ སེམས་ལུ་ དགའ་བ་ བསྐྱེད་ཚུགས་པའི་ རྩོམ་ (poetry) ལུ་ གོཝ་ཨིན། (Claude''s answer: check)', null, '[{"point": "ཚིག་དང་ དོན་གྱི་ རྒྱན་ (མཛེས་ཆ) ལྡན་པའི་ ཚིགས་བཅད་ཀྱི་ རྩོམ (poetry)", "marks": 2}, {"point": "ཉན་མི་ཚུ་གི་ རྣ་བ་ལུ་ སྙན་ སེམས་ལུ་ དགའ་བ་ བསྐྱེད་མི་ རྩོམ། དཔེ་ ཡང་ན་ དབྱེ་བ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) སྙན་རྩོམ་གྱི་ནང་ལས་ ཚིགས་བཅད་ཟེར་མི་འདི་ ག་ཅི་ལུ་གོཝ་ཨིན་ན་ བཤད་པ་ཁ་གསལ་འབད་བྲིས། (སྐུགས་ 4)', 'ཚིགས་བཅད་ཟེར་མི་འདི་ ཚིག་འབྲུ་ གྲངས་ངེས་ཅན་ (དཔེར་ན་ ཚིག་འབྲུ་ ༧ ཡང་ན་ ༩) ཡོད་པའི་ ཚིག་རྐང་ (སྤྱིར་བཏང་ ཚིག་རྐང་ ༤) ཚོགས་ཏེ་ དོན་ཚན་ཅིག་ ཆ་ཚང་ སྟོན་མི་ སྙན་རྩོམ་གྱི་ ཆ་ཤས་ཅིག་ལུ་ གོཝ་ཨིན། ཚིག་རྐང་ རེ་རེའི་ མཇུག་ལུ་ ཤད་ (།) བཀོད། (Claude''s answer: check)', null, '[{"point": "ཚིག་འབྲུ་ གྲངས་ངེས་ཅན་གྱི་ ཚིག་རྐང་ (དཔེ། ༤) ཚོགས་པའི་ རྩོམ་གྱི་ ཆ་ཤས།", "marks": 2}, {"point": "ཚིག་རྐང་ རེ་རེ་ལུ་ ཚིག་འབྲུ་ མཉམ་ (དཔེ། ༧ ཡང་ན་ ༩) དཔེ་ ཅིག", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) རྩ་གཞུང་ལེགས་ཤོམ་དགོཔ་དང་ སློབ་དཔོན་ལེགས་ཤོམ་དགོཔ་གཉིས་ལས་ ག་འདི་མང་སུ་ཅིག་ ཁག་ཆེ་ག་ ཁྱོད་རའི་བསམ་འཆར་ཅིག་ ཁུངས་དང་སྦྲགས་ཏེ་བྲིས། (སྐུགས་ 4)', 'ང་གི་ བསམ་འཆར་ལུ་ སློབ་དཔོན་ ལེགས་ཤོམ་དགོཔ་འདི་ ཁག་ཆེ། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ རྩ་གཞུང་ ལེགས་ཤོམ་ཡོད་རུང་ སློབ་དཔོན་གྱིས་ ཚགས་ཀར་ཚུད་དེ་ མ་སྟོན་པ་ཅིན་ ཕན་ཐོགས་ མི་འོང་། སློབ་དཔོན་ ལེགས་ཤོམ་ཅིག་གིས་ རྩ་གཞུང་ ཞན་རུང་ སློབ་ཕྲུག་ཚུ་ལུ་ དྭང་འདོད་ བསྐྱེད་ཐབས་དང་ ཐབས་ལམ་ གསརཔ་ ལག་ལེན་འཐབ་ཚུགས། (ཕྱོགས་གཞན་ ཁུངས་དང་བཅས་ བྲིས་རུང་ སྐུགས་ ཐོབ།)', null, '[{"point": "རང་གི་ བསམ་འཆར་ ཁ་གསལ་ (ག་འདི་ ཁག་ཆེ)", "marks": 1}, {"point": "ཁུངས་ ༢ ལས་ལྷག་ (དཔེ། སློབ་དཔོན་ལེགས་ཤོམ་ཅིན་ རྩ་གཞུང་ ཞན་རུང་ སློབ་ཕྲུག་ལུ་ དྭང་འདོད་ བསྐྱེད་ཚུགས)", "marks": 2}, {"point": "ཚིག་སྦྱོར་ ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) དུས་ཚོད་ལུ། ༢) བསྟུན་ཏེ། ༣) སྤྲོ་བ། ༤) འབད་མ་ཚུགས། ༥) དཀའ་ཚེགས། (སྐུགས་ 5)', '༡) སྐབས་ལུ། (རྩ་གཞུང་བཟོ་བའི་སྐབས་ལུ - Claude''s answer: check) ༢) འཁྲིལ་ཏེ། ༣) དྭང་འདོད། ༤) མ་བཏུབ། (དྭང་འདོད་བསྐྱེད་མ་བཏུབ) ༥) དཀའ་ངལ།', null, '[{"point": "༡) སྐབས་ལུ། (Claude: check)", "marks": 1}, {"point": "༢) འཁྲིལ་ཏེ།", "marks": 1}, {"point": "༣) དྭང་འདོད།", "marks": 1}, {"point": "༤) མ་བཏུབ། (བསྐྱེད་མ་བཏུབ)", "marks": 1}, {"point": "༥) དཀའ་ངལ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ཚུ་གི་རྗོད་ཚིག་བཟོ། ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡) འཕྲི་སྣོན། ༢) ལེགས་བཅོས། ༣) དུས་མཐུན། ༤) ལྷབ་སྟོན། ༥) (New) ཞིབ་འཚོལ། (སྐུགས་ 5)', '༡) སློབ་དཔོན་གྱིས་ ང་གི་ འབྲི་རྩོམ་ནང་ འཕྲི་སྣོན་ ལེ་ཤ་ འབད་ཡི། ༢) ལམ་ ལེགས་བཅོས་ འབད་ཚརཝ་ལས་ ཕྱིན་ཏོག་ཏོ་ ཡོད། ༣) གཞུང་གིས་ སྒྲིག་གཞི་ཚུ་ དུས་མཐུན་ བཟོ་ཡི། ༤) ཨ་ཞང་ སློབ་གྲྭ་ཅིག་ནང་ རྫོང་ཁ་ ལྷབ་སྟོན་ འབདཝ་ཨིན། ༥) ཞིབ་འཚོལ་པ་ཚུ་གིས་ ནད་ཡམས་ཀྱི་ རྒྱུ་རྐྱེན་ ཞིབ་འཚོལ་ འབད་དོ་ཡོད།', null, '[{"point": "༡) འཕྲི་སྣོན།", "marks": 1}, {"point": "༢) ལེགས་བཅོས།", "marks": 1}, {"point": "༣) དུས་མཐུན།", "marks": 1}, {"point": "༤) ལྷབ་སྟོན།", "marks": 1}, {"point": "༥) ཞིབ་འཚོལ། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Word 5 is new: the paper printed འཕྲི་སྣོན twice (words 1 and 5)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2011-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་གི་ལུ་ དབྱིན་སྐད་ནང་བཀོད་ཡོད་པའི་ ཀུན་གསལ་གྱི་ཁྱབ་བསྒྲགས་འདི་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

BOOK FAIR 2009
MINISTRY OF EDUCATION
Department of School Education
Curriculum and Professional Support Division (CAPSD)
Paro
CAPSD/DSE/ADM 13/1446

KMT Enterprise has been approved to organize the BOOK FAIR 2009 in Mongar from 1st - 10th October, 2009 for the Eastern Region and Thimphu from 21st - 30th October, 2009 for the Western Region.

Therefore all Book vendors/suppliers/publishers interested to take part in the fair may please contact KMT for further details.

ALL SCHOOLS, TEACHERS, STUDENTS AND INTERESTED PARTIES CAN TAKE NOTE OF THE DATE AND TAKE PART IN THE FAIR.

Director, DSE', 'ལན་གྱི་དཔེ།
དཔེ་དེབ་ཚོང་འདུས་ ༢༠༠༩
ཤེས་རིག་ལྷན་ཁག
སློབ་གྲྭའི་ཤེས་རིག་ལས་ཁུངས།
རྩ་གཞུང་དང་ ལས་རིགས་རྒྱབ་སྐྱོར་ལས་སྡེ། སྤ་རོ།
ཡིག་ཨང་ CAPSD/DSE/ADM 13/1446
ཀེ་ཨེམ་ཊི་ ཚོང་ལས་ལུ་ ཤར་ཕྱོགས་ཀྱི་དོན་ལུ་ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༡ ལས་ ༡༠ ཚུན་ མོང་སྒར་ལུ་ དང་ ནུབ་ཕྱོགས་ཀྱི་དོན་ལུ་ སྤྱི་ཟླ་ ༡༠ པའི་ ཚེས་ ༢༡ ལས་ ༣༠ ཚུན་ ཐིམ་ཕུག་ལུ་ དཔེ་དེབ་ཚོང་འདུས་ ༢༠༠༩ འགོ་འདྲེན་འཐབ་ནིའི་ གནང་བ་ ཐོབ་ཡོདཔ་ཨིན།
དེ་འབདཝ་ལས་ ཚོང་འདུས་ནང་ བཅའ་མར་གཏོགས་ནི་ལུ་ དྭང་འདོད་ཡོད་པའི་ དཔེ་དེབ་ཚོང་མི་/ བྱིན་མི་/ པར་སྐྲུན་པ་ ག་ར་གིས་ ཁ་གསལ་ཤེས་ནིའི་དོན་ལུ་ ཀེ་ཨེམ་ཊི་ལུ་ འབྲེལ་བ་འཐབ་གནང་།
སློབ་གྲྭ་ སློབ་དཔོན་ སློབ་ཕྲུག་ དེ་ལས་ དྭང་འདོད་ཡོད་མི་ ག་ར་གིས་ ཚེས་གྲངས་ལུ་ དོ་སྣང་བཞག་སྟེ་ ཚོང་འདུས་ནང་ བཅའ་མར་གཏོགས་ཚུགས།
ལས་ཁུངས་འགོ་དཔོན། སློབ་གྲྭའི་ཤེས་རིག་ལས་ཁུངས།', null, '[{"point": "མགོ་མིང་དང་ ལས་ཁུངས་ (ཤེས་རིག་ལྷན་ཁག་ སློབ་གྲྭའི་ཤེས་རིག་ལས་ཁུངས་ རྩ་གཞུང་དང་ ལས་རིགས་རྒྱབ་སྐྱོར་ལས་སྡེ་ སྤ་རོ)", "marks": 3}, {"point": "ཀེ་ཨེམ་ཊི་ ཚོང་ལས་ལུ་ དཔེ་དེབ་ཚོང་འདུས་ ༢༠༠༩ འགོ་འདྲེན་འཐབ་ནིའི་ གནང་བ་ཐོབ།", "marks": 3}, {"point": "ས་གནས་དང་ ཚེས་གྲངས་ ངེས་བདེན་ (མོང་སྒར་ ༡-༡༠ ཤར་ཕྱོགས། ཐིམ་ཕུག་ ༢༡-༣༠ ནུབ་ཕྱོགས)", "marks": 3}, {"point": "དཔེ་དེབ་ཚོང་པ་ བྱིན་མི་ པར་སྐྲུན་པ་ཚུ་གིས་ ཀེ་ཨེམ་ཊི་ལུ་ འབྲེལ་བ་འཐབ།", "marks": 3}, {"point": "སློབ་གྲྭ་ སློབ་དཔོན་ སློབ་ཕྲུག་ ཚུ་གིས་ ཚེས་གྲངས་ དྲན་དེ་ བཅའ་མར་གཏོགས། (ཚིག་སྦྱོར་ ངེས་བདེན)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2011, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སྐྲ། ཟེར་མི་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'སྐྲ་ - དབུ་སྐྲ། (DDC Dzongkha-English Dictionary, p. 49)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞབས།', false, 1), ('B', 'ཐུགས།', false, 2), ('C', 'དབུ་སྐྲ།', true, 3), ('D', 'སྤྱན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཤེས། ཟེར་མི་བྱ་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'ཤེས་ - མཁྱེན། (DDC Dzongkha-English Dictionary, p. 989)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཁྱེན།', true, 1), ('B', 'གསུང་།', false, 2), ('C', 'གཟིགས།', false, 3), ('D', 'བཞུགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འབྲུག་ ________ རྒྱལ་ཁབ། ཟེར་བའི་ སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'འབྲུག་ ག་ མཐའ་ཨིནམ་ལས་ གི་ འཇུག། (ག་ ང་ གི་མཐའ་ལུ་ གི - The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གི', true, 1), ('B', 'གྱི', false, 2), ('C', 'འི', false, 3), ('D', 'ཀྱི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) དགའ་བ། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'དགའ་བ་ - སྐྱོ་བ། (DDC Dzongkha-English Dictionary, p. 140)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚིམ་པ།', false, 1), ('B', 'སྐྱིད་པ།', false, 2), ('C', 'སྤྲོ་བ།', false, 3), ('D', 'སྐྱོ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

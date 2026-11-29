-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

རང་གི་འོང་འབབ་ཡར་སེང་གི་དོན་ལུ་ རང་གཡུས་རྒྱབ་ཁར་བཞག་སྟེ་ གཞན་གྱི་རྒྱལ་ཁབ་ནང་འགྱོ་ནི་ལས་ རང་གི་རྒྱལ་ཁབ་ནང་ར་སྡོད་དེ་ རྩ་བ་གསུམ་ལུ་ཕྱག་ཞུ་མི་འདི་དྲག། ཟེར་བའི་བརྗོད་དོན་གྱི་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཚུ་སྒྲིང་སྒྲི་སྦེ་བཀོད་དེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ད་ལྟོ་ ན་གཞོན་ལེ་ཤ་ཅིག་ འོང་འབབ་ཡར་སེང་གི་དོན་ལུ་ ཨཱོས་ཊེ་ལི་ཡ་ ལ་སོགས་པའི་ ཕྱི་རྒྱལ་ལུ་ འགྱོ་དོ་ཡོད། ང་གི་ལྟ་བ་ལུ་ རང་གི་རྒྱལ་ཁབ་ནང་ར་སྡོད་དེ་ རྩ་བ་གསུམ་ལུ་ ཕྱག་ཞུ་མི་འདི་ དྲག།
རྒྱབ་ཁུངས། ༡. རྩ་བ་གསུམ་ (རྒྱལ་པོ་ རྒྱལ་ཁབ་ མི་སེར) ལུ་ ཐ་དམ་ཚིག་དང་ དྲིན་ལན་འཇལ་ནི་ ང་བཅས་ཀྱི་ འགན་ཁུར་ཨིན། ༢. ལཱ་མི་དང་ ཤེས་ལྡན་ ལེ་ཤ་ ཕྱི་ཁར་འགྱོ་བ་ཅིན་ ཞི་གཡོག་ སློབ་གྲྭ་ སྨན་ཁང་ཚུ་ནང་ མི་མ་ལང་བ་འོང་། ༣. རྒས་པའི་ ཕ་མ་ཚུ་ གཡུས་ཁར་ རྐྱང་པ་ ལུསཔ་ཨིན། ༤. གཞུང་སྐད་ ལམ་སྲོལ་ ཆོས་ལུགས་ཚུ་ བདག་འཛིན་འཐབ་ནིའི་དོན་ལུ་ མི་ཚུ་ རང་ཡུལ་ནང་ སྡོད་དགོ། ༥. རང་ཡུལ་ནང་ ལཱ་འབད་བ་ཅིན་ རྒྱལ་ཁབ་ རང་མགོ་རང་འདྲོངས་ཀྱི་ དཔལ་འབྱོར་ལུ་ ཉེ་འོང་།
ལན། ཕྱི་རྒྱལ་ལུ་ འོང་འབབ་མཐོ་རུང་ འཚོ་བའི་ འགྲོ་སོང་ཡང་ མཐོཝ་དང་ བཟའ་ཚང་དང་ ཁ་བྲལ་ཏེ་ སེམས་སྐྱོ་བ་ཡང་ཡོད། རང་ཡུལ་ནང་ཡང་ ཚོང་དང་ ཞིང་ལཱ་ འཕྲུལ་རིག་ GMC ལ་སོགས་པའི་ གོ་སྐབས་ གསརཔ་ཚུ་ཡོད།
མཇུག་བསྡུ། ཐུགས་དྲིན་ཅན་གྱི་ རྒྱལ་ཁབ་ ཞི་བདེ་ཅན་འདི་ལུ་ ང་བཅས་ར་ ཕྱག་ཞུ་བ་ཅིན་ རང་ཡང་ སེམས་ཚིམ་ཏེ་ རྒྱལ་ཁབ་ཡང་ ཡར་འཕེལ་འགྱོ།', null, '[{"point": "མགོ་བཙུགས། ད་ལྟོ་ ན་གཞོན་ཚུ་ ཕྱི་རྒྱལ་ལུ་འགྱོ་མི་གི་ གནས་སྟངས་དང་ རང་གི་ལྟ་བ།", "marks": 4}, {"point": "རང་རྒྱལ་ཁབ་ནང་སྡོད་དེ་ ཕྱག་ཞུ་ནིའི་ རྒྱབ་ཁུངས་ (རྩ་བ་གསུམ་ལུ་ ཐ་དམ་ཚིག། རྒྱལ་ཁབ་ཀྱི་ ལཱ་མི་དང་ ཤེས་ལྡན་ མ་ལང་བ། བཟའ་ཚང་དང་ ཕ་མ། ལམ་སྲོལ་ བདག་འཛིན། རང་མགོ་རང་འདྲོངས།)", "marks": 12}, {"point": "ཕྱི་རྒྱལ་ལུ་ འགྱོ་ནིའི་ རྒྱུ་མཚན་ (འོང་འབབ་ ཤེས་ཡོན་) ལུ་ ལན་དང་ ཐབས་ལམ།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ན་གཞོན་སློབ་ཕྲུག་ཚུ་ ལྕོགས་གྲུབ་ཅན་བཟོ་དགོ་པ་ཅིན་ སློབ་དཔོན་ལུ་སེམས་བསྐྱེད་ལེགས་ཤོམ་དགོ། ཟེར་བའི་བརྗོད་དོན་གྱི་ཐོག་ལུ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སློབ་དཔོན་ཟེར་མི་འདི་ ཤེས་ཡོན་ སྟོན་མི་ རྐྱངམ་ཅིག་མེན་པར་ ན་གཞོན་ཚུ་གི་ མི་ཚེ་ བཟོ་མི་ཅིག་ཨིན། སློབ་ཕྲུག་ ལྕོགས་གྲུབ་ཅན་ བཟོ་ནི་འདི་ སློབ་དཔོན་གྱི་ སེམས་བསྐྱེད་ (ཀུན་སློང) ལུ་ རག་ལསཔ་ཨིན།
ཕན་ཐོགས། སློབ་དཔོན་ལུ་ བརྩེ་བ་དང་ འགན་ཁུར་གྱི་ སེམས་བསྐྱེད་ཡོད་པ་ཅིན་ ཁོ་གིས་ སློབ་ཚན་ཚུ་ གྲ་སྒྲིག་ལེགས་ཤོམ་འབད་དེ་ སྟོནམ་ཨིན། སློབ་ཕྲུག་ ཤེས་རབ་ཅན་དང་ མེད་མི་ ག་ར་ལུ་ འདྲ་མཉམ་སྦེ་ བལྟཝ་ཨིན། ཕམ་མི་ཚུ་ལུ་ སེམས་ཤུགས་བསྐྱེད་ཞིནམ་ལས་ ཁོང་གི་ ལྕོགས་གྲུབ་ ཡར་དྲག་འགྱོཝ་ཨིན། སློབ་དཔོན་གྱི་ སྤྱོད་ལམ་ ལེགས་ཤོམ་འདི་ སློབ་ཕྲུག་ཚུ་གི་ དཔེ་སྟོན་ཡང་ཨིན།
རྒྱུད་སྐུལ། སློབ་དཔོན་ཚུ་ ཁྱོད་ཀྱི་ ལཱ་འདི་ ཞབས་ཏོག་ དམ་པ་ཅིག་ཨིན་པའི་ ཤེས་ཚོར་བསྐྱེད། "སློབ་དཔོན་ཡོན་ཏན་ཅན་ལས་ སློབ་མ་མཁས་པ་འབྱུང་" ཟེར་དོ་བཟུམ་ ཁྱོད་རའི་ ཤེས་ཡོན་ཡང་ ཡར་དྲག་གཏང་། སློབ་ཕྲུག་ག་ར་ལུ་ བཟང་པོའི་ ཀུན་སློང་ཐོག་ལས་ བལྟ།
མཇུག་བསྡུ། སློབ་དཔོན་གྱི་ སེམས་བསྐྱེད་ བཟང་པོ་ཡོད་པ་ཅིན་ ན་གཞོན་ ལྕོགས་གྲུབ་ཅན་ཚུ་ ཐོན་ཏེ་ རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ གསལ་འོང་།', null, '[{"point": "མགོ་བཙུགས། སློབ་དཔོན་གྱི་ སེམས་བསྐྱེད་ (ཀུན་སློང་བཟང་པོ་ བརྩེ་བ་ འགན་ཁུར་) གྱི་ དོན་དག་དང་ གལ་གནད།", "marks": 4}, {"point": "སེམས་བསྐྱེད་ལེགས་ཤོམ་གྱིས་ སློབ་ཕྲུག་ལུ་ ཕན་ཐོགས་ (སེམས་ཤུགས། སློབ་སྟོན་ཐབས་ལམ་ ལེགས་ཤོམ། དཔེ་སྟོན། སློབ་ཕྲུག་ག་ར་ལུ་ འདྲ་མཉམ།) དཔེ་དང་བཅས།", "marks": 12}, {"point": "སློབ་དཔོན་ཚུ་ལུ་ རྒྱུད་སྐུལ་ (ཐབས་ལམ་ དཔེ་གཏམ་ ལུང་འདྲེན)", "marks": 10}, {"point": "མཇུག་བསྡུ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) (New question) སྔོན་འཇུག་ ལྔ་ ག་ཅི་ར་ཨིན་ན་བྲིས་ཞིན་ན་ སྔོན་འཇུག་ཅན་གྱི་ ཚིག་ ༢ བྲིས། (2 marks)', 'a) སྔོན་འཇུག་ - ག ད བ མ འ། ཚིག - དགའ། འབྲུག།', null, '[{"point": "ག ད བ མ འ། ཚིག་ ༢ (དཔེ། དགའ། འབྲུག།)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a) to d) are new (the real parts on classical grammar were left out because the expected answers could not be confirmed); part e) is the real part."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) (New question) རྗེས་འཇུག་ བཅུ་ ག་ཅི་ར་ཨིན་ན་བྲིས། (2 marks)', 'b) རྗེས་འཇུག་ - ག ང ད ན བ མ འ ར ལ ས།', null, '[{"point": "ག ང ད ན བ མ འ ར ལ ས", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a) to d) are new (the real parts on classical grammar were left out because the expected answers could not be confirmed); part e) is the real part."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) མགོ་ཅན་གྱི་ ཡི་གུ་ ཨིན་མི་ ར་ ལ་ ས་ གསུམ་དང་ འདོགས་ཅན་གྱི་ ཡི་གུ་ ཨིན་མི་ ཡ་ ར་ ལ་ ཝ་ བཞི་ལས་ མགོ་ཅན་ཅིག་དང་ འདོགས་ཅན་ཅིག་གི་ དཔེ་རེ་བྲིས། (2 marks)', 'c) མགོ་ཅན་ - རྐ་ (དཔེ། རྐང་པ།) འདོགས་ཅན་ - ཀྱ་ (དཔེ། ཀྱང་།)', null, '[{"point": "དཔེ། མགོ་ཅན་ - རྐ (སྐད) འདོགས་ཅན་ - ཀྱ (ཀྱང)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a) to d) are new (the real parts on classical grammar were left out because the expected answers could not be confirmed); part e) is the real part."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) (New question) རྣམ་དབྱེ་ བརྒྱད་ཀྱི་ མིང་བྲིས། (2 marks)', 'd) ངོ་བོ་ཙམ། ལས། བྱེད་པ་པོ། དགོས་ཆེད། འབྱུང་ཁུངས། འབྲེལ་བ། རྟེན་གནས། བོད་པ།', null, '[{"point": "ངོ་བོ་ཙམ། ལས། བྱེད་པ་པོ། དགོས་ཆེད། འབྱུང་ཁུངས། འབྲེལ་བ། རྟེན་གནས། བོད་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a) to d) are new (the real parts on classical grammar were left out because the expected answers could not be confirmed); part e) is the real part."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) སླར་བསྡུའི་ཕྲད་ཚུ་ལས་ གཉིས་ལག་ལེན་འཐབ་སྟེ་ རྩོམ་ཤླཽ་ཀ་གཅིག་རྐྱབ། (2 marks)', 'e) དཔལ་ལྡན་འབྲུག་གི་ ཡུལ་ལྗོངས་ མཛེས་སོ།། མི་སེར་ ཡོངས་ཀྱང་ སྐྱིད་དོ།། (སོ་ དང་ དོ་ ཕྲད་ ལག་ལེན།)', null, '[{"point": "སླར་བསྡུ་ (གོ་ ངོ་ དོ་ ནོ་ བོ་ མོ་ འོ་ རོ་ ལོ་ སོ་ ཏོ་) ལས་ ༢ ཕོག་ཏོག་ཏོ་ ཤླཽ་ཀ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a) to d) are new (the real parts on classical grammar were left out because the expected answers could not be confirmed); part e) is the real part."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སུམ་ཅུ་པའི་གཞུང་གིས།', null, 'སུམ་ཅུ་པ་གིས་ རྗེས་འཇུག་དང་ ཕྲད་ཀྱི་ འཇུག་པ་ གཙོ་བོར་སྟོན། (རྟགས་འཇུག་གིས་ སྔོན་འཇུག་) (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྔོན་འཇུག་གི་འཇུག་པ་གཙོ་བོར་སྟོནམ་ཨིན།', false, 1), ('B', 'རྗེས་འཇུག་གི་འཇུག་པ་གཙོ་བོར་སྟོནམ་ཨིན།', true, 2), ('C', 'སྔོན་རྗེས་གཉིས་ཀའི་འཇུག་པ་གཙོ་བོར་སྟོནམ་ཨིན།', false, 3), ('D', 'ཡང་འཇུག་གི་འཇུག་པ་གཙོ་བོར་སྟོནམ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསལ་བྱེད་སུམ་ཅུ་ལས་ མ་ འདི།', null, 'པ་ ཕ་ བ་ མ་ - སྡེ་ཚན་བཞི་པ་ མ་ འདི་ བཞི་པ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྡེ་ཚན་བཞི་པའི་ བཞི་པ་ཨིན།', true, 1), ('B', 'སྡེ་ཚན་བདུན་པའི་ བཞི་པ་ཨིན།', false, 2), ('C', 'སྡེ་ཚན་དྲུག་པའི་ བཞི་པ་ཨིན།', false, 3), ('D', 'སྡེ་ཚན་ལྔ་པའི་ བཞི་པ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) ཡིག་ཐོག་བརྡ་སྦྱོར་སྐད་ཡིག་གི་ ཁེ་ཕན་ ༢ བྲིས། (1 mark)', 'a) ༡. བརྡ་དོན་ཚུ་ ཡུན་རིང་ བཞག་སྟེ་ ཤུལ་མར་ ཡང་ ལྷག་ཚུགས། ༢. ཁུངས་ཅན་ ཡིག་ཆ་ཨིནམ་ལས་ ཐག་རིང་སར་ཡོད་མི་ཚུ་ལུ་ཡང་ ནོར་འཁྲུལ་མེད་པར་ བརྡ་དོན་ གཏང་ཚུགས།', null, '[{"point": "ཁེ་ཕན་ ༢ (དཔེ། བརྡ་དོན་ ཡུན་རིང་ བཞག་ཚུགས། ཐག་རིང་ལུ་ བརྡ་དོན་ གཏང་ཚུགས། ཁུངས་ཅན་ ཡིག་ཆ། ཤེས་ཡོན་ སྤེལ་ཚུགས།)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts d) and e) are new (the real parts on new terms and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) འབྲུག་རྒྱལ་ཁབ་འདི་ཆུང་ཀུ་ཅིག་ལས་མེད་རུང་ ཁ་སྐད་མ་འདྲཝ་ལེ་ཤ་བྱུང་ཡོད་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཨིན་ན? (1 mark)', 'b) རི་དང་ ཆུ་ཚུ་གིས་ ས་ཁོངས་ ཁ་ཕྱེ་ཡོདཔ་དང་ ཧེ་མ་ ལམ་འགྲུལ་ དཀའཝ་ལས་ མི་སྡེ་ ཁ་ཙང་ ལོགས་སུ་ སྡོད་དེ་ རང་སོའི་ ཁ་སྐད་ དར་ཡོདཔ་ཨིན།', null, '[{"point": "ས་ཁོངས་ རི་ཆུ་གིས་ ཁ་ཕྱེ་ཡོདཔ། ལམ་འགྲུལ་ དཀའ་བ། མི་སྡེ་ ཁ་ཙང་ ལོགས་སུ་ སྡོད་སྡོདཔ། རྒྱལ་ཁབ་ ཕྱོགས་ཕྱོགས་ལས་ མི་ཚུ་ ཡུལ་སྤོ་ནི།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts d) and e) are new (the real parts on new terms and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) ད་རེས་ནངས་པ་རྫོང་ཁའི་མིང་ཚིག་གསརཔ་ལེ་ཤ་བཟོ་དགོཔ་འཐོན་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཨིན་ན? (1 mark)', 'c) འཕྲུལ་རིག་དང་ ཚན་རིག་ གོང་འཕེལ་ལས་བརྟེན་ དངོས་པོ་དང་ ཐ་སྙད་ གསརཔ་ ལེ་ཤ་ཐོན་ཏེ་ རྫོང་ཁ་ལུ་ མིང་དགོཔ་ཐོནམ་ཨིན།', null, '[{"point": "འཕྲུལ་རིག་ ཚན་རིག་ གོང་འཕེལ་གྱི་ དངོས་པོ་དང་ ཐ་སྙད་ གསརཔ་ཚུ་ ཐོན་ཡོདཔ། རྫོང་ཁ་ ལག་ལེན་ ཡར་དྲག།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts d) and e) are new (the real parts on new terms and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) ཞེ་ས་བྲིས། ཕ། མ། (1 mark)', 'd) ཕ་ - ཡབ། མ་ - ཡུམ།', null, '[{"point": "ཕ་ - ཡབ། མ་ - ཡུམ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts d) and e) are new (the real parts on new terms and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) གང་ཟག་གི་མིང་ཚབ་ ང་ ཟེར་མི་ གཅིག་ཚིག་འདི་གི་ མང་ཚིག་ བྲིས་ཞིན་ན་ རྗོད་ཚིག་ཅིག་བཟོ། (1 mark)', 'e) ང་བཅས། དཔེ། ང་བཅས་ ནངས་པ་ སློབ་གྲྭ་ལུ་ འགྱོ་ནི་ཨིན།', null, '[{"point": "ང་བཅས་ (ང་ཅག) - རྗོད་ཚིག་ཅིག།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts d) and e) are new (the real parts on new terms and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས།

༆ མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་མཆོག་ དུས་ཡུན་ཉིན་ནུབ་མེད་པར་ རྒྱལ་ཁབ་ཀྱི་རང་བཙན་དང་གོང་འཕེལ། མི་སེར་གྱི་ཞི་བདེ་དང་དགའ་སྐྱིད། གཞུང་སྐྱོང་གི་ལམ་ལུགས་ འཛིན་སྐྱོང་སྤེལ་གསུམ་ ཡར་དྲག་གི་དོན་ལུ་ ཐུགས་ཀྱི་ཚ་གྱང་ ག་བ་ལྷགཔ་སྦེ་བཞེས་ཏེ་ ཕྱག་ལཱ་གནང་མི་བློ་གཏད་སའི་དཀོན་མཆོག་དང་ སྐྱིད་སྡུག་གི་གོངམ་ དྲིན་ཅན་ཕམ་བཟུམ་ཅིག་ཨིན། དེ་འབདཝ་ལས་ང་བཅས་འབྲུག་མི་ཡོངས་ཀྱིས་ མི་དབང་མངའ་བདག་རྒྱལ་པོ་མཆོག་ལུ་ སྒོ་གསུམ་གུས་པའི་གུས་བཏུད་ཕུལ་ཏེ་ བཀའ་ག་གནངམ་དང་ གསུང་ཅི་སྒྲུབ་ཀྱི་ ཕྱག་ཕྱི་ཞབས་ཏོག་ཞུ་དགོཔ་ཨིན།

འབྲུག་རྒྱལ་ཁབ་འདི་ ང་བཅས་འབྲུག་མི་ཡོངས་ ཕ་རྒྱུད་བུ་རྒྱུད་ཚ་རྒྱུད་སྦེ་ བསྐལ་པ་མ་སྟོང་གི་བར་དུ་ འཚོ་བ་སྐྱོང་སྟེ་སྡོད་སའི་ ཕ་གཞིས་ཅིག་ཨིན། དེ་འབདཝ་ལས་ རྒྱལ་ཁབ་ཀྱི་འཕྲལ་གྱི་ཞི་བདེ་དང་དགའ་སྐྱིད། ཕུགས་ཀྱི་རང་བཙན་དང་གོང་འཕེལ་གྱི་དོན་ལུ་ ཤ་ཞེན་གྱི་སེམས་ཤུགས་སྦོམ་སྦེ་ར་བསྐྱེད་དེ་ ཕྱག་ཕྱི་ཞབས་ཏོག་ཞུ་དགོཔ་ཨིན།

ང་བཅས་ཀྱི་གཞུང་འདི་ དམངས་གཙོའི་རྩ་ཁྲིམས་ཅན་གྱི་ རྒྱལ་བརྒྱུད་ཀྱི་གཞུང་ཨིན། རྒྱལ་ཁབ་འཛིན་སྐྱོང་སྤེལ་གསུམ་གྱི་ ཕྱག་ལཱ་ག་ར་ གཞུང་གིས་ཐུགས་ཐག་བཅད་དེ་ གནང་དགོཔ་ཅིག་ཨིན། དེ་འབདཝ་ལས་ དང་པ་བཙག་འཐུའི་སྐབས་ལུ་ རང་མོས་རྣམ་དག་གི་ཚོགས་རྒྱན་བཙུགས་ཏེ་ ལྕོགས་གྲུབ་ཅན་གྱི་འདེམས་ངོ་བཙག་འཐུ་འགྲུབ་ཐབས་འབད་དགོཔ་དང་། གཉིས་པ་བཙག་འཐུ་གྲུབ་ཞིནམ་ལས་ ཕྱག་ལཱ་གནང་པའི་སྐབས་ལུ་ འདྲ་མཉམ་དང་ དྲང་བདེན་ དྭང་གསལ་གྱི་སྒོ་ལས་ རྒྱལ་ཁབ་ཀྱི་འཕྲལ་ཕུགས་གཉིས་ལུ་ཕན་པའི་ ཕྱག་ལཱ་ལེགས་ཤོམ་གནང་ཐབས་ཀྱི་ རྒྱབ་སྐྱོར་ཕུལ་དགོཔ་ཨིན།རྒྱལ་ཁབ་ཀྱི་ སྐད་ཡིག་དང་ གྱོན་ཆས་ ལམ་སྲོལ་ ཆོས་ལུགས་ བཟོ་རིག་ བསམ་སྤྱོད་ཀྱི་རྣམ་གཞག་ འཚོ་སྐྱོང་གི་ལམ་ལུགས་ཚུ་ལུ་ རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་ཟེར་སླབ་ཨིན། རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་འདི་གིས་ ང་བཅས་རའི་རྒྱལ་ཁབ་འདི་སྔོན་གོང་ལས་ རང་བཙན་

ཨིན་པའི་ ངོ་རྟགས་སྟོན་ཚུགསཔ་མ་ཚད་ རྒྱལ་ཁབ་ཀྱི་ཞི་བདེ་ཡང་ རིག་གཞུང་དེ་ཚུ་ལུ་བརྟེན་ཏེ་འཐོབ་ཚུགསཔ་ཨིན། དེ་འབདཝ་ལས་ རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་བཟང་པོ་ཚུ་ལུ་ བརྩི་མཐོང་དང་གུས་བཀུར་བསྐྱེད་ཐོག་ལས་ ཉམས་སྲུང་དང་གོང་འཕེལ་གཏང་ཐབས་ལུ་ སེམས་ཤུགས་བསྐྱེད་དེ་ ལཱ་འབད་དགོཔ་འདི་ཁག་ཆེ།།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་ ༤ རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ འབྲུག་རྒྱལ་ཁབ་འདི་ འབྲུག་མི་ཚུ་གི་དོན་ལུ་ ག་ཅི་སྨོ? ཀ ཕྱི་རྒྱལ་གྱི་ ཡུལ་ཅིག། ཁ ཕ་རྒྱུད་བུ་རྒྱུད་ཚ་རྒྱུད་སྦེ་ འཚོ་བ་སྐྱོང་སའི་ ཕ་གཞིས། ག ལྟ་བཤལ་གྱི་ ས་ཁོངས་རྐྱངམ་ཅིག། ང ཚོང་འབྲེལ་གྱི་ ས་ཁོངས།
༢) མི་དབང་མངའ་བདག་རྒྱལ་པོ་མཆོག་ལུ་ སྒོ་གསུམ་གུས་པའི་གུས་བཏུད་ཞུ། ཟེར་མི་འདི། ཀ མི་དབང་མཆོག་ལུ་གུས་ཞབས་དང་བརྩི་བཀུར་ཞུ་ཐོག་ལས་ ཐ་དམ་ཚིག་བསྟེན་ཏེ་ཕྱག་ཕྱི་ཞུ་ནི་ལུ་སླབ་ཨིན། ཁ མི་དབང་མཆོག་ལུ་གུས་ཞབས་བསྐྱེད་དེ་ རང་དོན་འགྲུབ་ནི་དང་། བསམ་པ་བཟང་པོ་བསྐྱེད་ནི་ཚུ་ལུ་ཨིན། ག གུས་ཞབས་ཀྱི་ཐོག་ལས་ གཞན་ཕན་གྱི་ལཱ་འབད་ནི་དང་། ཐུན་གཏང་ནི། དགེ་བ་འབད་ནི་ཚུ་ལུ་ཨིན། ང བརྩི་བཀུར་ཞུ་ཐོག་ལས་ ཕྱག་ཕྱི་ཞུ་ནི་དང་། མ་ནི་བགྱང་ནི། སྒོམ་རྐྱབ་ནི་ཚུ་ལུ་ཨིན།
༣) རང་གི་རྒྱལ་ཁབ་ལུ་ ཤ་ཞེན་གྱི་སེམས་ཤུགས་སྦོམ་བསྐྱེད་དགོ། ཟེར་བའི་དོན་འདི། ཀ རང་གི་རྒྱལ་ཁབ་ལུ་ བཀའ་དྲིན་སྦོམ་སྦེ་བསམ་མི་འདི་ ཨིན། ཁ རང་གི་རྒྱལ་ཁབ་ལུ་ ཤ་ཚ་བའི་མནོ་བསམ་སྦོམ་གཏང་ནི་འདི་ཨིན། ག རང་གི་རྒྱལ་ཁབ་ལུ་ སྙིང་རྗེ་སྦོམ་སྦེ་བསྐྱེད་ནི་འདི་ཨིན། ང རང་གི་རྒྱལ་ཁབ་ལུ་ གྱོང་རྒུད་མ་བཀལ་བར་ཞབས་ཏོག་ཞུ་ནི་འདི་ཨིན།
༤) བཙག་འཐུའི་སྐབས་ལུ་ ལྕོགས་གྲུབ་ཅན་གྱི་ འདེམས་ངོ་བཙག་འཐུ་འབད་དགོ་མི་འདི། ཀ རྒེད་འོག་དང་ རྫོང་ཁག་ ཡར་རྒྱས་གཏང་དགོ་ནི་འདི་གིས་ཨིན། ཁ རྒྱལ་ཁབ་སྐྱོང་གཞག་གི་འགན་ཁུར་ཕོག་ནི་འདི་གིས་ཨིན། ག གཡུས་ཚན་བདག་འཛིན་འཐབ་ནིའི་དོན་ལུ་ཨིན། ང རང་ལུ་རྒྱབ་སྐྱོར་འཐོབ་ནིའི་དོན་ལུ་ཨིན།
༥) རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་འདི་གིས་ ང་བཅས་རའི་རྒྱལ་ཁབ་འདི་སྔོན་གོང་ལས། ཀ བསམ་སྤྱོད་ཀྱི་རྣམ་གཞག་དང་ འཚོ་སྐྱོང་གི་ལམ་ལུགས་ཚུ་སྟོནམ་ཨིན། ཁ ཁ་སྐད་རྫོང་ཁ་སླབ་སྲོལ་ཡོདཔ་སྦེ་ སྟོན་ཚུགསཔ་ཨིན། ག རང་བཙན་ཨིན་པའི་ ངོ་རྟགས་སྟོན་ཚུགསཔ་ཨིན། ང འབྲུག་མི་ཚུ་གི་གྱོན་ཆས་ གོ་དང་དཀྱི་ར་ཨིནམ་སྦེ་ཧ་གོཝ་ཨིན། (སྐུགས་ 5)', '༡) ཁ  ༢) ཀ  ༣) ཁ  ༤) ཁ  ༥) ག', null, '[{"point": "༡) ཁ (new)", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ཁ", "marks": 1}, {"point": "༤) ཁ", "marks": 1}, {"point": "༥) ག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) གཞུང་དང་ སྒེར་གྱི་ལཱ་ག་ཅི་ར་འབད་རུང་ འབྲུག་མི་ག་ར་གིས་ ཚ་གྱང་འཐེབ་ཅིག་འབག་སྟེ་ འབད་བ་ཅིན་ གྲུབ་འབྲས་ལུ་ ཁྱད་པར་འོང་ནི་བཟུམ་ཅིག་འདུག་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'ཁྱད་པར་ ཆེ་ཏོག་ཏོ་ཅིག་ འོང་། ག་ཅི་སྦེ་ཟེར་བ་ཅིན་ ལཱ་ག་ཅི་ཨིན་རུང་ ཚ་གྱང་བསྐྱེད་དེ་ འབད་བ་ཅིན་ ལཱ་གི་ སྤུས་ཚད་ ལེགས་ཤོམ་དང་ དུས་ཚོད་ལུ་ གྲུབ་ཨིན། གཞུང་དང་ སྒེར་གྱི་ ལཱ་ཚུ་ ཡར་དྲག་སོང་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་ དཔལ་འབྱོར་དང་ གོང་འཕེལ་ མགྱོགས་དྲག་འབྱུང་སྟེ་ མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ ཐུགས་དགོངས་ཡང་ མངོན་འགྱུར་འབྱུང་། མི་རེ་རེ་གིས་ རང་སོའི་ འགན་ཁུར་ ལེགས་ཤོམ་སྦེ་ འབག་པ་ཅིན་ རྒྱལ་ཁབ་ ཆ་ཚང་ ཡར་འཕེལ་འགྱོཝ་ཨིན།', null, '[{"point": "ལན་ (འོང) ཁ་གསལ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ (ལཱ་གི་ སྤུས་ཚད་ ཡར་དྲག། དུས་ཚོད་ལུ་ གྲུབ། རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ། མི་དབང་མཆོག་གི་ ཐུགས་དགོངས་ མངོན་འགྱུར)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) རང་གི་རྒྱལ་ཁབ་ལུ་ ཤ་ཞེན་གྱི་སེམས་ཤུགས་སྦོམ་ ག་དེ་སྦེ་བསྐྱེད་དགོཔ་སྨོ? (སྐུགས་ 4)', 'རྒྱལ་ཁབ་ཀྱི་ ལོ་རྒྱུས་དང་ རྒྱལ་པོ་ རིམ་བྱོན་གྱི་ བཀའ་དྲིན་ ཤེས་ཏེ་ དྲིན་ལན་ འཇལ་དགོ་པའི་ སེམས་བསྐྱེད་དགོ། རང་གི་ ལཱ་ ཚ་གྱང་བསྐྱེད་དེ་ ལེགས་ཤོམ་སྦེ་ འབད་དགོ། རྒྱལ་ཁབ་ཀྱི་ ཁྲིམས་ལུགས་ བརྩི་སྲུང་འབད་ནི་དང་ གཞུང་སྐད་ ལམ་སྲོལ་ཚུ་ བདག་འཛིན་འཐབ་དགོ། དེ་ལས་ སྤྱི་དོན་ཞབས་ཏོག་ (དཔེ། འདི་སུང་) ཚུ་ནང་ ཞུགས་དགོ།', null, '[{"point": "ཐབས་ལམ་ ༣-༤ (རྩ་བ་གསུམ་གྱི་ ལོ་རྒྱུས་དང་ བཀའ་དྲིན་ ཤེས་ནི། ལཱ་ལུ་ ཚ་གྱང་། ཁྲིམས་ལུགས་ བརྩི་ནི། ལམ་སྲོལ་ བདག་འཛིན། སྤྱི་དོན་ཞབས་ཏོག།)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) རང་མོས་རྣམ་དག་གི་ཚོགས་རྒྱན། ཟེར་མི་འདི་ ག་ཅི་སྨོ? འདི་གིས་ཁེ་ཕན་ག་ཅི་ཡོད་ག? (སྐུགས་ 4)', 'རང་མོས་རྣམ་དག་གི་ ཚོགས་རྒྱན་ཟེར་མི་འདི་ བཙག་འཐུའི་སྐབས་ མི་གཞན་གྱི་ བསླུ་བྲིད་ ཡང་ན་ དངུལ་དང་ ཅ་ལ་གིས་ ཉོ་བཙོང་ མེད་པར་ རང་གི་ མོས་མཐུན་ དྲང་བདེན་གྱི་ ཐོག་ལས་ ཚོགས་རྒྱན་ བཙུགས་ནི་ལུ་གོཝ་ཨིན། འདི་གིས་ ལྕོགས་གྲུབ་ཅན་གྱི་ འདེམས་ངོ་ བཙག་འཐུ་འབྱུང་སྟེ་ དམངས་གཙོ་ བརྟན་པོ་དང་ གཞུང་ ལེགས་ཤོམ་ཅིག་ ཐོབ་ཨིན།', null, '[{"point": "དོན་དག - བཙག་འཐུའི་སྐབས་ རང་གི་ མོས་མཐུན་ ཐོག་ལས་ (བསླུ་བྲིད་ ཡང་ན་ ཉོ་བཙོང་མེད་པར་) ཚོགས་རྒྱན་ བཙུགས་ནི།", "marks": 2}, {"point": "ཁེ་ཕན - ལྕོགས་གྲུབ་ཅན་ འདེམས་ངོ་ བཙག་འཐུ། དམངས་གཙོ་ བརྟན་པོ། གཞུང་ ལེགས་ཤོམ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་ཚུ་ གཙོ་རིམ་བསྒྲིགས་པ་ཅིན་ ཨང་དང་པ་ག་འདི་འོང་དགོ་ནི་བཟུམ་ཅིག་འདུག? རྒྱུ་མཚན་བཞི་བཀོད། (སྐུགས་ 4)', 'ང་གི་ལྟ་བ་ལུ་ སྐད་ཡིག་ (རྫོང་ཁ) ཨང་དང་པ་ འོང་དགོ། རྒྱུ་མཚན། ༡. རྒྱལ་ཁབ་ཀྱི་ ངོ་རྟགས་དང་ རང་བཙན་ཨིན་པའི་ མཚོན་རྟགས་ཨིན། ༢. ལམ་སྲོལ་ ཆོས་ ལོ་རྒྱུས་ ཚུ་ སྐད་ཡིག་ཐོག་ལས་ རྒྱུད་འཛིན་འབདཝ་ཨིན། ༣. ཕྱོགས་ཡོངས་ཀྱི་ མི་སེར་ཚུ་ གཅིག་སྒྲིལ་ བཟོཝ་ཨིན། ༤. སྐད་ཡིག་ ཉམས་པ་ཅིན་ རིག་གཞུང་གཞན་ཚུ་ཡང་ ཉམས་འགྱོཝ་ཨིན། (རིག་གཞུང་གཞན་ གདམ་ཁ་རྐྱབ་རུང་ རྒྱུ་མཚན་ ཁ་གསལ་དགོ)', null, '[{"point": "རིག་གཞུང་ཅིག་ གདམ་ཁ་ (དཔེ། སྐད་ཡིག་ - རྫོང་ཁ) དང་ རྒྱུ་མཚན་ ༤ (རེ་ལུ་ ༡)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) རྒྱལ་ཁབ་ཀྱི་རིག་གཞུང་ཚུ་ལུ་ བརྩི་མཐོང་དང་གུས་བཀུར་ ག་དེ་སྦེ་བསྐྱེད་དགོཔ་སྨོ? གོང་ལུ་བཀོད་ཡོད་པའི་རིག་གཞུང་མ་འདྲཝ་ཁག་བཞི་ལུ་གཞི་བཞག་སྟེ་ལན་བྲིས། (སྐུགས་ 4)', '༡. སྐད་ཡིག་ - ཁྱིམ་དང་ ལཱ་ཁང་ནང་ རྫོང་ཁ་ ལག་ལེན་འཐབ་ནི། ༢. གྱོན་ཆས་ - གོ་དང་ ཀི་ར་ ཉེན་ཅན་ གྱོན་ཏེ་ ལམ་སྲོལ་དང་འཁྲིལ་ཏེ་ བཀབ་ནེ་དང་ རྐེད་རས་ ལག་ལེན་འཐབ་ནི། ༣. ལམ་སྲོལ་ (སྒྲིག་ལམ་རྣམ་གཞག) - ན་གཞོན་ཚུ་ལུ་ སྦྱང་བརྡར་ བྱིན་ནི། ༤. ཆོས་ལུགས་དང་ བཟོ་རིག་ - ཚེས་བཅུ་ དུས་ཆེན་ཚུ་ནང་ ཞུགས་ནི་དང་ བཟོ་རིག་པ་ཚུ་ལུ་ རྒྱབ་སྐྱོར་ འབད་ནི།', null, '[{"point": "རིག་གཞུང་ ༤ (སྐད་ཡིག། གྱོན་ཆས། ལམ་སྲོལ། ཆོས་ལུགས། བཟོ་རིག) རེ་རེ་ལུ་ ཐབས་ལམ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཉིན་མཚན། ༢) ཧེ་མ། ༣) (New) བཀའ། ༤) བསྙེན་བཀུར། ༥) སྐྱོང་གཞག། (སྐུགས་ 5)', '༡) ཉིན་ནུབ། ༢) སྔོན་གོང་། ༣) གསུང་། ༤) གུས་བཀུར། ༥) འཛིན་སྐྱོང་། (Claude''s answers: check)', null, '[{"point": "༡) ཉིན་ནུབ།", "marks": 1}, {"point": "༢) སྔོན་གོང་།", "marks": 1}, {"point": "༣) གསུང་། (new)", "marks": 1}, {"point": "༤) གུས་བཀུར། (ཡང་ན་ བརྩི་བཀུར)", "marks": 1}, {"point": "༥) འཛིན་སྐྱོང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༥x༡=༥)
༡) བསམ་སྤྱོད། ༢) འཕྲལ་ཕུགས། ༣) སྐད་ཡིག། ༤) ཞི་བདེ། ༥) བརྩི་མཐོང་། (སྐུགས་ 5)', '༡) ན་གཞོན་ཚུ་གི་ བསམ་སྤྱོད་ ལེགས་ཤོམ་ཡོད་དགོ། ༢) ལཱ་ག་ཅི་འབད་རུང་ འཕྲལ་ཕུགས་གཉིས་ཀྱི་ ཁེ་ཕན་ མནོ་དགོ། ༣) རང་གི་ སྐད་ཡིག་ལུ་ ཤེས་ཚད་ ལེགས་ཤོམ་དགོ། ༤) ཕན་ཚུན་ འཆམ་མཐུན་ཡོད་པ་ཅིན་ ཞི་བདེ་ཡོདཔ་ཨིན། ༥) ན་གཞོན་ཚུ་གིས་ རྒས་ཤོས་ཚུ་ལུ་ བརྩི་མཐོང་འབད་དགོ།', null, '[{"point": "༡) བསམ་སྤྱོད། རྗོད་ཚིག་ཁ་གསལ།", "marks": 1}, {"point": "༢) འཕྲལ་ཕུགས།", "marks": 1}, {"point": "༣) སྐད་ཡིག།", "marks": 1}, {"point": "༤) ཞི་བདེ།", "marks": 1}, {"point": "༥) བརྩི་མཐོང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2022-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁ་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Importance of Education in Life

 Education teaches the ability to read and write. Reading and writing is the first step in education. Most information is done by writing. Hence, the lack of writing skill means missing out on a lot of information. Consequently, education makes people literate.  Above all, education is extremely important for employment. It certainly is a great opportunity to make a decent living. This is due to the skills of a high paying job that education provides. Uneducated people are probably at a huge disadvantage when it comes to jobs. It seems like many poor people improve their lives with the help of education.  Better communication is yet another role in education. Education improves and refines the speech of a person. Furthermore, individuals also improve other means of communication with education. Education makes an individual a better user of technology. Education certainly provides the technical skills necessary for using technology. Hence, without education, it would probably be difficult to handle modern machines.  People become more mature with the help of Education. Sophistication enters the life of educated people. Above all, education teaches the value of discipline to individuals. Educated people also realize the value of time much more. To educated people, time is equal to money.  Finally, education enables individuals to express their views efficiently. Educated individuals can explain their opinions in a clear manner. Hence, educated people are quite likely to convince people to their point of view.', 'ལན་གྱི་དཔེ།
མི་ཚེ་ནང་ ཤེས་རིག་གི་ གལ་གནད།
ཤེས་རིག་གིས་ ལྷག་ནི་དང་ འབྲི་ནིའི་ ལྕོགས་གྲུབ་ སྟོནམ་ཨིན། ལྷག་ནི་དང་ འབྲི་ནི་འདི་ ཤེས་རིག་གི་ གོ་རིམ་དང་པ་ཨིན། བརྡ་དོན་ མང་ཤོས་ཅིག་ ཡིག་ཐོག་ལས་ འབདཝ་ཨིན། དེ་འབདཝ་ལས་ འབྲི་ནིའི་ ལྕོགས་གྲུབ་ མེད་པ་ཅིན་ བརྡ་དོན་ ལེ་ཤ་ ཤོར་འགྱོཝ་ཨིན། དེ་ལས་བརྟེན་ ཤེས་རིག་གིས་ མི་ཚུ་ ཡི་གུ་ཤེས་མི་ བཟོཝ་ཨིན།
ག་ར་ལས་ལྷགཔ་ ཤེས་རིག་འདི་ ལཱ་གཡོག་གི་དོན་ལུ་ གལ་ཆེ་ཤོས་ཨིན། འདི་ འཚོ་བ་ ལེགས་ཤོམ་ སྐྱེལ་ནིའི་ གོ་སྐབས་ ལེགས་ཤོམ་ཅིག་ཨིན། འདི་ཡང་ ཤེས་རིག་གིས་ གླ་ཆ་མཐོ་བའི་ ལཱ་གི་ ལག་ཤེས་ བྱིནམ་ལས་བརྟེན་ཨིན། ཤེས་རིག་མེད་མི་ཚུ་ ལཱ་གཡོག་གི་ཐད་ ཁེ་ཕན་ ཉུང་སུ་ཡོདཔ་ཨིན། དབུལ་པོ་ ལེ་ཤ་ཅིག་གིས་ ཤེས་རིག་གི་ རོགས་རམ་གྱིས་ རང་གི་ འཚོ་བ་ ཡར་དྲག་བཏང་ཡོདཔ་ཨིན།
བརྡ་དོན་བརྗེ་སོར་ ལེགས་ཤོམ་ཡང་ ཤེས་རིག་གི་ འགན་ཁུར་ གཞན་ཅིག་ཨིན། ཤེས་རིག་གིས་ མི་ཅིག་གི་ ཁ་སླབ་ཐངས་ ཡར་དྲག་དང་ ལེགས་བཅོས་གཏངམ་ཨིན། དེ་མ་ཚད་ ཤེས་རིག་གིས་ བརྡ་དོན་བརྗེ་སོར་གྱི་ ཐབས་ལམ་ གཞན་ཚུ་ཡང་ ཡར་དྲག་གཏངམ་ཨིན།
ཤེས་རིག་གིས་ མི་ཅིག་ འཕྲུལ་རིག་ ལག་ལེན་ ལེགས་ཤོམ་འཐབ་མི་ བཟོཝ་ཨིན། འཕྲུལ་རིག་ ལག་ལེན་འཐབ་ནིའི་ ལག་ཤེས་ ཤེས་རིག་གིས་ བྱིནམ་ཨིན། དེ་འབདཝ་ལས་ ཤེས་རིག་མེད་པ་ཅིན་ འཕྲུལ་ཆས་ གསརཔ་ཚུ་ ལག་ལེན་འཐབ་ནི་ དཀའཝ་ཨིན།
ཤེས་རིག་གི་ རོགས་རམ་གྱིས་ མི་ཚུ་ ཉམས་རྒྱས་ཅན་ འགྱོཝ་ཨིན། ཤེས་ཡོན་ཅན་ཚུ་གི་ མི་ཚེ་ནང་ མཁས་པའི་ ཁྱད་ཆོས་ འབྱུངམ་ཨིན། ག་ར་ལས་ལྷགཔ་ ཤེས་རིག་གིས་ མི་ཚུ་ལུ་ སྒྲིག་ལམ་གྱི་ རིན་ཐང་ སྟོནམ་ཨིན། ཤེས་ཡོན་ཅན་ཚུ་གིས་ དུས་ཚོད་ཀྱི་ རིན་ཐང་ཡང་ ཧ་གོཝ་ཨིན། ཁོང་ཚུ་གི་དོན་ལུ་ དུས་ཚོད་འདི་ དངུལ་དང་ འདྲ་མཉམ་ཨིན།
མཇུག་ལུ་ ཤེས་རིག་གིས་ མི་ཚུ་ལུ་ རང་གི་ བསམ་འཆར་ ལེགས་ཤོམ་སྦེ་ བཀོད་ཚུགསཔ་ བཟོཝ་ཨིན། ཤེས་ཡོན་ཅན་ཚུ་གིས་ རང་གི་ བསམ་འཆར་ ཁ་གསལ་སྦེ་ བཤད་ཚུགས། དེ་འབདཝ་ལས་ ཤེས་ཡོན་ཅན་ཚུ་གིས་ མི་གཞན་ཚུ་ རང་གི་ ལྟ་བ་ལུ་ ཡིད་ཆེས་བཅུག་ཚུགསཔ་ཨིན།', null, '[{"point": "མགོ་མིང་དང་ ཤེས་རིག་གིས་ ལྷག་ནི་དང་ འབྲི་ནིའི་ ལྕོགས་གྲུབ་ (ཡི་གུ་ཤེས་པ) སྟོན།", "marks": 3}, {"point": "ལཱ་གཡོག་དང་ འཚོ་བ། བརྡ་དོན་བརྗེ་སོར་ (ཁ་སླབ་ཐངས་ ལེགས་བཅོས)།", "marks": 4}, {"point": "འཕྲུལ་རིག་ ལག་ལེན། མི་ ཉམས་རྒྱས། སྒྲིག་ལམ་དང་ དུས་ཚོད་ཀྱི་ རིན་ཐང་ (དུས་ཚོད་ = དངུལ)། བསམ་འཆར་ ཁ་གསལ་སྦེ་ བཀོད་ཚུགས།", "marks": 6}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2022, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སུམ་ཅུ་པ་ དང་ རྟགས་ཀྱི་འཇུག་པ་ མཛད་མི་འདི་ ག་སྨོ?', null, 'བརྡ་སྤྲོད་ཀྱི་ རྩ་བ་ སུམ་རྟགས་ ཐོན་མི་སམ་བྷོ་ཊ་གིས་ མཛད།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སི་ཏུ་པཎ་ཆེན།', false, 1), ('B', 'ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ།', false, 2), ('C', 'ཐོན་མི་སམ་བྷོ་ཊ།', true, 3), ('D', 'ཀློང་ཆེན་རབ་འབྱམས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འདོགས་ཅན་ (བཏགས) གྱི་ ཡི་གུ་ ག་ཅི་ར་ཨིན?', null, 'འདོགས་ཅན་ - ཡ་བཏགས་ ར་བཏགས་ ལ་བཏགས་ ཝ་ཟུར།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡ ར ལ ཝ', true, 1), ('B', 'ག ད བ མ འ', false, 2), ('C', 'ང ཉ ན མ', false, 3), ('D', 'ར ལ ས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཡང་འཇུག་ ག་ཅི་ར་ཨིན?', null, 'ཡང་འཇུག་ - ས་ (དང་ ཧེ་མའི་ ད་དྲག)།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མ་ དང་ འ་', false, 1), ('B', 'ག་ དང་ ང་', false, 2), ('C', 'ར་ དང་ ལ་', false, 3), ('D', 'ད་ དང་ ས་ (ད་དྲག་ དང་ ས)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

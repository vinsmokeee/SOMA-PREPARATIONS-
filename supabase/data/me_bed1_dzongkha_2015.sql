-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

སློབ་དཔོན་གྱི་ལཱ་གཡོག་འདི་ ལེགས་ཤོམ་ཅིག་ཨིན་པའི་ བདེན་ཁུངས་གཟང་སྟེ་ འདི་ལུ་ སྤྲོ་བ་བསྐྱེད་དགོ་པའི་སྐོར་ལས་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། སློབ་དཔོན་ཟེར་མི་འདི་ ཤེས་ཡོན་གྱི་ སྒྲོན་མེ་ཨིན། སློབ་ཕྲུག་ཚུ་ མི་ལེགས་ཤོམ་དང་ རྒྱལ་ཁབ་ལུ་ ཕན་པའི་ མི་ཅིག་ བཟོ་མི་འདི་ སློབ་དཔོན་ཨིནམ་ལས་ ལཱ་གཡོག་འདི་ ལེགས་ཤོམ་ཤོས་ཅིག་ཨིན།
བདེན་ཁུངས། ༡. མི་རབས་གསརཔ་ཚུ་ ཤེས་ཡོན་དང་ ཀུན་སྤྱོད་ ལྡན་པའི་ མི་སྦེ་ གསོ་སྐྱོང་འབད་ནི་འདི་ རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་གྱི་ གཞི་རྟེན་ཨིན། ༢. སྨན་པ་ ཞིབ་རྩིས་པ་ བཟོ་རིག་པ་ ག་ར་ སློབ་དཔོན་གྱི་ ལག་ལས་ ཐོན་ཡོདཔ་ཨིན། ༣. སློབ་ཕྲུག་ཚུ་ ཡར་རྒྱས་འགྱོ་བ་ མཐོང་པའི་ སྐབས་ སེམས་ཁར་ ཚིམ་པ་དང་ དགའ་བ་ ཐོབ། ༤. ཤེས་ཡོན་ སྦྱིན་པ་ཟེར་མི་འདི་ སྦྱིན་པ་ ཡག་ཤོས་ཅིག་ཨིནམ་ལས་ བསོད་ནམས་ཡང་ བསགས་ཚུགས།
རྒྱུད་སྐུལ། སློབ་དཔོན་ཚུ་གིས་ ལཱ་འདི་ ཕོགས་ཀྱི་དོན་ལུ་ རྐྱངམ་ཅིག་ མ་བལྟ་བར་ ཞབས་ཏོག་ཅིག་ སྦེ་ བལྟ་སྟེ་ སྤྲོ་བ་ བསྐྱེད་དགོ། རང་གི་ ཤེས་ཚད་ ཡར་སེང་འབད་ སློབ་ཕྲུག་ ག་ར་ལུ་ བྱམས་བརྩེ་ སྟོན་དགོ།
མཇུག་བསྡུ། སློབ་དཔོན་གྱི་ ལཱ་གཡོག་འདི་ རྒྱལ་ཁབ་ཀྱི་ མ་འོངས་པ་ བཟོ་མི་ ལཱ་ཨིནམ་ལས་ ང་བཅས་ ག་ར་གིས་ སྤྲོ་བ་ བསྐྱེད་དེ་ འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། སློབ་དཔོན་གྱི་ལཱ་གཡོག་གི་ གལ་གནད་དང་ རང་གི་བསམ་འཆར་ ཁ་གསལ།", "marks": 4}, {"point": "བདེན་ཁུངས་ ༣ ལས་ལྷག་ (དཔེ། མི་རབས་གསརཔ་ གསོ་སྐྱོང་། རྒྱལ་ཁབ་ཀྱི་ གོང་འཕེལ་གྱི་ གཞི་རྟེན། ཤེས་ཡོན་དང་ ཀུན་སྤྱོད་ སྤེལ་ནི། སེམས་ཁར་ ཚིམ་པ་དང་ བསོད་ནམས) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "སྤྲོ་བ་བསྐྱེད་ཐབས་ཀྱི་ རྒྱུད་སྐུལ་ (ཀློག་ལྟ། སློབ་ཕྲུག་གི་ ཡར་རྒྱས་ལུ་ དགའ་ནི། མཉམ་རོགས་དང་ མཉམ་འབྲེལ)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ ལྷགཔ་ཅིག་ནང་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

སློབ་ཕྲུག་ ལྕོགས་གྲུབ་ཅན་ བཟོ་ཐབས་ལུ་ སློབ་དཔོན་ཚུ་གིས་ དྲག་པོའི་ལག་ཐོག་གི་ ཉེས་ཁྲིམས་ ལག་ལེན་འཐབ་ནི་འདི་ ཁག་ཆེ། ཟེར་བའི་ བརྗོད་དོན་གྱི་ཐོག་ལུ་ སྒྲུབ་བྱེད་ཚུ་བཀོད་དེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline) - རྒྱབ་འགལ།
མགོ་བཙུགས། སློབ་ཕྲུག་ཚུ་ ལྕོགས་གྲུབ་ཅན་ བཟོ་ནི་འདི་ སློབ་དཔོན་ག་ར་གི་ རེ་བ་ཨིན། དེ་འབདཝ་ད་ དྲག་པོའི་ ལག་ཐོག་གི་ ཉེས་ཁྲིམས་ཀྱིས་ དེ་ ཐོབ་མི་ཚུགས་ཟེར་ ང་གིས་ རྒྱབ་འགལ་འབདཝ་ཨིན།
སྒྲུབ་བྱེད། ༡. ལུས་ལུ་ བརྡུང་བ་ཅིན་ སློབ་ཕྲུག་གི་ སེམས་ཁར་ འདྲོག་འཇིགས་དང་ ཁོང་ཁྲོ་ སྐྱེཝ་ལས་ ལྷབ་ནི་ལུ་ སྤྲོ་བ་ མི་བསྐྱེད། ༢. སློབ་གྲྭ་ ཡར་བཤུད་ ཡང་ན་ སློབ་གྲྭ་ བཀོ་བཞག་ནི་ ཡར་སེང་འགྱོཝ་ཨིན། ༣. སློབ་ཕྲུག་ཚུ་གིས་ དྲག་པོའི་ སྤྱོད་ལམ་ སྦྱངམ་ཨིན། ༤. ཤེས་རིག་ལྷན་ཁག་གིས་ སློབ་གྲྭ་ནང་ ལུས་ཀྱི་ ཉེས་ཁྲིམས་ བཀག་ཆ་ འབད་དེ་ཡོད།
ཕྱོགས་གཞན། ལ་ལུ་གིས་ ཉེས་ཁྲིམས་ མེད་པ་ཅིན་ སྒྲིག་ལམ་ ཉམས་འོང་ ཟེར་ སླབ་ཨིན་རུང་ ཁ་བཀོད་ བསླབ་བྱ་ ཕམ་དང་ མཉམ་འབྲེལ་ ལེགས་སྐྱེས་ ཚུ་གིས་ སྒྲིག་ལམ་ ལེགས་ཤོམ་ བཟོ་ཚུགས།
མཇུག་བསྡུ། སློབ་ཕྲུག་ ལྕོགས་གྲུབ་ཅན་ བཟོ་ནི་འདི་ བྱམས་བརྩེ་དང་ རྒྱུད་སྐུལ་གྱི་ ཐོག་ལས་ར་ འབད་དགོ།', null, '[{"point": "མགོ་བཙུགས། བརྗོད་དོན་གྱི་ དོན་དག་དང་ རང་གི་ཕྱོགས་ (རྒྱབ་སྣོན/རྒྱབ་འགལ) ཁ་གསལ།", "marks": 4}, {"point": "སྒྲུབ་བྱེད་ ༣ ལས་ལྷག་ (དཔེ། ལུས་ཀྱི་ཉེས་ཁྲིམས་ཀྱིས་ སེམས་ཁར་ གནོད་པ། འདྲོག་འཇིགས་ཀྱིས་ ལྷབ་ནི་ལུ་ དགའ་མི་འོང་། སློབ་གྲྭ་ ཡར་བཤུད། ཤེས་རིག་ལྷན་ཁག་གི་ སྒྲིག་ཁྲིམས་ཀྱིས་ ལུས་ཀྱི་ཉེས་ཁྲིམས་ བཀག་ཆ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "ཕྱོགས་གཞན་ལུ་ ལན་དང་ ཐབས་ལམ་གཞན་ (ཁ་བཀོད། རྒྱབ་སྐྱོར། ཕམ་དང་ མཉམ་འབྲེལ)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་ བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) (New question) ར་མགོ་ཅན་གྱི་ཚིག་གཅིག་དང་ ཡ་བཏགས་ཅན་གྱི་ཚིག་གཅིག་ དཔེར་བཀོད་དེ་ དེ་ཚུ་གི་ མིང་གཞི་ག་ཅི་ཨིན་ན་བྲིས། (2 marks)', 'a) ར་མགོ་ཅན - རྐང་པ། (མིང་གཞི་ ཀ་ ལུ་ ར་མགོ) ཡ་བཏགས་ཅན - ཀྱང་། (མིང་གཞི་ ཀ་ ལུ་ ཡ་བཏགས)', null, '[{"point": "ར་མགོ་ (དཔེ། རྐང་པ - མིང་གཞི་ ཀ) ཡ་བཏགས་ (དཔེ། ཀྱང - མིང་གཞི་ ཀ) ཚིག་ ངེས་བདེན་ (༡) མིང་གཞི་ ངོས་འཛིན་ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c) and e) are new (the real parts were left out because the expected answers could not be confirmed). The paper printed marks 3, 2, 3, 1, 1; re-marked to 5 x 2 as in 2018-2025. Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་ བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) ཡི་གེ་ཨཱ་ལི་ཀཱ་ལི་གཉིས།། ཟེར་བའི་སྐབས་ ཨཱ་ལི་ཀཱ་ལི་ཟེར་མི་འདི་ ག་ཅི་ལུ་གོཝ་ཨིན་ན? (2 marks)', 'b) ཨཱ་ལི་ - དབྱངས་ཡིག་ (vowels)། ཀཱ་ལི་ - གསལ་བྱེད་ (consonants)། ཡི་གེ་ཨཱ་ལི་ཀཱ་ལི་གཉིས་ ཟེར་མི་འདི་ ཡི་གེ་ ག་ར་ དབྱངས་དང་ གསལ་བྱེད་ གཉིས་ལུ་ འདུཝ་ཨིན། (DDC Dzongkha-English Dictionary, p. 1084)', null, '[{"point": "ཨཱ་ལི་ - དབྱངས་ཡིག། ཀཱ་ལི་ - གསལ་བྱེད། (DDC p. 1084)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c) and e) are new (the real parts were left out because the expected answers could not be confirmed). The paper printed marks 3, 2, 3, 1, 1; re-marked to 5 x 2 as in 2018-2025. Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་ བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) འགྱོ། སླབ། ཟེར་བའི་བྱ་ཚིག་གཉིས་ལུ་ མཐོང་ཚུལ་འདས་པའི་ཕྲད་ (ཡི་ ཡང་ན་ ཅི) ག་འདི་འཇུག་ནི་ཨིན་ན་ རྒྱུ་མཚན་དང་ རྗོད་ཚིག་རེ་རེ་བྲིས། (2 marks)', 'c) འགྱོ་ཡི། - བྱ་ཚིག་ (jo) དབྱངས་ཀྱི་ མཐའ་ཨིནམ་ལས་ ཡི། དཔེ། ཁོ་ ཐིམ་ཕུག་ལུ་ འགྱོ་ཡི། སླབ་ཅི། - བྱ་ཚིག་ (lap) p ཟེར་ མཐའ་ཨིནམ་ལས་ ཅི། དཔེ། སློབ་དཔོན་གྱིས་ ང་ལུ་ སླབ་ཅི། (The Grammar of Dzongkha, p. 243)', null, '[{"point": "འགྱོ་ཡི་ (དབྱངས་མཐའ) སླབ་ཅི་ (མཐའ་ བ - p) རྒྱུ་མཚན་ (༡) རྗོད་ཚིག་ ༢ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c) and e) are new (the real parts were left out because the expected answers could not be confirmed). The paper printed marks 3, 2, 3, 1, 1; re-marked to 5 x 2 as in 2018-2025. Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་ བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) ཞུ་ཡིག་བཙུགས་འདི་ཡོད་རུང་ བླམ་གྱིས་གསན་མ་བཏུབ། ཟེར་མི་རྗོད་ཚིག་ནང་ སྦྱོར་བ་མ་དགཔ་ཚུ་ ནོར་བཅོས་འབད། (2 marks)', 'd) ཞུ་ཡིག་ཕུལ་ཡོད་རུང་ བླམ་གྱིས་གསན་མ་བཏུབ། བླམ་ལུ་ ཞུ་ཡིག་ བྱིནམ་ད་ ཞེ་ས་ ཕུལ་ ཟེར་ ལག་ལེན་འཐབ་དགོ། (Claude''s reading of the intended error: check)', null, '[{"point": "ཞུ་ཡིག་ཕུལ་ཡོད་རུང་ བླམ་གྱིས་གསན་མ་བཏུབ། (བཙུགས་འདི་ -> ཕུལ་ ཞེ་ས) (Claude: check)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c) and e) are new (the real parts were left out because the expected answers could not be confirmed). The paper printed marks 3, 2, 3, 1, 1; re-marked to 5 x 2 as in 2018-2025. Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་ བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) (New question) ཞེ་ས་བྲིས། མིག་ཏོ། ལགཔ། (2 marks)', 'e) མིག་ཏོ་ - སྤྱན། (DDC p. 684) ལགཔ་ - ཕྱག (p. 947)', null, '[{"point": "མིག་ཏོ་ - སྤྱན། ལགཔ་ - ཕྱག", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts a), c) and e) are new (the real parts were left out because the expected answers could not be confirmed). The paper printed marks 3, 2, 3, 1, 1; re-marked to 5 x 2 as in 2018-2025. Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱའི་དབྱངས་ཡིག་བཅུ་དྲུག་ལས་ གཅིག་ བོད་ཀྱི་གསལ་བྱེད་ཀྱི་ གྲངས་སུ་བཙུགས་ཡོད་པའི་ ཡི་གུ་འདི་', null, 'རྒྱའི་དབྱངས་ཡིག་ ཨ་ འདི་ བོད་ཀྱི་ གསལ་བྱེད་ སུམ་ཅུ་གི་ མཇུག་མ་ (ཨ) སྦེ་ བཙུགས་ཡོདཔ་ཨིན། Claude''s answer: check.', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡི་གུ་ ཀ་ ཨིན།', false, 1), ('B', 'ཡི་གུ་ ཨ་ ཨིན།', true, 2), ('C', 'དབྱངས་ཡིག་ ཨི་ ཨིན།', false, 3), ('D', 'ཡི་གུ་ ཅ་ ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གདམ་ང་ཅན་གྱི་ཡི་གེ་ ཟེར་མི་འདི་', null, 'གདམ་ང་ཅན་ - ཡིག་སྡེབ་ གཉིས་ལས་ ག་འདི་ གདམ་ཁ་རྐྱབ་རུང་ ཆོག་པའི་ (གོ་དོན་ གཅིག་ པའི) ཡི་གེ། Claude''s answer: check.', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡིག་སྡེབ་འདྲ་རུང་ ཚིག་གྲོགས་ཀྱིས་ གོ་བ་སོ་སོ་ཡོད་མི་ལུ་གོཝ་ཨིན།', false, 1), ('B', 'མིང་མཐའ་ལུ་གོཝ་ཨིན།', false, 2), ('C', 'རྗོད་སྒྲ་གཅིག་རུང་ ཡིག་སྡེབ་སོ་སོ་ཡོད་མི་ལུ་གོཝ་ཨིན།', false, 3), ('D', 'གོ་དོན་གཅིག་རུང་ ཡིག་སྡེབ་མ་འདྲཝ་ གཉིས་འབད་ འབྲི་སྲོལ་ཡོད་མི་ལུ་གོཝ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) དོག་ དང་ མདོག་ གཉིས་ཀྱི་ཁྱད་པར་ དཔེ་དང་བཅས་བཀོད། (1 mark)', 'a) དོག་ - ས་ཁོངས་ ཆུང་བ་ (narrow) ལུ་གོཝ་ཨིན། དཔེ། དོག་ལམ་ (lane, DDC p. 403)། མདོག་ - ཚོས་གཞི་ (colour) ལུ་གོཝ་ཨིན། དཔེ། ཁྲག་མདོག་ (red, DDC p. 445, p. 82)', null, '[{"point": "དོག་ - དོག་ཏོག་ཏོ་/ ས་ཁོངས་ ཆུང་བ་ (narrow) དཔེ། དོག་ལམ། མདོག་ - ཚོས་གཞི་ (colour) དཔེ། ཁྲག་མདོག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts c) and e) are new: the real parts 3 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) སྲབ་འཇམ་ཡངས་པ་ལྷའི་གོས། །མི་ཡུལ་རྙེད་པ་ཤིན་ཏུ་དཀའ།། ཟེར་བའི་སྐབས་ཀྱི་ ཚིག་རྐང་དང་པ་འདི་ནང་ འོས་འབབ་ལྡན་པའི་ འབྲེལ་སྒྲའི་ཕྲད་བཙུགས་ཏེ་ རྐང་པ་ཁ་སྐོང་འབད། (1 mark)', 'b) སྲབ་འཇམ་ཡངས་པ་ལྷ་ཡི་གོས། །མི་ཡུལ་རྙེད་པ་ཤིན་ཏུ་དཀའ།། (ལྷའི་ -> ལྷ་ཡི་ ཟེར་ བྲི་བ་ཅིན་ ཚིག་རྐང་ གཉིས་ཆ་ར་ ཚིག་འབྲུ་ ༧ ཚངམ་ཨིན།)', null, '[{"point": "སྲབ་འཇམ་ཡངས་པ་ལྷ་ཡི་གོས། (ཡི་ - ཚིག་འབྲུ་ ༧ ཁ་སྐོང)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts c) and e) are new: the real parts 3 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) (New question) ཞེ་ས་བྲིས། ཉལ་ཁྲི། མིང་། (1 mark)', 'c) ཉལ་ཁྲི་ - གཟིམ་ཁྲི། (DDC p. 287) མིང་ - མཚན། (p. 687)', null, '[{"point": "ཉལ་ཁྲི་ - གཟིམ་ཁྲི། མིང་ - མཚན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts c) and e) are new: the real parts 3 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) ནང་ན་མིན་འདུག། ཟེར་མི་འདི་ ལ་དོན་གྱི་ དཔེར་བརྗོད་དབྱེ་བ་ཚུ་ལས་ ག་ནིའི་ནང་ཚུད་ནི་ཨིན་ན? (1 mark)', 'd) ནང་ན་ - ལ་དོན་ ན་ གིས་ ས་གནས་ སྟོནམ་ལས་ གནས་གཞི་ (རྣམ་དབྱེ་བདུན་པ) གི་ དཔེར་བརྗོད་ཨིན།', null, '[{"point": "གནས་གཞི་ (རྣམ་དབྱེ་བདུན་པ) གི་དཔེ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts c) and e) are new: the real parts 3 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) འགལ་ཚིག་བྲིས། མང་། སྔ་མ། (1 mark)', 'e) མང་ - ཉུང་། (DDC p. 700) སྔ་མ་ - ཕྱི་མ། (p. 222)', null, '[{"point": "མང་ - ཉུང་། སྔ་མ་ - ཕྱི་མ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Parts c) and e) are new: the real parts 3 and 5 were left out because the expected answers could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ཁ་ག་ང་ བཞི་བཀོད་ཡོད་མི་ཚུ་གི་ ལན་བྲིས།

ཤར་ཕི་ལས་ཤར་བའི་ཁྲི་གདུགས་འདི། །ནུབ་པདྨའི་གླིང་ལུ་གཡོ་མཆིས་ཡི། །ཁོ་ནུབ་ལུ་མི་གཡོ་ཐབས་མེད་ཨིན།
།ལྷོ་འཛམ་གླིང་དྲོད་ཉམས་སྐྱོང་ཚར་ནུག །གངས་ཡས་ལས་བབས་པའི་གཙང་ཆབ་འདི། །རྒྱ་ཐོད་དཀར་གཡུལ་ལུ་ཐལ་ཚར་དོ།
།ཁོ་རྒྱ་ལུ་མི་ཐལ་ཐབས་མེད་ཨིན། །འབྲུག་རྒྱལ་ཁབ་ཡོན་ཆབ་ཕུལ་ཚར་ནུག །ཆུང་མཉམ་ལུ་འགྲོགས་པའི་ལྟོ་ཚང་ཚུ།
།ང་རང་གཡུས་ཕྱོགས་ལུ་འགྲོ་ཉམས་ཡོད། །སྤྲང་རང་ཡུལ་མི་འགྲོ་ཐབས་མེད་ཨིན། །གོངམ་དབང་ཆེན་དཔོན་གྱི་གསེར་ཁྲི་དང་།
།སྤྲང་ལས་དབང་ཅན་གྱི་མི་ཚེ་གཉིས། །དུས་བྱཱར་དགུན་མེད་པར་མཉམ་དུ་འགྲོགས། །དུས་ད་ལྟོ་ཚུན་ཚོད་གསོལ་རས་ཞུ།
།འདི་མ་ཚད་ཐུགས་བརྩེ་གསོལ་རས་ཀྱིས། །ཡིད་ཚིམ་དུ་བཅུག་པའི་སྐུ་དྲིན་དེ། །ཚེ་ལོག་བལྟབ་རྐྱབ་རུང་དྲིན་མ་འབྱོར།
།ས་རྒྱལ་ས་བཀྲ་ཤིས་ཆོས་རྫོང་ལུ། །ཟས་ཞིམ་པའི་ཤ་དང་མར་ཡང་ཡོད། །ཉམས་དགའ་བའི་གླུ་གར་གཞས་ཡང་ཡོད།
།དུས་ད་རེས་དགའ་བས་ནངས་པར་སྐྱིད། །དཔོན་མི་ཡི་དབང་པོ་ཕ་བས་བྱམས། །ཁོང་བློན་པོའི་ཚོགས་ཀྱིས་མ་བས་བརྩི།
།དཔོན་མཉམ་རོགས་ཚུ་ནི་སྤུན་བས་འཆམ། །རང་ལོ་བརྒྱ་ཐུབ་རུང་དགའ་བས་པ། །བཀྲ་མ་ཤིས་འཆི་བདག་བདུད་པོ་གིས།
།ལུས་མདའ་འདེ་འཕྲང་པ་གཞུ་འདེ་བཀུག །གདོང་ལྷ་འདེ་ཡོད་མི་འདྲེ་འདེ་བསྒྱུར། །སྐྲ་རྫ་འདེ་གནག་པ་དུང་འདེ་དཀར།
།ནང་སེམས་དང་རིག་པའི་རི་མོ་ཉམས། །རང་སྡོད་དགོ་མནོ་རུང་སྡོད་མ་སྟེར། །ད་བཞུགས་ཤིག་བཞུགས་ཤིག་ལྟོ་ཚང་གིས།
།གནས་དབེན་པའི་རི་ལུ་བལྟ་སོ་གེ །རྒྱབ་ཚེ་དཔག་མེད་ལུ་འཚོལ་སོ་གེ །ཚེའི་ལྷག་མཇུག་ལོ་ངོ་གཉིས་གསུམ་ཅིག
།གཟུགས་འབྱེམ་ཐག་ནང་ལུ་སྤུར་ཉམས་ཡོད། །ཁ་ཨོམ་སངས་མ་ཎི་བགྲང་ཉམས་ཡོད། །ང་འགྱོ་བའི་མི་རྒན་ཉམ་ཆུང་ལུ།
།ལྟོ་གོས་ཀྱི་སྐྱིད་སྡུག་སྲིད་མ་བཅུག །ཁྱེད་བཞུགས་མི་བསོད་ནམས་ཡར་རྒྱས་ཚུ།། སྐུ་ཚེ་ལུ་བར་ཆད་ཞུགས་མ་བཅུག།
།འབྲུག་རྒྱལ་ཁབ་མངའ་ཐང་རྒྱས་བཅུག་ཅིག །ཆོས་སངས་རྒྱས་བསྟན་པ་འཕེལ་བཅུག་ཅིག།
དུས་ད་རིས་ལན་གཅིག་འཛོམས་མི་འདི། །ཚེ་སྔོན་གྱི་སྨོན་ལམ་མཐུ་ལས་ཨིན། །དུས་ད་རུང་མཇལ་བའི་སྨོན་ལམ་ཅིག །ངེའི་མཚམས་ཁང་ནང་ལས་བཏབ་སོ་གེ།
(ཡོངས་ཁུངས། བསྐོར་ལའི་བླ་མ། <<འབྲུག་བློ་གསལ།>> འཐོན་རིམ་༡་པའི་༣་པ། (༡༩༧༩) ཀུན་སྤེལ་ལས་ཁུངས།)

(ཀ) འོག་གི་འདྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་འདི་ ལན་ཤོག་ནང་ འདྲ་བཤུས་ཕབ་སྟེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) བློ་ཟེ་རྩོམ་སྒྲིག་འབད་མི་འདི་ ཀ ཆོས་སེམས་ཅན་ཅིག་ཨིན་མས། ཁ དཔོན་གྱི་ཕྱག་ཞུ་མི་ཅིག་ཨིན་མས། ག ལཱ་གཡོག་ནང་ ག་ར་གིས་ དགའ་མི་ཅིག་ཨིན་མས། ང གོང་གི་གསུམ་ཆ་ར་ཨིན་མས།
༢) ཁོ་གོང་མའི་ཕྱག་ཞུ་སྟེ་ སྡོད་མ་སྟེར་བའི་ ལན་འོས་འབབ་ཆེ་ཤོས་འདི་ར་ ཀ ལོ་ན་ཚོད་རྒས་སོཔ་ལས་བརྟེན་ཏེ་ཨིན་མས། ཁ ལུས་མདའ་འདེ་འཕྲང་པ་གཞུ་འདེ་གུག་སོཔ་ལས་བརྟེན་ཏེ་ཨིན་མས། ག ནང་སེམས་ཀྱི་རི་མོ་ཉམས་སོཔ་ལས་བརྟེན་ཏེ་ཨིན་མས། ང གདོང་འདྲེ་འདེ་གནགཔོ་ཡར་སོཔ་ལས་བརྟེན་ཏེ་ཨིན་མས།
༣) (New question) བློ་ཟེ་དང་འཁྲིལཝ་ད་ ཟས་ཞིམ་པའི་ཤ་དང་མར་ ཡོད་ས་འདི་ ཀ ས་རྒྱལ་ས་བཀྲ་ཤིས་ཆོས་རྫོང་ཨིན་མས། ཁ ནུབ་པདྨའི་གླིང་ཨིན་མས། ག རྒྱ་ཡུལ་ཐོད་དཀར་ཨིན་མས། ང གནས་དབེན་པའི་རི་ཨིན་མས།
༤) བློ་ཟེ་འདི་ རྩོམ་ཚིག་འབྲུ་ ཀ བཞི་མ་ཨིན་མས། ཁ བརྒྱད་མ་ཨིན་མས། ག ཉེར་བཞི་མ་ཨིན་མས། ང ལྔ་བཅུ་མ་ཨིན་མས།
༥) རྩོམ་པ་པོ་ཁོ་ར་ སྐྲ་དཀརཔོ་འགྱོ་བའི་དཔེ་ ཀ ཁྲི་གདུགས་ཉིམ་ལུ་བཞག་ནུག། ཁ རྒྱ་ཡུལ་ཐོད་དཀར་ལུ་བཞག་ནུག། ག གངས་ཀྱི་ཁཝ་ལུ་བཞག་ནུག། ང ནོར་བུ་དུང་དཀར་ལུ་བཞག་ནུག། (སྐུགས་ 5)', '༡) ཁ (གོང་མའི་ ཕྱག་ཞུ་མི)  ༢) ཀ (ཁ་ ག་ ང་ ཚུ་ ལོ་ན་ རྒས་པའི་ རྟགས་རྐྱངམ་ཅིག་ ཨིན)  ༣) ཀ  ༤) ཁ (ཤར་ ཕི་ ལས་ ཤར་ བའི་ ཁྲི་ གདུགས་ འདི - ཚིག་རྐང་རེ་ལུ་ ཚིག་འབྲུ་ ༨)  ༥) ང (སྐྲ་ ... དུང་འདེ་དཀར)', null, '[{"point": "༡) ཁ", "marks": 1}, {"point": "༢) ཀ", "marks": 1}, {"point": "༣) ཀ (new)", "marks": 1}, {"point": "༤) ཁ", "marks": 1}, {"point": "༥) ང", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) རྩོམ་པ་པོ་འདི་ རང་ཡུལ་ཕྱོགས་ལུ་འགྱོ་སྟེ་ ག་ཅི་ར་འབད་ནིའི་ རྩིས་རྐྱབ་ཨིན་ན? (སྐུགས་ 4)', 'རྩོམ་པ་པོ་གིས་ རང་ཡུལ་ལུ་ སོང་ཞིནམ་ལས་ གནས་དབེན་པའི་ རི་ཁྲོད་ལུ་ སྡོད་དེ་ ཚེ་དཔག་མེད་ཀྱི་ ཆོས་ འཚོལ་ནི། ཚེའི་ ལྷག་མཇུག་ ལོ་ངོ་ གཉིས་གསུམ་ཅིག་ ལུས་ སྒོམ་ཐག་ནང་ བཙུགས་ ཁ་ལས་ ཨོམ་མ་ཎི་ བགྲང་སྟེ་ ཆོས་ ཉམས་ལེན་ འབད་ནིའི་ རྩིས་རྐྱབ་ཨིན།', null, '[{"point": "གནས་དབེན་པའི་ རི་ལུ་ བལྟ་ ཚེ་དཔག་མེད་ (ཆོས) འཚོལ།", "marks": 2}, {"point": "ཚེའི་ ལྷག་མཇུག་ ལོ་ ༢-༣ སྒོམ་ཐག་ནང་ སྤུར་ ཨོམ་ མ་ཎི་ བགྲང་ (ཆོས་ ཉམས་ལེན)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) རང་ལོ་བརྒྱ་ཐུབ་རུང་དགའ་བས་པ།། ཟེར་ སླབ་དགོ་མི་འདི་ ག་ཅི་ལས་བརྟེན་ཏེ་ཨིན་ན? (སྐུགས་ 4)', 'ཁོ་ ཕྱག་ཞུ་སྡོད་ས་ བཀྲ་ཤིས་ཆོས་རྫོང་ལུ་ ཟས་ཞིམ་པའི་ ཤ་དང་ མར་ ཉམས་དགའ་བའི་ གླུ་གར་ ཚུ་ ཡོདཔ་ལས་ ཉིནམ་རེ་ དགའ་སྐྱིད་ ཡོདཔ་ཨིན། དཔོན་ མི་ཡི་དབང་པོ་གིས་ ཕ་ལས་ལྷག་པའི་ བྱམས་ བློན་པོ་ཚུ་གིས་ མ་ལས་ལྷག་པའི་ བརྩི་མཐོང་ མཉམ་རོགས་ཚུ་ སྤུན་ལས་ལྷག་པའི་ འཆམ་ ཡོདཔ་ལས་ ལོ་བརྒྱ་ སྡོད་ཚུགས་རུང་ དགའ་བ་ ཨིན་ཟེར་ སླབ་ཨིན།', null, '[{"point": "དཔོན་ (གོང་མ) ཕ་བས་ བྱམས། བློན་པོ་ མ་བས་ བརྩི། མཉམ་རོགས་ སྤུན་བས་ འཆམ།", "marks": 2}, {"point": "བཀྲ་ཤིས་ཆོས་རྫོང་ལུ་ ཟས་ཞིམ་ གླུ་གར་ ཡོད་ ཉིནམ་རེ་ དགའ་སྐྱིད། (དེ་འབདཝ་ལས་ ལོ་བརྒྱ་ སྡོད་རུང་ དགའ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) ཁོ་ རང་ཡུལ་ཕྱོགས་ལུ་ འགྱོ་དགོ་པའི་ རྟགས་མཚན་ག་ཅི་ར་བྱུང་ཡི་ག་ བཤད་པ་རྐྱབ? (སྐུགས་ 4)', 'འཆི་བདག་གི་ ཤུགས་ཀྱིས་ ན་ཚོད་ རྒས་ཏེ་ ལུས་ མདའ་བཟུམ་ དྲང་པོ་ ཡོད་མི་འདི་ གཞུ་བཟུམ་ གུག་སོ། གདོང་ ལྷ་བཟུམ་ ཡོད་མི་འདི་ འདྲེ་བཟུམ་ འགྱུར་སོ། སྐྲ་ ནག་པོ་ ཡོད་མི་འདི་ དུང་བཟུམ་ དཀརཔོ་ འགྱོ་སོ། ནང་སེམས་དང་ རིག་པ་ཡང་ ཉམས་སོ། དེ་ཚུ་ ཕྱག་ཞུ་ སྡོད་མ་ཚུགས་པའི་ རྟགས་ཨིན།', null, '[{"point": "ལུས་ མདའ་བཟུམ་ དྲང་པོ་ ཡོད་མི་ གཞུ་བཟུམ་ གུག། གདོང་ ལྷ་བཟུམ་ ཡོད་མི་ འདྲེ་བཟུམ་ འགྱུར།", "marks": 2}, {"point": "སྐྲ་ ནག་པོ་ ཡོད་མི་ དུང་བཟུམ་ དཀར། སེམས་དང་ རིག་པ་ ཉམས། (ན་ཚོད་ རྒས་པའི་ རྟགས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) ཁྱོད་ཀྱིས་ཡང་ སློབ་དཔོན་སློབ་སྦྱོང་ཚང་སྟེ་ འགྱོ་བའི་སྐོར་ལས་ བློ་ཟེ་ཚིགས་བཅད་གཉིས་བྲིས། (སྐུགས་ 4)', '།སྐུ་དྲིན་ཅན་གྱི་སློབ་དཔོན་ཚུ། །ལོ་བཞིའི་རིང་ལུ་ཤེས་ཡོན་བྱིན། །ད་སློབ་སྦྱོང་ཚང་སྟེ་འགྱོ་ནི་ཨིན།
།རི་བྱ་ཕྲུག་ཚང་ལས་འཕུར་བཞིན་དུ། །ང་སློབ་གྲྭ་ཚུ་ལུ་སློབ་དཔོན་འབད། །སྐུ་དྲིན་གྱི་ལན་ཚུ་འཇལ་ནི་ཨིན།', null, '[{"point": "ཚིགས་བཅད་ ༢ བློ་ཟེའི་ བཀོད་པ་ (ཚིག་རྐང་ ཚིག་འབྲུ་ ༨ རེ་ དཔེ་དང་ དོན)", "marks": 2}, {"point": "སློབ་སྦྱོང་ ཚང་བའི་ བརྗོད་དོན་ དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) རྩོམ་པ་པོ་གིས་ མཐའ་དོན་ནང་ སྨོན་འདེབས་ཀྱི་ཚིག་དོན་ ག་དེ་སྦེ་ར་ བཙུགས་ནུག་ག་ བཤད་པ་རྐྱབ? (སྐུགས་ 4)', 'མཐའ་དོན་ནང་ རྩོམ་པ་པོ་གིས་ གོང་མའི་ བསོད་ནམས་ ཡར་རྒྱས་ཏེ་ སྐུ་ཚེ་ལུ་ བར་ཆད་ མ་ཞུགས་པར་ འབྲུག་རྒྱལ་ཁབ་ཀྱི་ མངའ་ཐང་ རྒྱས་ ཆོས་ སངས་རྒྱས་ཀྱི་ བསྟན་པ་ འཕེལ་དགོ་ཟེར་ སྨོན་ལམ་ བཏབ་ནུག། ད་རེས་ ལན་གཅིག་ འཛོམས་མི་འདི་ ཚེ་སྔོན་གྱི་ སྨོན་ལམ་ཨིན་ཟེར་ ད་རུང་ ལོག་ མཇལ་བའི་ སྨོན་ལམ་ཅིག་ རང་གི་ མཚམས་ཁང་ནང་ལས་ འདེབས་ནི་ཨིན་ཟེར་ བཙུགས་ནུག།', null, '[{"point": "གོང་མའི་ བསོད་ནམས་ ཡར་རྒྱས་ སྐུ་ཚེ་ལུ་ བར་ཆད་ མ་ཞུགས། འབྲུག་རྒྱལ་ཁབ་ མངའ་ཐང་ རྒྱས། ཆོས་ བསྟན་པ་ འཕེལ།", "marks": 2}, {"point": "ཚེ་སྔོན་གྱི་ སྨོན་ལམ་ལུ་ བརྟེན་ ད་རེས་ འཛོམས། ད་རུང་ མཇལ་བའི་ སྨོན་ལམ་ མཚམས་ཁང་ལས་ འདེབས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་༥ གི་ རྣམ་གྲངས་ ཡིག་རྒྱུགས་ནང་ལས་ འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) ཉིམ། ༢) དབྱར། ༣) ཙན་དན་བཀོད་པའི་ལྗོངས། ༤) དབུལ་པོ། ༥) དྲང་པོ། (སྐུགས་ 5)', '༡) ཁྲི་གདུགས། (DDC p. 84) ༢) བྱཱར། (p. 612) ༣) འབྲུག་རྒྱལ་ཁབ། ༤) སྤྲང་། ༥) འཕྲང་པ། (ལུས་མདའ་འདེ་འཕྲང་པ) (Claude''s answers: check)', null, '[{"point": "༡) ཁྲི་གདུགས།", "marks": 1}, {"point": "༢) བྱཱར།", "marks": 1}, {"point": "༣) འབྲུག་རྒྱལ་ཁབ།", "marks": 1}, {"point": "༤) སྤྲང་།", "marks": 1}, {"point": "༥) འཕྲང་པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་༥ གི་རྗོད་ཚིག་བཟོ། ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་ཕབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡) ལྟོ་གོས། ༢) ཕི་ལས། ༣) འདེ། ༤) དབེན་པ། ༥) འབྱོར། (སྐུགས་ 5)', '༡) ཕམ་གྱིས་ ཨ་ལུ་ཚུ་ལུ་ ལྟོ་གོས་ ཚང་སྟེ་ བྱིན་ཡི། (DDC p. 336) ༢) ནུབ་ཕི་ལས་ རླུང་ཤུགས་ཅན་ཅིག་ འཕུར་ཡི། ༣) ཁོ་ སེང་གེ་འདེ་ སྙིང་སྟོབས་ཅན་ཨིན། ༤) སྒོམ་ཆེན་ཚུ་ ས་གནས་ དབེན་པ་ཅིག་ནང་ སྡོད་ནུག། ༥) ཨ་ཞང་ ཐིམ་ཕུག་ལས་ ད་ལྟོ་ར་ འབྱོར་ཡི།', null, '[{"point": "༡) ལྟོ་གོས།", "marks": 1}, {"point": "༢) ཕི་ལས།", "marks": 1}, {"point": "༣) འདེ།", "marks": 1}, {"point": "༤) དབེན་པ།", "marks": 1}, {"point": "༥) འབྱོར། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2015-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་ བཀོད་ཡོད་པའི་ དོན་ཚན་ལྔཔོ་འདི་ རྫོང་ཁའི་ནང་ སྐད་སྒྱུར་འབད། (སྐུགས་ ༣x༥=༡༥)

1. The topics covered were relevant to the job I do and the training experience will be useful in my work.
2. The facilitator was open and respected the different values and skills presented by the participants.
3. The training approach kept me engaged throughout the programme.
4. The facilitator was knowledgeable, well prepared, and answered questions in complete and clear manner.
5. The training approach provided me opportunity to use and share my experience, knowledge, and skills.', 'ལན་གྱི་དཔེ།
༡. སྦྱོང་བརྡར་ནང་ ཚུད་མི་ དོན་ཚན་ཚུ་ ང་གིས་ འབད་མི་ ལཱ་དང་ འབྲེལ་བ་ཡོདཔ་ལས་ སྦྱོང་བརྡར་གྱི་ ཉམས་མྱོང་འདི་ ངེ་གི་ ལཱ་ནང་ ཕན་ཐོགས་འོང་།
༢. ལམ་སྟོན་པ་འདི་ སེམས་ཁ་ཕྱེ་སྟེ་ཡོདཔ་དང་ བཅའ་མར་གཏོགས་མི་ཚུ་གིས་ བཀོད་མི་ གཞི་རྩའི་གནས་གོང་དང་ རིག་རྩལ་ མ་འདྲཝ་ཚུ་ལུ་ བརྩི་མཐོང་འབད་ཡི།
༣. སྦྱོང་བརྡར་གྱི་ ཐབས་ལམ་གྱིས་ ལས་རིམ་ ཆ་ཚང་གི་རིང་ ང་ དོ་སྣང་དང་ཅིག་ཁར་ བཅའ་མར་གཏོགས་བཅུག་ཡི།
༤. ལམ་སྟོན་པ་འདི་ ཤེས་ཡོན་ཅན་ཨིནམ་དང་ གྲ་སྒྲིག་ལེགས་ཤོམ་འབད་དེ་ཡོདཔ་ དེ་ལས་ དྲི་བའི་ལན་ཚུ་ ཆ་ཚང་དང་ ཁ་གསལ་སྦེ་ ལན་སླབ་ཡི།
༥. སྦྱོང་བརྡར་གྱི་ ཐབས་ལམ་གྱིས་ ང་ལུ་ རང་གི་ ཉམས་མྱོང་ ཤེས་ཡོན་ དེ་ལས་ རིག་རྩལ་ཚུ་ ལག་ལེན་འཐབ་ནི་དང་ གཞན་དང་ བརྗེ་སོར་འབད་ནིའི་ གོ་སྐབས་ བྱིན་ཡི།', null, '[{"point": "༡. དོན་ཚན་ཚུ་ ལཱ་དང་ འབྲེལ་བ་ཡོདཔ་ དང་ སྦྱོང་བརྡར་གྱི་ ཉམས་མྱོང་ ལཱ་ལུ་ ཕན་ནི།", "marks": 3}, {"point": "༢. ལམ་སྟོན་པ་ སེམས་ཁ་ཕྱེ། བཅའ་མར་གཏོགས་མི་ཚུ་གི་ གཞི་རྩའི་གནས་གོང་དང་ རིག་རྩལ་ལུ་ བརྩི་མཐོང་།", "marks": 3}, {"point": "༣. སྦྱོང་བརྡར་གྱི་ ཐབས་ལམ་གྱིས་ ལས་རིམ་ ཆ་ཚང་ནང་ དོ་སྣང་བཅུག", "marks": 3}, {"point": "༤. ལམ་སྟོན་པ་ ཤེས་ཡོན་ཅན་ གྲ་སྒྲིག་ལེགས་ཤོམ་ དྲི་བའི་ལན་ ཆ་ཚང་དང་ ཁ་གསལ།", "marks": 3}, {"point": "༥. ཉམས་མྱོང་ ཤེས་ཡོན་ རིག་རྩལ་ ལག་ལེན་འཐབ་ནི་དང་ བརྗེ་སོར་འབད་ནིའི་ གོ་སྐབས། (ཚིག་སྦྱོར་ ངེས་བདེན)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2015, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཆོས་ ________ དཔེ་དེབ། ཟེར་བའི་ སྟོང་ས་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'ཆོས་ ས་ མཐའ་ཨིནམ་ལས་ ཀྱི་ འཇུག། (ད་ བ་ ས་ གི་མཐའ་ལུ་ ཀྱི - The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འི', false, 1), ('B', 'གྱི', false, 2), ('C', 'ཀྱི', true, 3), ('D', 'གི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སློབ་དཔོན་ ________ ང་བཅས་ལུ་ བསླབ་བྱ་བྱིན་ཡི། ཟེར་བའི་ སྟོང་ས་ནང་ བྱེད་སྒྲ་ ངོ་མ་འདི།', null, 'དཔོན་ ན་ མཐའ་ཨིནམ་ལས་ གྱིས་ འཇུག། (ན་ མ་ ར་ ལ་ གི་མཐའ་ལུ་ གྱིས - The Grammar of Dzongkha, p. 169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱིས', true, 1), ('B', 'ཀྱིས', false, 2), ('C', 'གིས', false, 3), ('D', 'ཡིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) རིངམོ། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'རིངམོ་ - ཐུང་ཀུ། (DDC Dzongkha-English Dictionary, p. 920)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐུང་ཀུ།', true, 1), ('B', 'ཡངས།', false, 2), ('C', 'སྦོམ།', false, 3), ('D', 'མཐོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

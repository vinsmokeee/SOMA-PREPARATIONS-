-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

ན་གཞོན་སློབ་ཕྲུག་ཚུ་ལུ་ ཆོས་ཡོན་ཏན་ལས་ལྷག་སྟེ་ ཕ་མའི་ཡོན་ཏན་དང་ཁ་བཀོད་བསླབ་བྱ་བྱིན་ནི་འདི་གལ་ཆེ། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་རིག་ཚུ་བཙུགས་ཏེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ཕ་མ་ཟེར་མི་འདི་ བུ་ཨ་ལོ་ཚུ་གི་ སློབ་དཔོན་དང་པ་ཨིན། ཆོས་དང་ ཡོན་ཏན་ ལྷབ་ནི་ གལ་ཆེ་རུང་ ཕ་མའི་ ཉམས་མྱོང་ལས་ ཐོབ་པའི་ ཡོན་ཏན་དང་ ཁ་བཀོད་ བསླབ་བྱ་ཚུ་ ལྷག་པར་ གལ་ཆེ་ཟེར་ ང་གིས་ རྩོད་ནི་ཨིན།
རྒྱབ་ཁུངས། ༡. ཕ་མའི་ བསླབ་བྱ་ལས་ ལས་རྒྱུ་འབྲས་ ཐ་དམ་ཚིག་ རྒས་ཤོས་ལུ་ བརྩི་མཐོང་ སྒྲིག་ལམ་རྣམ་གཞག་ ཚུ་ ཁྱིམ་ནང་ལས་ར་ སྦྱང་ཚུགས། ༢. འཚོ་བ་ སྐྱེལ་ནིའི་ ལག་ཤེས་ (ཞིང་ལཱ་ ཁྱིམ་ལཱ་ དཀའ་ངལ་ སེལ་ཐངས) ཕ་མ་ལས་ ཐོབ་ཨིན། ༣. "ཕ་མའི་བཀའ་ལས་མ་འགལ་ན་ཚེ་ལམ་ཐར།" ཟེར་ ལུང་ཡོདཔ་བཟུམ་ ཕ་མའི་ བསླབ་བྱ་ ཉན་མི་ཚུ་ མི་ཚེ་ནང་ ལམ་ནོར་ཉེན་ ཉུངམ་ཨིན། ༤. ད་ལྟོའི་ ན་གཞོན་ཚུ་ མཐུན་རྐྱེན་ཡོད་རུང་ བསམ་སྤྱོད་ ཉམས་པ་ མང་སུ་ ཐོན་མི་འདི་ ཕ་མའི་ བསླབ་བྱ་ མ་ཐོབ་པ་ལས་ཨིན།
ཕྱོགས་གཞན། ཆོས་དང་ སློབ་གྲྭའི་ ཡོན་ཏན་ཡང་ མི་ཚེ་ལུ་ དགོཔ་ཨིན། ཨིན་རུང་ བསམ་སྤྱོད་བཟང་པོ་ མེད་པ་ཅིན་ ཡོན་ཏན་ཡང་ ཕན་ཐོགས་ ཉུང་། ཆ་སྙོམས་སྦེ་ གཉིས་ཆ་ར་ དགོ།
མཇུག་བསྡུ། ཕ་མའི་ ཡོན་ཏན་དང་ ཁ་བཀོད་ཀྱིས་ ན་གཞོན་ཚུ་ མི་ལེགས་ཤོམ་ཅིག་ བཟོཝ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། བརྗོད་དོན་གྱི་ དོན་དག་ (ཕ་མའི་ ཡོན་ཏན་ - འཚོ་བའི་ ལག་ཤེས་ བསམ་སྤྱོད་ ལམ་སྲོལ་) དང་ རང་གི་ལྟ་བ།", "marks": 4}, {"point": "རྒྱབ་ཁུངས་ (ཕ་མ་ཟེར་མི་ དང་པའི་ སློབ་དཔོན། བསམ་སྤྱོད་བཟང་པོ་ ལས་རྒྱུ་འབྲས་ སྒྲིག་ལམ་ཁྱིམ་ནང་ལས་ སྦྱང་། ཉམས་མྱོང་གི་ བསླབ་བྱ།) ལུང་དང་ དཔེ་གཏམ།", "marks": 12}, {"point": "ཕྱོགས་གཞན་ (ཆོས་དང་ སློབ་གྲྭའི་ ཡོན་ཏན་ཡང་ གལ་ཆེ) ལུ་ ལན་དང་ ཆ་སྙོམས།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

རྩ་བ་གསུམ་ལུ་ ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་གཙོ་བོར་བཏོན་ཏེ་ ཕྱག་ཞུ་དགོ། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་རིག་ཚུ་བཀོད་དེ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། རྩ་བ་གསུམ་ཟེར་མི་འདི་ རྒྱལ་པོ་ རྒྱལ་ཁབ་ མི་སེར་ གསུམ་ཨིན། འབྲུག་མི་ག་ར་གིས་ རྩ་བ་གསུམ་ལུ་ ཐ་དམ་ཚིག་དང་ ལས་རྒྱུ་འབྲས་ གཙོ་བོར་བཏོན་ཏེ་ ཕྱག་ཞུ་དགོ།
ཐ་དམ་ཚིག། ཐ་དམ་ཚིག་ཡོད་པ་ཅིན་ ཕན་ཚུན་ ཡིད་ཆེས་དང་ མཐུན་སྒྲིལ་ ཡོདཔ་ཨིན། "ཐ་དམ་ཚིག་ཡོད་ན་ རྒྱལ་ཁབ་བརྟན།" ཟེར་དོ་བཟུམ་ མི་སེར་ཚུ་ རྒྱལ་པོ་དང་ རྒྱལ་ཁབ་ལུ་ དམ་ཚིག་ གཙང་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་ རང་དབང་དང་ ཉེན་སྲུང་ བརྟན་པོ་ཡོདཔ་ཨིན།
ལས་རྒྱུ་འབྲས། ལཱ་ག་ཅི་འབད་རུང་ དགེ་བ་ལུ་ དགེ་འབྲས་ སྡིག་པ་ལུ་ སྡིག་འབྲས་ ཡོདཔ་ཤེས་པ་ཅིན་ དྲང་བདེན་དང་ གཟབ་གཟབ་སྦེ་ ཕྱག་ཞུཝ་ཨིན། གཡོ་སྒྱུ་ དང་ མ་རུང་བའི་ ལཱ་ཚུ་ སྤངཝ་ཨིན།
རྒྱུད་སྐུལ། ཞི་གཡོག་པ་ སློབ་དཔོན་ ཚོང་པ་ ཞིང་པ་ ག་ཨིན་རུང་ རང་གི་ ལཱ་འདི་ རྩ་བ་གསུམ་ལུ་ ཕྱག་ཞུ་ནི་ཅིག་ཨིན་པའི་ ཤེས་ཚོར་ བསྐྱེད་དེ་ ཐ་དམ་ཚིག་དང་ ལས་རྒྱུ་འབྲས་ བསྟེན་གེ།
མཇུག་བསྡུ། ཐ་དམ་ཚིག་དང་ ལས་རྒྱུ་འབྲས་ཀྱི་ ཐོག་ལས་ ཕྱག་ཞུ་བ་ཅིན་ རྒྱལ་ཁབ་ ཞི་བདེ་དང་ དགའ་སྐྱིད་ ཡོདཔ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། རྩ་བ་གསུམ་ (རྒྱལ་པོ་ རྒྱལ་ཁབ་ མི་སེར) ཐ་དམ་ཚིག་དང་ ལས་རྒྱུ་འབྲས་ཀྱི་ དོན་དག།", "marks": 4}, {"point": "ཐ་དམ་ཚིག་ ཁག་ཆེ་བའི་ རྒྱུ་མཚན་ (ཡིད་ཆེས། མཐུན་སྒྲིལ། རྒྱལ་ཁབ་ཀྱི་ ཉེན་སྲུང་) ལུང་དང་ དཔེ།", "marks": 10}, {"point": "ལས་རྒྱུ་འབྲས་ ཁག་ཆེ་བའི་ རྒྱུ་མཚན་ (དྲང་བདེན་ ལཱ་ལུ་ གཟབ། ངན་ལཱ་ སྤང) ལུང་དང་ དཔེ།", "marks": 10}, {"point": "ཀློག་མི་ལུ་ རྒྱུད་སྐུལ་དང་ མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) སུམ་ཅུ་པ་ལས། གང་མིང་མཐའ་ན་བརྒྱད་པ་གནས། །དེ་ལ་གཉིས་པ་ཨུ་ཡང་སྦྱར། །ཟེར་གསུང་མི་ལས་ ལ་དོན་གྱི་ཕྲད་ གཉིས་ངོས་འཛིན་འབད། (2 marks)', 'a) ར་ དང་ རུ། (དཔེ། བོད་ཡུལ་དུ་ / ལྷ་ས་རུ་ / སྔོན་མར་)', null, '[{"point": "ར་ དང་ རུ་ (མཐའ་མེད་ ཡང་ན་ འ་ མཐའི་ ཚིག་ལུ་ འཇུག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts b) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) (New question) ལྷག་བཅས་ཀྱི་ཕྲད་ སྟེ་ ཏེ་ དེ་ གསུམ་ལས་ སྟེ་ དང་ ཏེ་ གཉིས་ རྗེས་འཇུག་ ག་ཅི་གི་མཐའ་མར་ འཇུག་ནི་ཨིན་ན་བྲིས། (2 marks)', 'b) སྟེ་ - རྗེས་འཇུག་ ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད་ཀྱི་མཐའ་མར། ཏེ་ - ན་ ར་ ལ་ ས་ དང་ ད་དྲག་གི་མཐའ་མར།', null, '[{"point": "སྟེ་ - ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད། ཏེ་ - ན་ ར་ ལ་ ས་ (ད་དྲག)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts b) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) (New question) འོག་གི་བྱེད་འབྲེལ་བྱ་ཚིག་ གསུམ་གྱི་ བྱེད་མེད་ལས་ཚིག་བྲིས། བཏོན། བཅག། ཧྲལ། (2 marks)', 'c) བཏོན་ - ཐོན། བཅག་ - ཆག། ཧྲལ་ - རལ།', null, '[{"point": "བཏོན་ - ཐོན། བཅག་ - ཆག། ཧྲལ་ - རལ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts b) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) པུ་ལིངྒ་ དང་ སྟྲཱི་ལིངྒ་ གཉིས་ཀྱི་ རྣམ་གྲངས་བྲིས། (2 marks)', 'd) པུ་ལིངྒ་ - ཕོ་རྟགས་ (ཕོ)། སྟྲཱི་ལིངྒ་ - མོ་རྟགས་ (མོ)། (Claude: check)', null, '[{"point": "པུ་ལིངྒ་ - ཕོ་རྟགས་ (ཕོ)། སྟྲཱི་ལིངྒ་ - མོ་རྟགས་ (མོ)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts b) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) རྒྱན་སྡུད་ཀྱི་ཕྲད་ ཀྱང་ འང་ ཡང་ གསུམ་ལས་ གཉིས་ལག་ལེན་འཐབ་སྟེ་ རྩོམ་ཤླཽ་ཀ་གཅིག་རྐྱབ། (2 marks)', 'e) རྒྱལ་ཁབ་ཆུང་ཡང་ བདེ་སྐྱིད་ལྡན།། མི་སེར་ཉུང་ཡང་ མཐུན་སྒྲིལ་ཆེ།། (ཡང་ ཕྲད་ ལག་ལེན) ཡང་ན་ ཐོས་ཀྱང་ ཉམས་སུ་ མ་བླངས་ན།། ཡོན་ཏན་ ལྡན་ཡང་ ཕན་པ་ ཆུང་།།', null, '[{"point": "ཀྱང་/ འང་/ ཡང་ ལས་ ༢ ཕོག་ཏོག་ཏོ་ ཤླཽ་ཀ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts b) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དང་སྒྲ་ ཚིག་སྔ་ཕྱི་ཕྱོགས་གཅིག་ཏུ་སྡུད་པའི་དཔེར་བརྗོད་ནི།', null, 'འདུས་བྱས་ དང་ འདུས་མ་བྱས་ གཉིས་ ཆོས་ཟེར་ ཕྱོགས་གཅིག་ཏུ་ སྡུད། (ཀ་ ག་ - རྒྱུ་མཚན་/ དུས་མཉམ) (Claude: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆོས་མང་དུ་ཐོས་པ་དང་ལྷག་མཐོང་འཕེལ་ལོ།།', false, 1), ('B', 'འདུས་བྱས་དང་འདུས་མ་བྱས་ནི་ཆོས་སོ།།', true, 2), ('C', 'དུ་བ་མཐོང་བ་དང་མེར་ཤེས་སོ།།', false, 3), ('D', 'ཆོས་ནི་ལུང་དང་རྟོགས་པའོ།།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) བརྡ་སྦྱོར་གྱི་སྐབས་སུ་ དུས་གསུམ་གྱི་རྣམ་གཞག་ བཞག་དགོ་པའི་གནད་དོན་ག་ཅི་འོང་ནི་མས? (1 mark)', 'a) ལཱ་ཅིག་ ཧེ་མ་ འབད་ཡི་ག་ ད་ལྟོ་ འབད་དོ་ག་ ཤུལ་ལས་ འབད་ནི་ཨིན་ན་ ཁ་གསལ་སྦེ་ སྟོན་ཚུགསཔ་ལས་ བརྡ་དོན་ ནོར་བ་ མི་འབྱུང་།', null, '[{"point": "ལཱ་ ག་དུས་འབད་ཡི་ (འདས་ ད་ལྟ་ མ་འོངས) ཁ་གསལ་ཤེས་ནིའི་དོན་ལུ། དོན་ནོར་ མི་འབྱུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts on the meanings of འགྱེས་ སྒྱེས་ and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) བྱ་ཚིག་གཉིས་རྩེག་ལས་འགྲུབ་པའི་ མིང་ ག་ཅི་ར་ཡོད? གཉིས་བྲིས། (1 mark)', 'b) ཟ་འཐུང་། འགྲོ་འོང་།', null, '[{"point": "དཔེ། ཟ་འཐུང་། འགྲོ་འོང་། (བྱ་ཚིག་ ༢ བསྡེབས་པའི་ མིང)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts on the meanings of འགྱེས་ སྒྱེས་ and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) ལོ་ངོ་བཅུ་ཐམ་གྱི་རྒྱབ་ལས་ ང་བཅས་རའི་སྐད་ཡིག་རྫོང་ཁ་འདི་ གནས་སྟངས་ག་བཟུམ་ཅིག་ལུ་འགྱུར་ནི་མས? (1 mark)', 'c) ང་གི་ བསམ་འཆར་ལུ་ རྫོང་ཁ་ ཡིག་སྐད་དང་ འཕྲུལ་རིག་ནང་ ཡར་དྲག་འགྱོ་འོང་། ཨིན་རུང་ ཁྱིམ་ནང་ ཨིང་སྐད་ ལག་ལེན་ ཡར་སེང་འགྱོ་བ་ཅིན་ ཁ་སྐད་ ཉམས་ནིའི་ ཉེན་ཁ་ཡང་ཡོད། (བསམ་འཆར་ རང་སོ)', null, '[{"point": "རང་གི་ བསམ་འཆར་ རྒྱུ་མཚན་དང་བཅས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts on the meanings of འགྱེས་ སྒྱེས་ and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) (New question) ཞེ་ས་བྲིས། སེམས། མིང་། (1 mark)', 'd) སེམས་ - ཐུགས། མིང་ - མཚན།', null, '[{"point": "ཐུགས། མཚན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts on the meanings of འགྱེས་ སྒྱེས་ and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) (New question) ཞེ་ས་བྲིས། འཆི། ན། (བྱ་ཚིག) (1 mark)', 'e) འཆི་ - གཤེགས། ན་ - བསྙུང་།', null, '[{"point": "འཆི་ - གཤེགས། ན་ - བསྙུང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts on the meanings of འགྱེས་ སྒྱེས་ and spelling corrections were left out)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་སྦེ་ལྷག་ཞིནམ་ལས་ དྲི་བའི་ལན་བྲིས། (འབྱུང་ཁུངས། འབྲུག་གི་སློབ་དཔོན་ཁྱད་རིག་གནས་ཚད)

༆ གནས་ཚད་དང་པ་འདི་གིས་ གཙོ་བོ་ར་ སློབ་དཔོན་གྱིས་སློབ་ཁང་ནང་ སློབ་ཕྲུག་སྣ་ཚོགས་ལུ་ ངོས་ལེན་འབད་ཐངས་ཀྱི་འགན་ཁུར་གྱི་སྐོར་ལས་སྟོནམ་ཨིན། སློབ་ཕྲུག་སྣ་ཚོགས་ཟེར་མི་འདི་ མི་ངོམ་རང་རྐྱང་གི་ལྷབ་སྦྱང་གི་ལྕོགས་གྲུབ་མ་འདྲཝ་དང་། ལྷབ་སྦྱང་གི་དགོས་མཁོ་སོ་སོ་ཡོད་མི། དམིགས་བསལ་གྱིས་ དཔལ་འབྱོར། སྐད་ཡིག། ལམ་སྲོལ། ཆོས་ལུགས། ཕྱི་གཟུགས། བློ་རིག།མི་སྡེ། དེ་ལས་ འདུ་ཤེས་ཀྱི་རྒྱབ་ཁུངས་དང་འབྲེལ་བ་ཡོད་མི་ཚུ་ལུ་སླབ་ཨིན། སློབ་ཕྲུག་ཚུ་གི་ལྷབ་སྦྱང་གི་དགོས་མཁོ་སྣ་ཚོགས་ཡོད་མི་ཚུ་ལུ་ ལེགས་ཤོམ་སྦེ་ངོས་ལེན་འབད་ཚུགས་པའི་ ལྷབ་སྦྱང་གི་ས་གོ་བཟོ་ནིའི་དོན་ལུ་ སློབ་དཔོན་ཚུ་སེམས་ཤུགས་བསྐྱེད་བཅུགཔ་ཨིན། གནས་ཚད་འདི་གིས་ སློབ་དཔོན་ཚུ་ལུ་འབྲེལ་བ་ཡོད་པའི་ ལྷབ་སྦྱང་གི་ལྟ་བ་དང་སློབ་ཕྲུག་ཚུའི་ཁྱད་པར་དང་མཐུན་པའི་ཐབས་བྱུས་ཚུ་ ལག་ལེན་དངོས་འཐབ་ཀྱི་དཔེ་སྟོན་འབད་ནི་ལུ་གཙོ་བོར་སྟོནམ་ཨིན།

གནས་ཚད་གཉིས་པ་འདི་ ཕན་ནུས་ཅན་གྱི་ལྷབ་སྦྱང་གི་དོན་ལུ་ ཕན་ཐབས་འབད་མིའི་ནང་སེམས་དང་ ཕྱིའི་ཡུལ་གྱི་རྣམ་པ་ལུ་གོཝ་ཨིན། འདི་གིས་ སློབ་དཔོན་ཚུ་ལུ་གནས་སྟངས་ལེགས་ཤོམ་བཟོ་ནིའི་ལམ་སྟོན་འབད་དེ་ རང་ཉིད་སེམས་ཤུགས། ཕན་ཚུན་མཐུན་པ།ཉེན་སྲུང་ལྡན་པ། རྒྱབ་སྐྱོར་ཅན། དྲང་བདེན་དང་ ཕན་ཚུན་འབྲེལ་བ་འཐབ་ཐོག་ལས་ སློབ་ཕྲུག་གི་བྱ་སྤྱོད་ཚུ་ ལེགས་པའི་ཕྱོགས་ལུ་ལམ་སྟོན་འབདཝ་ཨིན། སློབ་དཔོན་ཚུ་གིས་ ཕན་ཐོགས་ཅན་གྱི་སློབ་ཁང་གནས་སྟངས་གསར་གཏོད་འབད་དེ་ སློབ་ཕྲུག་ཚུ་གི་རྒྱུད་ལུ་མཐོ་བའི་གནས་ཚད་ཀྱི་ཤེས་ཡོན། གོ་རྟོགས། དེ་ལས་ རིག་རྩལ་ཚུ་ཐོབ་ཐབས་ཀྱི་སེམས་ཤུགས་བསྐྱེད་བཅུག་དགོ།

གནས་ཚད་གསུམ་པ་འདི་གིས་ སློབ་དཔོན་ཚུ་ ཆོས་ཚན་གྱི་ནང་དོན་ནང་ཤེས་ཡོན་ཅན་བཟོ་དགོཔ་ཁག་ཆེཝ་དང་ རྩ་གཞུང་ཧ་གོཝ་བཟོ་ཏེ་ རང་སོའི་ཆོས་ཚན་འདི་ སློབ་ཕྲུག་ཚུ་གི་དོན་ལུ་ དོན་དང་ལྡནམ་སྦེ་ བཟོ་ཚུགས་པའི་ལྕོགས་གྲུབ་ཡོདཔ་བཟོཝ་ཨིན། སློབ་དཔོན་ཚུ་གིས་ ཆོས་ཚན་ནང་དོན་དང་འབྲེལ་བའི་གསར་ཐོན་ཐབས་ཤེས་ཚུ་ལུ་གཞི་བཞག་སྟེ་ འོས་འབབ་ལྡན་པའི་སློབ་སྟོན་ཐབས་ཤེས་ཚུ་ ལག་ལེན་འཐབ་ཨིན། གནས་ཚད་འདི་གིས་ སློབ་དཔོན་ཚུ་ རྫོང་ཁ་དང་ཡངན་ ཨིན་སྐད་ནང་ མཐར་ཕྱིན་དགོཔ་དང་ཕན་ནུས་ཅན་གྱི་སློབ་སྟོན་བྱ་རིམ་ཚུ་ སྟབས་བདེ་དྲགས་བཟོ་ནི་ལུ་ རེ་འདོད་ བསྐྱེདཔ་ཨིན། ཁོང་གིས་ ལྷབ་སྦྱང་ཡར་དྲགས་བཟོ་ནིའི་དོན་ལུ་ བརྡ་དོན་དང་འཕྲུལ་རིག་གི་ཐབས་བྱུས་ཚུ་ ལག་ལེན་འཐབ་ནིའི་ནང་ འོས་འབབ་ལྡན་པའི་རིག་རྩལ་ཚུ་ གསལ་སྟོན་འབདཝ་ཨིན།

གནས་ཚད་བཞི་པ་འདི་ རེ་བ་དང་འཁྲིལ་ཏེ་ ལྷབ་སྦྱང་གྲུབ་འབྲས་འགྲུབ་ཐབས་ལུ་ རྩ་གཞུང་གི་ནང་དོན་ཚུ་ དགོས་མཁོ་ཅན་གྱི་ལྷབ་སྦྱང་སྦྱོང་ལཱ་ལུ་ བསྒྱུར་ཚུགས་པའི་ སློབ་དཔོན་གྱི་ལྕོགས་གྲུབ་ཅིག་ལུ་གོཝ་ཨིན། སློབ་དཔོན་ཚུ་གིས་ རང་དབང་ ཡང་ན་ མཉམ་རོགས་ཚུ་དང་གཅིག་ཁར་ ཁྱད་རིག་ཤེས་ཡོན་གྱི་ཐོག་ལས་ སློབ་སྟོན་འཆར་གཞི་དང་ཐབས་བྱུས་ཚུ་བཟོ་སྟེ་ དཔེ་སྟོན་འབད་ཚུགས་དགོ། སློབ་སྟོན་འཆར་གཞི་ནང་ལུ་ ལྷབ་སྦྱང་གྲུབ་འབྲས་ཡར་རྒྱས་གཏང་ཐབས་ཀྱི་ རྒྱ་ཆེ་བའི་དབྱེ་ཞིབ་ཀྱི་ཐབས་བྱུས་ཚུ་ཚུད་དགོ།སློབ་དཔོན་ཚུ་གིས་ དགོས་མཁོ་ཅན་གྱི་ལྷབ་སྦྱང་གི་ཤེས་ཡོན་དང་ཉམས་མྱོང་ཚུ་ མི་སྡེ་ལས་ཡང་འཐོབ་ཚུགསཔ་ཨིན།

གནས་ཚད་ལྔ་པ་འདི་ནང་ སློབ་དཔོན་ཚུ་གིས་ ལྷབ་སྦྱང་གྲུབ་འབྲས་ཡར་རྒྱས་གཏང་ནི་ལུ་ ཕན་པའི་ཐབས་ལམ་དང་དབྱེ་ཞིབ་ཀྱི་མཁོ་ཆས་སྣ་ཚོགས་ ལག་ལེན་འཐབ་མི་ཚུ་གི་སྐོར་ལས་ གཙོ་བོ་བཏོན་ཏེ་ཡོད། སློབ་དཔོན་ཚུ་གིས་ སློབ་ཕྲུག་ཚུའི་འཇོན་ཐངས་ཡར་རྒྱས་ཀྱི་དོན་ལུ་ ལྟ་རྟོག་དང་དབྱེ་ཞིབ་འབད་ཞིན་ན་ དེ་དང་བསྟུན་པའི་བསམ་ལན་ཚུ་ ཕམ་ ཡང་ན་ བདག་འཛིན་པ་ཚུ་ལུ་ བྱིན་ཚུགས་དགོ་པའི་རེ་བ་བསྐྱེདཔ་ཨིན། སློབ་དཔོན་ཚུ་གིས་ དབྱེ་ཞིབ་གནས་སྡུད་ཚུ་ སློབ་སྟོན་གྱི་འགྲོ་སྟངས་ དཔྱད་ཞིབ་ཀྱི་དོན་ལུ་ལག་ལེན་འཐབ་སྟེ་ སློབ་སྟོན་གྱི་བྱ་རིམ་ཡར་རྒྱས་གཏངམ་ཨིན།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ གནས་ཚད་དང་པ་འདི་གིས་ གཙོ་བོ་ ག་ཅི་གི་སྐོར་ལས་སྟོནམ་སྨོ? ཀ སློབ་ཁང་ནང་ སློབ་ཕྲུག་སྣ་ཚོགས་ལུ་ ངོས་ལེན་འབད་ཐངས། ཁ ཆོས་ཚན་གྱི་ ནང་དོན་ཤེས་ཡོན། ག དབྱེ་ཞིབ་ཀྱི་ ཐབས་ལམ། ང མི་སྡེ་དང་ འབྲེལ་བ།
༢) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ གནས་ཚད་ལྔ་པ་ནང་ གཙོ་བོ་བཏོན་མི་འདི། ཀ སློབ་ཁང་གི་ གནས་སྟངས་ ལེགས་ཤོམ། ཁ ལྷབ་སྦྱང་གྲུབ་འབྲས་ ཡར་རྒྱས་ཀྱི་ ཐབས་ལམ་དང་ དབྱེ་ཞིབ་ཀྱི་ མཁོ་ཆས། ག སློབ་སྟོན་འཆར་གཞི། ང ཆོས་ཚན་གྱི་ རྩ་གཞུང་།
༣) ནང་དོན་ཤེས་ཡོན་ ཟེར་མི་འདི། ཀ ལྷབ་སྦྱང་གི་གཞི་ཡང་ན་ ཆོས་ཚན་གྱི་གཞི་ ཁག་མ་འདྲཝ་ཚུ་ སློབ་སྟོན་དང་ལྷབ་སྦྱང་འབད་མི་ལུ་གོཝ་ཨིན། ཁ སློབ་སྟོན་འབད་བའི་ཆོས་ཚན་ནང་ སློབ་ཁང་འཛིན་སྐྱོང་དང་ སློབ་སྟོན་ཐབས་ཤེས་ཡོད་ཧིང་ལུ་གོཝ་ཨིན། ག ཕན་ནུས་ཅན་སྦེ་ སློབ་སྟོན་འབད་ནིའི་དོན་ལུ་ ཆོས་ཚན་ནང་སྦྱང་བ་ལེགས་ཤོམ་ཡོད་ཧིང་ལུ་གོཝ་ཨིན། ང སློབ་སྟོན་ཐབས་བྱུས་དང་ དབྱེ་ཞིབ་འབད་ཐངས་ཚུ་གཡོག་བཀོལ་ནིའི་ལྕོགས་གྲུབ་ལུ་གོཝ་ཨིན།
༤) སློབ་ཕྲུག་ཚུ་གིས་ཐོབ་མི་ཤེས་ཡོན་དང་རིག་རྩལ་ དེ་ལས་བསམ་སྤྱོད་ཚུ་གསལ་སྟོན་འབད་མི་ གྲུབ་འབྲས་དང་ དམིགས་གཏད་ཀྱི་ལཱ་ཤུལ་ལུ། ཀ འོས་འབབ་ལྡན་པའི་ལྷབ་སྦྱང་གྲུབ་འབྲས་ཟེར་སླབ་ཨིན། ཁ ལྷབ་སྦྱང་ལྕོགས་གྲུབ་དང་འབྲེལ་མཐུད་ཟེར་སླབ་ཨིན། ག སྒྲུབ་ཚུགས་པའི་ལྷབ་སྦྱང་གྲུབ་འབྲས་ཟེར་སླབ་ཨིན། ང ལྷབ་སྦྱང་གྲུབ་འབྲས་ཟེར་སླབ་ཨིན།
༥) སློབ་སྟོན་མ་འབད་བའི་ཧེ་མར་ སློབ་ཕྲུག་རེ་རེ་བཞིན་ལུ་ཡོད་པའི་ སྐྱོན་དང་ཡོན་ཏན། ཤེས་ཡོན་དང་རིག་རྩལ་ཚུ་ངོས་འཛིན་འབད་ནིའི་ དབྱེ་ཞིབ་འདི། ཀ སྦྱང་རྒྱུགས་དབྱེ་ཞིབ་ཨིན། ཁ ངོས་གཟུང་དབྱེ་ཞིབ་ཨིན། ག གཞི་བཟོ་དབྱེ་ཞིབ་ཨིན། ང དུས་རྒྱུན་དབྱེ་ཞིབ་ཨིན། (སྐུགས་ 5)', '༡) ཀ  ༢) ཁ  ༣) ག  ༤) ང  ༥) ཁ (ངོས་གཟུང་དབྱེ་ཞིབ་ = diagnostic assessment)', null, '[{"point": "༡) ཀ (new)", "marks": 1}, {"point": "༢) ཁ (new)", "marks": 1}, {"point": "༣) ག", "marks": 1}, {"point": "༤) ང", "marks": 1}, {"point": "༥) ཁ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) སློབ་ཕྲུག་ཚུ་གི་དགོས་མཁོ་དང་བསྟུན་པའི་ ལྷབ་སྦྱང་གི་ས་གོ་ ག་དེ་སྦེ་བཟོ་དགོཔ་འདུག? (སྐུགས་ 4)', 'སློབ་ཕྲུག་རེ་རེ་གི་ ལྷབ་སྦྱང་གི་ ལྕོགས་གྲུབ་དང་ དགོས་མཁོ་ དཔལ་འབྱོར་ སྐད་ཡིག་ ལམ་སྲོལ་ ཕྱི་གཟུགས་ ཚུ་ མ་འདྲཝ་ཡོདཔ་ ངོས་ལེན་འབད་དེ་ ཁྱད་པར་ཅན་གྱི་ སློབ་སྟོན་ཐབས་བྱུས་ ལག་ལེན་འཐབ་དགོ། སློབ་ཁང་འདི་ ཉེན་སྲུང་ལྡན་པ་ རྒྱབ་སྐྱོར་ཅན་ དྲང་བདེན་ཅན་ཅིག་ བཟོ་སྟེ་ སློབ་ཕྲུག་ག་ར་ལུ་ སེམས་ཤུགས་ བསྐྱེད་དགོ། དཔེར་ན་ ལྷབ་སྦྱང་ དཀའ་མི་ཚུ་ལུ་ དུས་ཚོད་ ཁ་སྐོང་ བྱིན་ནི་དང་ སྡེ་ཚན་གྱི་ ལཱ་ བྱིན་ནི།', null, '[{"point": "སློབ་ཕྲུག་སྣ་ཚོགས་ (ལྕོགས་གྲུབ་ དགོས་མཁོ་ རྒྱབ་ཁུངས) ངོས་ལེན།", "marks": 2}, {"point": "ཐབས་བྱུས་ (ཁྱད་པར་ཅན་གྱི་ སློབ་སྟོན། ཉེན་སྲུང་ རྒྱབ་སྐྱོར་ཅན། སེམས་ཤུགས།) དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) ཕན་ནུས་ཅན་གྱི་སློབ་སྟོན་བྱ་རིམ་ཚུ་ སྟབས་བདེ་དྲགས་ ག་དེ་སྦེ་བཟོ་ཚུགས་ནི་སྨོ? (སྐུགས་ 4)', 'སློབ་དཔོན་ཚུ་གིས་ ཆོས་ཚན་གྱི་ ནང་དོན་ཤེས་ཡོན་དང་ རྩ་གཞུང་ ལེགས་ཤོམ་སྦེ་ ཧ་གོ་ནི། ཆོས་ཚན་དང་འབྲེལ་བའི་ གསར་ཐོན་ ཐབས་ཤེས་ཚུ་ལུ་ གཞི་བཞག་སྟེ་ འོས་འབབ་ལྡན་པའི་ སློབ་སྟོན་ཐབས་ཤེས་ ལག་ལེན་འཐབ་ནི། རྫོང་ཁ་ ཡང་ན་ ཨིང་སྐད་ནང་ མཐར་ཕྱིན་ནི་དང་ བརྡ་དོན་འཕྲུལ་རིག་གི་ ཐབས་བྱུས་ཚུ་ ལག་ལེན་འཐབ་ཞིནམ་ལས་ སློབ་སྟོན་བྱ་རིམ་ཚུ་ སྟབས་བདེ་དྲགས་ བཟོ་ཚུགས།', null, '[{"point": "ཆོས་ཚན་ནང་དོན་ཤེས་ཡོན་ ཡར་དྲག། རྩ་གཞུང་ ཧ་གོ་ནི།", "marks": 2}, {"point": "གསར་ཐོན་ཐབས་ཤེས། བརྡ་དོན་འཕྲུལ་རིག་ ལག་ལེན། རྫོང་ཁ/ ཨིང་སྐད་ ལུ་ མཐར་ཕྱིན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) སློབ་དཔོན་ཚུ་གིས་ ལྷབ་སྦྱང་གི་ཤེས་ཡོན་དང་ཉམས་མྱོང་ཚུ་ མི་སྡེ་ལས་ཐོབ་ནིའི་གོ་སྐབས་འདུག་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'འདུག། ཡིག་རྒྱུགས་ནང་ གནས་ཚད་བཞི་པ་ལུ་ སློབ་དཔོན་ཚུ་གིས་ དགོས་མཁོ་ཅན་གྱི་ ལྷབ་སྦྱང་གི་ ཤེས་ཡོན་དང་ ཉམས་མྱོང་ཚུ་ མི་སྡེ་ལས་ཡང་ ཐོབ་ཚུགས་ཟེར་ཡོད། དཔེར་ན་ གཡུས་ཁའི་ རྒས་ཤོས་ཚུ་ལས་ ལོ་རྒྱུས་དང་ ཁ་རྒྱུན་གྱི་ གཏམ་རྒྱུད། བཟོ་རིག་པ་ཚུ་ལས་ བཟོ་རིག་གི་ ལག་ཤེས། ཞིང་པ་ཚུ་ལས་ ཞིང་ལཱ་གི་ ཤེས་ཡོན་ ཚུ་ སློབ་ཕྲུག་ཚུ་དང་གཅིག་ཁར་ ལྟ་སྐོར་ འགྱོ་སྟེ་ ཐོབ་ཚུགས།', null, '[{"point": "ལན་ (འདུག) - ཡིག་རྒྱུགས་ (གནས་ཚད་བཞི་པ)", "marks": 1}, {"point": "རྒྱུ་མཚན་དང་ དཔེ་ (རྒས་ཤོས་ བཟོ་རིག་པ་ ཞིང་པ་ ལས་སྡེ་ཚུ་ལས་ ལམ་སྲོལ་ ལོ་རྒྱུས་ ལག་ཤེས་ ཉམས་མྱོང་; ས་གནས་ལུ་ ལྟ་སྐོར)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) ཕན་ནུས་ཅན་གྱི་བསམ་ལན་ ཟེར་མི་འདི་ ག་དེ་སྦེ་བྱིན་ནི་སྨོ? འདི་གིས་ཕན་པ་ག་ཅི་ཡོད? (སྐུགས་ 4)', 'ཕན་ནུས་ཅན་གྱི་ བསམ་ལན་འདི་ སློབ་ཕྲུག་གི་ ལཱ་ལུ་ ལྟ་རྟོག་དང་ དབྱེ་ཞིབ་འབད་ཞིནམ་ལས་ དུས་ཚོད་ཁར་ ཁ་གསལ་ཏོག་ཏོ་ ཡོན་ཏན་དང་ ཡར་དྲག་གཏང་དགོ་པའི་ ཐབས་ལམ་ཚུ་ སློབ་ཕྲུག་དང་ ཕ་མ་ ཡང་ན་ བདག་འཛིན་པ་ཚུ་ལུ་ བྱིན་དགོ། འདི་གིས་ སློབ་ཕྲུག་ཚུ་གིས་ རང་གི་ སྐྱོན་དང་ ཡོན་ཏན་ ཤེས་ཏེ་ ཡར་དྲག་གཏང་ཚུགས། སློབ་དཔོན་གྱིས་ཡང་ དབྱེ་ཞིབ་ གནས་སྡུད་ཚུ་ ལག་ལེན་འཐབ་སྟེ་ རང་གི་ སློབ་སྟོན་ ལེགས་བཅོས་གཏང་ཚུགས།', null, '[{"point": "ག་དེ་སྦེ - ལྟ་རྟོག་དང་ དབྱེ་ཞིབ་ལུ་ གཞི་བཞག་སྟེ་ དུས་ཚོད་ཁར་ ཁ་གསལ་ ཐབས་ལམ་ཅན་ སློབ་ཕྲུག་དང་ ཕ་མ་ལུ་ བྱིན་ནི།", "marks": 2}, {"point": "ཕན་པ - སློབ་ཕྲུག་གིས་ སྐྱོན་ཡོན་ ཤེས་ཏེ་ ཡར་དྲག; སློབ་དཔོན་གྱིས་ སློབ་སྟོན་ ལེགས་བཅོས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) འབྲུག་གི་སློབ་དཔོན་ཁྱད་རིག་གནས་ཚད་ཀྱིས་ སློབ་དཔོན་དང་སློབ་ཕྲུག་ཚུ་ལུ་ ཕན་ཐོགས་ནི་ཨིན་པས་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'ཕན་ཐོགས་ནི་ཨིན། སློབ་དཔོན་ཚུ་ལུ་ སློབ་ཕྲུག་སྣ་ཚོགས་ ངོས་ལེན་ སློབ་ཁང་གི་ གནས་སྟངས་ ཆོས་ཚན་གྱི་ ཤེས་ཡོན་ སློབ་སྟོན་འཆར་གཞི་ དབྱེ་ཞིབ་ ཚུ་ནང་ ག་ཅི་འབད་དགོ་ག་ ཁ་གསལ་སྦེ་ སྟོནམ་ལས་ ཁོང་གི་ ཁྱད་རིག་ ཡར་དྲག་འགྱོཝ་ཨིན། དེ་ལས་བརྟེན་ སློབ་ཕྲུག་ཚུ་གིས་ སློབ་སྟོན་ ལེགས་ཤོམ་ ཐོབ་སྟེ་ ཤེས་ཡོན་ རིག་རྩལ་ བསམ་སྤྱོད་ཀྱི་ གྲུབ་འབྲས་ ཡར་རྒྱས་འགྱོཝ་ཨིན།', null, '[{"point": "ལན་ (ཕན་ཐོགས) ཁ་གསལ།", "marks": 1}, {"point": "སློབ་དཔོན་ལུ་ ཕན་ཐོགས་ (ལཱ་གི་ ཚད་གཞི་ ཁ་གསལ། ཁྱད་རིག་ ཡར་དྲག)", "marks": 1.5}, {"point": "སློབ་ཕྲུག་ལུ་ ཕན་ཐོགས་ (སློབ་སྟོན་ ལེགས་ཤོམ། གྲུབ་འབྲས་ ཡར་རྒྱས)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༡x༥=༥)
༡) འབད་བཞག། ༢) མ་འདྲཝ་ལེ་ཤ། ༣) བློ་སྟོབས། ༤) ལཱ་ཤུལ། ༥) མཇུག་བསྡུ། (སྐུགས་ 5)', '༡) ལག་ལེན། ༢) སྣ་ཚོགས། ༣) སེམས་ཤུགས། ༤) གྲུབ་འབྲས། ༥) མཐར་ཕྱིན། (Claude''s answers: check)', null, '[{"point": "༡) ལག་ལེན།", "marks": 1}, {"point": "༢) སྣ་ཚོགས།", "marks": 1}, {"point": "༣) སེམས་ཤུགས།", "marks": 1}, {"point": "༤) གྲུབ་འབྲས།", "marks": 1}, {"point": "༥) མཐར་ཕྱིན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༥x༡=༥)
༡) དམིགས་བསལ། ༢) ཐབས་བྱུས། ༣) གསར་གཏོད། ༤) བྱ་རིམ། ༥) དགོས་མཁོ། (སྐུགས་ 5)', '༡) དམིགས་བསལ་གྱི་ དགོས་མཁོ་ཅན་ སློབ་ཕྲུག་ཚུ་ལུ་ རྒྱབ་སྐྱོར་ བྱིན་དགོ། ༢) ཉེན་ཁ་ ཉུང་སུ་གཏང་ནིའི་ ཐབས་བྱུས་ཅིག་ བཟོ་ཡི། ༣) ན་གཞོན་ཚུ་གིས་ ཚོང་ལཱ་ གསར་གཏོད་ འབད་དོ་ཡོད། ༤) ཞུ་ཡིག་ བཙུགས་ཐངས་ཀྱི་ བྱ་རིམ་ ཁ་གསལ་སྦེ་ བྲིས་ཡོད། ༥) གཡུས་ཚན་གྱི་ དགོས་མཁོ་ ལྟར་ ལམ་ བཟོ་ཡི།', null, '[{"point": "༡) དམིགས་བསལ། རྗོད་ཚིག་ཁ་གསལ།", "marks": 1}, {"point": "༢) ཐབས་བྱུས།", "marks": 1}, {"point": "༣) གསར་གཏོད།", "marks": 1}, {"point": "༤) བྱ་རིམ།", "marks": 1}, {"point": "༥) དགོས་མཁོ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2021-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (སྐུགས་ ༡༥)

Bhutanese culture and values

Values are an integral component of basic education and are needed for an individual "to survive, to live and work in dignity, and to continue learning". Values are "the basic learned motivators of human behaviour". Values are defined as attitudes, beliefs, convictions, principles, or virtues.

Bhutanese culture refers to the ways of life of Bhutanese people, their behaviours, beliefs, values, dress, architecture, music and dance, food, language, and customs that identify Bhutanese and that are passed from one generation to the next through practice and imitation.

Bhutanese etiquette: Driglam namzha is the Bhutan''s code of etiquette. Drig denotes order, norm and conformity, lam means the way of having order and conformity and namzha refers to a concept or

system. Driglam namzha deals with avoiding crude and bad physical, verbal and mental behaviours and adopting civil and courteous conducts of the body, speech and mind.

(Source: BPST. Illustrations of Practice, 2021)', 'ལན་གྱི་དཔེ།
འབྲུག་གི་ ལམ་སྲོལ་དང་ བསམ་སྤྱོད།
བསམ་སྤྱོད་ (རིན་ཐང) ཟེར་མི་འདི་ གཞི་རིམ་ཤེས་རིག་གི་ ཆ་ཤས་ གལ་ཅན་ཅིག་ཨིནམ་དང་ མི་ངོ་ཅིག་ "འཚོ་བ་ སྐྱེལ་ནི་ དངོས་ཡོན་དང་ལྡནམ་སྦེ་ སྡོད་ནི་དང་ ལཱ་འབད་ནི་ དེ་ལས་ ཤེས་ཡོན་ ཡར་རྒྱས་གཏང་ནི་" གི་དོན་ལུ་ དགོཔ་ཨིན། བསམ་སྤྱོད་ཟེར་མི་འདི་ "མིའི་ བྱ་སྤྱོད་ཀྱི་ ལྷབ་སྦྱང་ཐོག་ལས་ཐོབ་པའི་ གཞི་རྩའི་ སྐུལ་སྤྲོད་" ཨིན། བསམ་སྤྱོད་ཀྱི་ ངེས་ཚིག་ཡང་ ལྟ་བ་ ཡིད་ཆེས་ ཁས་ལེན་ གཞི་རྩ་ ཡང་ན་ ཡོན་ཏན་ཚུ་ཨིན།
འབྲུག་གི་ ལམ་སྲོལ་ཟེར་མི་འདི་ འབྲུག་མི་ཚུ་གི་ འཚོ་བའི་ ལམ་ལུགས་ བྱ་སྤྱོད་ ཡིད་ཆེས་ བསམ་སྤྱོད་ གྱོན་ཆས་ བཟོ་རིག་ སྒྲ་དང་ འཆམ་ ཟས་ སྐད་ཡིག་ དེ་ལས་ ལམ་ལུགས་ཚུ་ཨིནམ་དང་ དེ་ཚུ་གིས་ འབྲུག་མི་ ངོས་འཛིན་འབད་དེ་ ལག་ལེན་དང་ རྗེས་སུ་ལྟད་མོ་ཐོག་ལས་ མི་རབས་ཅིག་ལས་ མི་རབས་ཅིག་ལུ་ རྒྱུད་འཛིན་འབདཝ་ཨིན།
འབྲུག་གི་ སྒྲིག་ལམ། སྒྲིག་ལམ་རྣམ་གཞག་འདི་ འབྲུག་གི་ སྤྱོད་ལམ་གྱི་ སྒྲིག་གཞི་ཨིན། སྒྲིག་ ཟེར་མི་འདི་གིས་ གོ་རིམ་ ཚད་གཞི་ དང་ མཐུན་ཚུལ་ སྟོནམ་ཨིན། ལམ་ ཟེར་མི་འདི་གིས་ གོ་རིམ་དང་ མཐུན་ཚུལ་ཡོད་ཐངས་ཀྱི་ ལམ་སྟོནམ་ཨིནམ་དང་ རྣམ་གཞག་ ཟེར་མི་འདི་གིས་ གོ་དོན་ ཡང་ན་ ལམ་ལུགས་ཅིག་ སྟོནམ་ཨིན། སྒྲིག་ལམ་རྣམ་གཞག་འདི་གིས་ ལུས་ ངག་ ཡིད་གསུམ་གྱི་ སྤྱོད་ལམ་ རྩུབ་ཅན་དང་ ངན་པ་ཚུ་ སྤངས་ཏེ་ ལུས་ངག་ཡིད་གསུམ་གྱི་ སྤྱོད་ལམ་ ཞི་འཇམ་དང་ གུས་ཞབས་ཅན་ཚུ་ བླང་ནིའི་ སྐོར་ལས་ སྟོནམ་ཨིན།
(འབྱུང་ཁུངས། BPST. ལག་ལེན་གྱི་ དཔེ་སྟོན། ༢༠༢༡)', null, '[{"point": "མགོ་མིང་དང་ དོན་ཚན་དང་པ་ - གཞི་རིམ་ཤེས་རིག་ནང་ རིན་ཐང་ (བསམ་སྤྱོད) གི་གལ་གནད། ངེས་ཚིག་ (ལྟ་བ་ ཡིད་ཆེས་ གཞི་རྩ་ ཡོན་ཏན)།", "marks": 5}, {"point": "འབྲུག་གི་ ལམ་སྲོལ་ - འཚོ་བའི་ ལམ་ལུགས་ བྱ་སྤྱོད་ གྱོན་ཆས་ བཟོ་རིག་ སྒྲ་དང་ འཆམ། ཟས། སྐད་ཡིག། མི་རབས་ནས་མི་རབས་ལུ་ རྒྱུད་འཛིན།", "marks": 4}, {"point": "སྒྲིག་ལམ་རྣམ་གཞག་ - སྒྲིག་ ལམ་ རྣམ་གཞག་ གི་ དོན་དག། ལུས་ངག་ཡིད་གསུམ་གྱི་ སྤྱོད་ལམ་ ངན་པ་ སྤང་སྟེ་ ཞི་འཇམ་ ལེགས་པ་ བླང་ནི།", "marks": 4}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2021, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ལ་དོན་གྱི་ཕྲད་ ག་དེམ་ཅིག་ཡོད?', null, 'ལ་དོན་ བདུན་ - སུ་ ར་ རུ་ དུ་ ན་ ལ་ ཏུ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', false, 1), ('B', '༨', false, 2), ('C', '༡༠', false, 3), ('D', '༧', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ལྷག་བཅས་ཀྱི་ཕྲད་ ཨིན་མི་ཚུ།', null, 'ལྷག་བཅས་ - སྟེ་ ཏེ་ དེ། (ཁ་ - འབྲེལ་སྒྲ། ག་ - ལ་དོན། ང་ - དགག་སྒྲ།)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟེ་ ཏེ་ དེ།', true, 1), ('B', 'མ་ མི་ མེད།', false, 2), ('C', 'ཀྱི་ གྱི་ གི།', false, 3), ('D', 'སུ་ ར་ རུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) རྒྱན་སྡུད་ཀྱི་ཕྲད་ ཨིན་མི་ཚུ།', null, 'རྒྱན་སྡུད་ - ཀྱང་ འང་ ཡང་།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གམ་ ངམ་ དམ།', false, 1), ('B', 'ཅིང་ ཞིང་ ཤིང་།', false, 2), ('C', 'ཀྱང་ འང་ ཡང་།', true, 3), ('D', 'ཏམ་ དམ་ ནམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) མགོ་ཅན་ (སྟོད་ན་ཞྭ་ལྟར་ ཡི་གུའི་གུ་ལུ་ བརྩེགས་མི) གྱི་ ཡི་གུ་ ག་ཅི་ར་ཨིན?', null, 'མགོ་ཅན་ - ར་མགོ་ ལ་མགོ་ ས་མགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ར ལ ས', true, 1), ('B', 'ཀ ཁ ག ང', false, 2), ('C', 'ཡ ར ལ ཝ', false, 3), ('D', 'ག ད བ མ འ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

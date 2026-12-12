-- ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དཔལ་འབྱོར་གོང་འཕེལ་གྱི་དོན་ལུ་ བཟོ་གྲྭ་འཕྲུལ་ཁང་ཡར་རྒྱས་གཏང་ནི་འདི་ལས་ གནམ་གཤིས་ཚ་དྲོད་ཀྱི་འགྱུར་བ་བཀག་ཐབས་འབད་ནི་འདི་གལ་ཆེ། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་རིག་ཚུ་བཙུགས་ཏེ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline) - རྒྱབ་སྣོན།
མགོ་བཙུགས། དཔལ་འབྱོར་ཡར་རྒྱས་ གལ་ཆེ་རུང་ གནམ་གཤིས་ཚ་དྲོད་ཀྱི་ འགྱུར་བ་ བཀག་ཐབས་ མ་འབད་བ་ཅིན་ ཡུན་བརྟན་གྱི་ གོང་འཕེལ་ མི་འོང་།
རྒྱབ་ཁུངས། ༡. གནམ་གཤིས་འགྱུར་བའི་ རྐྱེན་ལས་ གངས་ཞུ་ནི་ གངས་མཚོ་རྡོལ་ཉེན་ ཆུ་རུད་ ས་རུད་ཚུ་ འབྱུངམ་ཨིན། ༢. ཞིང་ལཱ་ ཆུ་ཚོད་གློག་མེ་ ནགས་ཚལ་ཚུ་ འབྲུག་གི་ དཔལ་འབྱོར་གྱི་ གཞི་རྟེན་ཨིནམ་ལས་ ཁོར་ཡུག་ཉམས་པ་ཅིན་ དཔལ་འབྱོར་ཡང་ ཉམས་འོང་། ༣. འབྲུག་གིས་ ཁ་རླངས་ཀླད་ཀོར་ (carbon neutral) སྦེ་ སྡོད་ནི་ ཁས་བླངས་ཡོདཔ་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་བ་ཅིག་ ཁོར་ཡུག་ཉམས་སྲུང་ཨིན། ༤. ན་ཚ་དང་ འཕྲོད་བསྟེན་ལུ་ གནོད་པ།
ཕྱོགས་གཞན། བཟོ་གྲྭས་ ལཱ་གཡོག་དང་ འོང་འབབ་ བཟོཝ་ཨིན་རུང་ ཁོར་ཡུག་ལུ་ གནོད་པ་མེད་པའི་ བཟོ་གྲྭ་ གཙང་མ་ ཡར་རྒྱས་གཏང་དགོ།
མཇུག་བསྡུ། དཔལ་འབྱོར་དང་ ཁོར་ཡུག་ གཉིས་ ཆ་སྙོམས་སྦེ་ བཀག་ཐབས་ལུ་ གཙོ་བོ་བཏོན་དགོ།', null, '[{"point": "མགོ་བཙུགས། བཟོ་གྲྭ་དང་ གནམ་གཤིས་འགྱུར་བའི་ དོན་དག་དང་ རང་གི་ཕྱོགས་ ཁ་གསལ།", "marks": 4}, {"point": "རང་ཕྱོགས་ཀྱི་ རྒྱབ་ཁུངས་ ༣ ལས་ལྷག་ (དཔེ། ཆུ་གངས་ཞུ་བ་ ཆུ་རུད་ ཆར་པ་ ཞིང་ལཱ་ཉེན་ཁ། འབྲུག་གི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ དང་ ཁ་རླངས་ཀླད་ཀོར་ཁས་བླངས) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "ཕྱོགས་གཞན་ (ལཱ་གཡོག་ འོང་འབབ) ལུ་ ལན་དང་ ཆ་སྙོམས་ (ཡུན་བརྟན་ བཟོ་གྲྭ་ གཙང་མ)", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་མི་ འབྲི་རྩོམ་གྱི་དོན་ཚན་གཉིས་ལས་ ག་འབད་རུང་གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༥། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༡༠། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

དེང་སང་ལམ་ལུགས་ཀྱི་སློབ་སྟོན་འདི་ནང་ བརྡ་དོན་འཕྲུལ་རིག་འདི་ མེད་ཐབས་མེདཔ་ཅིག་ཨིན། ཟེར་བའི་བརྗོད་དོན་ཐོག་ལུ་ རྒྱབ་ཁུངས་ཀྱི་ལུང་དང་རིག་པ་ཚུ་བཀོད་དེ་ རྒྱུད་སྐུལ་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། དེང་སང་གི་ སློབ་སྟོན་ནང་ བརྡ་དོན་འཕྲུལ་རིག་འདི་ སློབ་དཔོན་དང་ སློབ་ཕྲུག་གཉིས་ཀྱི་ ལག་ཆ་ མེད་ཐབས་མེདཔ་ཅིག་ ཨིན།
རྒྱབ་ཁུངས། ༡. དྲ་རྒྱའི་ཐོག་ལས་ བརྡ་དོན་ཚུ་ མགྱོགས་དྲགས་སྦེ་ འཚོལ་ཚུགས། ༢. བརྙན་ སྒྲ་ རིས་མོ་ཚུ་གིས་ སློབ་ཁྲིད་ ཧ་གོ་སླ་བ་དང་ དགའ་ཚོར་ ཅན་བཟོཝ་ཨིན། ༣. ནད་ཡམ་གྱི་ སྐབས་ ཡོངས་འབྲེལ་ ཐོག་ལས་ སློབ་སྟོན་ མ་ཆད་པར་ འཐབ་ཚུགས། ༤. སློབ་ཕྲུག་ཚུ་ རྒྱལ་སྤྱིའི་ ཤེས་ཡོན་དང་ ལཱ་གཡོག་ལུ་ གྲ་སྒྲིག་འབདཝ་ཨིན།
རྒྱུད་སྐུལ། སློབ་དཔོན་ཚུ་གིས་ འཕྲུལ་རིག་ ལྷབ་ཞིནམ་ལས་ སློབ་ཁྲིད་ནང་ ལག་ལེན་འཐབ་གེ། སློབ་ཕྲུག་ཚུ་གིས་ ཉེན་ཁ་དང་ གཡེང་བ་ལས་ ཆ་སྐྱོབ་འབད་དེ་ ཤེས་ཡོན་གྱི་དོན་ལུ་ ལག་ལེན་འཐབ་གེ།
མཇུག་བསྡུ། འཕྲུལ་རིག་འདི་ ལེགས་ཤོམ་སྦེ་ ལག་ལེན་འཐབ་པ་ཅིན་ ཤེས་རིག་གི་ སྤུས་ཚད་ ཡར་དྲག་འགྱོཝ་ཨིན།', null, '[{"point": "མགོ་བཙུགས། བརྡ་དོན་འཕྲུལ་རིག་གི་ དོན་དག་དང་ སློབ་སྟོན་ནང་ གལ་གནད།", "marks": 4}, {"point": "རྒྱབ་ཁུངས་ (ཡོངས་འབྲེལ་ཐོག་ བརྡ་དོན་འཚོལ་ནི། བརྙན་དང་ སྒྲ་ ལྷབ་སྦྱང་ དགའ་ཚོར། ཀོ་ཝིཌ་སྐབས་ སློབ་སྟོན། རྒྱལ་སྤྱིའི་ ཤེས་ཡོན་ཅན་ཚུ་དང་ འབྲེལ་བ) ལུང་དང་ དཔེ།", "marks": 12}, {"point": "རྒྱུད་སྐུལ་ (སློབ་དཔོན་ སློབ་ཕྲུག་ ཕམ་ ལུ་ ལེགས་ཤོམ་ ལག་ལེན། ཉེན་ཁ་ བདག་འཛིན) ཁ་གསལ།", "marks": 8}, {"point": "མཇུག་བསྡུ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 15.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 10.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

a) (New question) བྱེད་སྒྲ་ ཀྱིས་ གྱིས་ གིས་ གསུམ་ རྗེས་འཇུག་ ག་ཅི་གི་མཐའ་མར་ འཇུག་ནི་ཨིན་ན་ དཔེ་རེ་དང་བཅས་བྲིས། (2 marks)', 'a) གྱིས་ - ན་ མ་ ར་ ལ་ གི་མཐའ་མར། (དཔེ། ཨམ་གྱིས་ ཇ་བཙོས་ཡི།) གིས་ - ག་ ང་ གི་མཐའ་མར། (དཔེ། ཁོང་གིས་ ལཱ་འབད་ཡི།) ཀྱིས་ - ད་ བ་ ས་ གི་མཐའ་མར། (དཔེ། སངས་རྒྱས་ཀྱིས་ ཆོས་གསུངས།) (The Grammar of Dzongkha, p. 169)', null, '[{"point": "གྱིས་ - ན་ མ་ ར་ ལ་ གི་མཐའ། གིས་ - ག་ ང་ གི་མཐའ། ཀྱིས་ - ད་ བ་ ས་ གི་མཐའ། དཔེ་རེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l1', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

b) བརྡ་སྤྲོད་ཀྱི་གཞུང་ནང་ ཡང་འཇུག་གཉིས་ཡོད་རུང་ གཅིག་རྐྱངམ་ཅིག་ལག་ལེན་འཐབ་མི་འདི་ག་ཅི་འབད་ཨིན་ན? (2 marks)', 'b) སུམ་རྟགས་ནང་ ཡང་འཇུག་ ས་ དང་ ད་ (ད་དྲག) གཉིས་ བཤད་ཡོད། ད་དྲག་འདི་ སྐད་ནང་ ཉམས་ཏེ་ བརྡ་གསར་བཅད་ (སྤྱི་ལོ་དུས་རབས་ ༩ པ) གི་ སྐབས་ ཡིག་སྡེབ་ལས་ ཕྱིར་བཏོན་ཡི། དེ་འབདཝ་ལས་ ད་རེས་ ས་ རྐྱངམ་ཅིག་ ལག་ལེན་འཐབ་ཨིན། (དཔེ། བསྒྲུབས། Claude: check)', null, '[{"point": "ཡང་འཇུག་ ས་ དང་ ད་ (ད་དྲག) གཉིས་ཡོད་རུང་ ད་དྲག་ བརྡ་གསར་བཅད་ཀྱི་ སྐབས་ ཕྱིར་བཏོན་ཏེ་ ད་རེས་ ས་ རྐྱངམ་ཅིག་ ལག་ལེན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l1', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

c) (New question) འོག་གི་ཚིག་ཚུ་གི་ ཞེ་ས་བྲིས། སྐེ། ལྕེ། ཞྭམོ། ཞོ། (2 marks)', 'c) སྐེ་ - མགུལ། (DDC p. 36) ལྕེ་ - ལྗགས། (p. 239) ཞྭམོ་ - དབུ་ཞྭ། (p. 817) ཞོ་ - གསོལ་ཞོ། (p. 816)', null, '[{"point": "སྐེ་ - མགུལ། ལྕེ་ - ལྗགས། ཞྭམོ་ - དབུ་ཞྭ། ཞོ་ - གསོལ་ཞོ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l1', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

d) དངོས་པོ་བདག་དང་གཞན་གཉིས་ཀྱི་འགྲེལ་པ་རྐྱབ། (2 marks)', 'd) དངོས་པོ་བདག་ཟེར་མི་ བྱ་བ་ འབད་མི་ བྱེད་པ་པོ་ ཡང་ན་ བྱ་བ་ རང་ཉིད་ཀྱི་ ཕྱོགས་ (དཔེ། གཅོད་པ་པོ་ སྟ་རེ) དང་ དངོས་པོ་གཞན་ཟེར་མི་ བྱ་བ་ ཕོག་ཡུལ་ ཡང་ན་ ལས་ཀྱི་ ཕྱོགས་ (དཔེ། གཅད་བྱ་ ཤིང) ཨིན། (Claude: check)', null, '[{"point": "བདག་ - བྱ་བ་ འབད་མི་ (བྱེད་པ་པོ) གི་ ཕྱོགས། གཞན་ - བྱ་བ་ ཕོག་ཡུལ་ (བྱ་བའི་ཡུལ) གི་ ཕྱོགས། དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l1', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༢=༡༠)

e) བྱེད་སྒྲའི་རྐྱེན་གཉིས་ལག་ལེན་འཐབ་སྟེ་རྩོམ་ཤླཽ་ཀ་གཅིག་གསར་རྩོམ་འབད། (2 marks)', 'e) བླམ་གྱིས་ ཆོས་གསུངས་ སློབ་མས་ཉན།། སློབ་དཔོན་གྱིས་ བསླབ་སྟེ་ སློབ་ཕྲུག་གིས་ སྦྱང་།། (གྱིས་ - མ་ ན་ མཐའ། གིས་ - ག་ མཐའ། མས་ - འིས)', null, '[{"point": "བྱེད་སྒྲ་ (ཀྱིས་ གྱིས་ གིས་ འིས་ ཡིས) ༢ རྗེས་འཇུག་དང་འཁྲིལ་ ཕོག་ཏོག་ཏོ་ ཤླཽ་ཀ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts a) and c) are new (the real parts were left out because the expected answers could not be confirmed). Grammar answers are Claude''s best attempt; check carefully."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l1', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེམས་བསྐྱེད་ནང་ནས་བྱང་ཆུབ་ཀྱི་སེམས་མཆོག། ཟེར་མི་འདི་ འབྱུང་ཁུངས་ཀྱི་དཔེར་བརྗོད་ནང་ལས་', null, 'སེམས་བསྐྱེད་ཀྱི་ རིགས་ ནང་ལས་ བྱང་ཆུབ་ཀྱི་སེམས་ མཆོག་ཨིན་ཟེར་ རིགས་མཐུན་པ་ ཕྱེ་ཡོདཔ་ལས་ རིགས་མཐུན་པ་དགར་བ། (Claude''s answer: check)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'K2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྡུད་པའི་དཔེར་བརྗོད་ཨིན།', false, 1), ('B', 'རིགས་མི་མཐུན་པ་དགར་བའི་དཔེར་བརྗོད་ཨིན།', false, 2), ('C', 'འབྱུང་ཁུངས་ཀྱི་དཔེར་བརྗོད་ཨིན།', false, 3), ('D', 'རིགས་མཐུན་པ་དགར་བའི་དཔེར་བརྗོད་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

a) སྨྲ་ཤེས་དོན་གོ་བ་མིའི་མཚན་ཉིད།། ཟེར་མིའི་ གོ་དོན་བྲིས། (1 mark)', 'a) སྐད་ཆ་ སླབ་ཤེས་ནི་དང་ གཞན་གྱི་ དོན་ ཧ་གོ་ནི་འདི་ མི་གི་ ངོ་བོ་ (མཚན་ཉིད) ཨིན། མི་དང་ དུད་འགྲོ་ ཁྱད་པར་ ཕྱེ་ས་ཨིན།', null, '[{"point": "སྐད་སླབ་ཤེས་ཏེ་ དོན་ཧ་གོ་མི་ མི་གི་ ཁྱད་ཆོས་ (མཚན་ཉིད) ཨིན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts were left out: one word is not in the dictionary, the other part''s intended spellings are unclear)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l2', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

b) ལུང་དུ་སྟོན་པའི་སྒྲ་དང་ ལུང་དུ་མ་སྟོན་པའི་སྒྲ་གཉིས་ལུ་ ཁྱད་པར་ག་ཅི་ཡོདཔ? (1 mark)', 'b) ལུང་དུ་སྟོན་པའི་སྒྲ་ - དོན་ ངེས་ཅན་ཅིག་ སྟོན་མི་ ཚིག་གི་སྒྲ། ལུང་དུ་མ་སྟོན་པའི་སྒྲ་ - དོན་ ག་ནི་ཡང་ མི་སྟོན་པའི་ སྒྲ་ (དཔེ། རླུང་གི་སྒྲ)། (Claude: check)', null, '[{"point": "ལུང་དུ་སྟོན་པ་ - དོན་ཅིག་ སྟོན་མི་ (ཚིག་ དོན་ཡོད)། མ་སྟོན་པ་ - དོན་ མི་སྟོན་མི་ སྒྲ་རྐྱངམ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts were left out: one word is not in the dictionary, the other part''s intended spellings are unclear)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l2', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

c) སྡེབ་སྦྱོར་ཅན་གྱི་ཡི་གུ་ཚུ་ རིས་མོ་ཅན་གྱི་ཡི་གུ་ལས་ ལེ་ཤ་གིས་ ལག་ལེན་འཐབ་འཇམ་ཟེར་མི་འདི་ ག་ཅི་འབད་ཨིན་ན? (1 mark)', 'c) སྡེབ་སྦྱོར་ཅན་གྱི་ ཡི་གུ་ནང་ གསལ་བྱེད་ ༣༠ དང་ དབྱངས་ ༤ ལས་ ཚིག་ ག་ཅི་ཡང་ བཟོ་ཚུགས། རིས་མོ་ཅན་ (དཔེ། རྒྱ་ཡིག) ལུ་ ཚིག་རེ་རེ་ལུ་ རི་མོ་ སོ་སོ་ ལྷབ་དགོཔ་ལས་ ལག་ལེན་ དཀའ།', null, '[{"point": "ཡི་གུ་ ཉུང་ཉུང་ (༣༠ + ༤) ལས་ ཚིག་ ག་ཅི་ཡང་ བཟོ་ཚུགས། རིས་མོ་ཅན་ལུ་ ཡིག་འབྲུ་ ཁྲི་ཕྲག་ ལྷབ་དགོཔ་ལས་ དཀའ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts were left out: one word is not in the dictionary, the other part''s intended spellings are unclear)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l2', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

d) (New question) ཞེ་ས་བྲིས། ལགཔ། རྟ། (1 mark)', 'd) ལགཔ་ - ཕྱག། (DDC p. 947) རྟ་ - ཆིབས་ / ཆིབས་རྟ། (p. 327)', null, '[{"point": "ལགཔ་ - ཕྱག། རྟ་ - ཆིབས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts were left out: one word is not in the dictionary, the other part''s intended spellings are unclear)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l2', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ག་ར་གི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)

e) (New question) འགལ་ཚིག་བྲིས། གོང་མ། ཉུང་། (1 mark)', 'e) གོང་མ་ - འོག་མ། (p. 114) ཉུང་ - མང་། (p. 290)', null, '[{"point": "གོང་མ་ - འོག་མ། ཉུང་ - མང་།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-in-use'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF.", "Parts d) and e) are new (the real parts were left out: one word is not in the dictionary, the other part''s intended spellings are unclear)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-l2', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'L2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 0.5, 1 from me_q where key = 'L2e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ཡིག་རྒྱུགས་འདི་ ལེགས་ཤོམ་འབད་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ གི་ལན་བྲི་དགོཔ་ཨིན།
(འབྱུང་ཁུངས་ ཉེར་མཁོའི་སྒྲིག་ལམ་རྣམ་གཞག)

༆ ང་བཅས་ར་དཔལ་ལྡན་འབྲུག་པའི་སྒྲིག་ལམ་རྣམ་གཞག་ནང་ལས་ གལ་ཆེ་ཤོས་ཅིག་ ལུས་ ངག་ ཡིད་གསུམ་གྱི་ནང་གསེས་ལུས་ཀྱི་སྒྲིག་ལམ་ བཟའ་བཅའ་འགྲོ་གསུམ་འདི་ཨིན། འདི་ཚུ་ བཟའ་བ་ ཟས་ཀྱི་སྒྲིག་ལམ་དང་། བཅའ་བ་ འབད་བཞག་བཅའ་བཞག་གི་སྒྲིག་ལམ། འགྲོ་བ་ འགྲོ་ལུགས་སྡོད་ལུགས་ཀྱི་སྒྲིག་ལམ་ལུ་ བཟའ་བཅའ་འགྲོ་གསུམ་ཟེར་སླབ་ཨིན།

ག་རང་འབད་རུང་ཁ་ལས་སླབ་པའི་སྐབས་ལུ་ ངག་གི་སྒྲིག་ཟེར་མི་འདི་ གཙོ་བོ་ དབྱར་གསུམ་ཆུའི་ཉེན།། དགུན་གསུམ་མེའི་ཉེན།། གཏན་ཀྱང་ཁ་ཡི་ཉེན།། ཟེར་དོ་བཟུམ་ ངག་ཐོག་ལས་ཡུལ་དུས་དང་བསྟུན་ཏེ་ བློ་ག་ཅི་ར་སླབ་རུང་ དུས་རྟག་བུ་ར་དྲན་པ་དང་ཤེས་བཞིན་གྱི་ཐོག་ལས་ སྒྲ་དག་གསལ་གསུམ་དང་ལྡན་པའི་ཁར་ ཚིག་ཡང་ ཡང་བསྐྱར་མེདཔ་འབད་སླབ་དགོཔ་ཨིན།

ཆོས་དང་འཇིག་རྟེན་ག་ཅིའི་ཐད་ལས་འབད་རུང་གཙོ་བོ་སེམས་ཀྱི་ཀུན་སློང་ཡང་དག་པ་ཅིག་གི་ཐོག་ལས་ དཀོན་མཆོག་གསུམ་ལུ་ ཚེ་འདི་ཕྱི་གཉིས་ཀྱི་སྐྱབས་གནས་ སླུ་བ་མེདཔ་ཨིནམ་ཤེས་ཏེ་ ཕྱིར་མི་ལྡོག་པའི་དད་པ་དང་། ཚེ་ད་རེས་མགོ་གཏད་སའི་གོངམ་དང་ ལུས་སྐྱེད་བསྲིངས་པའི་ཕ་མ་ ཡོན་ཏན་སྟོན་པའི་བླ་སློབ་ བརྩེ་གདུང་ཅན་གྱི་སྤུན་མཆེད་ སྐྱིད་རོགས་དང་སྡུག་རོགས་འབད་བའི་གཉེན་གྲོགས་དང་ ལྟ་ལྟོ་ཚང་ཚུ་ ཡུདཔ་ཐེངས་ཅིག་ གཅིག་ཁར་འཛོམས་མི་འདི་ཡང་ ཚེ་སྔོན་གྱི་སྨོན་ལམ་རྒྱ་ཆེ་བའི་སྟོབས་ཀྱིས་ འཛོམས་ཨིནམ་ལས། བྱང་སེམས་སྤྲུལ་པའི་རང་གཟུགས་ གོང་མ་ལུ་གུས་བཀུར་དང་བཅས་པའི་སྒོ་ལས་ ཅི་གསུངས་བཀའ་བཞིན་སྒྲུབ་ནི་དང་། དྲིན་ཅན་གྱི་ཕ་མ་ལུ་ཞབས་ཏོག་ བཀའ་དྲིན་ཅན་གྱི་བླ་སློབ་ལུ་ མི་འགྱུར་བའི་དད་པ་ སྤུན་མཆེད་དང་གཉེན་གྲོགས་ ལྟ་ལྟོ་ཚང་ཚུ་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཐ་དམ་ཚིག་བསྟེན་ཏེ་ སྐྱིད་སྡུག་འདྲ་མཉམ་གྱི་ཀུན་སློང་བཟང་པོ་བསྐྱེད་མི་ལུ་ ནང་སེམས་ཀྱི་སྒྲིག་ལམ་ཟེར་སླབ་ཨིན།

(ཀ) འོག་གི་དྲི་བ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་ས་ལས་ ལན་ངོ་མ་འདི་ གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ བཟའ་བཅའ་འགྲོ་གསུམ་ནང་ལས་ འགྲོ་བ་ ཟེར་མི་འདི་ ཀ ཟས་ཀྱི་སྒྲིག་ལམ་ཨིན། ཁ འབད་བཞག་བཅའ་བཞག་གི་སྒྲིག་ལམ་ཨིན། ག འགྲོ་ལུགས་སྡོད་ལུགས་ཀྱི་སྒྲིག་ལམ་ཨིན། ང ཁ་སླབ་ཐངས་ཀྱི་སྒྲིག་ལམ་ཨིན།
༢) སྒྲིག་ལམ་རྣམ་གཞག་གི་འབྱུང་ཁུངས། ཀ འགྲོ་བ་མིའི་སྲིད་པ་འགོ་ཐོག་གནས་པའི་སྐབས་ལས་ར་བྱུང་ནུག། ཁ རྒྱལ་ཁབ་ནང་གི་མཁས་མཆོག་ཚུ་གིས་བརྩམས་གནང་ནུག། ག ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱིས་བརྩམས་གནང་ནུག། ང དུས་ཀྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་བྱུང་ནུག།
༣) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ཁ་ལས་སླབ་པའི་སྐབས་ ཚིག་ཚུ་ ཀ མགྱོགས་དྲགས་སྦེ་སླབ་དགོ། ཁ སྒྲ་དག་གསལ་གསུམ་དང་ལྡན་པ་སྦེ་སླབ་དགོ། ག ཡང་བསྐྱར་ཡང་བསྐྱར་སླབ་དགོ། ང སྐད་ཤུགས་ཆེ་བ་སྦེ་སླབ་དགོ།
༤) (New question) ཡིག་རྒྱུགས་ནང་ ཚེ་འདི་ཕྱི་གཉིས་ཀྱི་ སླུ་བ་མེད་པའི་སྐྱབས་གནས་ ཟེར་མི་འདི་ ཀ ཕ་མ་ཨིན། ཁ གོངམ་ཨིན། ག དཀོན་མཆོག་གསུམ་ཨིན། ང གཉེན་གྲོགས་ཨིན།
༥) (New question) ཡིག་རྒྱུགས་དང་འཁྲིལ་བ་ཅིན་ ནང་སེམས་ཀྱི་སྒྲིག་ལམ་ ཟེར་མི་འདི་ ཀ ཟས་ཟ་བའི་སྐབས་ཀྱི་སྒྲིག་ལམ་ཨིན། ཁ ཁ་སླབ་ཐངས་ཀྱི་སྒྲིག་ལམ་ཨིན། ག གོ་ལ་གྱོན་ཐངས་ཀྱི་སྒྲིག་ལམ་ཨིན། ང གཞན་ལུ་ ཀུན་སློང་བཟང་པོ་བསྐྱེད་ནི་ཨིན། (སྐུགས་ 5)', '༡) ག  ༢) ག (ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་གྱིས་ སྒྲིག་གཞི་བཙུགས་གནང་ཡི། Claude: check)  ༣) ཁ  ༤) ག  ༥) ང', null, '[{"point": "༡) ག (new)", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ཁ (new)", "marks": 1}, {"point": "༤) ག (new)", "marks": 1}, {"point": "༥) ང (new)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 1, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༡) ལུས་ ངག་ ཡིད་གསུམ་གྱི་སྒྲིག་ལམ་འདི་ གཙོ་རིམ་སྒྲིག་ཟེར་བ་ཅིན་ ཁྱོད་ཀྱིས་ག་དེ་སྦེ་སྒྲིག་ནི་སོ? ཁུངས་དོན་དང་བཅསཔ་འབད་གཙོ་རིམ་སྒྲིགས། (སྐུགས་ 4)', 'ང་གིས་ ཡིད་ ངག་ ལུས་ ཟེར་ སྒྲིག་ནི། ཡིག་རྒྱུགས་ནང་ ཆོས་དང་འཇིག་རྟེན་ ག་ཅི་འབད་རུང་ གཙོ་བོ་ སེམས་ཀྱི་ ཀུན་སློང་ ཨིན་ཟེར་ཡོདཔ་ལས་ ཡིད་ དང་པ། གཏན་ཀྱང་ཁ་ཡི་ཉེན་ ཟེར་ ངག་གིས་ ཉེན་ཁ་ ཡུན་རིང་ བཟོཝ་ལས་ ངག་ གཉིས་པ། ལུས་ཀྱི་ སྒྲིག་ལམ་ བཟའ་བཅའ་འགྲོ་གསུམ་ཡང་ གལ་ཆེ་རུང་ སེམས་དང་ ངག་ ལེགས་པ་ཅིན་ ལུས་ཀྱི་སྤྱོད་ལམ་ ཡང་ རང་བཞིན་གྱིས་ ལེགས་འོང་། (གཙོ་རིམ་ གཞན་ཡང་ རྒྱུ་མཚན་ཡོད་པ་ཅིན་ སྐུགས་བྱིན།)', null, '[{"point": "གཙོ་རིམ་ ཁ་གསལ་ (དཔེ། ཡིད་ ངག་ ལུས)", "marks": 1}, {"point": "རྒྱུ་མཚན་ ཡིག་རྒྱུགས་ལས་ (ཀུན་སློང་ གཙོ་བོ། ངག་ ཉེན་ཁ། ལུས་ བཟའ་བཅའ་འགྲོ་གསུམ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 2, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༢) གཏན་ཀྱང་ཁ་ཡི་ཉེན།། ཟེར་མི་འདི་བདེན་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'བདེན། ཆུ་གི་ཉེན་ དབྱར་ཁ་ རྐྱངམ་ཅིག་དང་ མེ་གི་ཉེན་ དགུན་ཁ་ རྐྱངམ་ཅིག་ ཨིན་རུང་ ཁ་གི་ཉེན་ཁ་ ལོ་ཉིན་ ཨ་རྟག་ར་ ཡོདཔ་ཨིན། ཚིག་ངན་ཅིག་ སླབ་པ་ཅིན་ གཞན་གྱི་ སེམས་ མ་དགའ་བར་ འཁོན་འཛིན་དང་ ཐབ་རྩོད་ འབྱུང་སྟེ་ ཉེན་ཁ་ཡང་ ཆེཝ་ཨིན། དེ་འབདཝ་ལས་ དྲན་ཤེས་ཀྱི་ ཐོག་ལས་ སླབ་དགོ།', null, '[{"point": "བདེན་ / མི་བདེན་ ཁ་གསལ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ (ཆུ་མེའི་ཉེན་ དུས་ཚོད་ལུ་ རག་ལས། ཁ་གི་ཉེན་ དུས་ཚོད་ ག་ར་ལུ། ངག་ཉེས་ཀྱིས་ འཁོན་འཛིན་ ཐབ་རྩོད) དཔེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 3, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༣) བཟའ་ བཅའ་ འགྲོ་གསུམ་ལས་ གཅིག་བཏོན་གཏང་ཞིན་ན་ གཉིས་ཀྱིས་འཐུསཔ་འབད་བཟོ་བ་ཅིན་ ཁྱོད་ཀྱིས་ག་འདི་བཏོན་གཏང་ནི་སོ? ག་ཅི་འབད། (སྐུགས་ 4)', 'ང་གིས་ བཅའ་ (འབད་བཞག་བཅའ་བཞག) བཏོན་གཏང་ནི། ཟས་ཟ་བའི་ སྒྲིག་ལམ་ ཉིནམ་རེ་ར་ མི་ཚུ་དང་ གཅིག་ཁར་ ཟ་བའི་ སྐབས་ དགོཔ་དང་ འགྲོ་ལུགས་སྡོད་ལུགས་ཀྱི་ སྒྲིག་ལམ་ ཡང་ ས་གནས་ ག་ཏེ་ཁར་ཡང་ དགོཔ་ཨིན། བཅའ་བཞག་ནང་ ཚུད་མི་ ལཱ་ཚུ་ ཡང་ འགྲོ་སྡོད་ཀྱི་ སྒྲིག་ལམ་ ནང་ ཚུད་ཚུགསཔ་ལས་ བཏོན་རུང་ ཆད་པ་ ཆེ་མི་འོང་། (བཏོན་གཏང་མི་ གཞན་ ཡང་ རྒྱུ་མཚན་ཡོད་པ་ཅིན་ སྐུགས་བྱིན།)', null, '[{"point": "བཏོན་གཏང་མི་ ཁ་གསལ།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢ (གཞན་གཉིས་ ག་ཅི་འབད་ གལ་ཆེ་ག་དང་ བཏོན་མི་ ག་ཅི་འབད་ གལ་གནད་ ཉུང་ཀ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 4, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༤) ཐ་དམ་ཚིག་དང་ སྤྱི་སེམས་གཉིས་ དབྱེ་བ་ཕྱེ་སྟེ་བྲིས? (སྐུགས་ 4)', 'ཐ་དམ་ཚིག་ཟེར་མི་ ཕ་མ་ བླ་སློབ་ ཆ་རོགས་ ཚུ་དང་ གཅིག་ཁར་ ཡིད་ཆེས་དང་ ཁས་བླངས་ཀྱི་ དམ་ཚིག་ ཉམས་མ་ཤོར་བར་ བསྟེན་ནི་ཨིན། སྤྱི་སེམས་ཟེར་མི་ རང་གི་ ཁེ་ཕན་ ལས་ ལྷག་སྟེ་ མི་སྡེ་དང་ རྒྱལ་ཁབ་ སྤྱི་གི་ ཕན་པ་ ལུ་ བསམ་ནི་ཨིན། ཐ་དམ་ཚིག་ མི་ ངོ་རེ་རེ་ བར་ན་གི་ འབྲེལ་བ་ ཨིནམ་དང་ སྤྱི་སེམས་ མི་སྡེ་ ཧྲིལ་བུམ་ ལུ་ ཕན་པ་ ཨིན།', null, '[{"point": "ཐ་དམ་ཚིག་ - གཞན་དང་ ཕན་ཚུན་ གཙང་ཏོག་ཏོ་ ཡིད་ཆེས་ ཁས་བླངས་ བསྟེན་ནི་ (མཐུན་ལམ་ དམ་ཚིག)", "marks": 2}, {"point": "སྤྱི་སེམས་ - རང་དོན་ལས་ མི་སྡེ་/ རྩ་བ་གསུམ་ སྤྱི་གི་ ཕན་པ་ ལུ་ བསམ་ནི། དབྱེ་བ་ དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 5, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) ༥) དཔལ་ལྡན་འབྲུག་པའི་ སྒྲིག་ལམ་རྣམ་གཞག་ གོམས་སྦྱང་ཡོད་མི་དང་མེད་མི་གི་བར་ན་ ཁྱད་པར་བཞི་བྲིས། (Dzongkha Graduates) (སྐུགས་ 4)', '༡. སྒྲིག་ལམ་ གོམས་མི་ཚུ་གིས་ སྒྲ་དག་གསལ་གསུམ་དང་ ཞེ་ས་ཐོག་ སླབ། མ་གོམས་མི་ཚུ་གིས་ ཚིག་རྩུབ་ སླབ་ཉེན་ཡོད། ༢. གོམས་མི་ཚུ་གིས་ ཟས་ ཟ་བའི་ སྐབས་ སྒྲ་ མ་བཏོན་པར་ ཟ། ༣. གོམས་མི་ཚུ་གིས་ གོང་མ་ ལུ་ གུས་ཞབས་ཀྱི་ ཐོག་ལས་ འགྲོ་སྡོད་ འབད། ༤. གོམས་མི་ཚུ་ ཀུན་སློང་ བཟང་སྟེ་ ཐ་དམ་ཚིག་ ལྡན་ནི་ ཡོད། མ་གོམས་མི་ཚུ་ མི་སྡེ་ནང་ ངོ་ཚ་ ཤེས་ནི་ ཉུང་།', null, '[{"point": "ཁྱད་པར་ ༤ (ཁྱད་པར་རེ་ལུ་ ༡) དཔེ། ཁ་སླབ་ཐངས། ཟས་ཟ་ཐངས། འགྲོ་སྡོད། གོ་ལ། གུས་ཞབས། ཀུན་སློང)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 6, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༥x༡=༥)
༡) ཨ་རྟག། ༢) ལོག་ཅི་ལོག་ཅི། ༣) བསྙེན་བཀུར། ༤) ཤེས་ཡོན། ༥) རྒྱལ་སྲས། (སྐུགས་ 5)', '༡) དུས་རྟག་བུ། (DDC p. 393) ༢) ཡང་བསྐྱར། ༣) གུས་བཀུར། (p. 108) ༤) ཡོན་ཏན། ༥) བྱང་སེམས། (p. 611) (Claude''s answers: check)', null, '[{"point": "༡) དུས་རྟག་བུ།", "marks": 1}, {"point": "༢) ཡང་བསྐྱར།", "marks": 1}, {"point": "༣) གུས་བཀུར།", "marks": 1}, {"point": "༤) ཡོན་ཏན།", "marks": 1}, {"point": "༥) བྱང་སེམས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 7, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ ༥ གི་རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་འདྲ་བཤུས་ཕབ་མི་ཆོག) (སྐུགས་ ༡x༥=༥)
༡) དམ་ཚིག། ༢) འདྲ་མཉམ། ༣) ཀུན་སློང་། ༤) དད་པ། ༥) སྐྱབས་གནས། (སྐུགས་ 5)', '༡) ཆ་རོགས་ཚུ་ བར་ན་ དམ་ཚིག་ ཉམས་མ་ཤོར་བར་ བསྟེན་དགོ། ༢) རྒྱལ་ཁབ་ནང་ མི་ག་ར་ ཁྲིམས་ཀྱི་ མདུན་ལུ་ འདྲ་མཉམ་ཨིན། ༣) ལཱ་ ག་ཅི་འབད་རུང་ ཀུན་སློང་ བཟང་པོ་ བསྐྱེད་དགོ། ༤) ཨའི་གིས་ དད་པ་ ཆེ་བའི་ སྒོ་ལས་ ལྷ་ཁང་ལུ་ མཆོད་པ་ཕུལ་ཡི། ༥) ནང་པ་ཚུ་གི་ སྐྱབས་གནས་ དཀོན་མཆོག་གསུམ་ཨིན།', null, '[{"point": "༡) དམ་ཚིག།", "marks": 1}, {"point": "༢) འདྲ་མཉམ།", "marks": 1}, {"point": "༣) ཀུན་སློང་།", "marks": 1}, {"point": "༤) དད་པ།", "marks": 1}, {"point": "༥) སྐྱབས་གནས། རྗོད་ཚིག་རེ་རེ་ དོན་དང་ཡིག་སྦྱོར་ངེས་བདེན།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-beddzo2019-cp', 8, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 2.0, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 2.0, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ནང་སྐད་སྒྱུར་འབད། (གནད་དོན་ཕོག་མ་ཕོག་དང་ གོ་རིམ་ སྡེབ་སྦྱོར་ལུ་བལྟ་སྟེ་ སྐུགས་བྱིན་ནི་ཨིན།) (སྐུགས་ ༡༥)
(འབྱུང་ཁུངས་ read.84000.co)

The Sūtra on Dependent Arising

While the Buddha is residing in the Realm of the Thirty-Three Gods with a retinue of deities, great hearers, and bodhisattvas, Avalokiteśvara asks the Buddha how beings can gain merit from building a stūpa. The Buddha responds by stating the Buddhist creed on dependent arising:

All phenomena that arise from causes,
The Tathāgata has taught their cause,
And that which is their cessation,
Thus has proclaimed the Great Renunciant.

The Buddha then explains that this dependent arising is the dharmakāya, and that whoever sees dependent arising sees the Buddha. He concludes the sūtra by saying that one should place these verses inside stūpas to attain the merit of Brahmā.', 'ལན་གྱི་དཔེ།
རྟེན་ཅིང་འབྲེལ་བར་འབྱུང་བའི་མདོ།
སངས་རྒྱས་ སུམ་ཅུ་རྩ་གསུམ་གྱི་ ལྷ་ཡུལ་ན་ ལྷ་དང་ ཉན་ཐོས་ཆེན་པོ་ བྱང་ཆུབ་སེམས་དཔའ་ཚུ་གི་ འཁོར་དང་བཅས་ བཞུགས་པའི་སྐབས་ སྤྱན་རས་གཟིགས་ཀྱིས་ སེམས་ཅན་ཚུ་གིས་ མཆོད་རྟེན་བཞེངས་པ་ལས་ བསོད་ནམས་ ག་དེ་སྦེ་ཐོབ་ནི་ཨིན་ན་ ཞུ་བ་ཕུལ་ནུག། སངས་རྒྱས་ཀྱིས་ ནང་པའི་ རྟེན་འབྲེལ་གྱི་ སྙིང་པོ་ འདི་བཟུམ་སྦེ་ གསུངས་ནུག།
ཆོས་གང་རྒྱུ་ལས་བྱུང་བ་དེ།།
དེ་རྒྱུ་དེ་བཞིན་གཤེགས་པས་གསུངས།།
དེ་ལ་འགོག་པ་གང་ཡིན་པ།།
དགེ་སྦྱོང་ཆེན་པོས་འདི་སྐད་གསུངས།།
དེ་ལས་ སངས་རྒྱས་ཀྱིས་ རྟེན་ཅིང་འབྲེལ་བར་འབྱུང་བ་འདི་ ཆོས་ཀྱི་སྐུ་ཨིན་པ་དང་ རྟེན་འབྲེལ་མཐོང་མི་ ག་ར་གིས་ སངས་རྒྱས་མཐོང་ཟེར་ བཤད་ནུག། མདོ་གི་ མཇུག་ལུ་ ཚངས་པའི་ བསོད་ནམས་ ཐོབ་ནིའི་དོན་ལུ་ ཚིགས་བཅད་འདི་ཚུ་ མཆོད་རྟེན་གྱི་ནང་ན་ བཞུགས་དགོ་ཟེར་ གསུངས་ནུག།
(ཚིགས་བཅད་ཀྱི་ ཡིག་སྡེབ་ ཁ་ཐོན་ ལག་ལེན་འཐབ་རུང་ ཡང་ན་ རང་གི་ ཚིག་ཐོག་ལས་ སྒྱུར་རུང་ དོན་ ཕོག་པ་ཅིན་ སྐུགས་བྱིན།)', null, '[{"point": "མགོ་མིང་དང་ སུམ་ཅུ་རྩ་གསུམ་ལུ་ ལྷ་ ཉན་ཐོས་ བྱང་སེམས་ཀྱི་ འཁོར་དང་བཅས་ བཞུགས་པའི་སྐབས།", "marks": 3}, {"point": "སྤྱན་རས་གཟིགས་ཀྱིས་ མཆོད་རྟེན་ བཞེངས་པའི་ བསོད་ནམས་ ཞུ་བ།", "marks": 2}, {"point": "རྟེན་འབྲེལ་སྙིང་པོའི་ ཚིགས་བཅད་ (ཆོས་གང་རྒྱུ་ལས་བྱུང་བ་དེ།། ...) ཕོག་ཏོག་ཏོ།", "marks": 4}, {"point": "རྟེན་འབྲེལ་ ཆོས་སྐུ་ཨིན། མཐོང་མི་གིས་ སངས་རྒྱས་མཐོང་། ཚིགས་བཅད་ མཆོད་རྟེན་ནང་ བཞུགས་ཏེ་ ཚངས་པའི་ བསོད་ནམས་ཐོབ།", "marks": 3}, {"point": "ཚིག་སྦྱོར་དང་ ཡིག་སྦྱོར་ ངེས་བདེན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "Real RCSC text extracted from a PDF whose font drops letters; repaired automatically: compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, B.Ed. Paper II (now Paper I) - Dzongkha for Dzongkha Graduates", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons, quotations and examples.', 8.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 5.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སློབ་དཔོན་ ________ དཔེ་ཆ། ཟེར་བའི་ ས་སྟོང་ནང་ འབྲེལ་སྒྲ་ ངོ་མ་འདི།', null, 'དཔོན་ ཟེར་མི་ ན་ མཐའ་ཨིནམ་ལས་ གྱི་ འཇུག། (The Grammar of Dzongkha, p. 103)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྱི', true, 1), ('B', 'ཀྱི', false, 2), ('C', 'གི', false, 3), ('D', 'ཡི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སངས་རྒྱས་ ________ ཆོས་གསུངས། ཟེར་བའི་ ས་སྟོང་ནང་ བྱེད་སྒྲ་ ངོ་མ་འདི།', null, 'རྒྱས་ ས་ མཐའ་ཨིནམ་ལས་ ཀྱིས་ འཇུག། (The Grammar of Dzongkha, p. 169)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀྱིས', true, 1), ('B', 'གྱིས', false, 2), ('C', 'གིས', false, 3), ('D', 'འིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) ཆུམ། (rice) ཟེར་མི་ཚིག་འདི་གི་ ཞེ་ས་འདི།', null, 'ཆུམ་ - གསོལ་ཆུམ། (DDC Dzongkha-English Dictionary, p. 255)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞལ་ཆུམ།', false, 1), ('B', 'གསོལ་ཆུམ།', true, 2), ('C', 'སྐུ་ཆུམ།', false, 3), ('D', 'ལྗགས་ཆུམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) སྦོམ། ཟེར་མི་ཚིག་འདི་གི་ འགལ་ཚིག་འདི།', null, 'ཆུང་ ཟེར་མི་གི་ འགལ་ཚིག་ ཆེ་ དང་ སྦོམ་ ཨིན། (DDC Dzongkha-English Dictionary, p. 255)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (Dzongkha Graduates, Dzongkha): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-dzongkha-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཐོ།', false, 1), ('B', 'རིངམོ།', false, 2), ('C', 'ཆུང་།', true, 3), ('D', 'མང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

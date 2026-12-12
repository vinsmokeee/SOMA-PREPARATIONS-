-- ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar', 'Grammar' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'grammar-mcq', 'Grammar MCQ' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'verb-tenses', 'Verb tenses' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

འབྲི་ལྷག་ཤེས་ཡོན་དང་ ཀུན་ཚང་ཤེས་ཡོན་གཉིས་ མཐར་ཐུག་ལུ་ཕན་ཐོགས་ག་ཆེ་ནི་ཨིན་ན་ དབྱེ་བ་དང་ ཁུངས་དོན་ཁ་གསལ་བཀོད་དེ་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། འབྲི་ལྷག་ཤེས་ཡོན་ཟེར་མི་འདི་ ཡི་གུ་ འབྲི་ཤེས་ ལྷག་ཤེས་ནི་ལུ་ གཙོ་བོར་བཏོན་མི་ ཤེས་ཡོན་ཨིན། ཀུན་ཚང་ཤེས་ཡོན་འདི་ ཤེས་རིག་ཁོ་ན་མེན་པར་ སྤྱོད་ལམ་ སེམས་ཁམས་ ལུས་ཀྱི་ འཕྲོད་བསྟེན་ ལག་རྩལ་ ལམ་སྲོལ་ ག་ར་ ཚངམ་སྦེ་ སྦྱོང་བའི་ ཤེས་ཡོན་ཨིན།
འབྲི་ལྷག་ཤེས་ཡོན། ཡིག་ཐོག་གི་ ལཱ་ ཡི་གུ་ ཐོ་བཀོད་ཚུ་ འབད་ཚུགས་ཏེ་ ཕན་ཐོགས་ཡོད། ཨིན་རུང་ སྤྱོད་ལམ་དང་ ལག་རྩལ་ མ་ཚང་པ་ཅིན་ ཤེས་ཡོན་ཡོད་རུང་ མི་སྡེ་ལུ་ ཕན་ཐོགས་ ཉུངམ་ཨིན། དཔེར་ན་ ཡི་གུ་ འབྲི་ཤེས་རུང་ ཁ་རྗེ་ངན་པ་ཅིན་ ཡིད་ཆེས་ མི་འཐོབ།
ཀུན་ཚང་ཤེས་ཡོན། ༡. ཤེས་རིག་དང་ སྤྱོད་ལམ་ ཟུང་འབྲེལ་འབད་ མི་ལེགས་ཤོམ་ཅིག་ བཟོཝ་ཨིན། ༢. ལག་རྩལ་ཐོབ་སྟེ་ རང་མགོ་རང་འདྲོངས་ཚུགས། ༣. ལམ་སྲོལ་དང་ རྩ་བའི་ རིན་ཐང་ བདག་འཛིན་འཐབ། ༤. ལུས་སེམས་ འཕྲོད་བསྟེན་ ལེགས་ཤོམ་ཡོདཔ་ལས་ མི་ཚེ་ དགའ་སྐྱིད་ཡོད། འདི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཤེས་ཡོན་ (Educating for GNH) དང་ མཐུནམ་ཨིན།
མཇུག་བསྡུ། འབྲི་ལྷག་ཤེས་ཡོན་འདི་ གཞི་རྟེན་ཨིན་རུང་ མཐར་ཐུག་ལུ་ ཕན་ཐོགས་ ཆེ་བ་ཅིག་ ཀུན་ཚང་ཤེས་ཡོན་ ཨིན། འདི་ཡང་ མི་ ཆ་ཚང་ཅིག་ བཟོ་ཚུགསཔ་ལས་ཨིན།', null, '[{"point": "མགོ་བཙུགས། འབྲི་ལྷག་ཤེས་ཡོན་ (ཡི་གུ་ འབྲི་ ལྷག་ ཤེས་ནི་ རྐྱངམ་གཅིག) དང་ ཀུན་ཚང་ཤེས་ཡོན་ (ཤེས་རིག་ སྤྱོད་ལམ་ སེམས་ཁམས་ ལུས་ཀྱི་ འཕྲོད་བསྟེན་ ལག་རྩལ་ ཆ་མཉམ) གྱི་ གོ་དོན་ ཁ་གསལ།", "marks": 5}, {"point": "དབྱེ་བ་ - འབྲི་ལྷག་ཤེས་ཡོན་གྱི་ ཕན་ཐོགས་དང་ ཚད་ (ཡིག་ཐོག་ ལཱ་ཚུ་ འབད་ཚུགས། ཨིན་རུང་ སྤྱོད་ལམ་དང་ ལག་རྩལ་ མ་ཚང) དཔེ་དང་བཅས།", "marks": 8}, {"point": "ཀུན་ཚང་ཤེས་ཡོན་གྱི་ ཕན་ཐོགས་ (ཡིད་ཆེས་ཅན་གྱི་ མི་སེར། ཁ་རྗེ་བཟང་། སྤྱོད་ལམ་ ལེགས་ཤོམ། ལཱ་གཡོག་ དང་ ཚེ་སྲོག་ རང་མགོ་རང་འདྲོངས། ར་ཁུངས་ - རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས།)", "marks": 10}, {"point": "མཇུག་བསྡུ། ཁྱོད་རའི་ ཐག་བཅད་ (ཀུན་ཚང་ཤེས་ཡོན་ ཕན་ཐོགས་ ཆེ) དང་ རྒྱུ་མཚན།", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་ འབྲི་རྩོམ་ དོན་ཚན་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༦༠༠ གི་ནང་འཁོད་བྲིས། (སྐུགས་ ༣༠)
(བརྗོད་དོན་ལུ་སྐུགས་ ༡༧། ཚིག་སྦྱོར་ལུ་སྐུགས་ ༨། འབྲི་བཀོད་ལུ་སྐུགས་ ༥།)

ཐ་དམ་ཚིག་དང་ལས་རྒྱུ་འབྲས་གཉིས་པོ་དེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ གཞི་རྟེན་ མེད་ཐབས་མེདཔ་ཅིག་ཨིན་ཟེར་བའི་ དཔེ་དོན་དང་ རྒྱུ་མཚན་ཁ་གསལ་བཀོད་དེ་ འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline)
མགོ་བཙུགས། ཐ་དམ་ཚིག་ཟེར་མི་འདི་ ཕ་མ་ བླམ་ སློབ་དཔོན་ རྒྱལ་པོ་ རྒྱལ་ཁབ་དང་ གཅིག་གིས་གཅིག་ལུ་ དམ་ཚིག་ དང་ ཁས་བླངས་ བརྩི་ནི་ཨིན། ལས་རྒྱུ་འབྲས་འདི་ དགེ་བ་འབད་ན་ བདེ་བ་ སྡིག་པ་འབད་ན་ སྡུག་བསྔལ་ འབྱུངམ་ཨིན་ཟེར་ ཡིད་ཆེས་ཡོད་ནི་ཨིན། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་འདི་ མི་སེར་ཚུ་གི་ ལུས་སེམས་ཀྱི་ བདེ་སྐྱིད་ལུ་ གཙོ་བོར་བཏོན་མི་ གོང་འཕེལ་གྱི་ ལམ་སྲོལ་ཨིན།
ཐ་དམ་ཚིག། ཁྱིམ་ཚང་ནང་ ཕ་མ་ལུ་ བཀྲིན་དྲིན་ བསབ་ནི། སློབ་ཕྲུག་གིས་ སློབ་དཔོན་ལུ་ གུས་ཞབས། ཞི་གཡོགཔ་ཚུ་གིས་ རྩ་བ་གསུམ་ལུ་ དམ་ཚིག་ བརྩི་བ་ཅིན་ མི་སྡེ་ནང་ མཐུན་སྒྲིལ་ ཡིད་ཆེས་དང་ ཞི་བདེ་ ཡོདཔ་ཨིན།
ལས་རྒྱུ་འབྲས། ལས་རྒྱུ་འབྲས་ལུ་ ཡིད་ཆེས་ཡོད་པ་ཅིན་ མི་ཚུ་གིས་ རང་གི་ སྐྱིད་ལུ་ གཞན་ལུ་ གནོད་པ་ མི་སྐྱེལ། ཁྲིམས་ལུགས་ བརྩི། སེམས་ཅན་ མི་གསོད། ནགས་ཚལ་དང་ མཐའ་འཁོར་ སྲུང་སྐྱོབ་འབདཝ་ཨིན། འདི་ཚུ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་བ་ (ལམ་སྲོལ་ སྲུང་སྐྱོབ། མཐའ་འཁོར་ སྲུང་སྐྱོབ། གཞུང་སྐྱོང་ ལེགས་ཤོམ) ཚུ་དང་ མཐུནམ་ཨིན།
མཇུག་བསྡུ། ཐ་དམ་ཚིག་དང་ ལས་རྒྱུ་འབྲས་ མེད་པ་ཅིན་ ནོར་རྫས་ ཡོད་རུང་ དགའ་སྐྱིད་ མི་འཐོབ། དེ་འབདཝ་ལས་ འདི་གཉིས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ མེད་ཐབས་མེད་པའི་ གཞི་རྟེན་ ཨིན།', null, '[{"point": "མགོ་བཙུགས། ཐ་དམ་ཚིག་ (དམ་ཚིག་ ཁས་བླངས་ བརྩི་ནི) དང་ ལས་རྒྱུ་འབྲས་ (དགེ་སྡིག་གི་ འབྲས་བུ) གི་ གོ་དོན་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ གོ་དོན།", "marks": 5}, {"point": "ཐ་དམ་ཚིག་ - ཕ་མ་ བླམ་ སློབ་དཔོན་ རྒྱལ་ཁབ་དང་ རྩ་བ་གསུམ་ལུ་ དམ་ཚིག་ བརྩི་མི་གིས་ མི་སྡེ་ནང་ མཐུན་སྒྲིལ་དང་ ཡིད་ཆེས་ བཟོཝ་ཨིན། དཔེ་དང་བཅས།", "marks": 9}, {"point": "ལས་རྒྱུ་འབྲས་ - དགེ་བ་ བསྒྲུབ་ སྡིག་པ་ སྤང་ནི་གིས་ ཁྲིམས་ལུགས་ བརྩི་ནི། གཞན་ལུ་ གནོད་པ་ མ་སྐྱེལ་ནི། སེམས་ཅན་དང་ མཐའ་འཁོར་ སྲུང་སྐྱོབ། དཔེ་དང་བཅས།", "marks": 9}, {"point": "རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་བ་ / ཕྱོགས་ (ལམ་སྲོལ་ སྲུང་སྐྱོབ། མཐའ་འཁོར། གཞུང་སྐྱོང་ ལེགས་ཤོམ། སེམས་ཀྱི་ བདེ་བ) དང་ མཐུད་དེ་ མཇུག་བསྡུ།", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 16.5, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 9.0, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 4.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

a) དབྱངས་དང་གསལ་བྱེད་ཀྱི་ཡི་གུ་ཚུ་ འགོ་དང་པ་བརྩམས་མི་ ག་ཨིན་ན? (2 marks)', 'a) ཡི་གུ་ (དབྱངས་དང་ གསལ་བྱེད) འདི་ ཐོན་མི་སམ་བྷོ་ཊ་གིས་ བརྩམས་ཡི། ཁོ་ བོད་ཀྱི་ རྒྱལ་པོ་ སྲོང་བཙན་སྒམ་པོའི་ བློན་པོ་ ཨིནམ་དང་ དུས་རབས་ ༧ པའི་ བར་ན་ རྒྱ་གར་གྱི་ ཡི་གུ་ལུ་ གཞི་བཞག་སྟེ་ བཟོ་ཡི། (Grammar of Dzongkha p.12)', null, '[{"point": "ཐོན་མི་སམ་བྷོ་ཊ་ (༡) - སྲོང་བཙན་སྒམ་པོའི་ བློན་པོ་ དུས་རབས་ ༧ པ (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part b) is new: the real b) (how many names the 30 consonants have) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-l1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

b) (New question) དབྱངས་ བཞི་ (ཨི་ ཨུ་ ཨེ་ ཨོ) གི་ མིང་ རེ་རེ་བཞིན་ བྲིས། (2 marks)', 'b) ཨི་ - གི་གུ། ཨུ་ - ཞབས་ཀྱུ། ཨེ་ - འགྲེང་བུ། ཨོ་ - ན་རོ། (Grammar of Dzongkha p.33: gigu, zhapkyu, drengbu, naro)', null, '[{"point": "ཨི་ - གི་གུ། ཨུ་ - ཞབས་ཀྱུ། ཨེ་ - འགྲེང་བུ། ཨོ་ - ན་རོ། (རེ་ལུ་ ½)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part b) is new: the real b) (how many names the 30 consonants have) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-l1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

c) བྱ་ཚིག་ཟེར་བའི་གོ་དོན་ དཔེ་དང་བཅས་བྲིས། (2 marks)', 'c) བྱ་ཚིག་འདི་ བྱ་བ་ ཡང་ན་ ལཱ་ ག་ཅི་ འབདཝ་ཨིན་ན་ སྟོན་མི་ ཚིག་ཨིན། དཔེ། ཁོ་གིས་ ཡི་གུ་ བྲི་ཡི། (བྲི) ང་ ཁྱིམ་ལུ་ འགྱོ་ནི། (འགྱོ)', null, '[{"point": "བྱ་བ་ / ལཱ་ སྟོན་པའི་ ཚིག (༡) དཔེ་ (བྲི། ལྷག། འགྱོ། བཟའ) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part b) is new: the real b) (how many names the 30 consonants have) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-l1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

d) འདོགས་ཅན་གྱི་ཡི་གུ་ ཟེར་མི་འདི་ ག་ཅི་ལུ་གོཝ་ཨིན་ན? (2 marks)', 'd) འདོགས་ཅན་འདི་ མིང་གཞི་གི་ འོག་ལུ་ སྦྱར་མི་ ཡི་གུ་ ཨིན་ (ཡ་ཏགས་ ར་ཏགས་ ལ་ཏགས་ ཝ་ཟུར)། དཔེ། ཀྱ། གྲ། གླ། ཀྭ། (Grammar p.76: ལྡོགས་ཅན་ ''subscript letter''; DDC p.450)', null, '[{"point": "མིང་གཞི་གི་ འོག་ལུ་ སྦྱར་མི་ ཡི་གུ་ (ཡ་ཏགས་ ར་ཏགས་ ལ་ཏགས་ ཝ་ཟུར) (༡) དཔེ་ (ཀྱ། གྲ། གླ། ཀྭ) (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part b) is new: the real b) (how many names the 30 consonants have) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-l1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༢x༥=༡༠)

e) ཚིགས་བཅད་ ཟེར་བའི་གོ་དོན་བྲིས། (2 marks)', 'e) ཚིགས་བཅད་འདི་ ཚིག་འབྲུ་ གྲངས་ཁ་ ངེས་ཅན་ཅིག་ (དཔེ། ༧ ཡང་ན་ ༩) གི་ རྐང་པ་ སྦེ་ བསྡེབས་ཏེ་ བྲིས་མི་ རྩོམ་ ཨིན། དཔེ། འཁོར་བ་ཁབ་ཀྱི་རྩེ་ཙམ་ལ།། བདེ་བ་ནམ་ཡང་ཡོད་མ་ཡིན།། (Claude''s answer: a teacher should check)', null, '[{"point": "ཚིག་འབྲུ་ གྲངས་ཁ་ ངེས་ཅན་ཅིག་གི་ ཐིག་ཁྲམ་ / རྐང་པ་ (ཤླཽ་ཀ) སྦེ་ བསྡེབས་པའི་ རྩོམ (༡) དཔེ་ ཡང་ན་ ཚིག་འབྲུ་ ༧ / ༩ གི་ ཚིགས་བཅད (༡)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; check carefully.", "Part b) is new: the real b) (how many names the 30 consonants have) could not be confirmed."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-l1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'L1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'L1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 1.0, 1 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'L1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'L1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁོ་གིས་སླབ་འོང་། ཟེར་མི་འདི་ དུས་ ......།', null, 'འོང་ (ནི་ འོང་ གེ) འདི་ མ་འོངས་པའི་ བྱ་ཚིག་གི་ ཚིག་གྲོགས་ ཨིན། (Grammar of Dzongkha p.88: བསྒྲུབ་འོང་ given with the future stem; p.333 the potential auxiliary འོང)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ད་ལྟ་བ་ཨིན།', false, 1), ('B', 'འདས་པ་ཨིན།', false, 2), ('C', 'སྐུལ་ཚིག་ཨིན།', false, 3), ('D', 'མ་འོངས་པ་ཨིན།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'K3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷག་བཅས་ཀྱི་ཕྲད་ སྟེ་ ཟེར་མི་འདི་ རྗེས་འཇུག ......།', null, 'ཏེ་ - ན་ ར་ ལ་ ས་ (ད་དྲག) གི་མཐའ་མར། དེ་ - ད་ གི་མཐའ་མར། སྟེ་ - ག་ ང་ བ་ མ་ འ་ དང་ མཐའ་མེད་ ལུ། (Grammar of Dzongkha p.272: ཏེ after ན ར ལ ས, དེ after ད, སྟེ elsewhere)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'K4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ད་བ་ས་ གསུམ་གྱི་མཐའ་མར་ འཐོབ་ཨིན།', false, 1), ('B', 'ད་ གི་མཐའ་མར་ འཐོབ་ཨིན།', false, 2), ('C', 'ག་ང་བ་མ་འ་དང་ མཐའ་མེད་ཀྱི་མཐའ་མར་ འཐོབ་ཨིན།', true, 3), ('D', 'ན་ར་ལ་ གསུམ་གྱི་མཐའ་མར་ འཐོབ་ཨིན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

a) རྗེས་འཇུག་ ན་ གི་མཐའ་མར་ འབྲེལ་སྒྲའི་ཕྲད་ གྱི་ འཇུག་པའི་དཔེར་བརྗོད་ ༢ བྲིས། (1 mark)', 'a) སློབ་དཔོན་གྱི་ དེབ། དགོན་གྱི་ ལྷ་ཁང་། (ན་ གི་མཐའ་མར་ གྱི: Grammar of Dzongkha p.103)', null, '[{"point": "ན་ ཡིག་མཐའ་ཅན་ ཚིག་ ༢ ལུ་ གྱི (རྒྱལ་ཁབ་ ... མིན་ / སློབ་དཔོན་གྱི་ དེབ། ཡུལ་ཁམས་ / དགོན་གྱི་ ལྷ་ཁང)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; c) (ཕྲད་རང་དབང་ཅན) especially needs a teacher''s check.", "Parts b) and e) are new: the real b) repeats the live 2020 paper and the real e) the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-v1', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

b) (New question) ཡོད་ དང་ འདུག་ གཉིས་ཀྱི་ དགག་ཚིག་ (མེད་པའི་ཚིག) བྲིས། (1 mark)', 'b) ཡོད་ - མེད། འདུག་ - མིན་འདུག (ཡང་ན་ མིན་ནུག)། (Grammar of Dzongkha p.123)', null, '[{"point": "ཡོད་ - མེད། འདུག་ - མིན་འདུག (མིན་ནུག)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; c) (ཕྲད་རང་དབང་ཅན) especially needs a teacher''s check.", "Parts b) and e) are new: the real b) repeats the live 2020 paper and the real e) the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-v1', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

c) ཕྲད་རང་དབང་ཅན་ ཟེར་སླབ་དགོ་པའི་ཁུངས་བྲིས། (1 mark)', 'c) ཕྲད་ ལ་ལུ་ (དཔེ། ནི། དང་། ལས།) འདི་ ཧེ་མའི་ ཡི་གུའི་ རྗེས་འཇུག་ ག་ཅི་ ཨིན་རུང་ ཡིག་གཟུགས་ མ་འགྱུར་བར་ དེ་སྦེ་ར་ འཇུགཔ་ལས་ རང་དབང་ཅན་ ཟེར་ སླབ་ཨིན། ཀྱི་ གྱི་ གི་ ཡང་ན་ ཏེ་ དེ་ སྟེ་ བཟུམ་ ཧེ་མའི་ རྗེས་འཇུག་ལུ་ བལྟ་སྟེ་ འགྱུར་མི་ཚུ་ གཞན་དབང་ཅན་ ཨིན། (Claude''s answer: check)', null, '[{"point": "ཡིག་མཐའ་ / རྗེས་འཇུག་ ག་ཅི་ཨིན་རུང་ ཕྲད་ཀྱི་ ཡིག་གཟུགས་ མ་འགྱུར་བར་ རང་དབང་གིས་ འཇུགཔ་ལས (དཔེ། ནི། དང་། ལས།) - གཞན་དབང་ཅན་ (ཀྱི་ གྱི་ གི) ལས་ ཁྱད་པར", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; c) (ཕྲད་རང་དབང་ཅན) especially needs a teacher''s check.", "Parts b) and e) are new: the real b) repeats the live 2020 paper and the real e) the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-v1', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

d) ཡང་འཇུག་ ས་འདི་ རྗེས་འཇུག་ ག་ཅིའི་མཐའ་མར་འཐོབ་སྨོ? (1 mark)', 'd) ཡང་འཇུག་ ས་ འདི་ རྗེས་འཇུག་ ག་ ང་ བ་ མ་ བཞི་གི་ མཐའ་མར་ འཐོབ་ཨིན། དཔེ། བསྒྲུབས། (ཡང་འཇུག་ ད་ (ད་དྲག) འདི་ ན་ ར་ ལ་ གི་མཐའ་མར།)', null, '[{"point": "ག་ ང་ བ་ མ་ བཞི་གི་ མཐའ་མར།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; c) (ཕྲད་རང་དབང་ཅན) especially needs a teacher''s check.", "Parts b) and e) are new: the real b) repeats the live 2020 paper and the real e) the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-v1', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་ དྲི་བ་ ༥ བཀོད་ཡོད་མི་ ག་རའི་ལན་བྲིས། (སྐུགས་ ༡x༥=༥)

e) (New question) རྗེས་འཇུག་གི་ཡི་གུ་ བཅུ་ ག་ཅི་ར་ཨིན་ན་ བྲིས། (1 mark)', 'e) རྗེས་འཇུག་ བཅུ་ - ག་ ང་ ད་ ན་ བ་ མ་ འ་ ར་ ལ་ ས།', null, '[{"point": "ག་ ང་ ད་ ན་ བ་ མ་ འ་ ར་ ལ་ ས། (༡༠ ཆ་ར་ ༡; ༦-༩ ལུ་ ½)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'verb-tenses'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Grammar answers are Claude''s best attempt; c) (ཕྲད་རང་དབང་ཅན) especially needs a teacher''s check.", "Parts b) and e) are new: the real b) repeats the live 2020 paper and the real e) the live 2023 paper."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-v1', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'V1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'V1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 0.5, 1 from me_q where key = 'V1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 0.5, 2 from me_q where key = 'V1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་འབྲི་རྩོམ་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ ཀ་ ཁ་ ག་ ང་ བཞི་བཀོད་ཡོད་མི་ ག་རའི་ལན་ བཀོད་རྒྱ་དང་འཁྲིལ་ཏེ་བྲིས།

༄ ཧེ་མར་ ང་བཅས་རའི་རྒྱལ་ཁབ་ནང་ལུ་ སློབ་གྲྭ་ཡང་ཉུང་སུ་ཅིག་ལས་མེད་པའི་ཁར་ ཆོས་ལྷབ་མིའི་ སློབ་ཕྲུག་ཡང་ ལེ་ཤ་མེད། ཕམ་ཚུ་གིས་ ཤེས་རིག་ཡོན་ཏན་གྱི་ ཕན་པ་སྒྲོམ་ཡོདཔ་ཡང་ མ་ཚོར་འབད་ སྡོད་པའི་སྐབས་ལུ་ སློབ་གྲྭའི་ནང་ སློབ་ཕྲུག་བཙུགས་ནི་དེ་ གཞུང་གིས་འབད་ བང་བཙོང་སྟེ་བཙུགསཔ་མ་གཏོགས་ ཕམ་ཚུ་གི་ཁ་ཐུག་ལས་ ཨུ་ཚུགས་དང་ དང་འདོད་ སྒྲོམ་མ་བསྐྱེད་པས། ཨ་ལོ་གི་ལོ་ཚད་ཡང་ མང་ཤོས་རང་ ལོ་ ༩ ལས་ ༡༤ ཚུན་གྱི་ ཨ་ལོ་ཚུ་ སློབ་གྲྭའི་ནང་འགོ་ཐོག་བཙུགསཔ་ཨིན་པས། དེ་བསྒང་རིག་རྩལ་ཡོད་རུང་ ལོ་ན་ཚོད་སྒྲོམ་ཐལ། ལ་ལོ་ཅིག་ཕམ་ཚུ་གིས་ ཤེས་རིག་གི་དགོས་མཁོ་ མ་ཤེསཔ་ལས་ གོ་སྐབས་དཀོན་དྲགས་འབད་ལུས་ནུག།

ཨིན་རུང་ དེ་བསྒང་ སློབ་གྲྭ་གྲངས་ཁ་ཆོདཔ་ཅིག་ལས་མེད་པའི་ཁར་ སློབ་ཁང་ནང་ཆོས་ལྷབ་མི་ ཨ་ལོའི་གྲངས་ཁ་ཡང་ཉུང་། ལོ་ཚད་ཡང་ ན་ཐན་ཁུག་ནི་འདི་གིས་ སློབ་དཔོན་ཚུ་ལས་ ཐོས་སྣང་གི་གོ་དོན་ ལེགས་ཤོམ་འབད་ དཔོག་ཚུགསཔ་ལས་ སློབ་རིམ་ ༢ པ་ ལས་ ༧ པ་ཚུན་ལྷབ་མི་དང་ མང་ཆེ་ཤོས་ སློབ་རིམ་ ༡༠ པ་ལས་བརྒལ་ཏེ་ ལྷབ་ནི་གི་གོ་སྐབས་མ་ཐོབ་རུང་ གཞུང་ལུ་ཞབས་ཏོག་ལེགས་ཤོམ་འབད་ ཞུ་ཚུགས་ཡོདཔ་མ་ཚད་ རང་གི་ལམ་ཡང་ཆོད་ཚུགས་ཏེ་ ཆེ་མཐོའི་གོ་གནས་འཆང་མི་ཡང་ ལེ་ཤ་ཐོན་ནུག། ཨིན་རུང་ མཐོ་རིམ་ཤེས་ཡོན་མཐར་འཁྱོལ་མི་ གྲངས་ཁ་ཆོདཔ་ཅིག་ལས་ མ་བྱུངམ་ཟེར་ཞུ་ནི།

ད་རེས་ནངས་པར་ གཞུང་ཞབས་ཀྱི་བཀའ་དྲིན་ལས་བརྟེན་ རྒྱལ་ཁབ་གོང་འཕེལ་གྱི་འགྱུར་བ་ སྒྲོམ་འབད་ར་ འགྱོ་ནི་འདི་གིས་ འབྲུག་རྒྱལ་ཁབ་ མཐའ་དབུས་མེད་པར་ ཤེས་རིག་སློབ་གྲྭ་ ཆེ་འབྲིང་ཆུང་གསུམ་ལས་ མཐོ་རིམ་སློབ་གྲྭ་ སློབ་སྦྱོང་སྤྱིལ་ཁང་ཚུན་ ཐདམ་ཐད་ཁ་རང་བཙུགས་ཏེ་ འབྲུག་གི་ན་གཞོན་ཚུ་ལུ་ ཤེས་རིག་གི་གོ་སྐབས་ སྒྲོམ་འབད་རང་ཐོབ་སྟེ་ཡོད། ཕམ་ཚུ་གིས་ཡང་ ཤེས་རིག་དེ་ མེད་ཐབས་མེདཔ་ཅིག་ཨིནམ་ཤེས་ཏེ་ གཞུང་གི་གོ་སྐབས་གནང་མི་དེ་ ལེགས་ཤོམ་འབད་ར་ ལེནམ་ཨིན་པས། གཞུང་ཞབས་ལས་ཨ་ལོ་ཚུ་ སློབ་གྲྭའི་ནང་ འགོ་ཐོག་བཙུགས་ནིའི་དོན་ལུ་ ཨ་ལོ་སྐྱེ་ལོ་ ༦ ལང་དགོ་པའི་ ལམ་ལུགས་ཚུ་ཡང་ མ་བཏུབ་བཏུབ་འབད་བཙམས་ཏེ་ཡོད།

ཨིན་རུང་ ཕམ་ཚུ་གིས་ ལམ་ལུགས་ལུ་ ཆ་གནས་མ་འབད་བར་ ལོ་ ༤ ལས་ར་ སློབ་གྲྭའི་ནང་བཙུགས་ནི་གི་དོན་ལུ་ ཕམ་ཚུ་གིས་ ཐབས་དང་གནས་སྐབས་ སྟོན་ནི་འདི་གིས་ ད་རེས་ནངས་པར་ ཤེས་རིག་གི་སྤུས་ཚད་ཆུང་པའི་ དཀའ་ངལ་ཐོན་མི་འདི་ གནད་དོན་གཅིག་ འདི་ལུ་བརྟེན་ཏེ་ཨིན་མས་ཟེར་མནོཝ་མས། དེ་ཡང་དཔེར་ན་ ཏ་ལུ་ཁུར་ཆ་བཀལ་ནི་དེ་ ཏ་གི་ཤུགས་དང་འཁྲིལ་ཏེ་བཀལ་དགོ། དེ་མེན་ ཏ་སྐྱེདཔ་ཆག་ནིའི་ཉེན་ཁ་ཡོད། དེ་བཟུམ་སྦེ་ ང་བཅས་ ཕམ་ཚུ་གིས་འབད་རུང་ ཨ་ལོའི་ལོ་ཚད་དང་ བསྟུན་ཏེ་ འགན་ཁག་བཀལ་ཤེས་དགོཔ་འདི་ ག་ནི་བ་ཁག་ཆེ་བས།

ཕམ་ལ་ལུ་ཅིག་གིས་ ཧེ་མ་ཁོང་ར་ ཤེས་ཡོན་སྦྱངས་པའི་སྐབས་ཀྱི་ ཤེས་ཚད་རྒྱུངམ་ཅིག་ལུ་མནོ་བསམ་བཏང་སྟེ་ དེ་བསྒང་གི་ལོ་ན་ཚོད་དང་ གནས་སྟངས་ཚུ་ལུ་ མནོ་བསམ་མ་བཏངཔ་ར་ དེ་འཕྲོ་ལས་ འཛོལ་བ་ཤེས་རིག་སྤུས་ཚད་ཉམས་པའི་རྒྱུ་ བཀལ་ནི་འདི་ ཐུགས་བསམ་ལེགས་ཤོམ་འབད་ར་ བཞེས་དགོཔ་འདུག་ཟེར་ཞུ་ནི།

(ཀ) ༡- ཧེ་མར་ རྒྱལ་ཁབ་ནང་ ཤེས་རིག་གི་གནས་སྟངས་དང་ ཕམ་ཚུ་གི་མནོ་ཐངས་ ག་དེ་སྦེ་སྡོད་ནུག་གོ? (སྐུགས་ 4)', 'ཧེ་མར་ རྒྱལ་ཁབ་ནང་ སློབ་གྲྭ་ ཉུང་སུ་ཅིག་ལས་ མེད་པའི་ཁར་ ཆོས་ལྷབ་མི་ སློབ་ཕྲུག་ཡང་ ལེ་ཤ་ མེད། ཨ་ལོ་ མང་ཤོས་ ལོ་ ༩ ལས་ ༡༤ ཚུན་ ལང་ཞིནམ་ལས་ སློབ་གྲྭ་ནང་ བཙུགསཔ་ཨིན། ཕམ་ཚུ་གིས་ ཤེས་རིག་གི་ ཕན་པ་ མ་ཚོརཝ་ལས་ ཨུ་ཚུགས་དང་ དང་འདོད་ མ་བསྐྱེད་པར་ གཞུང་གིས་ བང་བཙོང་སྟེ་ ཨ་ལོ་ཚུ་ སློབ་གྲྭ་ནང་ བཙུགས་དགོཔ་ཐོན་ནུག།', null, '[{"point": "གནས་སྟངས་ - སློབ་གྲྭ་ ཉུང་། སློབ་ཕྲུག་ ལེ་ཤ་མེད། ཨ་ལོ་ ལོ་ ༩-༡༤ ལུ་ སློབ་གྲྭ་ནང་ བཙུགས།", "marks": 2}, {"point": "ཕམ་ཚུ་གིས་ ཤེས་རིག་གི་ ཕན་པ་ མ་ཚོར། ཨུ་ཚུགས་དང་ དང་འདོད་ མེད། གཞུང་གིས་ བང་བཙོང་སྟེ་ བཙུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 1, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༢- ད་རེས་ནངས་པར་ གཞུང་ཞབས་ཀྱི་བཀའ་དྲིན་ལས་བརྟེན་ཏེ་ འགྱུར་བ་ག་དེ་འབད་ར་ འགྱོ་ནུག་གོ? (སྐུགས་ 4)', 'གཞུང་ཞབས་ཀྱི་ བཀའ་དྲིན་ལས་བརྟེན་ རྒྱལ་ཁབ་ མཐའ་དབུས་མེད་པར་ སློབ་གྲྭ་ ཆེ་འབྲིང་ཆུང་གསུམ་ལས་ མཐོ་རིམ་སློབ་གྲྭ་དང་ སློབ་སྦྱོང་སྤྱིལ་ཁང་ཚུན་ ཐདམ་ཐད་ཁར་ བཙུགས་ཏེ་ ན་གཞོན་ཚུ་ལུ་ ཤེས་རིག་གི་ གོ་སྐབས་ ལེ་ཤ་ ཐོབ་ཡོད། ཕམ་ཚུ་གིས་ཡང་ ཤེས་རིག་ མེད་ཐབས་མེདཔ་ཨིནམ་ ཤེས་ཏེ་ གོ་སྐབས་ ལེགས་ཤོམ་སྦེ་ ལེནམ་ཨིན། ཨ་ལོ་ སྐྱེ་ལོ་ ༦ ལངམ་ད་ སློབ་གྲྭ་ནང་ བཙུགས་པའི་ ལམ་ལུགས་ཡང་ བཙུགས་ཡོད།', null, '[{"point": "རྒྱལ་ཁབ་ མཐའ་དབུས་མེད་པར་ སློབ་གྲྭ་ ཆེ་འབྲིང་ཆུང་གསུམ་ལས་ མཐོ་རིམ་སློབ་གྲྭ་ སློབ་སྦྱོང་སྤྱིལ་ཁང་ཚུན་ ཐདམ་ཐད་ཁར་ བཙུགས།", "marks": 2}, {"point": "ན་གཞོན་ལུ་ ཤེས་རིག་གི་ གོ་སྐབས་ ལེ་ཤ་ ཐོབ། ཕམ་ཚུ་གིས་ ཤེས་རིག་ མེད་ཐབས་མེདཔ་ ཤེས། ལོ་ ༦ ལངམ་ད་ བཙུགས་པའི་ ལམ་ལུགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 2, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༣- ཨུ་ཚུགས། དགོས་མཁོ། འགོ་ཐོག། ཐོས་སྣང་། ཟེར་བའི་ ཚིག་ཚུ་གི་ གོ་དོན་བྲིས། (སྐུགས་ 4)', '༡) ཨུ་ཚུགས་ - ནན་ཤུགས་ / བརྩོན་ཤུགས (DDC p.1091 ''insistence, persistence'')། ༢) དགོས་མཁོ་ - དགོ་པའི་ ཅ་ཆས་ / དགོས་པ། ༣) འགོ་ཐོག་ - དང་པ་ / འགོ་དང་པ (DDC p.155 ''first, beginning'')། ༤) ཐོས་སྣང་ - རྣ་བ་ལུ་ ཐོས་མི་ (སློབ་དཔོན་གྱིས་ སླབ་མི་ ཉན་ཏེ་ ཐོས་མི)།', null, '[{"point": "ཨུ་ཚུགས་ - བཀོལ་ཤུགས་ / ནན་ཤུགས་ / བརྩོན་ཤུགས (DDC p.1091)", "marks": 1}, {"point": "དགོས་མཁོ་ - དགོཔ་ / དགོས་པ་", "marks": 1}, {"point": "འགོ་ཐོག་ - དང་པ་ / འགོ་དང་པ (DDC p.155)", "marks": 1}, {"point": "ཐོས་སྣང་ - རྣ་བ་ལུ་ ཐོས་མི་ / ཉན་མི་ (སློབ་དཔོན་གྱིས་ སླབ་མི)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 3, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༤- ཁྱོད་ཀྱིས་ ལོ་ན་ཚོད་ཀྱི་རྟོགས་གཞི་འདི་ལུ་ རྒྱབ་སྐྱོར་དང་ ཡང་ན་ རྒྱབ་འགལ་གྱི་བསམ་འཆར་ཅིག་བྲིས། (སྐུགས་ 4)', 'ང་གིས་ ལོ་ ༦ ལང་དགོ་པའི་ རྟོགས་གཞི་ལུ་ རྒྱབ་སྐྱོར་ འབདཝ་ཨིན། རྒྱུ་མཚན། ༡. ཨ་ལོ་ ལོ་ ༦ མ་ལང་པའི་ཧེ་མ་ སེམས་དང་ ལུས་ ཡར་རྒྱས་ མ་འགྱོཝ་ལས་ སློབ་དཔོན་གྱིས་ སླབ་མི་ གོ་བ་ ལེན་མ་ཚུགས། ༢. ཡིག་ཆ་ མ་གཟུགས་མ་ ཆུང་ཀུ་ལས་ ལཱ་ ལྕིཝ་ བཀལ་བ་ཅིན་ ཏ་ལུ་ ཁུར་ཆ་ ལྕིཝ་བཀལ་བ་བཟུམ་ ཨ་ལོ་ ཕམ་ཕམ་ འགྱོཝ་ཨིན། ༣. ལོ་ཚད་དང་ བསྟུན་ཏེ་ ལྷབ་པ་ཅིན་ ཤེས་རིག་གི་ སྤུས་ཚད་ ཡར་དྲག་འགྱོ། (Claude''s model: either view earns marks with reasons)', null, '[{"point": "ཕྱོགས་ ཅིག་ (རྒྱབ་སྐྱོར་ ཡང་ན་ རྒྱབ་འགལ) གསལ་སྟོན།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢-༣ (ཨ་ལོ་ ལོ་ ༦ མ་ལང་པ་ཅིན་ ལྷབ་ནི་ གོ་བ་ ཉུང། སེམས་ཀྱི་ ཡར་འཕེལ། ཏ་ལུ་ ཁུར་ཆའི་ དཔེ / ཡང་ན་ ཨ་ལོ་ ཕྱི་ཕྱི་ལས་ སྦྱོང་ན་ དུས་ཚོད་ ཆུད་ཟོས)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 4, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཀ) ༥- འབྲུག་རྒྱལ་ཁབ་འདི་ནང་ སྒེར་གྱི་སློབ་གྲྭ་བཙུགས་དགོཔ་འདི་ ཁག་ཆེཔ་འབད་ཚོརཔ་མས་ག? ག་ཅི་འབད? (སྐུགས་ 4)', 'སྒེར་གྱི་ སློབ་གྲྭ་ ཁག་ཆེཝ་ ཚོརཝ་ཨིན། རྒྱུ་མཚན། ༡. གཞུང་གི་ སློབ་གྲྭ་ནང་ ས་གོ་ མ་ལང་མི་ སློབ་ཕྲུག་ཚུ་ལུ་ ལྷབ་ནིའི་ གོ་སྐབས་ ཐོབ། ༢. སློབ་གྲྭ་ བར་ན་ འགྲན་བསྡུར་ ཡོདཔ་ལས་ ཤེས་རིག་གི་ སྤུས་ཚད་ ཡར་དྲག་འགྱོ། ༣. ལཱ་གཡོག་ཡང་ གསར་བཏོན་ འབདཝ་ཨིན། ཨིན་རུང་ རིན་གོང་ མཐོཝ་ལས་ གཞུང་གིས་ ལམ་ལུགས་དང་ སྤུས་ཚད་ བལྟ་རྟོག་ འབད་དགོ། (Claude''s model: either view with reasons earns marks)', null, '[{"point": "ཕྱོགས་ ཅིག་ གསལ་སྟོན།", "marks": 1}, {"point": "རྒྱུ་མཚན་ ༢-༣ (གཞུང་གི་ སློབ་གྲྭ་ནང་ ས་གོ་ མ་ལང་མི་ཚུ་ལུ་ གོ་སྐབས། འགྲན་བསྡུར་གྱིས་ སྤུས་ཚད། ལཱ་གཡོག་ - ཡང་ན་ - རིན་གོང་ མཐོ། དབུལ་ཕྱུག་ བར་ན་ མི་འདྲ་བ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 5, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.0, 2 from me_q where key = 'C5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 0.5, 3 from me_q where key = 'C5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ཁ) འོག་གི་དྲི་བ་རེ་རེ་ལུ་ ལན་བཞི་རེ་ཡོད་མི་ལས་ ལན་ངོ་མ་ ག་ཨིན་མི་དེ་ ལན་ཤོག་ནང་བྲིས། (སྐུགས་ ༡x༥=༥)
༡- གཞུང་གིས་བང་བཙོང་སྟེ་སློབ་གྲྭའི་ནང་བཙུགས་མི་འདི ......། ཀ སློབ་གྲྭ་ཉུང་ནི་འདི་གིས་ཨིན། ཁ ཆོས་ལྷབ་མི་ལེ་ཤ་མེད་ནི་འདི་གིས་ཨིན། ག ཨ་ལོ་ཚུ་ལོ་ན་ཚོད་སྒྲོམ་ཐལ་ནི་འདི་གིས་ཨིན། ང ཕམ་ཚུ་གིས་ ཤེས་རིག་དགོ་མཁོ་མ་ཤེས་ནི་འདི་གིས་ཨིན།
༢- ཧེ་མ་གི་སློབ་ཕྲུག་ཚུ་ ལོ་ན་ཚོད་ལེགས་ཤོམ་འབད་ ཁུག་ནི་འདི་གིས ......། ཀ སློབ་གྲྭ་ནང་འཛུལ་མི་ལེ་ཤ་ཐོན་ནུག། ཁ སློབ་རིམ་བཅུ་པ་ཚུན་ལྷབ་ཚུགས་ནུག། ག ཐོས་སྣང་གི་གོ་དོན་ ལེགས་ཤོམ་འབད་དཔོག་ཚུགས་ནུག། ང སྤུས་ཚད་ལྡན་པའི་ ཤེས་ཡོན་ཐོབ་ནུག།
༣- ད་རེས་ནངས་པའི་ ན་གཞོན་ཚུ་ ཤེས་རིག་གི་གོ་སྐབས་སྒྲོམ་ཐོབ་མི་འདི ......། ཀ གཞུང་གིས་ ཨུ་ཚུགས་བསྐྱེད་ནི་དེ་གིས་ཨིན། ཁ ན་གཞོན་ཁོང་རའི་ སྤྲོ་བ་ལུ་བརྟེན་ཏེ་ཨིན། ག གཞུང་གིས་ སློབ་གྲྭ་ཐདམ་ཐད་ཁར་བཙུགས་གནང་ནི་འདི་གིས་ཨིན། ང ལོ་ ༦ ལས་ར་ སློབ་གྲྭའི་ནང་བཙུགས་ནི་འདི་གིས་ཨིན།
༤- ཏ་གི་ཤུགས་དང་འཁྲིལ་ཏེ་ ཁུར་ཆ་བཀལ་དགོ་ཟེར་མི་དཔེ་འདི་གིས་ དོན ......། ཀ རྒྱལ་ཁབ་ཀྱི་འགྱུར་བ་དང་འཁྲིལ་ཏེ་ ལཱ་འབད་དགོ་ཟེར་སྟོནམ་ཨིན། ཁ ཤེས་རིག་སྤུས་ཚད་དང་འཁྲིལ་ཏེ་ ལཱ་འབད་དགོ་ཟེར་སྟོནམ་ཨིན། ག ཨ་ལོ་ཚུ་ ལོ་ ༦ ལངམ་ད་ སློབ་གྲྭ་ནང་བཙུགས་དགོ་ཟེར་སྟོནམ་ཨིན། ང ཏ་ཞན་ཁོག་ལུ་ ཁུར་ཆ་བཀལ་ནི་མི་འོང་ཟེར་སྟོནམ་ཨིན།
༥- འབྲི་རྩོམ་འདི་ནང་ ཤེས་རིག་སྤུས་ཚད་ཉམས་པའི་ རྒྱུ་མཚན་གཙོ་བོ ......། ཀ ཧེ་མར་ ཨ་ལོ་ཚུ་ སློབ་གྲྭ་ནང་མ་བཙུགས་ནི་དེ་གིས་ ཨིནམ་འབད་བཀོད་ནུག། ཁ ཕམ་ཚུ་གིས་ ཤེས་རིག་གི་དགོས་མཁོ་ ཧ་མ་གོ་ནི་དེ་གིས་ ཨིནམ་འབད་བཀོད་ནུག། ག ལོ་ན་མ་སྨིནམ་ལས་ སློབ་གྲྭ་ནང་བཙུགས་ནི་དེ་གིས་ ཨིནམ་འབད་བཀོད་ནུག། ང ལོ་ན་ཁུགཔ་ད་ སློབ་གྲྭ་ནང་ འཛུལ་ནི་དེ་གིས་ཨིནམ་འབད་བཀོད་ནུག། (སྐུགས་ 5)', '༡) ང  ༢) ག  ༣) ག  ༤) ག  ༥) ག', null, '[{"point": "༡) ང", "marks": 1}, {"point": "༢) ག", "marks": 1}, {"point": "༣) ག", "marks": 1}, {"point": "༤) ག", "marks": 1}, {"point": "༥) ག", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "MCQ keys are Claude''s: 1 ང (parents did not see the need, so the government had to enrol children by force), 4 ག (the horse-load example = enrol children at the right age, 6). A teacher should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 6, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ག) འོག་གི་མིང་ཚིག་གི་རྣམ་གྲངས་ གོང་གི་འབྲི་རྩོམ་ནང་ལས་ འཚོལ་ཏེ་འབྲི་ནི། (སྐུགས་ ༡x༥=༥)
༡- འགོ་དངཔ། ༢- སྤྲོ་བ། ༣- (New) གལ་ཆེ། ༤- ཉུང་དྲག། ༥- ནོར་འཁྲུལ། (སྐུགས་ 5)', '༡) འགོ་ཐོག (DDC p.155) ༢) དང་འདོད་ (DDC p.426; ཨུ་ཚུགས་ཡང་ ཆ་བཞག) ༣) ཁག་ཆེ (DDC p.65, p.106 གལ་ཆེ) ༤) དཀོན་དྲགས (DDC p.11 SYN ཉུང་དྲགས) ༥) འཛོལ་བ (DDC p.492 ནོར་འཁྲུལ ''mistake'') (Claude''s answers: check)', null, '[{"point": "༡) འགོ་ཐོག", "marks": 1}, {"point": "༢) དང་འདོད་ (ཡང་ན་ ཨུ་ཚུགས)", "marks": 1}, {"point": "༣) ཁག་ཆེ", "marks": 1}, {"point": "༤) དཀོན་དྲགས", "marks": 1}, {"point": "༥) འཛོལ་བ", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF.", "Word 3 is new: the real word མ་ཤེས has no clear synonym in the passage (the passage repeats མ་ཤེས itself)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 7, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '(ང) འོག་གི་མིང་ཚིག་ཚུ་གི་བརྗོད་ཚིག་བཟོ། འབྲི་རྩོམ་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། (སྐུགས་ ༡x༥=༥)
༡- ལམ་ཆོད། ༢- ལམ་ལུགས། ༣- ཐདམ་ཐད་ཁར། ༤- འགྱུར་བ། ༥- གོ་སྐབས། (སྐུགས་ 5)', '༡) ཁོ་གིས་ ཚོང་ལཱ་ འབད་དེ་ རང་གི་ ལམ་ ཆོད་ཚུགས་ཅི། ༢) ལམ་འགྲུལ་གྱི་ ལམ་ལུགས་ ག་ར་གིས་ བརྩི་དགོ། ༣) ཆརཔ་རྐྱབ་ཞིནམ་ལས་ ཐདམ་ཐད་ཁར་ མེ་ཏོག་ ཤར་ཡི། ༤) ལོ་ལེགས་ཀྱི་ ནང་ གནམ་གཤིས་ལུ་ འགྱུར་བ་ ཐོན་ཡི། ༥) ང་ལུ་ ཕྱི་རྒྱལ་ལུ་ ལྷབ་ནིའི་ གོ་སྐབས་ ཐོབ་ཅི། (Claude''s examples: any correct sentence earns the mark)', null, '[{"point": "༡) ལམ་ཆོད་ - རྗོད་ཚིག་ ཅོག་འཐདཔ་ (འབྲི་རྩོམ་ལས་ མ་བཤུས)", "marks": 1}, {"point": "༢) ལམ་ལུགས།", "marks": 1}, {"point": "༣) ཐདམ་ཐད་ཁར།", "marks": 1}, {"point": "༤) འགྱུར་བ།", "marks": 1}, {"point": "༥) གོ་སྐབས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-bed-1-bedgen2012-cp', 8, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'C8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 2.5, 1 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 1.5, 2 from me_q where key = 'C8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 1.0, 3 from me_q where key = 'C8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ དབྱིན་སྐད་ནང་བཀོད་ཡོད་མི་འདི་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད། སྐད་སྒྱུར་འདི་ དོན་སྒྱུར་དང་ ཚིག་སྒྱུར་ སྦྱོར་བ་ཚུ་ལུ་བལྟ་སྟེ་ དབྱེ་ཞིབ་འབད་ནི་ཨིན། (སྐུགས་ ༡༥)

The aim of the school is not only to impart knowledge and promote academic excellence, but also to develop the personality and character of the students. The school also aims to inculcate qualities of honesty, loyalty, responsibility, and above all sincerity and obedience in students and to prepare them as ideal citizens of the country.

All students are, therefore, expected to follow the rules and regulations laid down by the school and conduct themselves in a disciplined manner. Failure to abide by the school rules will be dealt according to the school''s rule on offences and sanctions.', 'ལན་གྱི་དཔེ།
སློབ་གྲྭའི་ དམིགས་ཡུལ་འདི་ ཤེས་ཡོན་ སྤེལ་ནི་དང་ ལྷབ་སྦྱང་ནང་ ཁྱད་འཕགས་ ཡར་དྲག་ གཏང་ནི་ རྐྱངམ་ཅིག་ མེན་པར་ སློབ་ཕྲུག་ཚུ་གི་ རང་བཞིན་དང་ ཀུན་སྤྱོད་ ཡར་རྒྱས་ གཏང་ནི་ཨིན། སློབ་གྲྭ་འདི་གིས་ སློབ་ཕྲུག་ཚུ་ལུ་ དྲང་བདེན་ ལྷག་བསམ་ འགན་ཁུར་ དེ་ལས་ ཁྱད་པར་དུ་ ཡིད་དཀར་དང་ བཀའ་ཉན་གྱི་ ཡོན་ཏན་ཚུ་ བསླབ་སྟེ་ རྒྱལ་ཁབ་ཀྱི་ མི་སེར་ དཔེ་སྟོན་ཅན་ཅིག་ བཟོ་ནི་ཡང་ དམིགས་ཡུལ་ཨིན།
དེ་འབདཝ་ལས་ སློབ་ཕྲུག་ག་ར་གིས་ སློབ་གྲྭས་ བཟོ་མི་ སྒྲིག་གཞི་དང་ ལམ་ལུགས་ཚུ་ བརྩི་སྟེ་ སྒྲིག་ལམ་ཅན་གྱི་ སྤྱོད་ལམ་ བཟང་པོ་ འཆང་དགོ། སློབ་གྲྭའི་ སྒྲིག་གཞི་ མ་བརྩི་མི་ཚུ་ སློབ་གྲྭའི་ ཉེས་པ་དང་ ཉེས་ཆད་ཀྱི་ སྒྲིག་གཞི་ལྟར་ ཐག་བཅད་འོང་།', null, '[{"point": "ཤེས་ཡོན་ སྤེལ་ནི་དང་ ལྷབ་སྦྱང་ ཁྱད་འཕགས་ ཡར་དྲག་ རྐྱངམ་ཅིག་ མེན་པར་ སློབ་ཕྲུག་གི་ རང་བཞིན་དང་ ཀུན་སྤྱོད་ ཡར་རྒྱས།", "marks": 4}, {"point": "དྲང་བདེན་ (honesty) དམ་ཚིག་ / ལྷག་བསམ་ (loyalty) འགན་ཁུར་ ཁྱད་པར་དུ་ ཡིད་དཀར་ (sincerity) དང་ བཀའ་ཉན་ (obedience) གྱི་ ཡོན་ཏན་ བསླབ་ནི། རྒྱལ་ཁབ་ཀྱི་ མི་སེར་ དཔེ་སྟོན་ བཟོ་ནི།", "marks": 5}, {"point": "སློབ་གྲྭའི་ སྒྲིག་གཞི་ ལག་ལེན་ བརྩི་ནི་ དང་ སྒྲིག་ལམ་ཅན་གྱི་ སྤྱོད་ལམ།", "marks": 3}, {"point": "སྒྲིག་གཞི་ མ་བརྩི་བ་ཅིན་ ཉེས་པ་དང་ ཉེས་ཆད་ཀྱི་ སྒྲིག་གཞི་ལྟར་ ཐག་བཅད། (ཚིག་སྦྱོར་དང་ ཡིག་སྡེབ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing.", "The RCSC PDF has no usable text layer: the text was typed from the page images. Compare it with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 B.Ed. Graduates Examination, Paper II (now Paper I) - Dzongkha for General B.Ed Graduates", "year": 2012, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (བརྗོད་དོན།)', 'Relevant answer, ideas well developed, reasons and examples.', 8.5, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (ཚིག་སྦྱོར།)', 'Apt words, expressions, spelling and grammar.', 4.5, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Punctuation, sentence and paragraph breaks.', 2.0, 3 from me_q where key = 'T1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་ རྗོད་ཚིག་ནང་ ས་སྟོང་ (______) ནང་ ཚུད་མི་ ཚིག་ ཅོག་འཐདཔ་འདི། (དྲི་བ་ ༡) ཁྱོད་ ག་ཏེ་ འགྱོ་ནི་ཨིན་ ______?', null, 'ཨིན་ ཡོད་པའི་ དྲི་བ་ནང་ དྲི་བའི་ཕྲད་ ན་ (ཨིན་ན?) བཙུགསཔ་ཨིན། (Grammar of Dzongkha p.110: in questions with ཨིན the interrogative particle ན is suffixed)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ན', true, 1), ('B', 'པས', false, 2), ('C', 'མས', false, 3), ('D', 'ཡི', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་ རྗོད་ཚིག་ནང་ ས་སྟོང་ (______) ནང་ ཚུད་མི་ ཚིག་ ཅོག་འཐདཔ་འདི། (དྲི་བ་ ༢) ཁོ་ སློབ་དཔོན་ ______། (He is not a teacher.)', null, 'ཨིན་ གི་ དགག་ཚིག་ མེན་ (མིན) ཨིན། ཡོད་ གི་ དགག་ཚིག་ མེད་ དང་ འདུག་ གི་ དགག་ཚིག་ མིན་འདུག་ ཨིན། (Grammar of Dzongkha p.112, p.123)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མ་ཨིན', false, 1), ('B', 'མེན', true, 2), ('C', 'མེད', false, 3), ('D', 'མིན་འདུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(New question) འོག་གི་ རྗོད་ཚིག་ནང་ ས་སྟོང་ (______) ནང་ ཚུད་མི་ ཚིག་ ཅོག་འཐདཔ་འདི། (དྲི་བ་ ༣) ཁྱིམ་ ______ ཨ་ལོ་ ཡོད།', null, 'ས་གནས་ (ག་ཏེ) སྟོན་པའི་ ཕྲད་ ནང་ ཨིན་ - ཁྱིམ་ནང་ ''in the house''། ལས་ - འབྱུང་ཁུངས་ (''from'')། (Grammar of Dzongkha p.103-104: locative ནང, ablative ལས)', '[]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'grammar-mcq'), (select id from public.exam_papers where code = 'me-bed-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha answer key and model answers written by Claude: a fluent Dzongkha teacher MUST check them before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME B.Ed. Paper I (General Graduates, Dzongkha): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'bed-general-graduates'), null, null)
  returning id
)
insert into me_q select 'K5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནང', true, 1), ('B', 'དང', false, 2), ('C', 'ལས', false, 3), ('D', 'གིས', false, 4)) as v(label, body, ok, pos) where me_q.key = 'K5';
commit;

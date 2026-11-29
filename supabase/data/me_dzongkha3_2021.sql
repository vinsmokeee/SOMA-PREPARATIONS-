-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'abhidharmako-a', 'Abhidharmakośa' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'bodhicary-vat-ra', 'Bodhicaryāvatāra' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'history-of-the-dharma', 'History of the Dharma' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'letter-to-a-friend', 'Letter to a Friend' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'madhyamak-vat-ra', 'Madhyamakāvatāra' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'poetics', 'Poetics' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ སྤྱོད་འཇུག་ལེའུ་གཉིས་པ་ལས། བྱང་ཆུབ་སྙིང་པོར་མཆིས་ཀྱི་བར། །སངས་རྒྱས་རྣམས་ལ་སྐྱབས་སུ་མཆི། །ཆོས་དང་བྱང་ཆུབ་སེམས་དཔའ་ཡི། །ཚོགས་ལའང་དེ་བཞིན་སྐྱབས་སུ་མཆི། །ཞེས་པའི་གཞུང་ལས་འཕོས་ཏེ་སྐྱབས་འགྲོའི་ངོ་བོ་དང་། རྒྱུ། དབྱེ་བ། ཕན་ཡོན་བཅས་སོ་སོར་ཁོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
གཞུང་དོན: བྱང་ཆུབ་ཀྱི་ སྙིང་པོ་ ཐོབ་ཚུན་ཚོད་ སངས་རྒྱས་ ཆོས་ བྱང་ཆུབ་སེམས་དཔའི་ ཚོགས་ ལ་ སྐྱབས་སུ་ མཆི་ ཟེར་ ཐེག་ཆེན་གྱི་ སྐྱབས་འགྲོ་ ཨིན།
༡. ངོ་བོ: དཀོན་མཆོག་གསུམ་ ལ་ བསླུ་བ་མེད་པའི་ སྐྱབས་ ཡིན་པར་ ཡིད་ཆེས་ཏེ་ རེ་ལྟོས་ཀྱི་ བློ་ཁ་ ཕྱོགས་པ།
༢. རྒྱུ: འཁོར་བ་ དང་ ངན་སོང་གི་ སྡུག་བསྔལ་ ལ་ འཇིགས་པ། དཀོན་མཆོག་ ལ་ སྐྱོབ་ནུས་ ཡོད་པར་ ཡིད་ཆེས་པའི་ དད་པ། ཐེག་ཆེན་ ལུ་ སེམས་ཅན་ ཀུན་ ལ་ སྙིང་རྗེ།
༣. དབྱེ་བ: ཐེག་པ་ ཆེ་ཆུང་ གི་ སྐྱབས་འགྲོ། རྒྱུའི་ སྐྱབས་འགྲོ་ (གཞན་རྒྱུད་ཀྱི་ དཀོན་མཆོག) དང་ འབྲས་བུའི་ སྐྱབས་འགྲོ་ (རང་ཉིད་ དཀོན་མཆོག་ ཐོབ་པར་ འདོད)། ཡུལ་ སངས་རྒྱས་ ཆོས་ དགེ་འདུན་ གསུམ།
༤. ཕན་ཡོན: ནང་པ་ སངས་རྒྱས་པར་ འཇུག སྡོམ་པ་ ཐམས་ཅད་ཀྱི་ རྟེན་ དུ་ འགྱུར། སྔོན་ བསགས་ སྡིག་སྒྲིབ་ ཟད། མི་དང་ མི་མ་ཡིན་ གྱིས་ གནོད་མི་ཚུགས། ངན་སོང་ ལུ་ མི་ལྟུང་། བསོད་ནམས་ ཆེན་པོ་ འཕེལ། མཐར་ སངས་རྒྱས་ མྱུར་དུ་ ཐོབ།', null, '[{"point": "སྐྱབས་འགྲོའི་ ངོ་བོ་: དཀོན་མཆོག་གསུམ་ ལ་ སྐྱབས་ ཡིན་པར་ ཡིད་ཆེས་ཏེ་ བློ་ཁ་ཕྱོགས་ཤིང་ ཁས་ལེན་པ།", "marks": 2}, {"point": "རྒྱུ་: འཇིགས་པ་ (འཁོར་བ་ དང་ ངན་སོང) དད་པ་ (དཀོན་མཆོག་ལ་ སྐྱོབ་ནུས་ ཡིད་ཆེས) སྙིང་རྗེ་ (ཐེག་ཆེན)", "marks": 3}, {"point": "དབྱེ་བ་: ཐེག་དམན་ དང་ ཐེག་ཆེན་གྱི་ སྐྱབས་འགྲོ། རྒྱུའི་ དང་ འབྲས་བུའི་ སྐྱབས་འགྲོ། (སངས་རྒྱས་ ཆོས་ དགེ་འདུན)", "marks": 2}, {"point": "ཕན་ཡོན་: ནང་པར་ འཇུག སྡོམ་པ་ཀུན་གྱི་ རྟེན། སྡིག་སྒྲིབ་ ཟད། མི་མ་ཡིན་ གྱིས་ མི་ཚུགས། ངན་སོང་ མི་ལྟུང་། སངས་རྒྱས་ མྱུར་དུ་ ཐོབ་ སོགས", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ མགོན་པོ་ཀླུ་སྒྲུབ་ཀྱིས། སྐྱེས་བུ་གང་ལ་ཡོན་ཏན་གཞན་ཀུན་ཚང་ན་ཡང་ཤེས་རབ་དང་ཚུལ་ཁྲིམས་གཉིས་དང་བྲལ་ན་དེ་ལ་བརྩི་འཇོག་ཇི་ལྟར་བྱ་དགོས་པ་དང་། གལ་ཏེ་ཡོན་ཏན་དེ་གཉིས་དང་ལྡན་པ་ཞིག་ཡིན་ན་དེ་ལ་ཇི་ལྟར་བྱ་དགོས་ཞེས་གསུངས་འདུག། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
བཤེས་སྤྲིངས་ནང་ མགོན་པོ་ ཀླུ་སྒྲུབ་ཀྱིས་ - སྐྱེས་བུ་ ཅིག་ལུ་ རིགས་ གཟུགས་ ནོར་ སོགས་ ཡོན་ཏན་ གཞན་ ཀུན་ ཚང་རུང་ ཤེས་རབ་ དང་ ཚུལ་ཁྲིམས་ གཉིས་ དང་ བྲལ་ན་ དེ་ལུ་ བརྩི་མཐོང་ མི་འབད། ཤེས་རབ་ དང་ ཚུལ་ཁྲིམས་ གཉིས་ ལྡན་ན་ ཡོན་ཏན་ གཞན་ མེད་རུང་ དེ་ལུ་ མཆོད་ཅིང་ བརྩི་བཀུར་ འབད་དགོ་ ཟེར་ གསུངས་ཡོད།
རྒྱུ་མཚན: ཚུལ་ཁྲིམས་ ནི་ ཡོན་ཏན་ ཐམས་ཅད་ཀྱི་ གཞི་ (ས་གཞི་ བཟུམ) དང་ བདེ་འགྲོ་ དང་ ཐར་པའི་ རྟེན། ཤེས་རབ་ ནི་ བླང་དོར་ ཤེས་ཏེ་ ཐར་པ་ སྒྲུབ་བྱེད་ ཨིན། འདི་ གཉིས་ མེད་པའི་ ཡོན་ཏན་ ཚུ་ ཚེ་འདིའི་ རྒྱན་ ཙམ་ ཨིན།', null, '[{"point": "ཤེས་རབ་ དང་ ཚུལ་ཁྲིམས་ གཉིས་ མེད་ན་ ཡོན་ཏན་ གཞན་ ཚང་ཡང་ བརྩི་བཀུར་ མི་བྱ (ཚུལ་ཁྲིམས་ དང་ ཤེས་རབ་ ལྡན་ན་ ཡོན་ཏན་ གཞན་ མེད་ཀྱང་ མཆོད་འོས་) - བཤེས་སྤྲིངས་ ཚིག་ ཇི་བཞིན", "marks": 6}, {"point": "རྒྱུ་མཚན་ དང་ དཔེ་ (ཚུལ་ཁྲིམས་ - བདེ་འགྲོ་ ཐར་པའི་ རྟེན། ཤེས་རབ་ - ཐར་པ་ སྒྲུབ་བྱེད)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ བཤེས་སྤྲིང་ལས་གསུངས་པའི་བསྟེན་དུ་རུང་བའི་ཆུང་མ་བཞི་གང་དང་གང་ཡིན། རེ་རེ་བཞིན་དཔེ་དང་སྦྱར་ནས་ངོས་འཛིན་གྱིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
བཤེས་སྤྲིངས་ལས་ བསྟེན་དུ་ རུང་བའི་ ཆུང་མ་ བཞི:
༡. སྲིང་མོ་ ལྟ་བུ - སྲིང་མོས་ མིང་པོ་ ལ་ བཟུམ་ མཐུན་ཞིང་ འཇམ་པ། ༢. གྲོགས་མོ་ ལྟ་བུ - ཆ་རོགས་ བཟུམ་ སེམས་ མཐུན་ཞིང་ དགའ་སྡུག་ མཉམ་ མྱོང་བ། ༣. མ་ ལྟ་བུ - མས་ བུ་ ལ་ བཟུམ་ ཕན་སེམས་ དང་ བརྩེ་བས་ བདག་ ལ་ ཕན་པ་ སྒྲུབ་པ། ༤. བྲན་མོ་ ལྟ་བུ - བྲན་མོ་ བཟུམ་ གུས་ཤིང་ ཉན་པ།
(བསྟེན་མི་རུང་བ་ ནི་ - དགྲ་ཅན་ ཆོམ་རྐུན་ ཇོ་མོ་ ལྟ་བུ་ ཚུ་)', null, '[{"point": "བསྟེན་རུང་བའི་ ཆུང་མ་ བཞི་ ངོས་འཛིན་: སྲིང་མོ་ ལྟ་བུ། གྲོགས་མོ་ ལྟ་བུ། མ་ ལྟ་བུ། བྲན་མོ་ ལྟ་བུ། (བསྟེན་མི་རུང་བ་ - གནོད་བྱེད་ དང་མཚུངས་པ། ཇོ་མོ་ ལྟ་བུ། ཆོམ་རྐུན་ ལྟ་བུ)", "marks": 4}, {"point": "རེ་རེ་ བཞིན་ དཔེ་ དང་ སྦྱར་བའི་ ངོ་སྤྲོད་ (མཐུན་འཇམ་ བརྩེ་བ་ ཕན་སེམས་ གུས་པ)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དཔེ་རྒྱན་དང་གཟུགས་རྒྱན་གཉིས་ཀྱི་ཁྱད་པར་གསལ་པོར་བཀོད་ནས། རྒྱན་དེ་གཉིས་རེ་རེ་ལ་དབྱེ་བ་ག་ཚོད་རེ་ཡོད་རྐང་གྲངས་མ་བྲིས་བར་ཁ་གྲངས་ཙམ་ཞིག་སྨོས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ཁྱད་པར: དཔེ་རྒྱན་ ནི་ དཔེ་ དང་ དཔེ་ཅན་ སོ་སོར་ བཞག་སྟེ་ བཞིན་ ལྟར་ འདྲ་ སོགས་ཀྱི་ སྒྲ་གིས་ མཚུངས་པ་ སྟོན་པ། གཟུགས་རྒྱན་ ནི་ དཔེ་ དང་ དཔེ་ཅན་ ཁྱད་པར་ མེད་པར་ དཔེ་ཅན་ དེ་ དཔེ་ ཉིད་དུ་ བཀོད་པ (དཔེ - ཞལ་ ཟླ་བ་ བཞིན་ ཟེར་ན་ དཔེ། ཞལ་གྱི་ ཟླ་བ་ ཟེར་ན་ གཟུགས་ཅན)།
༢. ཁ་གྲངས: དཔེ་རྒྱན་ ལ་ དབྱེ་བ་ སོ་གཉིས་ དང་ གཟུགས་ཅན་ ལ་ ཉི་ཤུ་ ཡོད། (ལོ་པོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ)', null, '[{"point": "དཔེ་རྒྱན་ དང་ གཟུགས་རྒྱན་ གྱི་ ཁྱད་པར་: དཔེ་རྒྱན་ - དཔེ་ དང་ དཔེ་ཅན་ ཐ་དད་དུ་ བཞག་སྟེ་ ཆོས་ མཚུངས་པ་ བརྗོད་པ། གཟུགས་རྒྱན་ - དཔེ་ དང་ དཔེ་ཅན་ ཐ་དད་མེད་པར་ གཅིག་ཏུ་ བརྗོད་པ།", "marks": 5}, {"point": "དབྱེ་བ་ ཁ་གྲངས་: དཔེ་རྒྱན་ ལ་ སོ་གཉིས། གཟུགས་རྒྱན་ ལ་ ཉི་ཤུ། (ལོ་པོན་གྱིས་ ངེས་གཏན)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ རྒྱུའི་དཔེ་དང་རྒྱུའི་གཟུགས་ཅན་གཉིས་ཀྱི་ཁྱད་པར་དང་། རྒྱུའི་གཟུགས་ཅན་གྱི་དཔེར་བརྗོད་སྙན་པོ་ཞིག་རྩོམས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ཁྱད་པར: རྒྱུའི་ དཔེ་ ནི་ རྒྱུ་མཚན་ ཅིག་ བཀོད་དེ་ དཔེ་ཅན་ དཔེ་ དང་ ''འདྲ་'' ཟེར་ བརྗོད་པ། རྒྱུའི་ གཟུགས་ཅན་ ནི་ རྒྱུ་མཚན་ བཀོད་དེ་ དཔེ་ཅན་ དེ་ དཔེ་ ''ཉིད་'' ཡིན་པར་ བསྒྲུབ་པ།
༢. དཔེར་བརྗོད (དཔེ): མུན་པ་ སེལ་ཞིང་ མཛེས་པའི་ འོད་ འཕྲོ་ ཕྱིར། །རྗེ་བཙུན་ བླ་མའི་ ཞལ་ ནི་ ཟླ་བ་ ཉིད། །ཞི་བའི་ བདུད་རྩིས་ ཡིད་ལ་ བསིལ་བ་ ཕྱིར། །ཐུགས་རྗེའི་ གསུང་ ནི་ ཆུ་བོ་ དྭངས་མ་ ཡིན།།', null, '[{"point": "རྒྱུའི་ དཔེ་ དང་ རྒྱུའི་ གཟུགས་ཅན་ གྱི་ ཁྱད་པར་: རྒྱུའི་ དཔེ་ - རྒྱུ་ མཚུངས་པའི་ སྒོ་ནས་ དཔེ་ དང་ དཔེ་ཅན་ ཐ་དད་དུ་ འདྲ་བར་ བརྗོད། རྒྱུའི་ གཟུགས་ཅན་ - རྒྱུ་ བཀོད་དེ་ དཔེ་ཅན་ དེ་ དཔེ་ ཉིད་དུ་ བསྒྲུབ།", "marks": 5}, {"point": "རྒྱུའི་ གཟུགས་ཅན་ གྱི་ དཔེར་བརྗོད་ སྙན་པོ་ ཅིག", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ འོག་གི་སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་པོ་རང་བཞིན་བརྗོད་པའི་རྒྱན་བཞི་ལས་རྒྱན་གང་གི་དཔེར་བརྗོད་ཡིན་པར་ངོས་འཛིན་བྱས་ནས། བྱ་བ་རང་བཞིན་བརྗོད་པའི་རྒྱན་གྱི་སྒོ་ནས་ཁྱོད་རང་གི་སློབ་དཔོན་ལ་ཡིད་འཕྲོག་པའི་དཔེར་བརྗོད་ཤོ་ལོ་ཀ་གཅིག་ཡང་རྩོམས།
སྙན་རྩོམ་ཤོ་ལོ་ཀ་དང་པོ། བརྩོན་པའི་དབང་གིས་བྱང་ཆུབ་མཆོག་རབ་བརྙེས། །སྨོན་ལམ་དབང་གིས་རྩོད་ལྡན་འགྲོ་ལ་གཟིགས། །ཐུགས་རྗེའི་དབང་གིས་ལེགས་པའི་ལམ་སྟོན་པ། །མཉམ་མེད་ཤཱཀྱ་རྒྱལ་པོ་ཕྱག་གི་གནས།།
སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་པ། རྣམ་གསུམ་ངུར་སྨྲིག་གོས་ཀྱིས་རབ་མཛེས་ཤིང༌། །ཕྱག་ན་འཆི་མེད་ཚེ་ཡི་བུམ་པ་འཛིན། །ཞལ་རྒྱུན་ཐུགས་ཀར་འཁྱིལ་བའི་ངོ་མཚར་ཅན། །མཐུ་ཆེན་ཆོས་ཀྱི་རྒྱལ་པོར་ཕྱག་བགྱིའོ།། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ཤོ་ལོ་ཀ་ དང་པོ - སངས་རྒྱས་ཀྱི་ བརྩོན་འགྲུས་ སྨོན་ལམ་ ཐུགས་རྗེའི་ ཡོན་ཏན་ བརྗོད་པས་ ཡོན་ཏན་ རང་བཞིན་བརྗོད་པ། ཤོ་ལོ་ཀ་ གཉིས་པ - ངུར་སྨྲིག་ གོས་ དང་ ཚེ་བུམ་ ལ་སོགས་ སྐུ་ཆས་ (རྫས) བརྗོད་པས་ རྫས་ རང་བཞིན་བརྗོད་པ། (ལོ་པོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ)
༢. བྱ་བ་ རང་བཞིན་བརྗོད་པ (དཔེ): སྣང་བ་ ཤར་བའི་ སྔ་དྲོ་ སློབ་ཁང་ ནང་། །དཔེ་ཆ་ ཁ་ཕྱེ་ ཞལ་ནས་ གསུང་ཡང་ ཡང་། །ཕྱག་གིས་ བྱང་བུར་ ཡི་གེ་ མཛེས་པར་ འབྲི། །སློབ་དཔོན་ ཁྱོད་ ཀྱི་ མཛད་པས་ ཡིད་ འཕྲོག་ འདུག།', null, '[{"point": "ཤོ་ལོ་ཀ་ གཉིས་ ངོས་འཛིན་ - དང་པོ་ (བརྩོན་པ་ སྨོན་ལམ་ ཐུགས་རྗེའི་ དབང་གིས) - ཡོན་ཏན་ (ཡང་ན་ བྱ་བ) རང་བཞིན་བརྗོད་པ། གཉིས་པ་ (ངུར་སྨྲིག་ གོས་ བུམ་པ་ ཞལ་རྒྱུན) - རྫས་ (ཡང་ན་ རིགས) རང་བཞིན་བརྗོད་པ། (ལོ་པོན་གྱིས་ ངེས་གཏན)", "marks": 4}, {"point": "བྱ་བ་ རང་བཞིན་བརྗོད་པའི་ སྒོ་ནས་ སློབ་དཔོན་ ལ་ ཡིད་འཕྲོག་པའི་ ཤོ་ལོ་ཀ་ ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ རྒྱན་དེ་དང་དེ་ཞེས་ངོས་འཛིན་མ་བྱས་པར་སྤྱིར་བཏང་སྙན་ངག་རིག་པའི་འགྲོ་ལུགས་དང་རིག་རྩལ་གྱི་སྒོ་ནས་སྣང་བ་གང་ཤར་གྱི་ཚུལ་དུ། རིམས་ནད་ཀོ་ཝིཌ་-༡༩ཡིས་འཛམ་གླིང་ཡོངས་ལ་གནོད་རྐྱེན་ཆེན་པོ་བྱུང་ལུགས་ཀྱི་སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་དང་། འབྲུག་རྒྱལ་ཁབ་ནང་མི་དབང་མངའ་བདག་རྒྱལ་པོ་མཆོག་གིས་རིམས་ནད་དེ་ལས་སྐྱོབ་བྱེད་ཀྱི་མཛད་འཕྲིན་སྐྱོང་ཚུལ་རྣམསབཀོད་པའི་སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་བཅས་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རིམས་ནད་ ཀོ་ཝིཌ་ ཞེས་ པའི་ ནད་ ཀྱི་ དམག །འཛམ་གླིང་ ཡོངས་ལ་ ཐོག་བབས་ དྲག་པོར་ ཁྱབ། །སྲོག་ ཆགས་ བྱེ་བ་ འཆི་བདག་ ཁར་ སོང་ ཞིང་། །ཕྱུག་ཕོངས་ ཀུན་ ལ་ སྐྱོ་བའི་ མུན་པ་ བསྒྲགས།
ཚོང་ ཁྲོམ་ སྟོང་ ཞིང་ ལམ་ ལ་ འགྲོ་བ་ ཆད། །ཕ་མ་ བུ་ཕྲུག་ ཕན་ཚུན་ འཕྲད་ མ་ ཚུགས། །སྡུག་བསྔལ་ མཚོ་ ཆེན་ ནང་ དུ་ འགྲོ་བ་ བྱིང་།
ཐུགས་རྗེའི་ མངའ་བདག་ མི་དབང་ རྒྱལ་པོ་ ཡིས། །ས་མཐའི་ རི་ལ་ ཞབས་ཀྱིས་ ཡང་ཡང་ བཅགས། །ཀི་དུའི་ སྦྱིན་པས་ མི་སེར་ ཀུན་ ལ་ སྐྱོབ། །རྒྱལ་ཁབ་ བདེ་བའི་ དཔལ་ དུ་ མཛད་པ་ བསྐྱངས།
ད་སུ་ པ་ དང་ སྨན་པའི་ ཚོགས་ ཀུན་ གྱིས། །ཉིན་མཚན་ མེད་པར་ མི་དམངས་ སྲུང་བའི་ ལཱ། །རྒྱལ་པོའི་ བཀའ་ དྲིན་ ཡིད་ ལ་ མ་ བརྗེད་ དོ།།', null, '[{"point": "ཀོ་ཝིཌ་-༡༩ གིས་ འཛམ་གླིང་ལུ་ གནོད་རྐྱེན་ བྱུང་ལུགས་ ཤོ་ལོ་ཀ་ གཉིས", "marks": 4}, {"point": "མི་དབང་མངའ་བདག་ རིན་པོ་ཆེས་ རིམས་ནད་ ལས་ སྐྱོབ་པའི་ མཛད་འཕྲིན་ ཤོ་ལོ་ཀ་ གཉིས (ཁྱད་པར་དུ་ ས་མཐའི་ ཞབས་ཏོག། འགྲོ་སྐྱོད། ཀི་དུ། རྒྱལ་ཡོངས་ ཞི་གཡོག་ དང་ ད་སུ་པ)", "marks": 4}, {"point": "ཚིགས་བཅད་ ཀྱི་ ཚད་ དང་ སྙན་ཞིང་ འཇེབས་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Model verses are only an example; any well-formed original shlokas on the topic earn marks - a lopen must judge."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ དབུ་མ་འཇུག་པའི་བསྟན་བཅོས་ཀྱི་མཚན་ནི། བོད་སྐད་དུ། དབུ་མ་ལ་འཇུག་པ་ཞེས་བྱ་བ། །འདི་ནི་རྒྱ་གར་ལེགས་སྦྱར་གྱི་སྐད་དུ་ཇི་ལྟར་ཡིན? དེ་བཞིན་དབུ་མ་ལ་འཇུག་པའི་འཇུག་ཚུལ་ལ། ཟབ་པ་དང་རྒྱ་ཆེ་བའི་སྒོ་ནས་འཇུག་ཚུལ་དང་། ལུང་དང་མན་ངག་གི་སྒོ་ནས་འཇུག་ཚུལ་བཤད་རྒྱུ་ཡོད་པ་རྣམས་ཀྱང་ཇི་ལྟར་ཡིན? (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. མཚན: རྒྱ་གར་ སྐད་དུ་ ''མ་དྷྱ་མ་ཀཱ་ཝ་ཏཱ་ར་ ནཱ་མ'' (བོད་སྐད་དུ་ དབུ་མ་ལ་འཇུག་པ་ ཞེས་བྱ་བ)།
༢. ཟབ་རྒྱས་ཀྱི་ སྒོ་ནས་ འཇུག་ཚུལ: སློབ་དཔོན་ ཟླ་བ་གྲགས་པས་ ཀླུ་སྒྲུབ་ཀྱི་ དབུ་མ་ རྩ་བ་ཤེས་རབ་ ལ་ ཟབ་མོ་ ལྟ་བའི་ ཆ་ - ས་དྲུག་པར་ སྟོང་ཉིད་ རྒྱས་པར་ བཤད་དེ་ འཇུག། རྒྱ་ཆེ་བ་ སྤྱོད་པའི་ ཆ་ - སེམས་བསྐྱེད་ ས་བཅུ་ དང་ ཕར་ཕྱིན་ བཅུ་ དང་ སངས་རྒྱས་ཀྱི་ ཡོན་ཏན་ བཤད་དེ་ འཇུག
༣. ལུང་ དང་ མན་ངག་ གི་ སྒོ་ནས: ལུང་ - རྩ་ཤེས་ ཀྱི་ གཞུང་ ལ་ འཇུག་པའི་ ཕྱིར་ དབུ་མ་ ལ་ འཇུག་པ། མན་ངག - རྩ་ཤེས་ ཀྱི་ དགོངས་པ་ ཉམས་ལེན་ དུ་ བསྡུས་པའི་ མན་ངག་ ཡིན་པའི་ ཕྱིར།', null, '[{"point": "ལེགས་སྦྱར་ སྐད་ ཀྱི་ མཚན་: མ་དྷྱ་མ་ཀཱ་ཝ་ཏཱ་ར་ ནཱ་མ (Madhyamakāvatāra)", "marks": 3}, {"point": "ཟབ་པ་ དང་ རྒྱ་ཆེ་བའི་ སྒོ་ནས་ འཇུག་ཚུལ་: ཟབ་མོ་ - ལྟ་བ་ སྟོང་ཉིད་ དང་ བདེན་གཉིས། རྒྱ་ཆེ་བ་ - སྤྱོད་པ་ ས་བཅུ་ ཕར་ཕྱིན་ བཅུ་ (རྩ་ཤེས་ ཀྱི་ དགོངས་པ་ ལ་ ཟབ་རྒྱས་ ཀྱི་ སྒོ་ནས་ འཇུག)", "marks": 5}, {"point": "ལུང་ དང་ མན་ངག་ གི་ སྒོ་ནས་ འཇུག་ཚུལ་: ལུང་ - རྩ་བ་ཤེས་རབ་ (ཀླུ་སྒྲུབ) གི་ དོན་ ལ་ འཇུག མན་ངག་ - བླ་མའི་ མན་ངག་ གི་ སྒོ་ནས་ ཉམས་སུ་ ལེན་ (ཟླ་བ་གྲགས་པ)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དབུ་མ་འཇུག་པ་ནས་བསྟན་པའི་མཐའ་བཞི་ལས་སྐྱེ་བར་འདོད་མཁན་རྣམས་རེ་རེ་བཞིན་དྲངས་ནས། དེ་བཞི་ལས་བདག་སྐྱེ་འདོད་ཚུལ་དང་། གཞན་སྐྱེ་འདོད་ཚུལ་གཉིས་ཀྱི་གོ་དོན་ཅུང་ཞིག་ཁྲོལ། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. འདོད་མཁན: བདག་ལས་ སྐྱེ་བ་ (གྲངས་ཅན་པ)། གཞན་ལས་ སྐྱེ་བ་ (ནང་པ་ དངོས་པོར་ སྨྲ་བ་ - བྱེ་བྲག་སྨྲ་བ་ མདོ་སྡེ་པ་ སེམས་ཙམ་པ་ དང་ དབུ་མ་ རང་རྒྱུད་པ་ ཡང་ ཀུན་རྫོབ་ཏུ)། གཉིས་ཀ་ལས་ སྐྱེ་བ་ (གཅེར་བུ་པ)། རྒྱུ་མེད་ ལས་ སྐྱེ་བ་ (རྒྱང་འཕེན་པ)།
༢. བདག་སྐྱེ: འབྲས་བུ་ དེ་ རྒྱུའི་ དུས་སུ་ ངོ་བོ་ གཅིག་ ཏུ་ མི་གསལ་བར་ ཡོད་ པ་ ལས་ གསལ་བར་ སྐྱེ་ ཟེར་ འདོད། (ཟླ་བས་ - ཡོད་ན་ སྐྱེ་བ་ དོན་མེད། ཐུག་མེད་ དུ་ འགྱུར་ ཟེར་ འགོག)
༣. གཞན་སྐྱེ: རང་གི་ མཚན་ཉིད་ ཀྱིས་ གྲུབ་པའི་ རྒྱུ་ གཞན་ ལས་ འབྲས་བུ་ གཞན་ སྐྱེ་ ཟེར་ འདོད། (ཟླ་བས་ - མེ་ལྕེ་ ལས་ མུན་པ་ ཡང་ སྐྱེ་བར་ ཐལ་ ཟེར་ འགོག)', null, '[{"point": "མཐའ་བཞི་ ལས་ སྐྱེ་བར་ འདོད་མཁན་: བདག་སྐྱེ་ - གྲངས་ཅན་པ། གཞན་སྐྱེ་ - ནང་པ་ དངོས་སྨྲ་བ་ (བྱེ་སྨྲ་ མདོ་སྡེ་ སེམས་ཙམ)། གཉིས་སྐྱེ་ - གཅེར་བུ་པ། རྒྱུ་མེད་ - རྒྱང་འཕེན་པ།", "marks": 6}, {"point": "བདག་སྐྱེ་ (འབྲས་བུ་ རྒྱུའི་ དུས་ན་ མི་གསལ་བར་ ཡོད་པ་ ལས་ གསལ་བར་ སྐྱེ) དང་ གཞན་སྐྱེ་ (རང་མཚན་ གྱིས་ གྲུབ་པའི་ རྒྱུ་ གཞན་ ལས་ འབྲས་བུ་ གཞན་ སྐྱེ) གི་ གོ་དོན་", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ ཤིང་རྟ་རྣམ་བདུན་གྱི་རིགས་པ་བདུན་དང་། དབུ་མའི་གཏན་ཚིགས་ཆེན་མོ་ལྔ་རིམ་བཞིན་ཁོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. ཤིང་རྟ་ རྣམ་བདུན་ གྱི་ རིགས་པ: ཤིང་རྟ་ ནི་ རང་གི་ ཡན་ལག་ དང་ (༡) ངོ་བོ་ གཅིག་ མ་ཡིན (༢) གཞན་ མ་ཡིན (༣) ཡན་ལག་ ལ་ བརྟེན་པ་ མ་ཡིན (༤) ཡན་ལག་ དེ་ ལ་ བརྟེན་པ་ མ་ཡིན (༥) ཡན་ལག་ དང་ ལྡན་པ་ མ་ཡིན (༦) ཡན་ལག་ ཚོགས་པ་ ཙམ་ མ་ཡིན (༧) དབྱིབས་ མ་ཡིན - དེ་བཞིན་ གང་ཟག་ ཡང་ ཕུང་པོ་ ལ་ བརྟེན་ཏེ་ བཏགས་པ་ ཙམ།
༢. གཏན་ཚིགས་ ཆེན་མོ་ ལྔ: (༡) རྒྱུ་ ལ་ དཔྱོད་པ་ རྡོ་རྗེ་ གཟེགས་མ (༢) འབྲས་བུ་ ལ་ དཔྱོད་པ་ ཡོད་མེད་ སྐྱེ་འགོག (༣) རྒྱུ་འབྲས་ གཉིས་ ལ་ དཔྱོད་པ་ མུ་བཞི་ སྐྱེ་འགོག (༤) ངོ་བོ་ ལ་ དཔྱོད་པ་ གཅིག་དུ་ བྲལ (༥) ཀུན་ ལ་ དཔྱོད་པ་ རྟེན་འབྲེལ་ གྱི་ གཏན་ཚིགས།', null, '[{"point": "ཤིང་རྟ་ རྣམ་བདུན་ གྱི་ རིགས་པ་ བདུན་: ཕུང་པོ་ དང་ - ངོ་བོ་ གཅིག གཞན། བརྟེན་པ། རྟེན་པ། ལྡན་པ། ཚོགས་པ་ ཙམ། དབྱིབས།", "marks": 6}, {"point": "དབུ་མའི་ གཏན་ཚིགས་ ཆེན་མོ་ ལྔ་: རྡོ་རྗེ་ གཟེགས་མ། ཡོད་མེད་ སྐྱེ་འགོག གཅིག་དུ་ བྲལ། མུ་བཞི་ སྐྱེ་འགོག རྟེན་འབྲེལ་ གྱི་ གཏན་ཚིགས།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ སངས་རྒྱས་ཀྱིས་ཆོས་མངོན་པ་གསུངས་པའི་དགོས་པ་དང་། ཆོས་མངོན་པའི་དབྱེ་བ། ཆོས་མངོན་པའི་མཚན་ཉིད་བཅས་ལེགས་པར་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. དགོས་པ: མཛོད་ ལས་ ''ཆོས་ རབ་ཏུ་ རྣམ་འབྱེད་ མེད་པར་ ནི། །ཉོན་མོངས་ ཉེར་ཞི་ ཐབས་ ནི་ ཡོད་མ་ ཡིན། །ཉོན་མོངས་ ཀྱིས་ ནི་ འཇིག་རྟེན་ སྲིད་ མཚོ་ འདིར། །འཁྱམས་ཏེ་ དེ་ཕྱིར་ དེ་ཡི་ དོན་དུ་ གསུངས།'' - ཆོས་ ལེགས་པར་ འབྱེད་པའི་ ཤེས་རབ་ ཀྱིས་ ཉོན་མོངས་ ཞི་ཞིང་ ཐར་པ་ ཐོབ་ནིའི་ དོན་ལུ།
༢. དབྱེ་བ: དོན་དམ་པའི་ ཆོས་མངོན་པ་ དང་ བརྡར་བཏགས་པའི་ ཆོས་མངོན་པ། (བྱེ་སྨྲའི་ ལུགས་ ལུ་ མངོན་པ་ སྡེ་བདུན)
༣. མཚན་ཉིད: དོན་དམ་པ་ - དྲི་མ་མེད་པའི་ ཤེས་རབ་ རྗེས་འབྲང་ དང་བཅས་པ། བརྡར་བཏགས་པ་ - དེ་ ཐོབ་བྱེད་ ཀྱི་ ཟག་བཅས་ ཤེས་རབ་ (ཐོས་བསམ་སྒོམ) དང་ བསྟན་བཅོས།', null, '[{"point": "ཆོས་མངོན་པ་ གསུངས་པའི་ དགོས་པ་: ཆོས་ རབ་ཏུ་ རྣམ་པར་ འབྱེད་པ་ མེད་པར་ ཉོན་མོངས་ ཉེ་བར་ ཞི་བའི་ ཐབས་ མེད། ཉོན་མོངས་ ཀྱིས་ འཇིག་རྟེན་ འཁོར་བ་ ན་ འཁྱམས།", "marks": 4}, {"point": "དབྱེ་བ་: དོན་དམ་པའི་ ཆོས་མངོན་པ་ དང་ བརྡར་བཏགས་པའི་ ཆོས་མངོན་པ། (ཡང་ན་ མངོན་པ་ སྡེ་བདུན)", "marks": 4}, {"point": "མཚན་ཉིད་: ''ཆོས་མངོན་ཤེས་རབ་དྲི་མེད་རྗེས་འབྲང་བཅས། །དེ་ཐོབ་བྱེད་པ་གང་ཡིན་ཤེས་རབ་དང་། །བསྟན་བཅོས་ཀྱང་ངོ་''", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ཟག་བཅས་ཀྱི་ཆོས་དང་། ཟག་མེད་ཀྱི་ཆོས། འདུས་བྱས་ཀྱི་ཆོས། འདུས་མ་བྱས་ཀྱི་ཆོས་རེ་རེ་བཞིན་གྱི་ངོ་སྤྲོད་མདོར་བསྡུས་རེ་སོ་སོའི་མཚན་ཉིད་དང་མཐུན་པར་གྱིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. ཟག་བཅས: ལམ་ མ་གཏོགས་པའི་ འདུས་བྱས་ ཀྱི་ ཆོས་ ཚུ་ - དེ་ ཚུ་ ལ་ དམིགས་ཏེ་ ཟག་པ་ (ཉོན་མོངས) རྒྱས་པར་ འགྱུར་བའི་ ཕྱིར།
༢. ཟག་མེད: ལམ་གྱི་ བདེན་པ་ དང་ འདུས་མ་བྱས་ གསུམ་ - དེ་ ཚུ་ ལ་ དམིགས་ཏེ་ ཟག་པ་ རྒྱས་པར་ མི་འགྱུར།
༣. འདུས་བྱས: རྒྱུ་ དང་ རྐྱེན་ འདུས་ཏེ་ བྱས་པའི་ ཆོས་ - གཟུགས་ ཚོར་བ་ འདུ་ཤེས་ འདུ་བྱེད་ རྣམ་ཤེས་ ཀྱི་ ཕུང་པོ་ ལྔ། སྐྱེ་ འཇིག་ ཅན།
༤. འདུས་མ་བྱས: རྒྱུ་རྐྱེན་ གྱིས་ མ་བྱས་པའི་ ཆོས་ - ནམ་མཁའ། སོ་སོར་ བརྟགས་པའི་ འགོག་པ (ཤེས་རབ་ ཀྱིས་ ཐོབ་པའི་ བྲལ་བ)། སོ་སོར་ བརྟགས་མིན་ གྱི་ འགོག་པ (རྐྱེན་ མ་ཚང་བའི་ སྐྱེ་བ་ འགོག་པ)།', null, '[{"point": "ཟག་བཅས་ ཀྱི་ ཆོས་: ལམ་ མ་གཏོགས་པའི་ འདུས་བྱས་ - ཟག་པ་ (ཉོན་མོངས) རྒྱས་པར་ འགྱུར་བ། ཟག་མེད་ ཀྱི་ ཆོས་: ལམ་བདེན་ དང་ འདུས་མ་བྱས་ གསུམ།", "marks": 6}, {"point": "འདུས་བྱས་ ཀྱི་ ཆོས་: རྒྱུ་རྐྱེན་ འདུས་ཏེ་ བྱས་པ (ཕུང་པོ་ ལྔ)། འདུས་མ་བྱས་ ཀྱི་ ཆོས་: ནམ་མཁའ། སོ་སོར་ བརྟགས་འགོག སོ་སོར་ བརྟགས་མིན་གྱི་ འགོག་པ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ འབྲུག་གི་སྡེ་སྲིད་ཁྲི་རབས་བཞི་པ་རྒྱལ་སྲས་བསྟན་འཛིན་རབ་རྒྱས་སྐུ་ཕྲེང་དང་པོའི་ཕྱག་ཤུལ་མང་པོ་ཡོད་པའི་ནང་ནས་གལ་གནད་ཆེ་བའི་མཛད་རྣམ་མི་འདྲ་བ་བདུན་དྲངས་ནས་རྣམ་ཐར་བཅུད་བསྡུས་ཤིག་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ (སྤྱི་ལོ་ ༡༦༣༨ ལུ་ སྐུ་འཁྲུངས། སྡེ་སྲིད་ ཁྲི་རབས་ བཞི་པ་ ༡༦༨༠-༡༦༩༤) ནི་ ཞབས་དྲུང་གི་ སྐུ་ཉེ་ ཡང་ ཨིན།
༡. སྤ་རོ་ སྟག་ཚང་ ལྷ་ཁང་ (༡༦༩༢) བཞེངས་གནང་ཡི།
༢. དགོན་སྡེ་ དང་ ལྷ་ཁང་ གསར་བཞེངས་ དང་ ཉམས་གསོ་ (རྟ་མགོ་ སོགས) མཛད་དེ་ ཆོས་ དར་སྤེལ།
༣. གཞུང་གི་ སྒྲིག་ལམ་ དང་ ཁྲིམས་ ལེགས་བཅོས་ - ཞབས་དྲུང་གི་ ལམ་ལུགས་ བརྟན་པོར་ བཞག
༤. ཤར་ཕྱོགས་ དང་ ལྷོ་ཕྱོགས་ ས་ཁོངས་ གཅིག་སྒྲིལ་ དང་ རྫོང་ཁག་ འཛིན་སྐྱོང་ སྒྲིག་བཀོད།
༥. ཚེས་བཅུ་ འཆམ་ དང་ ལམ་སྲོལ་ སྣ་ཚོགས་ དར་བར་ མཛད།
༦. ཞབས་དྲུང་གི་ ཐུགས་དམ་ མཚམས་ཀྱི་ སྐབས་ རྒྱལ་ཁབ་ ཞི་བདེ་ཐོག་ སྐྱོང་ཡི།
༧. སྡེ་སྲིད་ ལས་ དགོངས་ཞུ་ ཞིནམ་ལས་ ཆོས་ ཉམས་ལེན་ ལུ་ བཞུགས། (ཨང་རེ་རེ་ལུ་ བཅུད་བསྡུས་ ཁ་གསལ་ བྲི་དགོ)', null, '[{"point": "སྡེ་སྲིད་ བཞི་པ་ རྒྱལ་སྲས་ བསྟན་འཛིན་རབ་རྒྱས་ (༡༦༣༨-༡༦༩༦, སྡེ་སྲིད་ ༡༦༨༠-༡༦༩༤) ཀྱི་ མཛད་རྣམ་ བདུན་ (དཔེ: སྟག་ཚང་ལྷ་ཁང་ བཞེངས་ ༡༦༩༢། རྟ་མགོ་ ལ་སོགས་ དགོན་སྡེ། སྒྲིག་ལམ་ རྣམ་གཞག་ དང་ ཁྲིམས། ཤར་ཕྱོགས་ ས་ཁོངས་ ཁྱབ་སྤེལ། རྫོང་ ཉམས་གསོ། ཚེས་བཅུ་ འཆམ་ དང་ ལམ་སྲོལ། ཞབས་དྲུང་གི་ སྐུ་ ཐུགས་དམ་ གསང་བ་ ཉར་ཚགས། མི་ཚེ་ ཐ་མ་ ཉམས་ལེན)", "marks": 7}, {"point": "རྣམ་ཐར་ བཅུད་བསྡུས་ ཀྱི་ ཁ་གསལ་ དང་ གལ་གནད།", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Dates and the selection of seven deeds: a lopen must confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མངོན་པར་རྫོགས་པར་སངས་རྒྱས་པའི་རྗེས་སུ། གནས་གང་དུ། འཁོར་སུ་ལ། ཆོས་གང་དང་གང་གི་འཁོར་ལོ་རིམ་པར་བསྐོར་ཡོད་པ་རྣམས་གསལ་པོར་བཀོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline)
༡. བཀའ་ དང་པོ - བདེན་པ་བཞིའི་ ཆོས་ཀྱི་ འཁོར་ལོ: སངས་རྒྱས་ ནས་ ཞག་ བདུན་ཕྲག་ བདུན་ སོང་བའི་ རྗེས་སུ་ ཝཱ་ར་ཎ་སཱི་ དྲང་སྲོང་ ལྷུང་བ་ རི་དྭགས་ཀྱི་ ནགས་ སུ་ འཁོར་ ལྔ་སྡེ་ བཟང་པོ་ ལ་ བདེན་པ་ བཞི་ བསྟན།
༢. བཀའ་ བར་པ - མཚན་ཉིད་ མེད་པའི་ ཆོས་ཀྱི་ འཁོར་ལོ: རྒྱལ་པོའི་ཁབ་ བྱ་རྒོད་ ཕུང་པོའི་ རི་ ལ་ ཉན་ཐོས་ དང་ བྱང་ཆུབ་སེམས་དཔའི་ དགེ་འདུན་ ལ་ ཤེས་རབ་ཀྱི་ ཕ་རོལ་ཏུ་ ཕྱིན་པ་ (སྟོང་ཉིད) བསྟན།
༣. བཀའ་ ཐ་མ - ལེགས་པར་ རྣམ་པར་ ཕྱེ་བའི་ ཆོས་ཀྱི་ འཁོར་ལོ: ཡངས་པ་ཅན་ ལ་སོགས་པའི་ གནས་ ངེས་མེད་ དུ་ ལྷ་ ཀླུ་ མི་ སོགས་ འཁོར་ ངེས་མེད་ ལ་ མདོ་སྡེ་ དགོངས་འགྲེལ་ ལ་སོགས་པ་ (བདེ་གཤེགས་ སྙིང་པོ) བསྟན།', null, '[{"point": "འཁོར་ལོ་ དང་པོ་ - བདེན་པ་བཞིའི་ ཆོས་འཁོར - ཝཱ་ར་ཎ་སཱི་ དྲང་སྲོང་ལྷུང་བ་ རི་དྭགས་ཀྱི་ ནགས་ - འཁོར་ ལྔ་སྡེ་ བཟང་པོ།", "marks": 5}, {"point": "འཁོར་ལོ་ བར་པ་ - མཚན་ཉིད་མེད་པའི་ ཆོས་འཁོར (ཤེར་ཕྱིན) - བྱ་རྒོད་ཕུང་པོའི་ རི - ཉན་ཐོས་ དང་ བྱང་སེམས་ ཀྱི་ དགེ་འདུན།", "marks": 5}, {"point": "འཁོར་ལོ་ ཐ་མ་ - ལེགས་པར་ རྣམ་པར་ ཕྱེ་བའི་ ཆོས་འཁོར - ཡངས་པ་ཅན་ སོགས་ གནས་ ངེས་མེད - ལྷ་ ཀླུ་ མི་ སོགས་ འཁོར་ ངེས་མེད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2021, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

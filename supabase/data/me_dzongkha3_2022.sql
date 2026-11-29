-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དྲི་བ་ཁ༽ སྤྱོད་འཇུག་ལེའུ་གསུམ་པ་ལས། ཇི་ལྟར་སྔོན་གྱི་བདེ་གཤེགས་ཀྱིས། །བྱང་ཆུབ་ཐུགས་ནི་བསྐྱེད་པ་དང་། །བྱང་ཆུབ་སེམས་དཔའི་བསླབ་པ་ལ། །དེ་དག་རིམ་བཞིན་གནས་པ་ལྟར། །དེ་བཞིན་འགྲོ་ལ་ཕན་དོན་དུ། །བྱང་ཆུབ་སེམས་ནི་བསྐྱེད་བགྱི་ཞིང་། །དེ་བཞིན་དུ་ནི་བསླབ་པ་ལའང་། །རིམ་པ་བཞིན་དུ་བསླབ་པར་བགྱི། །ཞེས་པའི་སྐབས་སུ་བྱང་སྡོམ་ལེན་ཚུལ་དང་འཐོབ་ཚུལ་གྱི་རྣམ་གཞག་རྒྱ་ཆེན་སྤྱོད་པའི་ལུགས་དང་ཟབ་མོ་ལྟ་བའི་ལུགས་གཉིས་མ་འདྲེས་པར་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. གོ་དོན: སྔོན་གྱི་ བདེ་བར་གཤེགས་པ་ཚུ་གིས་ བྱང་ཆུབ་ཀྱི་ ཐུགས་ བསྐྱེད་དེ་ བྱང་ཆུབ་སེམས་དཔའི་ བསླབ་པ་ལུ་ རིམ་བཞིན་ གནས་པ་ ཇི་ལྟར་ ཨིན་ན་ དེ་བཞིན་དུ་ ང་ཡང་ འགྲོ་བ་ལུ་ ཕན་པའི་དོན་ལུ་ བྱང་ཆུབ་ཀྱི་ སེམས་ བསྐྱེད་ནི་ དང་ བསླབ་པ་ལུ་ རིམ་བཞིན་ སློབ་ནི་ཨིན་ ཟེར་ སྡོམ་པ་ ལེན་པའི་ ཚིག་ཨིན།
༢. རྒྱ་ཆེན་སྤྱོད་པའི་ ལུགས: བྱམས་པ་ ཐོགས་མེད་ནས་ བརྒྱུད་པ། སྡོམ་པ་ ལེན་མི་ལུ་ སོ་སོར་ཐར་པའི་ སྡོམ་པ་ རིས་བདུན་ གང་རུང་ ལྡན་དགོ། བླ་མ་ སྡོམ་པ་ལུ་ གནས་ཤིང་ མཁས་པ་ལས་ ཆོ་ག་ཞིབ་མོ་ཐོག་ ལེན། སྨོན་སེམས་ དང་ འཇུག་སྡོམ་ སོ་སོར་ ལེན། ཆོ་ག་ ཐེངས་གསུམ་པའི་ མཐར་ ཐོབ།
༣. ཟབ་མོ་ལྟ་བའི་ ལུགས: འཇམ་དཔལ་ ཀླུ་སྒྲུབ་ནས་ བརྒྱུད་པ། སོ་ཐར་ སྔོན་དུ་ མ་སོང་ཡང་ སེམས་ཅན་ ལྷ་ མི་ ཀླུ་ ག་ར་ལུ་ སྐྱེ་ཚུགས། སྨོན་འཇུག་ ཆོ་ག་ གཅིག་ཁར་ ལེན་ཚུགས། (ཡན་ལག་བདུན་པ་ སྔོན་དུ་ བཏང་སྟེ་) ཚིག་ ཐེངས་གསུམ་ བརྗོད་པའི་ མཐར་ ཐོབ།', null, '[{"point": "རྩ་ཚིག་གི་གོ་དོན་: སྔོན་གྱི་བདེ་གཤེགས་ཇི་ལྟར་སེམས་བསྐྱེད་དེ་བསླབ་པ་ལ་གནས་པ་ལྟར་ ང་ཡང་འགྲོ་བའི་དོན་དུ་སེམས་བསྐྱེད་དེ་ བསླབ་པ་ལ་རིམ་བཞིན་སློབ་པར་ཁས་ལེན།", "marks": 3}, {"point": "རྒྱ་ཆེན་སྤྱོད་པའི་ལུགས་ (ཐོགས་མེད་/ བྱམས་པ་ནས་བརྒྱུད) - སོ་ཐར་རིས་བདུན་གང་རུང་ལྡན་པ་དགོས། ཆོ་ག་ བླ་མ་ཚད་ལྡན་ལས་ལེན། སྨོན་འཇུག་སོ་སོར་ལེན། ཐོབ་ཚུལ།", "marks": 3.5}, {"point": "ཟབ་མོ་ལྟ་བའི་ལུགས་ (ཀླུ་སྒྲུབ་/ འཇམ་དཔལ་ནས་བརྒྱུད) - སོ་ཐར་སྔོན་འགྲོ་མ་དགོས། ལྷ་མི་ཀུན་ལ་ཐོབ། སྨོན་འཇུག་ཆོ་ག་གཅིག་ཏུ་ལེན་རུང་། ཐོབ་ཚུལ།", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ འཕགས་ལམ་ཡན་ལག་བརྒྱད་རེ་རེ་བཞིན་ངོས་འཛིན་ནས་འཕགས་ལམ་ཡན་ལག་བརྒྱད་པོ་བསྒོམ་དགོས་པའི་རྒྱུ་མཚན་ཤོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. ཡན་ལག་བརྒྱད: ཡང་དག་པའི་ལྟ་བ། ཡང་དག་པའི་རྟོག་པ། ཡང་དག་པའི་ངག ཡང་དག་པའི་ལས་ཀྱི་མཐའ། ཡང་དག་པའི་འཚོ་བ། ཡང་དག་པའི་རྩོལ་བ། ཡང་དག་པའི་དྲན་པ། ཡང་དག་པའི་ཏིང་ངེ་འཛིན།
༢. རྒྱུ་མཚན: འདི་ཚུ་ བདེན་པ་བཞི་ནང་ལས་ ལམ་གྱི་ བདེན་པ་ཨིན། ལྟ་བ་དང་ རྟོག་པ་ ཤེས་རབ་ལུ་ ངག་ ལས་མཐའ་ འཚོ་བ་ ཚུལ་ཁྲིམས་ལུ་ རྩོལ་བ་ དྲན་པ་ ཏིང་འཛིན་ ཏིང་ངེ་འཛིན་ལུ་ བསྡུ་སྟེ་ བསླབ་པ་གསུམ་ ཆ་ཚང་ ཨིན། དེ་བསྒོམས་པས་ ཉོན་མོངས་ཀྱི་ རྒྱུ་ བཅད་དེ་ སྡུག་བསྔལ་ལས་ གྲོལ་ཏེ་ ཞི་བ་ མྱང་འདས་ ཐོབ། དེ་འབདཝ་ལས་ བཤེས་སྤྲིངས་ནང་ ཀླུ་སྒྲུབ་ཀྱིས་ རྒྱལ་པོ་ལུ་ ལམ་འདི་ བསྒོམ་དགོཔ་སྦེ་ གདམས་ཡོད།', null, '[{"point": "འཕགས་ལམ་ཡན་ལག་བརྒྱད་: ཡང་དག་པའི་ ལྟ་བ། རྟོག་པ། ངག ལས་ཀྱི་མཐའ། འཚོ་བ། རྩོལ་བ། དྲན་པ། ཏིང་ངེ་འཛིན།", "marks": 5}, {"point": "བསྒོམ་དགོས་པའི་རྒྱུ་མཚན་: ལམ་བདེན་ ཡིན་པས་ ཉོན་མོངས་སྤོང་ཞིང་ ཐར་པ་ (མྱང་འདས) ཐོབ་བྱེད། བཤེས་སྤྲིངས་ལས་ ''ཞི་བ་ཐོབ་བྱའི་ཆེད་དུ་ ལམ་འདི་ བསྒོམ་'' ཟེར། བསླབ་པ་གསུམ་ (ཚུལ་ཁྲིམས་ ཏིང་འཛིན་ ཤེས་རབ) བསྡུས།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ རྟེན་འབྲེལ་བཅུ་གཉིས་གོ་རིམ་མ་ནོར་བར་བཀོད་ནས་རྟེན་འབྲེལ་ཕྱི་མ་རྣམས་སྔ་མ་ལས་བྱུང་ཚུལ་གསལ་པོར་ཞོག། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. གོ་རིམ: ༡ མ་རིག་པ ༢ འདུ་བྱེད ༣ རྣམ་ཤེས ༤ མིང་གཟུགས ༥ སྐྱེ་མཆེད་དྲུག ༦ རེག་པ ༧ ཚོར་བ ༨ སྲེད་པ ༩ ལེན་པ ༡༠ སྲིད་པ ༡༡ སྐྱེ་བ ༡༢ རྒ་ཤི།
༢. བྱུང་ཚུལ: བདག་མེད་པ་ མ་རྟོགས་པའི་ མ་རིག་པ་ ལས་ དགེ་མི་དགེ་གི་ ལས་ འདུ་བྱེད་ བསགས། ལས་ཀྱི་ བག་ཆགས་ རྣམ་ཤེས་ལུ་ བཞག ཚེ་ཕྱི་མའི་ རྣམ་ཤེས་ མ་ལུ་ ཞུགས་ཏེ་ མིང་གཟུགས་ གྲུབ། མིང་གཟུགས་ལས་ མིག་ལ་སོགས་པའི་ སྐྱེ་མཆེད་ དྲུག་ ཡོངས་སུ་ རྫོགས། དབང་ཡུལ་རྣམ་ཤེས་ གསུམ་ འདུས་པ་ལས་ རེག་པ། རེག་པ་ལས་ བདེ་སྡུག་ བཏང་སྙོམས་ཀྱི་ ཚོར་བ། ཚོར་བ་ལས་ མི་འབྲལ་/ འབྲལ་འདོད་ཀྱི་ སྲེད་པ། སྲེད་པ་ འཕེལ་ཏེ་ ལེན་པ། ལེན་པ་ལས་ ཡང་སྲིད་ འགྲུབ་པའི་ ལས་ ནུས་ལྡན་ སྲིད་པ། དེ་ལས་ ཚེ་ཕྱི་མར་ སྐྱེ་བ། སྐྱེ་བ་ལས་ རྒ་བ་དང་ འཆི་བ་ སོགས་ སྡུག་བསྔལ་ཡོངས་ འབྱུངམ་ཨིན། (མ་རིག་པ་ འགགས་ན་ ཕྱི་མ་རིམ་བཞིན་ འགག)', null, '[{"point": "རྟེན་འབྲེལ་བཅུ་གཉིས་གོ་རིམ་: མ་རིག་པ། འདུ་བྱེད། རྣམ་ཤེས། མིང་གཟུགས། སྐྱེ་མཆེད་དྲུག རེག་པ། ཚོར་བ། སྲེད་པ། ལེན་པ། སྲིད་པ། སྐྱེ་བ། རྒ་ཤི།", "marks": 4}, {"point": "ཕྱི་མ་སྔ་མ་ལས་བྱུང་ཚུལ་: མ་རིག་པ་ལས་ འདུ་བྱེད་ ... སྐྱེ་བ་ལས་ རྒ་ཤི - རེ་རེའི་ རྐྱེན་ ཁ་གསལ་ (བཤེས་སྤྲིངས་ལྟར་ ''འདི་ཡོད་ན་འདི་འབྱུང'')", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ གཟུགས་ཅན་རྒྱན་གྱི་མཚན་ཉིད་དང་དབྱེ་བ་རེ་རེ་བཞིན་གསལ་པོར་བཀོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. མཚན་ཉིད: དཔེ་དང་ དཔེ་ཅན་གྱི་ ཁྱད་པར་ མ་ཕྱེ་བར་ དཔེ་ཅན་དེ་ དཔེ་ཉིད་དུ་ བཀོད་དེ་ བརྗོད་པ་ - དཔེར་ན་ ''ཁྱོད་ཀྱི་ ཞལ་གྱི་ ཟླ་བ'' ཟེར་བ་བཟུམ།
༢. དབྱེ་བ: མེ་ལོང་མ་ལས་ གཟུགས་ཅན་ ཉི་ཤུ་ བཤད་ཡོད - ཚིག་སྡུད་པ་ དང་ མ་སྡུད་པའི་ གཟུགས་ཅན། ཚོགས་དང་ ཡན་ལག་གི་ གཟུགས་ཅན། ཡན་ལག་ཅན་ ཁོ་ནའི། ཡན་ལག་ ཁོ་ནའི། མཐུན་པ་དང་ མི་མཐུན་པའི། ཁྱད་པར་ཅན་གྱི། རྒྱུའི་ གཟུགས་ཅན། ཟློས་པ། འགལ་བ། ལྡན་མིན་ ལ་སོགས་པ། (ལོ་པོན་གྱིས་ ཐོ་ ཆ་ཚང་ ངེས་གཏན་བཟོ་དགོ)', null, '[{"point": "གཟུགས་ཅན་རྒྱན་གྱི་མཚན་ཉིད་: དཔེ་དང་དཔེ་ཅན་ ཐ་དད་མེད་པར་ (གཅིག་ཏུ) སྦྱར་ཏེ་ བརྗོད་པ།", "marks": 4}, {"point": "དབྱེ་བ་ (ཉི་ཤུ - ལོ་པོན་གྱིས་ ཐོ་ ཆ་ཚང་ བལྟ་དགོ - དཔེ: མ་ཕྱེ་བ་དང་ ཕྱེ་བའི་ གཟུགས་ཅན། ཚོགས་དང་ ཡན་ལག་གི་ གཟུགས་ཅན། རྒྱུའི་ གཟུགས་ཅན། ཟློས་པ། འགལ་བ། ལྡན་མིན་ སོགས)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ བསྐོར་བའི་རྒྱན་གྱི་མཚན་ཉིད་དུ། རྩ་བར། གསལ་བྱེད་ཀྱི་ནི་གནས་ཉིད་དུ། །དོན་བསྐོར་དང་ནི་ཚིག་བསྐོར་དང༌། །གཉིས་ཀ་བསྐོར་བ་ཞེས་པ་ཡི། །རྒྱན་གསུམ་པོ་དག་འདོད་དེ་དཔེར། །ཞེས་པའི་གོ་དོན་འགྲེལ་བཤད་དང་། རྒྱན་དེའི་དབྱེ་བ་གསུམ་དྲོངས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. གོ་དོན: བསྐོར་བའི་ རྒྱན་ ནི་ ཚིག་ཡང་ན་ དོན་ ཚིགས་བཅད་ཀྱི་ རྐང་པ་ སོ་སོར་ ཡང་ཡང་ བསྐོར་ཏེ་ སྦྱར་བ་ཨིན། གསལ་བྱེད་ (ཚིག) ཀྱི་ གནས་སུ་ བསྐོར་བའི་ རྣམ་པ་ ལྟར་ དབྱེ་བ་ གསུམ།
༢. དབྱེ་བ: (ཀ) དོན་བསྐོར་བ - ཚིག་ མི་འདྲ་ཡང་ དོན་ གཅིག་ བསྐོར་བ། (ཁ) ཚིག་བསྐོར་བ - ཚིག་ གཅིག་ ཡང་ཡང་ བསྐོར་ཡང་ དོན་ མི་འདྲ་བ། (ག) གཉིས་ཀ་བསྐོར་བ - ཚིག་དང་ དོན་ གཉིས་ཀ་ བསྐོར་བ། (རེ་རེ་ལུ་ དཔེ་ ཅིག་ བཀོད་དགོ)', null, '[{"point": "རྩ་ཚིག་གི་ གོ་དོན་: གསལ་བྱེད་ (ཚིག) ཀྱི་ གནས་ཉིད་དུ་ དོན་བསྐོར། ཚིག་བསྐོར། གཉིས་ཀ་བསྐོར་བ་ ཟེར་ རྒྱན་ གསུམ།", "marks": 4}, {"point": "མཚན་ཉིད་ (བསྐོར་བ - ཚིག་ཡང་ན་ དོན་ རྐང་པའི་ མཐར་ ཡང་ཡང་ བསྐོར་ཏེ་ སྦྱར་བ) དང་ དབྱེ་བ་ གསུམ་ རེ་རེའི་ ངོ་སྤྲོད་ དང་ དཔེ", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ དོན་རྒྱན་གྱི་ནང་གསེས་རང་བཞིན་བརྗོད་པའི་རྒྱན་དུ། རྩ་བར། དགའ་མ་ཡི་ནི་རེག་པས་འདིར། །ལུས་ལ་སྤུ་ལོང་རྒྱས་པ་དང་། །ཡིད་ནི་བདེ་བར་བྱེད་པ་དང་། །མིག་དག་ཟུམ་པར་བྱེད་ཅིང་འཇུག །ཅེས་པ་རང་བཞིན་བརྗོད་པའི་རྒྱན་བཞི་ལས་གང་གི་དཔེ་སྦྱོར་ཡིན་པར་ངོས་འཛིན་ནས་ཁྱོད་རང་གི་མ་རྒན་ལའང་རྒྱན་དེ་ལྡན་གྱི་སྙན་རྩོམ་ཤོ་ལོ་ཀ་ཞིག་རྒྱོབ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ངོས་འཛིན: རྩ་བའི་ དཔེ་འདི་ནང་ རེག་པ་ ལས་ བྱུང་བའི་ ལུས་ཀྱི་ བ་སྤུ་ ལོང་བ་ ཡིད་ བདེ་བ་ མིག་ ཟུམ་པའི་ བྱ་བ་ ཇི་ལྟར་ཡོད་པ་ མངོན་སུམ་དུ་ བརྗོད་པས་ བྱ་བའི་ རང་བཞིན་བརྗོད་པའི་ རྒྱན་ཨིན་ (ལོ་པོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ)།
༢. ཤོ་ལོ་ཀ (དཔེ): ཨམ་རྒན་ ཕྱག་གིས་ ཕྲེང་བ་ བགྲང་བཞིན་དུ། །ཞལ་ནས་ མ་ཎི་ དལ་གྱིས་ ཟློ་བཞིན་པར། །བུ་ལ་ བརྩེ་བའི་ སྤྱན་གྱིས་ གཟིགས་པ་ ཡིས། །ང་ཡི་ ཡིད་ལ་ དགའ་བའི་ མཚོ་ཆེན་ འཁྱིལ།།', null, '[{"point": "ངོས་འཛིན་: དགའ་མའི་ རེག་པས་ ལུས་སྤུ་ལོང་ ཡིད་བདེ་ མིག་ཟུམ - བྱ་བ་ (ཡང་ན་ ཡོན་ཏན) རང་བཞིན་བརྗོད་པའི་ དཔེ་སྦྱོར (ལོ་པོན་གྱིས་ ངེས་གཏན)", "marks": 4}, {"point": "རང་གི་ མ་རྒན་ལུ་ རྒྱན་དེ་ ལྡན་པའི་ ཤོ་ལོ་ཀ་ ཅིག (རྐང་པ་ བཞི། ཚིག་ སྙན།)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ རྩ་བར། གལ་ཏེ་སྨད་པ་བཞིན་བསྟོད་ནས། །སྐྱོན་ལྟར་སྣང་བའི་ཡོན་ཏན་ཉིད། །གང་དུ་ཉེ་བར་ཐོབ་གྱུར་པ། །འདི་ནི་ཟོལ་གྱིས་བསྟོད་པར་བཤད། །ཅེས་གསུངས་པའི་ཟོལ་བསྟོད་ཀྱི་རྒྱན་གྱི་མཚན་ཉིད་འགྲེལ་བཤད་གོ་བདེ་བ་ཞིག་བཀོད་ནས་རྒྱན་དེའི་དཔེར་བརྗོད་ལ་དབྱེ་བ་གསུམ་ལས་མཐུ་ཕུན་ཚོགས་ཀྱི་ཟོལ་བསྟོད་ནི། རྩ་བར། རཱ་མ་དཀའ་ཐུབ་པ་ཡིས་ཀྱང༌། །འབྱུང་པོ་འཛིན་པ་འདི་ལས་རྒྱལ། །དེ་ཉིད་རྒྱལ་པོ་ཁྱོད་ཀྱིས་ཀྱང༌། །འདི་ལ་ཁྱོད་ནི་རྒྱགས་མ་མཛད། །ཅེས་བཀོད་ཡོད་པ་ལྟར་ཁྱོད་ཀྱིས་དམག་དཔོན་ཞིག་ལ་དཔགས་པའི་དཔེར་བརྗོད་གསར་པ་ཞིག་རྩོམས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. འགྲེལ་བཤད: ཟོལ་བསྟོད་ ནི་ ཚིག་གི་ ཕྱི་ལྟར་ སྨད་པ་ (སྐྱོན) བཟུམ་སྦེ་ སྣང་རུང་ དོན་ལུ་ ཡོན་ཏན་ བསྟོད་པ་ཨིན། རྩ་བའི་ དཔེ་ནང་ ''ཁྱོད་ རྒྱགས་པ་ མ་མཛད'' ཟེར་ སྨད་པ་ ལྟར་ སྣང་ཡང་ རཱ་མ་ལས་ ལྷག་པའི་ མཐུ་ ཡོད་པ་ སྟོན།
༢. དཔེར་བརྗོད (དམག་དཔོན): དགྲ་བོའི་ དཔུང་ཚོགས་ ཁྲི་ཕྲག་ བཅོམ་པ་ ཡང་། །དམག་དཔོན་ ཁྱོད་ནི་ ང་རྒྱལ་ ཅུང་ཟད་ མེད། །རྒྱལ་ཁ་ ཐོབ་པ་ ཕལ་པའི་ ལཱ་ བཟུམ་ དུ། །བསྔགས་པ་ མི་ཉན་ ཁྱོད་ ཀྱི་ སྐྱོན་ ཆེན་ ཡིན།།', null, '[{"point": "ཟོལ་བསྟོད་ཀྱི་ མཚན་ཉིད་ འགྲེལ་བཤད་: སྨད་པ་ལྟར་ སྣང་ཡང་ དངོས་སུ་ བསྟོད་པ་ - སྐྱོན་ལྟར་ སྣང་བའི་ ཡོན་ཏན་ ཐོབ་པ།", "marks": 4}, {"point": "དམག་དཔོན་ཅིག་ལུ་ དཔགས་པའི་ མཐུ་ཕུན་ཚོགས་ཀྱི་ ཟོལ་བསྟོད་ དཔེར་བརྗོད་ གསརཔ་ (ཚིགས་བཅད)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ སྙན་ངག་གི་བསྟན་བཅོས་རྣམས་ལ་སློབ་སྦྱོང་བྱས་པས་ཚེ་འདི་ཕྱི་གཉིས་ལ་ཁེ་ཕན་གང་འདྲ་ཞིག་ཡོད? ཁེ་ཕན་གྱི་དོན་ཚན་ཆ་ཚང་སྙན་རྩོམ་ཤོ་ལོ་ཀ་བཞིའི་ནང་དུ་བཀོད་དེ་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
སྙན་ངག་ རིག་པའི་ གཞུང་ ལ་ སྦྱངས་པ་ ཡིས། །ཚིག་ལ་ མཁས་ཤིང་ བློ་གྲོས་ གསལ་བ་ འཕེལ། །གཏམ་ལ་ ཉན་པའི་ མི་རྣམས་ ཡིད་ འཕྲོག་ ཅིང་། །ཚེ་འདིར་ མཁས་པའི་ གྲགས་པ་ ཕྱོགས་ཀུན་ ཁྱབ།
ཡི་གེ་ མཛེས་ཤིང་ དོན་ཟབ་ རྩོམ་པ་ ཡིས། །ཞི་གཡོག་ ལཱ་ཡི་ ཡིག་ཚང་ མཛེས་པར་ འགྱུར། །རྒྱལ་ཁབ་ སྐད་ཡིག་ རྫོང་ཁ་ སྐྱོང་བ་ ཡི། །ལྷག་བསམ་ དཀར་པོས་ རྩ་གསུམ་ ཞབས་ཏོག་ སྒྲུབ།
དཀོན་མཆོག་ ཡོན་ཏན་ བསྟོད་པའི་ ཚིག་ཕྲེང་ གིས། །བསོད་ནམས་ ཚོགས་ ཆེན་ བསགས་ཏེ་ ཕྱི་མའི་ ལམ། །བདེ་བར་ འགྲོ་བའི་ རྒྱུ་ རུ་ འགྱུར་བ་ ཡིས། །ཚེ་འདི་ ཕྱི་མ་ གཉིས་ཀའི་ དོན་ ཆེན་ འགྲུབ།
དེ་ཕྱིར་ གཞོན་ནུ་ རྣམས་ ཀྱིས་ སྙན་ངག་ ལ། །བརྩོན་པས་ སློབ་ཅིག་ མཁས་པའི་ གསུང་ བཞིན་ དུ།།', null, '[{"point": "སྙན་ངག་ སློབ་སྦྱོང་གི་ ཚེ་འདིའི་ ཁེ་ཕན་ (ཚིག་ སྙན་ བློ་ གསལ་ མཁས་པར་ གྲགས་ ཡི་གེ་ མཛེས) དང་ ཕྱི་མའི་ ཁེ་ཕན་ (ཆོས་ཀྱི་ བསྟོད་པ་ རྩོམ་ཚུགས་ བསོད་ནམས)", "marks": 4}, {"point": "ཤོ་ལོ་ཀ་ བཞི་ནང་ དོན་ཚན་ ཆ་ཚང་ བཀོད་པ། སྙན་ཞིང་ ཚད་ལྡན།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Model verses are only an example; any well-formed original shlokas covering the benefits earn marks - a lopen must judge."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ དབུ་མ་འཇུག་པ་སེམས་བསྐྱེད་དང་པོའི་རྩ་བར། ཉན་ཐོས་སངས་རྒྱས་འབྲིང་རྣམས་ཐུབ་དབང་སྐྱེས། །སངས་རྒྱས་བྱང་ཆུབ་སེམས་དཔའ་ལས་འཁྲུངས་ཤིང་། །ཞེས་པའི་སྐབས་ཉན་རང་ཐུབ་དབང་ལས་འཁྲུངས་ཚུལ་དང་། སངས་རྒྱས་བྱང་སེམས་ལས་འཁྲུངས་ཚུལ་སྨྲོས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. ཉན་ཐོས་དང་ རང་སངས་རྒྱས་ ཐུབ་དབང་ (སངས་རྒྱས) ལས་ སྐྱེས་ཚུལ: ཉན་ཐོས་ ཚུ་ སངས་རྒྱས་ཀྱི་ གསུང་ བདེན་པ་བཞི་ ཐོས་ཏེ་ བསམ་བསྒོམ་ བྱས་ནས་ ཉན་ཐོས་ཀྱི་ བྱང་ཆུབ་ ཐོབ། རང་སངས་རྒྱས་ ཀྱང་ སྔོན་ སངས་རྒྱས་ལས་ ཐོས་པའི་ རྟེན་འབྲེལ་ ལ་ བརྟེན་ཏེ་ ཐོབ། དེ་འབདཝ་ལས་ ཁོང་ ནི་ སངས་རྒྱས་ཀྱི་ གསུང་ལས་ སྐྱེས་ ཟེརཝ་ཨིན།
༢. སངས་རྒྱས་ བྱང་ཆུབ་སེམས་དཔའ་ ལས་ འཁྲུངས་ཚུལ: བྱང་ཆུབ་སེམས་དཔའ་ ཚུ་གིས་ སེམས་བསྐྱེད་ དང་ ཕར་ཕྱིན་ གྱི་ སྤྱོད་པ་ ལ་ བསླབས་ཏེ་ ས་ བཅུ་ བགྲོད་ནས་ མཐར་ སངས་རྒྱས་ ཐོབ། དེ་འབདཝ་ལས་ སངས་རྒྱས་ཀྱི་ རྒྱུ་ བྱང་སེམས་ཨིན། བྱང་སེམས་ཀྱི་ རྒྱུ་ ཡང་ སྙིང་རྗེའི་ སེམས། གཉིས་སུ་ མེད་པའི་ བློ། བྱང་ཆུབ་ཀྱི་ སེམས་ གསུམ་ ཨིནམ་ ལས་ སྙིང་རྗེ་ ལ་ བསྟོད་པ་ བྱས་ཡོད།', null, '[{"point": "ཉན་རང་ ཐུབ་དབང་ ལས་ འཁྲུངས་ཚུལ་: སངས་རྒྱས་ཀྱི་ གསུང་ (ཆོས) ཐོས་ཤིང་ བསམ་ བསྒོམ་ བྱས་ནས་ རང་རང་གི་ བྱང་ཆུབ་ ཐོབ་པས་ - གསུང་ལས་ སྐྱེས།", "marks": 6}, {"point": "སངས་རྒྱས་ བྱང་སེམས་ ལས་ འཁྲུངས་ཚུལ་: བྱང་ཆུབ་སེམས་དཔའ་ སེམས་བསྐྱེད་ དང་ སྤྱོད་པས་ རིམ་གྱིས་ སངས་རྒྱས་ ཐོབ་པས་ རྒྱུ་ ནི་ བྱང་སེམས། བྱང་སེམས་ ནི་ སངས་རྒྱས་ཀྱི་ རྒྱུ། (སྙིང་རྗེ། གཉིས་མེད་བློ། བྱང་ཆུབ་སེམས་)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དབུ་མ་འཇུག་པ་སེམས་བསྐྱེད་དང་པོའི་གཞུང་ལས་ས་དང་པོ་ལ་གནས་པའི་བྱང་ཆུབ་སེམས་དཔས་ཉན་རང་རྣམས་རིགས་ཀྱི་སྟོབས་ཀྱིས་ཟིལ་གྱིས་གནོན་ཚུལ་ཇི་ལྟར་གསུངས་འདུག? (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. དབུ་མ་འཇུག་པ་ སེམས་བསྐྱེད་ དང་པོ་ནང་ ས་ དང་པོ་ ལུ་ གནས་པའི་ བྱང་ཆུབ་སེམས་དཔའ་ ཡང་ སངས་རྒྱས་ཀྱི་ རིགས་སུ་ སྐྱེས་པ་ལས་ རིགས་ཀྱི་ སྟོབས་ཀྱིས་ ཉན་ཐོས་ དང་ རང་སངས་རྒྱས་ ཚུ་ ཟིལ་གྱིས་ གནོན་ནུག། དཔེར་ན་ རྒྱལ་པོའི་ སྲས་ སྐྱེས་མ་ཐག་ པ་ ཡང་ བློན་པོ་ ཆེན་པོ་ ཚུ་ རིགས་ཀྱི་ སྒོ་ནས་ ཟིལ་གྱིས་ གནོན་པ་ བཞིན།
༢. རྒྱུ་མཚན: བྱང་སེམས་ལུ་ སྙིང་རྗེ་ ཆེན་པོ་ དང་ བྱང་ཆུབ་ཀྱི་ སེམས་ ཡོད་པ་ ཁྱད་པར་ཨིན། བློ་གྲོས་ (ཤེས་རབ) ཀྱི་ སྟོབས་ཀྱིས་ ཟིལ་གྱིས་ གནོན་ནི་ ས་ བདུན་པ་ རིང་ལྡན་ ལས་ ཨིན་ཟེར་ གསུངས། (ཉན་རང་ ལུ་ ཡང་ ཆོས་ཐམས་ཅད་ རང་བཞིན་མེད་པར་ རྟོགས་པ་ ཡོད་ ཟེར་བའི་ དབུ་མ་ཐལ་འགྱུར་བའི་ ལུགས)', null, '[{"point": "ས་དང་པོ་ (རབ་ཏུ་དགའ་བ) ལ་ གནས་པའི་ བྱང་སེམས་ཀྱིས་ ཉན་རང་ཚུ་ རིགས་ཀྱི་ སྟོབས་ཀྱིས་ ཟིལ་གྱིས་ གནོན་ - རྒྱལ་བུ་ སྐྱེས་མ་ཐག་ བློན་པོ་ཚུ་ ཟིལ་གྱིས་ གནོན་པ་ བཞིན་ (དཔེ)", "marks": 6}, {"point": "རྒྱུ་མཚན་: སངས་རྒྱས་ཀྱི་ རིགས་ དང་ སེམས་བསྐྱེད་ སྙིང་རྗེ་ ཆེན་པོ། བློ་གྲོས་ཀྱིས་ ཟིལ་གནོན་ ས་བདུན་པ་ ནས། དེ་ཉིད་ རྟོགས་པ་ ཉན་རང་ལ་ཡང་ ཡོད་པའི་ སྐབས", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ གང་ཟག་གི་བདག་འཛིན་དང་ཆོས་ཀྱི་བདག་འཛིན་གྱི་ངོས་འཛིན་དང་། དེ་བཞིན་གང་ཟག་གི་བདག་མེད་དང་ཆོས་ཀྱི་བདག་མེད་ཀྱི་ངོས་འཛིན་རྣམས་གསལ་པོར་བཀོད་ནས་བདག་མེད་གཉིས་སུ་བསྟན་པའི་དགོས་པ་གཙོ་བོ་གང་ཡིན? (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. བདག་འཛིན: གང་ཟག་གི་ བདག་འཛིན་ ནི་ ཕུང་པོ་ ལ་ བརྟེན་ཏེ་ ''ང་'' ཟེར་བའི་ གང་ཟག་ རང་བཞིན་གྱིས་ གྲུབ་པར་ འཛིན་པ། ཆོས་ཀྱི་ བདག་འཛིན་ ནི་ ཕུང་པོ་ ཁམས་ སྐྱེ་མཆེད་ ལ་སོགས་པའི་ ཆོས་ ཚུ་ རང་བཞིན་གྱིས་ གྲུབ་པར་ འཛིན་པ།
༢. བདག་མེད: གང་ཟག་གི་ བདག་མེད་ ནི་ གང་ཟག་ དེ་ རང་བཞིན་གྱིས་ སྟོང་པ། ཆོས་ཀྱི་ བདག་མེད་ ནི་ ཆོས་ ཐམས་ཅད་ རང་བཞིན་གྱིས་ སྟོང་པ། (སྟོང་ཉིད་ དོན་ལུ་ མི་འདྲ་བ་ མེད་རུང་ སྟོང་གཞིའི་ སྒོ་ནས་ གཉིས་སུ་ ཕྱེ།)
༣. དགོས་པ: གདུལ་བྱའི་ བློ་ ལུ་ དགོངས་ཏེ་ - ཉན་ཐོས་ རང་སངས་རྒྱས་ ཚུ་ གང་ཟག་གི་ བདག་མེད་ (དང་ ཆོས་ཀྱི་ བདག་མེད་ ཕྱོགས་ཙམ) རྟོགས་ཏེ་ ཉོན་མོངས་པའི་ སྒྲིབ་པ་ སྤངས་ནས་ ཐར་པ་ ཐོབ། བྱང་ཆུབ་སེམས་དཔའ་ ཚུ་ བདག་མེད་ གཉིས་ཀ་ རྫོགས་པར་ རྟོགས་ཏེ་ ཉོན་སྒྲིབ་ དང་ ཤེས་སྒྲིབ་ གཉིས་ཀ་ སྤངས་ནས་ ཐམས་ཅད་མཁྱེན་པ་ ཐོབ།', null, '[{"point": "གང་ཟག་གི་ བདག་འཛིན་ (ཕུང་པོ་ལ་ བརྟེན་ཏེ་ ང་/ བདག་ རང་དབང་ཅན་དུ་ འཛིན་པ) དང་ ཆོས་ཀྱི་ བདག་འཛིན་ (ཕུང་པོ་ སོགས་ ཆོས་ རང་བཞིན་གྱིས་ གྲུབ་པར་ འཛིན་པ)", "marks": 4}, {"point": "གང་ཟག་གི་ བདག་མེད་ (གང་ཟག་ རང་བཞིན་གྱིས་ སྟོང་པ) དང་ ཆོས་ཀྱི་ བདག་མེད་ (ཆོས་ ཐམས་ཅད་ རང་བཞིན་གྱིས་ སྟོང་པ)", "marks": 4}, {"point": "བདག་མེད་ གཉིས་སུ་ བསྟན་པའི་ དགོས་པ་: གདུལ་བྱ་ - ཉན་རང་ ལ་ གང་ཟག་གི་ བདག་མེད་ ཀྱིས་ ཉོན་སྒྲིབ་ སྤོང། བྱང་སེམས་ ལ་ ཆོས་ཀྱི་ བདག་མེད་ ཀྱིས་ ཤེས་སྒྲིབ་ སྤོང་ ཏེ་ ཀུན་མཁྱེན་ ཐོབ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ ཆོས་མངོན་པའི་དབྱེ་བ་དང་། དབྱེ་བ་སོ་སོའི་མཚན་ཉིད། དེ་བཞིན་བསྟན་བཅོས་ཆོས་མངོན་པའི་མཛོད་ཀྱི་དགོས་སོགས་ཆོས་བཞི་བཅས་ལེགས་པར་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. དབྱེ་བ: དོན་དམ་པའི་ ཆོས་མངོན་པ་ དང་ བརྡར་བཏགས་པའི་ ཆོས་མངོན་པ་ གཉིས།
༢. མཚན་ཉིད: མཛོད་ཀྱི་ རྩ་བར་ ''ཆོས་མངོན་ཤེས་རབ་དྲི་མེད་རྗེས་འབྲང་བཅས། །དེ་ཐོབ་བྱེད་པ་གང་ཡིན་ཤེས་རབ་དང་། །བསྟན་བཅོས་ཀྱང་ངོ་'' ཟེར། དོན་དམ་པ་ ནི་ ཟག་མེད་ཀྱི་ ཤེས་རབ་ དང་ དེའི་ འཁོར་ (མཚུངས་ལྡན་ དང་ ལྡན་མིན) ཡིན། བརྡར་བཏགས་པ་ ནི་ དེ་ ཐོབ་བྱེད་ ཐོས་བསམ་སྒོམ་ བྱུང་གི་ ཟག་བཅས་ ཤེས་རབ་ དང་ ཆོས་མངོན་པའི་ བསྟན་བཅོས།
༣. དགོས་སོགས་ ཆོས་བཞི: བརྗོད་བྱ - ཟག་བཅས་ ཟག་མེད་ ཀྱི་ ཆོས་ (ཤེས་བྱ) ཚུ། དགོས་པ - ཆོས་ རབ་ཏུ་ རྣམ་པར་ འབྱེད་པའི་ ཤེས་རབ་ སྐྱེ་བ། ཉིང་དགོས - ཉོན་མོངས་ ཞི་ཞིང་ ཐར་པ་ ཐོབ་པ། འབྲེལ་བ - འདི་ དེ་ཚུ་ ཕན་ཚུན་ རྒྱུ་འབྲས་ ཀྱི་ འབྲེལ་བ།', null, '[{"point": "ཆོས་མངོན་པའི་ དབྱེ་བ་ - དོན་དམ་པའི་ ཆོས་མངོན་པ་ (དྲི་མེད་ཤེས་རབ་ རྗེས་འབྲང་དང་བཅས) དང་ བརྡར་བཏགས་པའི་ ཆོས་མངོན་པ་ (དེ་ཐོབ་བྱེད་ ཤེས་རབ་ ཟག་བཅས་ དང་ བསྟན་བཅོས)", "marks": 4}, {"point": "མཚན་ཉིད་ སོ་སོ་ (''ཆོས་མངོན་ཤེས་རབ་དྲི་མེད་རྗེས་འབྲང་བཅས། །དེ་ཐོབ་བྱེད་པ་གང་ཡིན་ཤེས་རབ་དང་། །བསྟན་བཅོས་ཀྱང་ངོ་'')", "marks": 4}, {"point": "མཛོད་ཀྱི་ དགོས་སོགས་ ཆོས་བཞི་: བརྗོད་བྱ། དགོས་པ། ཉིང་དགོས། འབྲེལ་བ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ཆོས་མངོན་པ་མཛོད་གནས་བཞི་པའི་རྩ་བར། ལས་ལས་འཇིག་རྟེན་སྣ་ཚོགས་སྐྱེས། །དེ་ནི་སེམས་པ་དང་དེས་བྱས། །སེམས་པ་ཡིད་ཀྱི་ལས་ཡིན་ནོ། །དེས་བསྐྱེད་ལུས་དང་ངག་གི་ལས། །ཞེས་པའི་གཞུང་གི་འགྲེལ་བཤད་དང་བཅས་ལས་ཀྱི་ངོས་འཛིན་དང་དབྱེ་བའི་རིམ་པ་རྣམས་གསལ་པོར་ཁྲོལ། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. འགྲེལ་བཤད: སྣོད་ཀྱི་ འཇིག་རྟེན་ དང་ བཅུད་ཀྱི་ སེམས་ཅན་ སྣ་ཚོགས་ ཚུ་ ལྷ་ ཡང་ན་ རྒྱུ་ མེད་པ་ ལས་ མ་བྱུང་ སེམས་ཅན་ རྣམས་ཀྱི་ ལས་ ལས་ སྐྱེསཔ་ཨིན། ལས་ དེ་ ཡང་ སེམས་པ་ དང་ སེམས་པས་ བྱས་པ་ གཉིས། སེམས་པ་ ནི་ ཡིད་ཀྱི་ ལས། དེ་གིས་ ཀུན་ནས་ བསླང་སྟེ་ བསྐྱེད་པ་ ནི་ ལུས་དང་ ངག་ གི་ ལས།
༢. དབྱེ་བ: (ཀ) སེམས་པའི་ ལས་ དང་ བསམ་པའི་ ལས། (ཁ) ལུས་ ངག་ ཡིད་ ཀྱི་ ལས་ གསུམ། (ག) ལུས་ངག་ གི་ ལས་ ལ་ རྣམ་པར་རིག་བྱེད་ དང་ རྣམ་པར་རིག་བྱེད་མ་ཡིན་པ། (ང) དགེ་བ་ མི་དགེ་བ་ ལུང་མ་བསྟན། (ཅ) བསོད་ནམས་ཀྱི་ ལས་ བསོད་ནམས་མ་ཡིན་པའི་ ལས་ མི་གཡོ་བའི་ ལས། (ཆ) འཕེན་བྱེད་ དང་ རྫོགས་བྱེད་ སོགས།', null, '[{"point": "གཞུང་གི་ འགྲེལ་བཤད་: འཇིག་རྟེན་ (སྣོད་བཅུད) སྣ་ཚོགས་ ལས་ ལས་ སྐྱེས། ལས་ནི་ སེམས་པ་ དང་ དེས་ བྱས་པ། སེམས་པ་ ཡིད་ཀྱི་ ལས། དེས་ བསྐྱེད་པ་ ལུས་ངག་ གི་ ལས།", "marks": 5}, {"point": "ལས་ཀྱི་ ངོས་འཛིན་ དང་ དབྱེ་བ་: སེམས་པའི་ ལས་ དང་ བསམ་པའི་ ལས་ གཉིས། ལུས་ ངག་ ཡིད་ གསུམ། རྣམ་རིག་བྱེད་ དང་ རྣམ་རིག་བྱེད་མིན། དགེ་ མི་དགེ་ ལུང་མ་བསྟན། བསོད་ནམས་ བསོད་ནམས་མིན་ མི་གཡོ་བ", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་གིས་འབྲུག་རྒྱལ་ཁབ་ནང་ཆོས་ཕྱོགས་ཀྱི་མཛད་རྣམ་ཁོ་ན་མ་ཡིན་པར་གཞན་གོང་དུ་བཀུར་བར་འོས་པའི་མཛད་འཕྲིན་མཆོག་གྱུར་རྣམ་གྲངས་བདུན་ཙམ་དྲངས་ནས་དེ་རྣམས་གལ་འགངས་ཆེ་བའི་རྒྱུ་མཚན་རྒྱས་པར་ཤོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline)
༡. རྒྱལ་ཁབ་ གཅིག་སྒྲིལ - ལུང་པ་ སོ་སོའི་ དཔོན་ཚུ་ མཐུན་སྒྲིལ་ བཟོ་སྟེ་ འབྲུག་ ཟེར་བའི་ རྒྱལ་ཁབ་ གཅིག་ བཙུགས།
༢. ཆོས་སྲིད་གཉིས་ལྡན་གྱི་ གཞུང་ - རྗེ་མཁན་པོ་ དང་ སྡེ་སྲིད་ དཔོན་སློབ་ རྫོང་དཔོན་ གྱི་ འཛིན་སྐྱོང་ ལམ་ལུགས།
༣. ཁྲིམས་ཡིག་ (ཚ་ཡིག་ཆེན་མོ) - ཆོས་ཁྲིམས་ ལུ་ གཞི་བཞག་པའི་ ཁྲིམས་ ཀྱིས་ ཞི་བདེ་ དང་ དྲང་བདེན།
༤. རྫོང་ཁག་ བཞེངས་ - སྲི་མདོ་ཁ་ (༡༦༢༩) སྤུ་ན་ཁ་ (༡༦༣༧) དབང་འདུས་ (༡༦༣༨) སྤ་རོ་ ཀྲོང་གསར་ - ཆོས་དང་ སྲིད་ཀྱི་ ལྟེ་བ་ དང་ ཉེན་སྲུང་།
༥. ཕྱི་དམག་ ལས་ སྲུང་སྐྱོབ - བོད་དམག་ ཐེངས་ ལེ་ཤ་ ཕམ་ ཞིནམ་ལས་ རང་དབང་ སྲུང་ཡི།
༦. ངོ་རྟགས་ དང་ ལམ་སྲོལ - སྒྲིག་ལམ་རྣམ་གཞག གྱོན་ཆས་ ཚེས་བཅུ་ འཆམ་ ཚུ་གིས་ འབྲུག་པའི་ ཁྱད་ཆོས་ བཟོ།
༧. ཕྱི་འབྲེལ་ དང་ ས་ཁོངས - བལ་པོ་ ལ་དྭགས་ ཀུཅ་བི་ཧར་ དང་ འབྲེལ་བ། (པོར་ཅུ་གལ་ཀྱི་ ཅ་སེ་ལ་ གིས་ ཡང་ མཇལ)
(ཨང་རེ་རེ་ལུ་ ད་རེས་ ཀྱི་ འབྲུག་ལུ་ གལ་འགངས་ ཆེ་བའི་ རྒྱུ་མཚན་ རྒྱས་པར་ བཤད་དགོ)', null, '[{"point": "ཞབས་དྲུང་གི་ ཆོས་ཕྱོགས་ མ་ཡིན་པའི་ མཛད་འཕྲིན་ བདུན་ (དཔེ: རྒྱལ་ཁབ་ གཅིག་སྒྲིལ། ཆོས་སྲིད་གཉིས་ལྡན་ གཞུང་སྐྱོང་ལམ་ལུགས། ཁྲིམས་ཡིག་ (ཚ་ཡིག)། རྫོང་ བཞེངས་ (སྲི་མདོ་ཁ་ སྤུ་ན་ཁ་ དབང་འདུས་ སོགས)། བོད་དམག་ ཕམ་། ངོ་རྟགས་ ལམ་སྲོལ་ (གྱོན་ཆས་ ཞབས་ཏོག་ སྒྲིག་ལམ)། ས་ཁོངས་ ཁྱབ་སྤེལ་ དང་ ཕྱི་འབྲེལ། གཞུང་གྲྭ་ཚང་ - ཤེས་རིག)", "marks": 7}, {"point": "གལ་འགངས་ ཆེ་བའི་ རྒྱུ་མཚན་ རྒྱས་པར་ (ད་རེས་ཀྱི་ འབྲུག་ལུ་ ཕན་ཐོགས)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ ཨྱོན་གུ་རུ་རིན་པོ་ཆེ་འབྲུག་ཡུལ་འདིར་སྤྱི་ལོ་ག་དུས་བྱོན་ཡོད་པ་དང་། ལན་གྲངས་དུ་བྱོན་པ། འབྱོན་དགོས་པའི་རྒྱུ་མཚན་ཅི་ཡིན་པ་རྣམས་ཆོས་འབྱུང་ནས་གསུངས་པ་ལྟར་གསལ་པོར་བཀོད་ནས་མཇུག་ཏུ་རང་རེའི་ལྗོངས་འདིར་ཨྱོན་རིན་པོ་ཆེས་དངོས་སུ་ཞབས་ཀྱིས་བཅགས་ཏེ་བྱིན་གྱིས་བརླབས་པའི་གནས་ཆེན་ཡོངས་གྲགས་ཅན་བཅུ་ཐམ་གྱི་གྲངས་ཐོ་ཁོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. བྱོན་པའི་ དུས་ དང་ ལན་གྲངས: ཆོས་འབྱུང་ ལྟར་ གུ་རུ་ པདྨ་འབྱུང་གནས་ སྤྱི་ལོ་ ༧༤༦ ལུ་ འབྲུག་ལུ་ དང་པ་ བྱོན་ ཞིནམ་ལས་ ཕྱིས་ ཐེངས་ གཉིས་/ གསུམ་ ཕྱིར་ བྱོན་ཡོད་ ཟེར་ (ཆོས་འབྱུང་ ཁ་ཅིག་ལུ་ ཐེངས་ གསུམ)།
༢. རྒྱུ་མཚན: བུམ་ཐང་ ཆོས་མཁར་ གྱི་ རྒྱལ་པོ་ སིནྡྷུ་རཱ་ཛ་ ལྷ་ ཤེལ་གིང་དཀར་པོ་ གིས་ བླ་ ཕྲོགས་ཏེ་ ན་ཚ་ ཆེན་པོ་ ཕོགཔ་ལས་ བཅོས་ནིའི་དོན་ལུ་ སྤྱན་འདྲེན་ ཞུ་ཡི། གུ་རུ་ གིས་ ལྷ་འདྲེ་ ཚུ་ བཏུལ་ཏེ་ རྒྱལ་པོའི་ བླ་ སླར་ བསླུ། སིནྡྷུ་རཱ་ཛ་ དང་ རྒྱ་གར་ གྱི་ རྒྱལ་པོ་ ནཱ་གུ་ཌ་ གི་ བར་ན་ འཁྲུག་པ་ ཞི་བར་ མཛད། འབྲུག་ལུ་ སངས་རྒྱས་ཀྱི་ བསྟན་པ་ (གསང་སྔགས) དར་ནི་ དང་ མ་འོངས་ དོན་ལུ་ གཏེར་ སྦས།
༣. གནས་ཆེན་ (དཔེ - ལོ་པོན་གྱིས་ ཐོ་ ངེས་གཏན་བཟོ་དགོ): ༡ སྤ་རོ་ སྟག་ཚང་ སེང་གེ་ཕུག ༢ བུམ་ཐང་ སྐུ་རྗེས་ལྷ་ཁང་ ༣ ལྷུན་རྩེ་ སེང་གེ་རྫོང་ ༤ བཀྲ་ཤིས་གཡང་རྩེ་ སྒོམ་ཀོ་ར་ ༥ ཀྲོང་གསར་ སྣ་བྱི་ལྷ་ཁང་ ༦ མོང་སྒར་ ཨ་ཇ་གནས་ ༧ བུམ་ཐང་ སྟང་ རི་མོ་ཅན་ ༨ བུམ་ཐང་ ཐོ་བ་བྲག་ ༩ སྤ་རོ་ བྲག་དཀར་པོ་ ༡༠ བུམ་ཐང་ ཀུན་བཟང་བྲག (ཡང་ན་ གཞན)', null, '[{"point": "གུ་རུ་ འབྲུག་ལུ་ བྱོན་པའི་ དུས་ (སྤྱི་ལོ་ ༧༤༦ དང་ དུས་རབས་ ༨ པ) དང་ ལན་གྲངས་ (ཐེངས་ གཉིས་ ཡང་ན་ གསུམ - ཆོས་འབྱུང་ ལྟར) - ལོ་པོན་གྱིས་ ངེས་གཏན", "marks": 4}, {"point": "འབྱོན་དགོས་པའི་ རྒྱུ་མཚན་: བུམ་ཐང་ སིནྡྷུ་རཱ་ཛའི་ ན་ཚ་ (བླ་ ཤེལ་གིང་དཀར་པོས་ ཕྲོགས) བཅོས་ནི། ཆོས་རྒྱལ་ ནཱ་གུ་ཌ (ལྷོ་ཕྱོགས) དང་ འཁྲུག་པ་ ཞི་བ། ཆོས་ དར་ནི་ གཏེར་ སྦེད་ནི།", "marks": 5}, {"point": "གུ་རུས་ ཞབས་ཀྱིས་ བཅགས་པའི་ གནས་ཆེན་ བཅུ་ (དཔེ: སྤ་རོ་ སྟག་ཚང། བུམ་ཐང་ སྐུ་རྗེས་ལྷ་ཁང། ལྷུན་རྩེ་ སེང་གེ་རྫོང། བཀྲ་ཤིས་གཡང་རྩེ་ སྒོམ་ཀོ་ར། ཀྲོང་གསར་ སྣ་བྱི་ལྷ་ཁང། མོང་སྒར་ ཨ་ཇ་གནས། བུམ་ཐང་ སྟང་ རི་མོ་ཅན། བུམ་ཐང་ ཐོ་བ་བྲག སྤ་རོ་ བྲག་དཀར་པོ། ཨོ་རྒྱན་ཚེ་མོ - ལོ་པོན་གྱིས་ ཐོ་ ངེས་གཏན)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Dates, number of visits and the list of ten sacred sites differ between histories: a lopen must give the expected list."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2022, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

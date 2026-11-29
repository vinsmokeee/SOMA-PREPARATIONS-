-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དྲི་བ་ཀ༽ སྤྱོད་འཇུག་ལེའུ་བདུན་པ་ལས། དེ་ལྟར་བཟོད་པས་བརྩོན་འགྲུས་བརྩམ། །འདི་ལྟར་བརྩོན་ལ་བྱང་ཆུབ་གནས། །རླུང་མེད་གཡོ་བ་མེད་པ་བཞིན། །བསོད་ནམས་བརྩོན་འགྲུས་མེད་མི་འབྱུང་།། ཞེས་པའི་གཞུང་གི་འགྲེལ་བཤད་བཅུད་བསྡུས་ཤིག་དང་། བརྩོན་འགྲུས་ཀྱི་ངོ་བོའམ་མཚད་ཉིད། བརྩོན་འགྲུས་ཀྱི་མི་མཐུན་ཕྱོགས་དབྱེ་བ་དང་བཅས་པ་ངོས་འཛིན? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. གཞུང་གི་འགྲེལ་བཤད: ལེའུ་དྲུག་པར་ བཟོད་པ་བསྒོམས་པའི་རྗེས་སུ་ བཟོད་པ་དང་ལྡན་པས་ བརྩོན་འགྲུས་བརྩམ་དགོས། ག་ཅི་ལུ་ཟེར་བ་ཅིན་ བརྩོན་འགྲུས་ཡོད་པ་ལུ་ བྱང་ཆུབ་གནས་པ་ཨིན། དཔེར་ན་ རླུང་མེད་པ་ཅིན་ ཅ་ལ་ཚུ་ གཡོ་བ་མེད་དོ་བཟུམ་ བརྩོན་འགྲུས་མེད་པ་ཅིན་ བསོད་ནམས་ཀྱི་ཚོགས་ (དང་ ཡེ་ཤེས་ཀྱི་ཚོགས) ཡང་ མི་འབྱུང་ ཟེར་ བསྟན་ཡོད།
༢. ངོ་བོ/ མཚན་ཉིད: བརྩོན་འགྲུས་ནི་ དགེ་བ་ལ་སྤྲོ་བ་ (ཞེས་ རྩ་བར་ ''བརྩོན་གང་དགེ་ལ་སྤྲོ་བའོ།'')།
༣. མི་མཐུན་ཕྱོགས: ལེ་ལོ་ - (ཀ) སྙོམ་ལས་ཀྱི་ལེ་ལོ་ (ཉལ་བ་ དང་ བདེ་བ་ལ་ཞེན་པ); (ཁ) བྱ་བ་ངན་ཞེན་གྱི་ལེ་ལོ་ (འཇིག་རྟེན་གྱི་བྱ་བ་ མི་དགེ་བ་ལ་ཞེན་པ); (ག) སྒྱིད་ལུག་པའི་ལེ་ལོ་ (བདག་གིས་ མི་ནུས་ཟེར་ རང་ཉིད་ཁྱད་དུ་གསོད་པ)།', null, '[{"point": "རྩ་ཚིག་གི་འགྲེལ་བཤད་: བཟོད་པ་ལྡན་པས་ བརྩོན་འགྲུས་བརྩམ་དགོས། བརྩོན་འགྲུས་ལ་བྱང་ཆུབ་གནས། རླུང་མེད་ན་གཡོ་བ་མེད་པ་བཞིན་ བརྩོན་འགྲུས་མེད་ན་བསོད་ནམས་མི་འབྱུང་།", "marks": 4}, {"point": "བརྩོན་འགྲུས་ཀྱི་ངོ་བོ/ མཚན་ཉིད་: དགེ་བ་ལ་སྤྲོ་བ།", "marks": 2}, {"point": "མི་མཐུན་ཕྱོགས་ (ལེ་ལོ་) དང་དེའི་དབྱེ་བ་གསུམ་: སྙོམ་ལས་ཀྱི་ལེ་ལོ། བྱ་བ་ངན་ཞེན་གྱི་ལེ་ལོ། སྒྱིད་ལུག་པའི་ལེ་ལོ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ དང་པོ་སྤྱོད་འཇུག་ལེའུ་གཉིས་པར། རིན་ཆེན་སེམས་དེ་གཟུང་བར་བྱ་བའི་ཕྱིར། །དེ་བཞིན་གཤེགས་པ་རྣམས་དང་དམ་པའི་ཆོས། །དཀོན་མཆོག་དྲི་མ་མེད་དང་སངས་རྒྱས་སྲས། །ཡོན་ཏན་རྒྱ་མཚོ་རྣམས་ལ་ལེགས་པར་མཆོད།། ཅེས་པའི་གོ་དོན་མ་ནོར་བར་ཁྲོལ། གཉིས་པ་མཆོད་པ་འབུལ་བའི་ཡན་ལག་ལ་ནང་གསེས་ཀྱི་དབྱེ་བ་ག་ཚོད་ཡོད? གསུམ་པ་མཆོད་པ་ནི་དག་པ་རྣམ་པ་གསུམ་གྱི་སྒོ་ནས་མཆོད་དགོས་ཞེས་པའི་སྐབས། དག་པ་རྣམ་པ་གསུམ་གང་དང་གང་ལ་ངོས་འཛིན་དགོས་པ་ཡིན? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. གོ་དོན: བྱང་ཆུབ་ཀྱི་སེམས་རིན་པོ་ཆེ་འདི་ བཟུང་ནིའི་ཆེད་དུ་ དེ་བཞིན་གཤེགས་པ་ (སངས་རྒྱས) དང་ དམ་པའི་ཆོས་ དཀོན་མཆོག་དྲི་མ་མེད་པ་ དང་ སངས་རྒྱས་ཀྱི་སྲས་ (བྱང་སེམས་ དགེ་འདུན) ཡོན་ཏན་རྒྱ་མཚོ་ཅན་ཚུ་ལུ་ ལེགས་པར་མཆོད་པ་འབུལ་ནི་ཨིན། (ཡན་ལག་བདུན་པ་ནང་ལས་ མཆོད་པའི་ཡན་ལག)
༢. མཆོད་པའི་ཡན་ལག་གི་ དབྱེ་བ་: ལེའུ་གཉིས་པར་ - བདག་པོས་ཡོངས་སུ་མ་བཟུང་བའི་མཆོད་པ། ལུས་ཕུལ་བའི་མཆོད་པ། བདག་པོས་ཡོངས་སུ་བཟུང་བའི་མཆོད་པ། ཡིད་ཀྱིས་སྤྲུལ་པའི་མཆོད་པ། སྨོན་ལམ་གྱི་མཆོད་པ། བླ་ན་མེད་པའི་མཆོད་པ་ སོགས། (ལོ་པོན་གྱིས་ གྲངས་ ངེས་གཏན་བཟོ་དགོ)
༣. དག་པ་རྣམ་པ་གསུམ: (ལོ་པོན་གྱིས་ བལྟ་དགོ) མཆོད་ཡུལ་དག་པ། མཆོད་རྫས་དག་པ་ (ལོག་འཚོ་ལས་ མ་བྱུང་བ)། ཀུན་སློང་དག་པ་ (བྱང་ཆུབ་ཀྱི་སེམས་ཀྱིས་ ཟིན་པ)།', null, '[{"point": "རྩ་ཚིག་གི་གོ་དོན་: རིན་ཆེན་བྱང་ཆུབ་ཀྱི་སེམས་ (བཟུང་ནིའི་ཆེད) དེ་བཞིན་གཤེགས་པ་ དམ་ཆོས་ དགེ་འདུན་ (སངས་རྒྱས་སྲས) ལུ་ ལེགས་པར་མཆོད།", "marks": 4}, {"point": "མཆོད་པའི་ཡན་ལག་གི་དབྱེ་བ་ (ཡང་ན་ ཡན་ལག་བདུན་པ་ནང་ མཆོད་པའི་དབྱེ་བ་ - བདག་པོས་ཡོངས་སུ་བཟུང་བའི་མཆོད་པ། བདག་པོས་ཡོངས་སུ་མ་བཟུང་བའི་མཆོད་པ། ལུས་ཕུལ་བའི་མཆོད་པ། ཡིད་ཀྱིས་སྤྲུལ་པའི་མཆོད་པ། སྨོན་ལམ་གྱི་མཆོད་པ་ སོགས)", "marks": 3}, {"point": "དག་པ་རྣམ་པ་གསུམ་: (ལོ་པོན་གྱིས་ བལྟ་དགོ) - མཆོད་ཡུལ་/ མཆོད་རྫས་/ ཀུན་སློང་ (བསམ་པ) དག་པ", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "The three purities (དག་པ་རྣམ་པ་གསུམ) and the number of offering types: Claude is not sure what the examiner expects - a lopen must confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ དང་པོ་བཤེས་སྤྲིངས་རྩ་བར། གང་ལ་ཕ་དང་མ་དག་མཆོད་པ་ཡི། །རིགས་དེ་ཚངས་བཅས་སློབ་དཔོན་བཅས་པའང་ལགས། །དེ་དག་ལ་མཆོད་གྲགས་པར་འགྱུར་བ་དང་། །སླད་མ་ལ་ཡང་མཐོ་རིས་འགྱུར་བ་ལགས།། ཞེས་པའི་གཞུང་གི་གོ་དོན་འགྲེལ་བཤད་ཤོད། གཉིས་པ་མཐོ་རིས་ཞེས་པ་གནས་གང་ལ་ངོས་འཛིན་དགོས་པ་དང་། ལྷ་མ་ཡིན་རྣམས་མཐོ་རིས་ཀྱི་གྲངས་སུ་ཚུད་དམ་མི་ཚུད་རྒྱུ་མཚན་དང་བཅས་གསལ་པོར་བཀོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. གོ་དོན: རིགས་ ག་ནང་ ཕ་མ་ལུ་ མཆོད་ཅིང་བརྩི་མཐོང་ཡོད་པ་ཅིན་ རིགས་དེ་ ཚངས་པ་ དང་ སློབ་དཔོན་ ཡོད་པའི་ རིགས་དང་ མཚུངས། ཕ་མ་ལུ་ མཆོད་མི་ཚུ་ ཚེ་འདི་ལུ་ གྲགས་པ་ ཐོབ་ཅིང་ ཕྱི་མ་ལུ་ མཐོ་རིས་ལུ་ སྐྱེ་ནི་ཨིན། (ཕ་མའི་ དྲིན་ཆེ་བ་ དང་ དྲིན་ལན་ འཇལ་དགོཔ)
༢. མཐོ་རིས: བདེ་འགྲོ་ - ལྷ་དང་ མིའི་ གནས་ (ལྷག་པར་ ལྷའི་ཡུལ)།
༣. ལྷ་མ་ཡིན: ཆོས་མངོན་པའི་ ལུགས་ལ་ལུ་ འགྲོ་བ་ ལྔ་ལུ་ བསྡུས་ཏེ་ ལྷ་མ་ཡིན་ ལྷའི་ ཁོངས་ ཡང་ན་ ཡི་དྭགས་ དུད་འགྲོའི་ ཁོངས་སུ་ བཞག་ཡོད། འགྲོ་བ་ དྲུག་གི་ ལུགས་ལུ་ བདེ་འགྲོ་ གསུམ་ (ལྷ་ མི་ ལྷ་མ་ཡིན) ནང་ ཚུད་ཡོད་རུང་ ཕྲག་དོག་དང་ འཐབ་རྩོད་ཀྱི་ སྡུག་བསྔལ་ ཆེཝ་ལས་ ལ་ལུ་གིས་ མཐོ་རིས་ ངོ་མར་ མི་བརྩི། (ལོ་པོན་གྱིས་ བལྟ་དགོ)', null, '[{"point": "གཞུང་གི་གོ་དོན་: ཕ་མ་ལ་མཆོད་པའི་རིགས་ནི་ ཚངས་པ་དང་སློབ་དཔོན་དང་བཅས་པ། དེ་དག་ལ་མཆོད་ན་ ཚེ་འདིར་གྲགས་པ་ ཕྱི་མར་མཐོ་རིས།", "marks": 4}, {"point": "མཐོ་རིས་ = བདེ་འགྲོ་ (ལྷ་དང་མི) ཡང་ན་ ལྷའི་གནས།", "marks": 3}, {"point": "ལྷ་མ་ཡིན་ མཐོ་རིས་སུ་ཚུད་མ་ཚུད་ - རྒྱུ་མཚན་དང་བཅས་ (ལུགས་ལ་ལར་ འགྲོ་བ་ལྔར་ བསྡུས་ཏེ་ ལྷའི་ནང་ཚུད། ལ་ལར་ འགྲོ་བ་དྲུག་ ཚུད་ཀྱང་ ཕྲག་དོག་དང་འཐབ་རྩོད་ཀྱིས་ སྡུག་བསྔལ་ཆེ།)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ བཤེས་སྤྲིང་ལས་སློབ་དཔོན་ཀླུ་སྒྲུབ་ཀྱིས། རང་གིས་གཞན་ལ་ངག་ཚིག་སྨྲ་བའི་སྐབས་སུ་རྗོད་བྱེད་ཚིག་གི་སྤང་བླང་རྒྱལ་བས་ཇི་ལྟར་བཀའ་བསྩལ་ཡོད་ཅེས་གསུངས་འདུག? དེ་བཞིན་དུ་ཁ་ཟས་ཟ་བའི་དུས་སུ་ཡང་ཀུན་སློང་གང་གིས་སྒོས་ནས་བཟའ་དགོས་པར་གསུངས་ཡོད? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline)
༡. ངག་ཚིག་: བཤེས་སྤྲིངས་ནང་ སློབ་དཔོན་ཀླུ་སྒྲུབ་ཀྱིས་ རྒྱལ་བས་ ཚིག་ རྣམ་པ་ གསུམ་ གསུངས་ཡོད་ཟེར་ - ཡིད་དུ་འོང་བ་ སྦྲང་རྩི་ལྟར་ སྙན་པའི་ཚིག མེ་ཏོག་ལྟར་ བདེན་པའི་ཚིག མི་གཙང་བ་ལྟར་ ཡིད་དུ་མི་འོང་བའི་ ལོག་པའི་ (བརྫུན་) ཚིག། དེ་ལས་ དང་པོ་ གཉིས་ བླང་ ཐ་མ་ སྤང་དགོ།
༢. ཁ་ཟས་: ཟས་ནི་ སྨན་བཟུམ་སྦེ་ ཤེས་ཏེ་ ཆགས་སྡང་ མེད་པར་ དྲེགས་པ་ དང་ སྟོབས་དང་ མཛེས་པའི་ཆེད་དུ་ མེན་པར་ ལུས་ གནས་པ་ཙམ་གྱི་ཆེད་དུ་ བཟའ་དགོཔ་ (བསོད་ནམས་ ཆོས་སྤྱོད་ཀྱི་ རྟེན་ཆེད)།', null, '[{"point": "ངག་ཚིག་གི་སྤང་བླང་: རྒྱལ་བས་ ཚིག་ རྣམ་པ་གསུམ་ - སྦྲང་རྩི་ལྟར་ སྙན་པ། མེ་ཏོག་ལྟར་ བདེན་པ། མི་གཙང་བ་ལྟར་ ལོག་པ་ (བརྫུན) - མཐའ་མ་ སྤང་།", "marks": 5}, {"point": "ཁ་ཟས་ཟ་བའི་ ཀུན་སློང་: སྨན་ལྟར་ - ལུས་ གནས་པའི་ཆེད་ ཁོ་ན་ ཆགས་སྡང་ (དྲེགས་པ་ མཛེས་པ་ སྟོབས) མེད་པར་ བཟའ་ (བཤེས་སྤྲིངས་ ལྟར)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ དང་པོ་སྙན་ངག་གི་ལུས་བཤད་པའི་སྐབས་སུ་རྩ་བར། ལུས་ནི་རེ་ཞིག་འདོད་པ་ཡིས། །དོན་གྱི་རྣམ་བཅད་ཚིག་གི་ཕྲེང་།། ཞེས་པའི་གཞུང་དོན་དེས་ཅི་ཞིག་སྟོན་པ་དང་། གཉིས་པ་སྙན་ངག་གི་ལུས་ལ་དབྱེ་བ་ག་ཚོད་ཡོད་པ། གསུམ་པ་སྙན་ངག་གི་རྒྱན་གྱི་མཚན་ཉིད་དང་དབྱེ་བ་བཅས་རེ་རེ་བཞིན་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. གཞུང་དོན: སྙན་ངག་གི་ ལུས་ནི་ བརྗོད་པར་ འདོད་པའི་ དོན་གྱིས་ རྣམ་པར་ བཅད་པའི་ ཚིག་གི་ ཕྲེང་བ་ཨིན་ ཟེར་ སྟོན།
༢. ལུས་ཀྱི་ དབྱེ་བ: ཚིགས་བཅད་ (རྐང་པ་ ངེས་ཅན) ལྷུག་པ་ (རྐང་པ་ མ་ངེས་པ) སྤེལ་མ་ (གཉིས་ཀ་ སྤེལ་བ) ཟེར་ གསུམ།
༣. རྒྱན་: སྙན་ངག་ མཛེས་པར་ བྱེད་པའི་ ཆོས་ནི་ རྒྱན་ཨིན། དབྱེ་བ་ - ཐུན་མོང་མ་ཡིན་པའི་ རྒྱན་ (ལམ་གཉིས་ཀྱི་ ཡོན་ཏན་ བཅུ) དོན་རྒྱན་ (རང་བཞིན་བརྗོད་པ་ ལ་སོགས་པ་ སོ་ལྔ) སྒྲ་རྒྱན་ (ཟླས་དབྱེ) གབ་ཚིག་ (བཅུ་དྲུག)།', null, '[{"point": "''ལུས་ནི་རེ་ཞིག་འདོད་པ་ཡིས། །དོན་གྱི་རྣམ་བཅད་ཚིག་གི་ཕྲེང་།'' - སྙན་ངག་གི་ལུས་ནི་ བརྗོད་འདོད་ཀྱི་དོན་དང་ལྡན་པའི་ ཚིག་གི་ཕྲེང་བ།", "marks": 3}, {"point": "ལུས་ཀྱི་དབྱེ་བ་: ཚིགས་བཅད། ལྷུག་པ། སྤེལ་མ་ (གསུམ)", "marks": 3}, {"point": "རྒྱན་གྱི་མཚན་ཉིད་ (སྙན་ངག་གི་ མཛེས་པར་བྱེད་པའི་ ཆོས) དང་ དབྱེ་བ་ (ཐུན་མོང་མ་ཡིན་པའི་རྒྱན། དོན་རྒྱན་ ༣༥། སྒྲ་རྒྱན། གབ་ཚིག)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དང་པོ་རང་བཞིན་བརྗོད་པའི་རྒྱན་གྱི་མཚན་ཉིད་དང་། དབྱེ་བ་རྣམས་གསལ་པོར་བཀོད། གཉིས་པ། འགྲུལ་འཕྲིན་སྤུས་ལེགས་གཡས་པའི་སྤར་མོར་ཐོགས། །གཡོན་མཛུབ་སོར་གདུབ་བརྒྱན་པའི་བཀྲག་མདངས་འཚེར། །ལག་ཕད་ཕྲག་པར་འཕྱང་བའི་སྨིན་ལེགས་མ། །ཁྲོམ་འདིར་ཡིད་འཕྲོག་ཀུན་གྱི་གཙོ་མོར་སྣང་།། ཞེས་པའི་དཔེར་བརྗོད་དེ་རང་བཞིན་བརྗོད་པའི་རྒྱན་གང་གི་དཔེར་བརྗོད་ཡིན་ནམ་ངོས་འཛིན་གྱིས? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. མཚན་ཉིད: དངོས་པོ་ཚུ་གི་ རང་བཞིན་དང་ གནས་སྐབས་ སྣ་ཚོགས་ ཇི་ལྟར་ ཡོད་པ་ མངོན་སུམ་དུ་ གསལ་བར་ བརྗོད་པ།
༢. དབྱེ་བ: རིགས་ཀྱི་ རང་བཞིན་བརྗོད་པ། ཡོན་ཏན་གྱི་ རང་བཞིན་བརྗོད་པ། བྱ་བའི་ རང་བཞིན་བརྗོད་པ། རྫས་ཀྱི་ རང་བཞིན་བརྗོད་པ།
༣. དཔེར་བརྗོད: བུམོ་ཅིག་གི་ ལག་ན་ ཁ་པར་ (འགྲུལ་འཕྲིན) ཐོགས་པ་ དང་ སོར་གདུབ་ མཛེས་པའི་ རྣམ་པ་ (ཁོ་མོའི་ རྒྱན་དང་ བྱ་བ) ཇི་ལྟར་ཡོད་པ་ བརྗོད་ཡོདཔ་ལས་ (ཡོན་ཏན་ ཡང་ན་ བྱ་བའི་) རང་བཞིན་བརྗོད་པའི་ དཔེར་བརྗོད་ཨིན་པས། (ལོ་པོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ)', null, '[{"point": "རང་བཞིན་བརྗོད་པའི་རྒྱན་གྱི་ མཚན་ཉིད་: དངོས་པོའི་རང་བཞིན་ཇི་ལྟ་བ་ གསལ་བར་བརྗོད་པ།", "marks": 3}, {"point": "དབྱེ་བ་ བཞི་: རིགས། ཡོན་ཏན། བྱ་བ། རྫས་ ཀྱི་ རང་བཞིན་བརྗོད་པ།", "marks": 3}, {"point": "དཔེར་བརྗོད་འདི་ ངོས་འཛིན་ - (ལོ་པོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ) ཡོན་ཏན་/ རྫས་ ཀྱི་ རང་བཞིན་བརྗོད་པ་ - རྒྱུ་མཚན་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ ཆོས་དཔེ་དང་དངོས་དཔེའི་ཁྱད་པར་གསལ་པོར་བརྗོད་ནས། ཆོས་དཔེའི་དཔེར་བརྗོད་སྙན་པོ་ཞིག་བྲིས? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ཁྱད་པར: དཔེ་རྒྱན་གྱི་ ནང་ལས་ ཆོས་དཔེ་ ཟེར་མི་འདི་ དཔེ་དང་ དཔེ་ཅན་ གཉིས་ཀྱི་ མཚུངས་པའི་ ཆོས་ (ཡོན་ཏན) དངོས་སུ་ མིང་སྨོས་ཏེ་ བརྗོད་པ་ཨིན། དངོས་དཔེ་ ཟེར་མི་འདི་ མཚུངས་ཆོས་ མ་སྨོས་པར་ དཔེ་དང་ དཔེ་ཅན་ཐད་ཀར་ བཞིན་ ལྟར་ སོགས་ཀྱི་ སྒྲ་གིས་ སྦྱར་བ་ཨིན།
༢. དཔེར་བརྗོད: (དཔེ) ཟླ་བའི་ དཀར་མདངས་ ཇི་བཞིན་ དུ། །རྒྱལ་པོའི་ མཛད་པ་ དཀར་ཞིང་ གསལ། །...', null, '[{"point": "ཆོས་དཔེ་དང་ དངོས་དཔེའི་ ཁྱད་པར་: དངོས་དཔེ་ - དཔེ་དང་ དཔེ་ཅན་ གཉིས་ཀ་ མཚུངས་ཆོས་ གསལ་བར་ (བཞིན། ལྟར། འདྲ།) སྦྱར་བ། ཆོས་དཔེ་ - མཚུངས་པའི་ ཆོས་ དངོས་སུ་ བརྗོད་པ།", "marks": 5}, {"point": "ཆོས་དཔེའི་ དཔེར་བརྗོད་ སྙན་པོ་ཅིག (ཚིགས་བཅད་ ཀྲིག་ཀྲི)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ དང་པོ་སྙན་ངག་ཟེར་བའི་སྐབས་སུ་སྙན་ངག་མེ་ལོང་མ་ལས་བཤད་པའི་བརྗོད་བྱ་ཁོ་ན་ལ་གོ་དགོས་པ་ཡིན་ན? ཡང་ན་སྙན་ངག་མེ་ལོང་མའི་བརྗོད་བྱར་མ་བསྡུས་པའི་སྙན་ངག་གཞན་ཡང་ཡོད་པ་ཡིན་ན? རྒྱུ་མཚན་དང་བཅས་ཤོད། གཉིས་པ་བློ་ཟེ་དང་རྩང་མོ་རྣམས་སྙན་ངག་གི་ཁོངས་སུ་གཏོགས་དང་མི་གཏོགས? གཏོགས་ན་དཔེ་དང་དཔེ་ཅན་གྱི་རྣམ་པ་ལྡན་པའི་བློ་ཟེ་དང་རྩང་མོ་གང་རུང་སྙན་པོ་ཞིག་བཀོད་ནས་འགྲེལ་བཤད་དང་བཅས་བྲིས། མི་གཏོགས་ཟེར་ན་མ་གཏོགས་པའི་རྒྱུ་མཚན་ཅི་ཡོད་དྲོངས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. སྙན་ངག་ ཟེར་ཝ་ད་ སྙན་ངག་མེ་ལོང་མ་ནང་ བཤད་པའི་ བརྗོད་བྱ་ ཁོ་ན་ལུ་ མ་ཚད་པར་ ཚིག་ སྙན་ཞིང་ དོན་ མཛེས་པའི་ ཚིགས་བཅད་ ལྷུག་པ་ ཚུ་ ག་ར་ སྙན་ངག་གི་ ཁོངས་སུ་ ཚུདཔ་ཨིན། རྒྱུ་མཚན - མེ་ལོང་མ་འདི་ སྙན་ངག་གི་ ལམ་ལུགས་ བཀོད་པའི་ གཞུང་ཨིན་རུང་ སྙན་ངག་ ཡོངས་རྫོགས་ ཁོ་ན་ མེན།
༢. བློ་ཟེ་ དང་ རྩང་མོ་ - ཚིག་ སྙན་ཞིང་ དཔེ་དང་ དཔེ་ཅན་གྱི་ རྒྱན་ ལྡན་ཡོད་པ་ཅིན་ སྙན་ངག་གི་ ཁོངས་སུ་ གཏོགས་ཏེ་ ཡོད་ཟེར་ བཤད་ཚུགས། (དཔེ་ - བློ་ཟེ་ཅིག་ བཀོད་དེ་ དཔེ་དང་ དཔེ་ཅན་ ངོས་འཛིན་) ། ཡང་ན་ ཕལ་སྐད་ཀྱི་ གླུ་ཨིནམ་ལས་ མ་གཏོགས་ཟེར་ རྒྱུ་མཚན་ བཀོད་ཚུགས།', null, '[{"point": "སྙན་ངག་ ནི་ མེ་ལོང་མའི་ བརྗོད་བྱ་ ཁོ་ན་ མེན་པ་ - ཁ་ཆེ་དང་ བོད་ཀྱི་ སྙན་ངག་ (མགུར། གླུ་ ཞབས་དྲུང་ དང་ མི་ལའི་ མགུར་ ལ་སོགས) ཡང་ ཡོད་པ་ རྒྱུ་མཚན་དང་བཅས།", "marks": 5}, {"point": "བློ་ཟེ་ དང་ རྩང་མོ་ སྙན་ངག་གི་ ཁོངས་སུ་ གཏོགས་མི་གཏོགས་ - རང་གི་ ལྟ་བ་ རྒྱུ་མཚན་དང་ དཔེ་ (དཔེ་དང་ དཔེ་ཅན་ ལྡན་པའི་ བློ་ཟེ/ རྩང་མོ་ ཅིག) འགྲེལ་བཤད", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Claude is NOT sure of the expected answer here (poetics classifications and examples): the marking guide is only a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ སྙན་ངག་གི་ལམ་ནས་འབྲུག་རྒྱལ་ཁབ་ནང་སྐྱིད་ཉམས་ལྡན་པའི་སྐོར་སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་དང་། མི་དབང་རིམ་བྱོན་རྣམས་སྐུ་དྲིན་ཆེ་བའི་སྐོར་སྙན་རྩོམ་ཤོ་ལོ་ཀ་གཉིས་བཅས་ཡོངས་བསྡོམས་སྙན་ཞིང་འཇེབས་པའི་སྙན་རྩོམ་ཤོ་ལོ་ཀ་བཞི་རྩོམས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འབྲུག་གི་ སྐྱིད་ཉམས:
རི་བོ་ སྔོན་པོས་ བསྐོར་བའི་ ལྗོངས་ བཟང་ འདིར། །ཆུ་བོ་ དྭངས་མའི་ སྒྲ་དབྱངས་ སྙན་པར་ གྲག །ཞི་བདེའི་ དཔལ་ ལྡན་ འབྲུག་ཡུལ་ ལྷོ་མོན་ ལྗོངས། །ཆོས་དང་ སྲིད་ཀྱི་ བདེ་སྐྱིད་ འཕེལ་བའི་ གནས།
ནགས་ཚལ་ ལྗོན་པས་ མཛེས་པའི་ རི་ཁྲོད་ ན། །བྱ་དང་ རི་དྭགས་ དགའ་ཞིང་ རོལ་བའི་ ཡུལ།།
མི་དབང་རིམ་བྱོན་གྱི་ སྐུ་དྲིན:
གོང་མ་ རིམ་བྱོན་ མི་དབང་ ཡབ་སྲས་ ཀྱིས། །ཐུགས་རྗེས་ རྒྱལ་ཁབ་ སྐྱོང་བའི་ བཀའ་དྲིན་ ཆེ། །རང་དབང་ རང་བཙན་ སྲུང་བའི་ མཛད་པ་ ཡིས། །འབྲུག་མི་ ཡོངས་ ལ་ བདེ་སྐྱིད་ ཉི་མ་ ཤར།
(ལོ་པོན་གྱིས་ ཚིགས་བཅད་ཀྱི་ ཚད་ དང་ རྒྱན་ བལྟ་དགོ)', null, '[{"point": "འབྲུག་གི་ སྐྱིད་ཉམས་ཀྱི་ སྐོར་ ཤོ་ལོ་ཀ་ གཉིས་ (རྐང་པ་ བཞི་ རེ། ཚིག་ སྙན་ རྒྱན་ ལྡན)", "marks": 4}, {"point": "མི་དབང་རིམ་བྱོན་གྱི་ སྐུ་དྲིན་ སྐོར་ ཤོ་ལོ་ཀ་ གཉིས", "marks": 4}, {"point": "ཚིགས་བཅད་ཀྱི་ ཚད་ (ཡི་གེ་ གྲངས་ མཉམ་པ) དང་ སྙན་ཞིང་ འཇེབས་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Model verses written by Claude only as an example; any well-formed, original shloka on the topic earns marks - a lopen must judge."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་བཞི་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ དང་པོ་མཐའ་བཞི་སྐྱེ་བ་འགོག་པའི་དམ་བཅའ་བཞི་གང་དང་གང་ཡིན? གཉིས་པ་མཐའ་བཞི་སྐྱེ་བ་འགོག་པ་ལ་བརྟེན་ནས་ནང་པའི་བསྟན་པ་ལ་ཕན་ཐོགས་ཅི་ཡོད? (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. དམ་བཅའ་ བཞི་ (དབུ་མ་འཇུག་པ་ ལེའུ་ དྲུག་པ་ / རྩ་ཤེས): དངོས་པོ་ རང་ལས་ སྐྱེ་བ་ མ་ཡིན་ (གྲངས་ཅན་པའི་ ལུགས་ འགོག) གཞན་ལས་ སྐྱེ་བ་ མ་ཡིན་ (ནང་པ་ དངོས་སྨྲ་བའི་ ལུགས་ འགོག) གཉིས་ཀ་ལས་ སྐྱེ་བ་ མ་ཡིན་ (གཅེར་བུ་པ) རྒྱུ་མེད་ལས་ སྐྱེ་བ་ མ་ཡིན་ (རྒྱང་འཕེན་པ)།
༢. ཕན་ཐོགས: མཐའ་བཞིའི་ སྐྱེ་བ་ བཀག་པས་ དངོས་པོ་ ཐམས་ཅད་ རང་བཞིན་གྱིས་ སྟོང་པར་ ངེས་ཏེ་ བདག་མེད་ རྟོགས། རྟག་ཆད་ཀྱི་ མཐའ་ལས་ གྲོལ་བའི་ དབུ་མའི་ ལམ་ སྟོན། ཀུན་རྫོབ་ཏུ་ རྟེན་འབྲེལ་ དང་ ལས་རྒྱུ་འབྲས་ བསླུ་མེད་ དུ་ འཐད། ཕྱི་རོལ་པ་ དང་ དངོས་སྨྲ་བའི་ ལོག་རྟོག་ སེལ་ཏེ་ ནང་པའི་ བསྟན་པ་ དག་པར་ བཞག', null, '[{"point": "མཐའ་བཞི་སྐྱེ་བ་འགོག་པའི་ དམ་བཅའ་ བཞི་: བདག་ལས་ མ་ཡིན། གཞན་ལས་ མ་ཡིན། གཉིས་ལས་ མ་ཡིན། རྒྱུ་མེད་ལས་ མ་ཡིན། (བདག་ལས་མ་ཡིན་གཞན་ལས་ལྟ་ག་ལ། །གཉིས་ཀ་ལས་མིན་རྒྱུ་མེད་པར་ཡོད་མིན།)", "marks": 6}, {"point": "ཕན་ཐོགས་: དངོས་པོ་ རང་བཞིན་གྱིས་ སྐྱེ་བ་ མེད་པར་ ངེས་ཏེ་ སྟོང་ཉིད་ རྟོགས། རྟག་ཆད་ཀྱི་ མཐའ་ སེལ། ཕྱི་རོལ་པའི་ ལོག་ལྟ་ (གྲངས་ཅན། རྒྱང་འཕེན) འགོག རྟེན་འབྱུང་ དང་ ལས་རྒྱུ་འབྲས་ ཀུན་རྫོབ་ཏུ་ འཐད། ཐར་པ་ ཐོབ་ཐབས།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་བཞི་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དབུ་མ་འཇུག་པའི་ནང་དུ་བྱང་ཆུབ་སེམས་དཔའི་ས་དྲུག་པའི་མིང་ལ་མངོན་དུ་གྱུར་པ་ཞེས་བྱ་བའི་རྒྱུ་མཚན་གང་ཡིན? དེ་བཞིན་སེམས་བསྐྱེད་དྲུག་པའི་རྩ་བར། སོ་སོ་སྐྱེ་བོའི་དུས་ནའང་སྟོང་པ་ཉིད་ཐོས་ནས། །ནང་དུ་རབ་ཏུ་དགའ་བ་ཡང་དང་ཡང་དུ་འབྱུང༌། །རབ་ཏུ་དགའ་བ་ལས་བྱུང་མཆི་མས་མིག་བརླན་ཞིང༌། །ལུས་ཀྱི་བ་སྤུ་ལྡང་བར་འགྱུར་བ་གང་ཡིན་པ། །དེ་ལ་རྫོགས་པའི་སངས་རྒྱས་བློ་ཡི་ས་བོན་ཡོད། །དེ་ཉིད་ཉེ་བར་བསྟན་པའི་སྣོད་ནི་དེ་ཡིན་ཏེ། །དེ་ལ་དམ་པའི་དོན་གྱི་བདེན་པ་བསྟན་པར་བྱ།། ཞེས་པའི་འགྲེལ་བཤད་ཚང་ལ་མ་ནོར་བ་ཞིག་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline)
༡. མིང་གི་ རྒྱུ་མཚན: བྱང་སེམས་ས་ དྲུག་པ་ནང་ ཤེས་རབ་ཀྱི་ ཕ་རོལ་ཏུ་ཕྱིན་པ་ ལྷག་པར་ ཕུལ་དུ་ བྱུང་སྟེ་ རྟེན་ཅིང་འབྲེལ་བར་ འབྱུང་བའི་ དེ་ཁོ་ན་ཉིད་ (སྟོང་ཉིད) མངོན་དུ་ གྱུར་ཏེ་ སངས་རྒྱས་ཀྱི་ ཆོས་ ཚུ་ མངོན་སུམ་དུ་ གཟིགས་པ་ལས་ ''མངོན་དུ་གྱུར་པ་'' ཟེར།
༢. འགྲེལ་བཤད: སོ་སོ་སྐྱེ་བོའི་ དུས་ ནང་ཡང་ སྟོང་པ་ཉིད་ ཐོས་པ་ ཙམ་གྱིས་ སེམས་ནང་ དགའ་བ་ ཡང་ཡང་ སྐྱེ་སྟེ་ དགའ་བའི་ མཆི་མས་ མིག་ བརླན་ཞིང་ ལུས་ཀྱི་ བ་སྤུ་ ལྡང་ནི་ ཡོད་པ་ཅིན་ མི་དེ་ལུ་ རྫོགས་པའི་ སངས་རྒྱས་ཀྱི་ བློའི་ ས་བོན་ ཡོདཔ་ཨིན། མི་དེ་ སྟོང་ཉིད་ ཉེ་བར་ བསྟན་པའི་ སྣོད་ ལྡན་ཨིནམ་ལས་ དེ་ལུ་ དམ་པའི་ དོན་གྱི་ བདེན་པ་ (དོན་དམ་བདེན་པ) བསྟན་དགོ། སྣོད་ མ་ལྡན་པ་ལུ་ བསྟན་པ་ཅིན་ ལོག་པར་ རྟོག་སྟེ་ ཆད་ལྟ་ ལུ་ ལྷུང་ནིའི་ ཉེན་ཁ་ ཡོད།', null, '[{"point": "ས་དྲུག་པ་ མངོན་དུ་གྱུར་པ་ ཟེར་བའི་ རྒྱུ་མཚན་: ཤེས་རབ་ཀྱི་ ཕ་རོལ་ཏུ་ཕྱིན་པ་ ཁྱད་པར་དུ་ གྱུར་ཏེ་ རྟེན་འབྱུང་/ སྟོང་ཉིད་ དང་ སངས་རྒྱས་ཀྱི་ ཆོས་ མངོན་དུ་ གྱུར་པ།", "marks": 4}, {"point": "རྩ་ཚིག་གི་ འགྲེལ་བཤད་: སོ་སོ་སྐྱེ་བོ་ ཡང་ སྟོང་ཉིད་ ཐོས་པ་ ཙམ་གྱིས་ ནང་ནས་ དགའ་བ་ མཆི་མ་ བ་སྤུ་ ལྡང་བ་ - སྟོང་ཉིད་ བསྟན་པའི་ སྣོད་ ལྡན་པའི་ རྟགས། དེ་ལ་ རྫོགས་སངས་ཀྱི་ བློའི་ ས་བོན་ ཡོད། དེ་ལ་ དོན་དམ་བདེན་པ་ བསྟན་དགོ", "marks": 6}, {"point": "ལྟག་ཁར་ སྣོད་ མིན་ལུ་ བསྟན་ན་ ཉེས་པ་ (སྐུར་འདེབས་) ཡང་ བཀོད་པ་ ཅིག་ ཡོད་ན་ ལེགས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་བཞི་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ ཐོག་མར་མངོན་པ་མཛོད་ལས་གསུངས་པའི་སེམས་དང་སེམས་བྱུང་གི་མཚན་ཉིད་ཞོག? དེ་ནས་དེང་སང་སེམས་ཁམས་རིག་པ་དང་ཀླད་རྩའི་ཚན་རིག་པ་རྣམས་ཀྱིས་སེམས་ནི་ཕལ་ཆེར་ཀླད་རྩ་ལས་ཐ་དད་མེད་པར་བཤད་སྲོལ་ཡོངས་གྲགས་ཡོད་པར་ཁྱོད་ཀྱིས་དེ་ལ་མངོན་པ་ནས་བཤད་པའི་སེམས་ཀྱི་རྣམ་གཞག་གཞིར་བཞག་བྱས་ནས་དགག་པ་ཚད་ཐུབ་ཅིག་རྒྱོབ། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. སེམས: ཡུལ་གྱི་ ངོ་བོ་ ཙམ་ འཛིན་པའི་ གསལ་ཞིང་ རིག་པ། མངོན་པ་ ནང་ ''སེམས་དང་ ཡིད་དང་ རྣམ་ཤེས་ དོན་གཅིག་'' ཟེར།
༢. སེམས་བྱུང: སེམས་དང་ མཚུངས་པར་ ལྡན་ཏེ་ ཡུལ་གྱི་ ཁྱད་པར་ (ཚོར་བ་ འདུ་ཤེས་ སོགས) འཛིན་པ། སེམས་དང་ སེམས་བྱུང་ མཚུངས་ལྡན་ ལྔ་ཡིས་ མཚུངས།
༣. དགག་པ: དེང་སང་ ཚན་རིག་པ་ ལ་ལུ་གིས་ སེམས་ ནི་ ཀླད་རྩ་ ལས་ ཐ་དད་ མེད་ཟེར་ བཤད། ཨིན་རུང་ - (ཀ) སེམས་ ནི་ གསལ་ཞིང་ རིག་པའི་ ངོ་བོ་ ཨིནམ་ལས་ གཟུགས་ཅན་ (ཀླད་རྩ) དང་ ངོ་བོ་ མི་གཅིག (ཁ) རྒྱུ་ ཉེར་ལེན་ མཐུན་པ་ ལས་ འབྲས་བུ་ སྐྱེ་དགོཔ་ལས་ སེམས་ཀྱི་ ཉེར་ལེན་ སེམས་ སྔ་མ་ ཨིན་ ཀླད་རྩ་ ནི་ ལྷན་ཅིག་བྱེད་རྐྱེན་ ཙམ། (ག) ཚེ་སྔ་མའི་ དྲན་པ་ ཡོད་མི་ དང་ སྒོམ་གྱི་ ཉམས་མྱོང་ཚུ་གིས་ སེམས་ རྒྱུན་ ཆད་མེད་པ་ སྟོན། དེ་འབདཝ་ལས་ ཀླད་རྩ་ སེམས་ཀྱི་ རྟེན་ ཨིན་རུང་ སེམས་ རང་ མེན།', null, '[{"point": "སེམས་ཀྱི་ མཚན་ཉིད་: ཡུལ་གྱི་ ངོ་བོ་ ཙམ་ འཛིན་པའི་ རིག་པ་ (རྣམ་ཤེས) - མངོན་པ་ནང་ སེམས་ ཡིད་ རྣམ་ཤེས་ དོན་གཅིག", "marks": 3}, {"point": "སེམས་བྱུང་གི་ མཚན་ཉིད་: སེམས་དང་ མཚུངས་ལྡན་ ཡུལ་གྱི་ ཁྱད་པར་ འཛིན་པ། མཚུངས་ལྡན་ ལྔ་ (རྟེན་ དམིགས་པ་ རྣམ་པ་ དུས་ རྫས་)", "marks": 3}, {"point": "ཀླད་རྩའི་ ཚན་རིག་གི་ བཤད་པ་ལུ་ དགག་པ་ ཚད་ཐུབ་: སེམས་ ནི་ གསལ་ཞིང་ རིག་པ་ - གཟུགས་མེད། རྒྱུ་ཉེར་ལེན་ སེམས་སྔ་མ། ལུས་ཀྱི་ རྒྱུ་ ལས་ སེམས་ མི་སྐྱེ། ཀླད་པ་ རྟེན་ ཙམ་ (ལྷན་ཅིག་བྱེད་རྐྱེན)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing.", "Open question (critique of ''mind = brain''): accept any well-reasoned answer based on Abhidharma."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་བཞི་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ མངོན་པ་མཛོད་གནས་གསུམ་པ་འཇིག་རྟེན་བསྟན་པར། དེ་ལ་སྣོད་ཀྱི་འཇིག་རྟེན་གྱི། །གནས་པར་འདོད་པའི་འོག་དག་གི། །རླུང་གི་དཀྱིལ་འཁོར་རྔམས་སུ་ནི། །ས་ཡ་དྲུག་འབུམ་གྲངས་མེད་དོ། །ཆུ་རྔམས་འབུམ་ཕྲག་བཅུ་གཅིག་དང་། །སྟོང་ཕྲག་དག་ནི་ཉི་ཤུའོ། །ཕྱིས་ནི་རྔམས་སུ་འབུམ་ཕྲག་བརྒྱད། །ལྷག་མ་དག་ནི་གསེར་དུ་འགྱུར།། ཞེས་པའི་གཞུང་ལས་འཕྲོས་པའི་ཕྱི་སྣོད་ཀྱི་འཇིག་རྟེན་ཆགས་ཚུལ་གྱི་རིམ་པ་སྙིང་བསྡུས་ཤིག་ཤོད། དེ་དང་ལྷན་དུ་ནང་པའི་བཤད་པ་དེ་ཚན་རིག་གི་བཤད་པ་དང་མཐུན་མི་མཐུན་ཁྱོད་རང་གིས་གང་ཤེས་ཤིག་ཀྱང་ཁོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. ཆགས་ཚུལ: སེམས་ཅན་གྱི་ ལས་ཀྱི་ དབང་གིས་ ནམ་མཁའ་ལུ་ རླུང་ ལྡང་སྟེ་ རླུང་གི་ དཀྱིལ་འཁོར་ (མཐུག་ཚད་ དཔག་ཚད་ ས་ཡ་ དྲུག་ འབུམ་ གྲངས་མེད) ཆགས། དེའི་ སྟེང་ལུ་ ཆུའི་ དཀྱིལ་འཁོར་ (དཔག་ཚད་ འབུམ་ཕྲག་ བཅུ་གཅིག་ དང་ སྟོང་ཕྲག་ ཉི་ཤུ) ཆགས། ཕྱིས་ ཆུ་ དེ་ རླུང་གིས་ བསྲུབས་ཏེ་ སྟེང་ཆ་ དཔག་ཚད་ འབུམ་ཕྲག་ བརྒྱད་ ཡོད་མི་ ལྷག་མ་ གསེར་གྱི་ ས་གཞི་ ལུ་ གྱུར། དེའི་ སྟེང་ལུ་ རི་རབ་ གསེར་རི་ བདུན་ གླིང་བཞི་ གླིང་ཕྲན་ ལྕགས་རི་ ཚུ་ རིམ་བཞིན་ ཆགས།
༢. ཚན་རིག་དང་ བསྡུར་ན: འཇིག་རྟེན་ ཆགས་ འཇིག་ ཀྱི་ རྒྱུན་ (ཆགས་ གནས་ འཇིག་ སྟོང) དང་ རྡུལ་ཕྲན་ ལས་ ཆགས་པ་ ལ་སོགས་ ཆ་ ལ་ལུ་ ཚན་རིག་དང་ མཐུན། རི་རབ་ དང་ གླིང་བཞིའི་ བཀོད་པ་ དང་ ཚད་ ཚུ་ ཚན་རིག་གི་ ས་གོར་ དང་ ཉི་མའི་ཁྱིམ་ གྱི་ བཤད་པ་ དང་ མི་མཐུན། (ལུགས་ ཁ་ཅིག་ལུ་ དྲང་དོན་ ཟེར་ བཤད)', null, '[{"point": "ཕྱི་སྣོད་ཀྱི་ འཇིག་རྟེན་ ཆགས་ཚུལ་ - རླུང་གི་ དཀྱིལ་འཁོར་ (རྔམས་ ས་ཡ་ དྲུག་འབུམ་ གྲངས་མེད) - ཆུའི་ དཀྱིལ་འཁོར་ (རྔམས་ འབུམ་ ༡༡ དང་ སྟོང་ ༢༠) - འདི་ལས་ འབུམ་ ༨ ལྷག་མ་ གསེར་གྱི་ ས་གཞི་ - རི་རབ་ གླིང་བཞི་ ལྕགས་རི་ (ཆགས་ ལྔ་/ ཆགས་ཚུལ་ རིམ་པ)", "marks": 8}, {"point": "ཚན་རིག་གི་ བཤད་པ་ (སྐར་ཚོགས། ཉི་མའི་ཁྱིམ་ རྒྱས། བར་སྣང་) དང་ མཐུན་ མི་མཐུན་ - རང་གི་ ལྟ་བ་ རྒྱུ་མཚན་", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ མི་དབང་འབྲུག་རྒྱལ་བཞི་པ་ ༧ དཔལ་འཇིགས་མེད་སེངྒེ་དབང་ཕྱུག་མཆོག་གི་མཛད་རྣམ་མཐའ་ཡས་པ་རྣམས་ལས་ཁྱོད་རང་གི་བསམ་ཚུལ་ལྟར་མཛད་རྣམ་རྩ་ཆེ་བ་བདུན་ངོས་འཛིན་ནས། མཛད་རྣམ་བདུན་པོ་དེ་རྣམས་རེ་རེ་བཞིན་གྱི་བཤད་པ་བཅུད་བསྡུས་དོན་མཚམས་རེ་ལས་མི་ཉུང་བར་ཤོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline)
༡. རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ - ཡར་རྒྱས་ཀྱི་ ལྟ་བ་ གཞི་བཙུགས་ གནང་སྟེ་ དཔལ་འབྱོར་ ལམ་སྲོལ་ ཁོར་ཡུག་ གཞུང་སྐྱོང་ལེགས་ལྡན་ ཆ་སྙོམས་ བཟོ་ཡི།
༢. དབང་ཚད་ ཕྱིར་སྤེལ་ - སྤྱི་ལོ་ ༡༩༨༡ ལུ་ རྫོང་ཁག་ཡར་རྒྱས་ཚོགས་འདུ་ ༡༩༩༡ ལུ་ རྒེད་འོག་ཡར་རྒྱས་ཚོགས་ཆུང་ ༡༩༩༨ ལུ་ ལྷན་རྒྱས་ལུ་ ལག་ལེན་ དབང་ཚད་ ཕུལ་ཡི།
༣. རྩ་ཁྲིམས་ཆེན་མོ་ དང་ དམངས་གཙོ་ - ༢༠༠༡ ལུ་ རྩ་ཁྲིམས་ བཞེངས་ནིའི་ བཀའ་ཕབ་ གནང་སྟེ་ མི་སེར་ལུ་ དབང་ཚད་ གསོལ་རས་ སྦེ་ གནང་ཡི།
༤. ཉེན་སྲུང་ - ༢༠༠༣ ལུ་ རང་ཉིད་ དམག་ལུ་ ཕེབས་ཏེ་ གཡིབ་དམག་ ཕྱི་ཁར་ བཏོན་ རྒྱལ་ཁབ་ཀྱི་ ཉེན་སྲུང་ བསྐྱངས་ཡི།
༥. ཁོར་ཡུག་ སྲུང་སྐྱོབ་ - ནགས་ཚལ་ བརྒྱ་ཆ་ ༦༠ ལས་ མ་ཉུང་བ་ སྲུང་ནིའི་ སྲིད་བྱུས་ དང་ སྲུང་སྐྱོབ་ས་ཁོངས།
༦. དཔལ་འབྱོར་ - ཆུ་གློག་ (ཆུ་ཁ་ ཀུ་རི་ཆུ་ ཐ་ལ) ལས་ རང་མགོ་རང་འདྲོང་ ཡར་རྒྱས་ དང་ ཤེས་རིག་ གསོ་བ་ རིན་མེད།
༧. རྒྱལ་སྲིད་ ཕྱག་འགན་ - ༢༠༠༦ ལུ་ རྒྱལ་སྲས་ ལུ་ རྒྱལ་སྲིད་ ཕྱག་འགན་ གནང་སྟེ་ དམངས་གཙོའི་ འགྱུར་བ་ ཞི་བདེ་ཐོག་ བྱུང་ཡི།
(ཨང་རེ་རེ་ལུ་ དོན་མཚམས་ཅིག་ ལས་ མ་ཉུང་བར་ བཤད་དགོ)', null, '[{"point": "མི་དབང་འབྲུག་རྒྱལ་བཞི་པའི་ མཛད་རྣམ་ རྩ་ཆེ་བ་ བདུན་ ངོས་འཛིན་ (དཔེ - རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས། ལྷན་ཚོགས་དབང་ཚད་ ཕྱིར་སྤེལ (༡༩༨༡ DYT ༡༩༩༡ GYT ༡༩༩༨ ལྷན་རྒྱས་) ། རྩ་ཁྲིམས་ཆེན་མོ་ དང་ དམངས་གཙོ། ༢༠༠༣ ལོའི་ ཉེན་སྲུང་ (གཡིབ་དམག་ ཕྱི་བཏོན)། ཁོར་ཡུག་ སྲུང་སྐྱོབ། ཆུ་གློག། ཤེས་རིག་དང་ གསོ་བ། ཆོས་དང་ ལམ་སྲོལ་ སྲུང་སྐྱོབ། རྒྱལ་སྲིད་ ཕྱག་འགན་ ཕུལ་བ ༢༠༠༦)", "marks": 7}, {"point": "མཛད་རྣམ་ རེ་རེ་ལུ་ བཤད་པ་ བཅུད་བསྡུས་ དོན་མཚམས་ རེ་ (ཕན་ཐོགས་ དང་ དཔེ)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ སྤྱིར་བཏང་ནང་པ་སངས་རྒྱས་པའི་ཆོས་ལ་གྲུབ་མཐའི་དབྱེ་བ་ག་ཚོད་ཡོད་པ་དང་། དབྱེ་བ་དེ་ལྟར་གྱེས་པའི་རྒྱུ་མཚན་ཅི་ཡིན་པ། ལྷག་པར་གསང་སྔགས་ཀྱི་ཆོས་རྣམས་གྲུབ་མཐའ་གང་དུ་གཏོགས་པ་དང་། མདོ་སྔགས་གཉིས་ཀྱི་ཁྱད་པར་གཙོ་བོ་གང་ལ་ཐུག་པ། དེ་བཞིན་རང་རེའི་ཆོས་ལྡན་རྒྱལ་ཁབ་འདིར་དར་བའི་ནང་པའི་གྲུབ་མཐའ་ནི་གང་ཡིན་པ། དེ་ཇི་ལྟར་དར་བའི་དར་ཚུལ་སྙིང་བསྡུས་ཤིག་དང་། ཡང་གྲུབ་མཐའ་གཞན་རྣམས་འབྲུག་ལ་མ་དར་བའི་སྒྲུབ་བྱེད་ཡང་དག་བཅས་དྲི་བ་རེ་རེ་བཞིན་གྱི་ལན་མ་ཆད་པར་གསལ་པོར་བཀོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ་ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. དབྱེ་བ: ནང་པའི་ གྲུབ་མཐའ་ སྨྲ་བ་ བཞི་ - བྱེ་བྲག་ཏུ་སྨྲ་བ། མདོ་སྡེ་པ། སེམས་ཙམ་པ། དབུ་མ་པ། རྒྱུ་མཚན: སྟོན་པས་ གདུལ་བྱའི་ ཁམས་དབང་བསམ་པ་ མི་འདྲ་བ་ལུ་ དགོངས་ཏེ་ བཀའ་ འཁོར་ལོ་ རིམ་པ་ གསུམ་ གསུངས་པ་ལས་ ལྟ་བའི་ ཁྱད་པར་ བྱུང་།
༢. གསང་སྔགས: ལྟ་བའི་ ཆ་ལུ་ དབུ་མ་པ་ ལུ་ གཏོགས། མདོ་སྔགས་ཀྱི་ ཁྱད་པར: ལྟ་བ་ གཅིག་ ཨིན་རུང་ སྔགས་ནི་ ཐབས་ མང་ཞིང་ དཀའ་བ་ མེད་པ་ དབང་པོ་ རྣོན་པོ་ལུ་ དགོངས་པ་ མྱུར་དུ་ འབྲས་བུ་ ཐོབ་པ་ (ཐབས་ཀྱི་ ཁྱད་པར)།
༣. འབྲུག་ལུ་ དར་བ: དབུ་མའི་ ལྟ་བ་ - འབྲུག་པ་བཀའ་བརྒྱུད་ (ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ ༡༣ དུས་རབས། ཞབས་དྲུང་ ༡༦༡༦) དང་ རྙིང་མ་ (གུ་རུ་རིན་པོ་ཆེ་ ༨ དུས་རབས། ཀློང་ཆེན་པ། པདྨ་གླིང་པ)། ཞབས་དྲུང་གིས་ གཞུང་གྲྭ་ཚང་ གཞི་བཙུགས་ གནང་ཡི།
༤. གཞན་ མ་དར་བའི་ སྒྲུབ་བྱེད: བྱེ་སྨྲ་ མདོ་སྡེ་ སེམས་ཙམ་ཚུ་ འབྲུག་ལུ་ སློབ་གཉེར་གྱི་ གཞུང་ ཙམ་ ཨིན། ཉམས་ལེན་གྱི་ བརྒྱུད་པ་ དང་ དགོན་སྡེ་ མེད། ཐེག་ཆེན་ དབུ་མ་ དང་ གསང་སྔགས་ ལུ་ གཙོ་བོར་ བཏོན་ཏེ་ ཡོད།', null, '[{"point": "གྲུབ་མཐའི་ དབྱེ་བ་ བཞི་ (བྱེ་བྲག་སྨྲ་བ། མདོ་སྡེ་པ། སེམས་ཙམ་པ། དབུ་མ་པ) དང་ གྱེས་པའི་ རྒྱུ་མཚན་ (གདུལ་བྱའི་ བློ་ཁ་ མཐུན་པར་ བསྟན་པ། ལྟ་བའི་ ཁྱད་པར)", "marks": 4}, {"point": "གསང་སྔགས་ དབུ་མའི་ ལྟ་བ་ལུ་ གཏོགས་པ། མདོ་སྔགས་ཀྱི་ ཁྱད་པར་ - ལྟ་བ་ གཅིག་ ཐབས་ ཁྱད་པར་ (ཐབས་ མང་བ། དཀའ་བ་ མེད་པ། མྱུར་བ། དབང་པོ་ རྣོན་པོ)", "marks": 4}, {"point": "འབྲུག་ལུ་ དར་བའི་ གྲུབ་མཐའ་ (དབུ་མ་ - འབྲུག་པ་བཀའ་བརྒྱུད་ དང་ རྙིང་མ) དང་ དར་ཚུལ་ (གུ་རུ། ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ། ཞབས་དྲུང་། པདྨ་གླིང་པ) གྲུབ་མཐའ་ གཞན་ མ་དར་བའི་ སྒྲུབ་བྱེད", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2023, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

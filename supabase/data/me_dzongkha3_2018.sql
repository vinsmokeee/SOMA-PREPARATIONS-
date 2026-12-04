-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དྲི་བ་ཀ༽ རྩ་ཚིག་གི་གོ་དོན་ལྟར་ བྱང་ཆུབ་ཀྱི་སེམས་འདི་ཉིད་རང་རྒྱུད་དུ་བསྐྱེད་པ་ལ་ཕན་པ་གསུམ་སྦེ་གསུངས་ཡོདཔ་བཞིན་དུ་ རང་གིས་ཚིག་གི་འགྲེལ་བཤད་གསལ་པོར་རྒྱོབས་ཤིག
སྲིད་པའི་སྡུག་བསྔལ་བརྒྱ་ཕྲག་གཞོམ་འདོད་ཅིང་། །སེམས་ཅན་མི་བདེ་བསལ་བར་འདོད་པ་དང་། །བདེ་མང་བརྒྱ་ཕྲག་སྤྱོད་པར་འདོད་པས་ཀྱང་། །བྱང་ཆུབ་སེམས་ཉིད་རྟག་ཏུ་གཏང་མི་བྱ། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
རྩ་ཚིག་ འདི་ སྤྱོད་འཇུག་ ལེའུ་ དང་པོ་ བྱང་ཆུབ་སེམས་ ཀྱི་ ཕན་ཡོན་ བཤད་པའི་ སྐབས་ ལས་ ཨིན།
༡. སྲིད་པའི་ སྡུག་བསྔལ་ བརྒྱ་ཕྲག་ གཞོམ་ འདོད་ - རང་ཉིད་ འཁོར་བའི་ སྡུག་བསྔལ་ སྣ་ཚོགས་ ལས་ ཐར་ འདོད་ན།
༢. སེམས་ཅན་ མི་བདེ་ བསལ་བར་ འདོད་པ་ - སེམས་ཅན་ གཞན་ ཚུ་ གི་ སྡུག་བསྔལ་ དང་ མི་བདེ་བ་ སེལ་ འདོད་ན།
༣. བདེ་མང་ བརྒྱ་ཕྲག་ སྤྱོད་པར་ འདོད་པ་ - མཐོ་རིས་ དང་ ཐར་པ་ ཐམས་ཅད་མཁྱེན་པའི་ བདེ་བ་ སྣ་ཚོགས་ ལོངས་སུ་ སྤྱོད་ འདོད་ན།
དོན་ གསུམ་ པོ་ འདི་ ཚུ་ བྱང་ཆུབ་ ཀྱི་ སེམས་ ལུ་ བརྟེན་ཏེ་ འགྲུབ་ པས་ བྱང་ཆུབ་ ཀྱི་ སེམས་ ནམ་ཡང་ གཏང་ མི་བྱ། དཔེར་ན་ སྨན་ ལུ་ བརྟེན་ཏེ་ ནད་ སེལ་ བཟུམ་ བྱང་སེམས་ ནི་ རང་གཞན་ གཉིས་ ཀའི་ སྡུག་བསྔལ་ སེལ་བའི་ སྨན་ ཨིན།', null, '[{"point": "སྐབས་ ངོས་འཛིན་: ལེའུ་ དང་པོ་ བྱང་ཆུབ་སེམས་ཀྱི་ ཕན་ཡོན།", "marks": 1}, {"point": "ཕན་པ་ གསུམ་: ༡ རང་གི་ སྲིད་པའི་ སྡུག་བསྔལ་ བརྒྱ་ཕྲག་ གཞོམ་པ། ༢ སེམས་ཅན་ གཞན་ གྱི་ མི་བདེ་བ་ སེལ་བ། ༣ བདེ་བ་ བརྒྱ་ཕྲག་ (མཐོ་རིས་ དང་ ཐར་པ) སྤྱོད་པ། (རེ་རེ་ལུ་ ༢)", "marks": 6}, {"point": "ཐ་མ་ - དེ་ཚུ་ ཐོབ་ནི་ ལུ་ བྱང་སེམས་ ནམ་ཡང་ མི་ གཏང་ - རང་དོན་ གཞན་དོན་ ཆ་ཚང་ བྱང་སེམས་ ལུ་ རག་ལས། དཔེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ འོག་གི་རྩ་ཚིག་གི་གོ་དོན་འདི་ཉིད་མཆོད་པའི་ཕན་ཡོན་དང་སྦྱར་ནས་རང་བློས་གང་ཤེས་གསལ་བར་འགྲེལ།
ཐུབ་དབང་མཆོད་གནས་མཆོག་ལ་ཡིད་འོང་བའི། །མེ་ཏོག་མནྡ་ར་དང་པདྨ་དང་། །ཨུཏྤལ་ལ་སོགས་དྲི་ཞིམ་ཐམས་ཅད་དང་། །ཕྲེང་བ་སྤེལ་ལེགས་ཡིད་འོང་རྣམས་ཀྱིས་མཆོད། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
རྩ་ཚིག་ འདི་ ལེའུ་ གཉིས་པ་ ནང་ ཡན་ལག་ བདུན་པ་ གི་ མཆོད་པ་ འབུལ་བའི་ སྐབས་ ཨིན། མཆོད་པའི་ ཡུལ་ - ཐུབ་པའི་ དབང་པོ་ སངས་རྒྱས་ མཆོད་གནས་ ཀྱི་ མཆོག། མཆོད་རྫས་ - ཡིད་ལུ་ འོང་བའི་ མེ་ཏོག་ མནྡཱ་ར། པདྨ། ཨུཏྤལ་ ལ་སོགས་ དྲི་ ཞིམ་པའི་ མེ་ཏོག་ ཐམས་ཅད་ དང་ ལེགས་པར་ སྤེལ་བའི་ ཕྲེང་བ་ ཚུ་ ཨིན། དངོས་སུ་ ཡོད་ མེད་ ཀྱི་ མེ་ཏོག་ ཚུ་ ཡིད་ ཀྱིས་ སྤྲུལ་ཏེ་ ཕུལ།
ཕན་ཡོན: ༡. བསོད་ནམས་ ཀྱི་ ཚོགས་ ཆེན་པོ་ བསགས་ཏེ་ བྱང་ཆུབ་ ཀྱི་ རྒྱུ་ ལུ་ འགྱུར། ༢. སེར་སྣ་ དང་ ང་རྒྱལ་ ཆུང་སྟེ་ དད་པ་ དང་ གུས་པ་ འཕེལ། ༣. ཕྱི་མ་ ལུ་ ལོངས་སྤྱོད་ ཕུན་སུམ་ཚོགས་པ་ དང་ གཟུགས་ མཛེས་པ། ༤. སེམས་ དགའ་ཞིང་ དྭངས་པ། མཆོད་པ་ ཆེ་ ཆུང་ ལས་ བསམ་པ་ དག་པ་ གལ་ཆེ།', null, '[{"point": "སྐབས་ ངོས་འཛིན་ (ལེའུ་ ༢ པ་ - མཆོད་པ་ འབུལ་བ། ཡན་ལག་བདུན་པ) དང་ ཚིག་ དོན་: ཐུབ་དབང་ མཆོད་གནས་ མཆོག་ ལུ་ མནྡཱ་ར། པདྨ། ཨུཏྤལ་ སོགས་ མེ་ཏོག་ དྲི་ཞིམ་ དང་ ཕྲེང་བ་ ཡིད་འོང་ གིས་ མཆོད།", "marks": 4}, {"point": "མཆོད་པའི་ ཕན་ཡོན་: བསོད་ནམས་ ཀྱི་ ཚོགས་ རྫོགས། ང་རྒྱལ་ དང་ སེར་སྣ་ ཆུང་། དད་པ་ འཕེལ། ཕྱི་མ་ ལུ་ ལོངས་སྤྱོད་ དང་ གཟུགས་ བཟང་། བྱང་ཆུབ་ ཀྱི་ རྒྱུ།", "marks": 4}, {"point": "རང་བློས་ འགྲེལ་ (དངོས་སུ་ བཤམས་པ་ དང་ ཡིད་ཀྱིས་ སྤྲུལ་པའི་ མཆོད་པ། བསམ་པ་ དག་པ)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ བཤེས་པའི་སྤྲིངས་ཡིག་ཟེར་མི་འདི་ཆ་རོགས་ག་གིས་ག་ལུ་བཏང་བཏངམ་ཨིན་ན་དང་། གནད་དོན་ག་ཅི་གི་དོན་ལུ་བཏང་བཏངམ་ཨིན་ན་རྒྱུ་མཚན་ཁ་གསལ་ཁོད་ཅིག (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
བཤེས་པའི་ སྤྲིང་ཡིག་ འདི་ མགོན་པོ་ ཀླུ་སྒྲུབ་ ཀྱིས་ ཁོང་ གི་ ཆོས་ ཀྱི་ བཤེས་ ལྷོ་ཕྱོགས་ ཀྱི་ རྒྱལ་པོ་ བདེ་སྤྱོད་བཟང་པོ་ ལུ་ བཏང་བཏངམ་ཨིན། (རྒྱལ་པོ་ དེ་ ག་ ཨིནམ་ མཁས་པ་ ཚུ་ ལུ་ བཤད་ཚུལ་ མ་འདྲཝ་ ཡོད)
རྒྱུ་མཚན: རྒྱལ་པོ་ འདི་ ཆོས་ ལུ་ དད་པ་ ཡོད་ རུང་ རྒྱལ་སྲིད་ ཀྱི་ ལཱ་ མང་ཞིང་ གཞུང་ ཆེན་ ལྷག་ནི་ ལུ་ ལོང་ མེད་ པས་ ཁྱིམ་པ་ གིས་ ཉམས་སུ་ ལེན་ཚུགས་པའི་ ཆོས་ ཀྱི་ གནད་ - དཀོན་མཆོག་ རྗེས་དྲན། ཚུལ་ཁྲིམས། སྦྱིན་པ། ཕ་མ་ ལུ་ མཆོད་པ། ལས་རྒྱུ་འབྲས། འཁོར་བའི་ སྡུག་བསྔལ། བདེན་བཞི། རྟེན་འབྲེལ། འཕགས་ལམ། བྱང་ཆུབ་ ཀྱི་ སེམས་ - ཚུ་ ཚིགས་བཅད་ ཐོག་ལས་ མདོར་བསྡུས་ ཏེ་ ཕན་སེམས་ ཀྱིས་ བསླབ་བྱ་ སྦེ་ བཏང་ཡི།', null, '[{"point": "མཛད་མི་: མགོན་པོ་ ཀླུ་སྒྲུབ། གནང་ཡུལ་: ཁོང་ གི་ བཤེས་ རྒྱལ་པོ་ བདེ་སྤྱོད་བཟང་པོ (ལྷོ་ཕྱོགས་ ཀྱི་ རྒྱལ་པོ། ཨུ་དེ་ཡ / གཽ་ཏ་མཱི་པུ་ཏྲ་ ཟེར་ ཡང་ བཤད)", "marks": 4}, {"point": "དགོས་དོན་: རྒྱལ་པོ་ ཁྱིམ་པ་ རྒྱལ་སྲིད་ ཀྱི་ ལཱ་ མང་བ་ ལུ་ ཆོས་ ཀྱི་ ཉམས་ལེན་ གནད་ (དད་པ། ཚུལ་ཁྲིམས། སྦྱིན་པ། ལས་འབྲས། འཁོར་བའི་ ཉེས་དམིགས། ལམ། བྱང་སེམས) མདོར་བསྡུས་ ཏེ་ སྤྲིངས་ཡིག་ ཐོག་ལས་ བསྐུལ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ རྩ་ཚིག་གི་གོ་དོན་ལྟར་མི་ལ་རིགས་བཞི་ཡོད་པ་དང་སྦྱར་ནས་ འགྲེལ་པ་གསལ་པོར་བྲིས།
མི་ནི་ཨ་སྨྲའི་འབྲས་བཞིན་མ་སྨིན་ལ། །སྨིན་པ་དང་འདྲ་སྨིན་ལ་མ་སྨིན་འདྲ། །མ་སྨིན་མ་སྨིན་པར་སྣང་སྨིན་ལ་ནི། །སྨིན་པར་སྣང་ཞེས་བགྱི་བ་འདྲར་རྟོགས་མཛོད། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
ཨ་མྲའི་ འབྲས་བུ་ ལ་ ནང་ སྨིན་ མ་སྨིན་ དང་ ཕྱི་ སྨིན་ མ་སྨིན་ སྣང་བ་ བཞི་ ཡོད་ བཟུམ་ མི་ ཡང་ རིགས་ བཞི་ ཡོད།
༡. མ་སྨིན་ ལ་ སྨིན་པ་ དང་ འདྲ་ - ནང་ ཡོན་ཏན་ མེད་ ཀྱང་ ཕྱི་ སྤྱོད་པ་ བཟང་པོ་ སྟོན་མི།
༢. སྨིན་ ལ་ མ་སྨིན་ འདྲ་ - ནང་ ཡོན་ཏན་ ལྡན་ ཀྱང་ ཕྱི་ སྤྱོད་པ་ མ་ བཀོད་མི། (སྦས་པའི་ རྣལ་འབྱོར་པ)
༣. མ་སྨིན་ མ་སྨིན་པར་ སྣང་ - ནང་ ཕྱི་ གཉིས་ ཀ་ ཡོན་ཏན་ མེད་མི།
༤. སྨིན་ ལ་ སྨིན་པར་ སྣང་ - ནང་ ཡོན་ཏན་ ལྡན་ ཞིང་ ཕྱི་ སྤྱོད་པ་ ཡང་ བཟང་མི།
བསླབ་བྱ: མི་ ལུ་ ཕྱི་ གི་ སྣང་བ་ ཙམ་ ལུ་ བལྟ་སྟེ་ ཡིད་ཆེས་ ཡང་ན་ བརྙས་ མ་བཅོས་པར་ ལེགས་པར་ བརྟག་དགོ། རང་ ཡང་ ནང་ ཕྱི་ མཐུན་པ་ - རིགས་ བཞི་པ་ - འབད་ནི་ ལུ་ འབད་དགོ།', null, '[{"point": "མི་ རིགས་ བཞི་ (ཨ་མྲའི་ འབྲས་བུ་ དཔེ): ༡ མ་སྨིན་ ལ་ སྨིན་པར་ སྣང་། ༢ སྨིན་ ལ་ མ་སྨིན་པར་ སྣང་། ༣ མ་སྨིན་ ལ་ མ་སྨིན་པར་ སྣང་། ༤ སྨིན་ ལ་ སྨིན་པར་ སྣང་།", "marks": 4}, {"point": "དོན་ དང་ སྦྱར་ (རེ་རེ་ལུ་ ༡.༥): ནང་ གི་ ཡོན་ཏན་ (སྨིན) དང་ ཕྱི་ གི་ སྤྱོད་པ་ (སྣང) - དཔེ། ཕྱི་ སྣང་བ་ ཙམ་ ལུ་ མ་ བལྟ་བར་ བརྟག་དགོ་ ཟེར་ བསླབ་བྱ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ འོག་གི་རྩ་ཚིག་འདི་ཉིད་ ཕུལ་བྱུང་གི་རྒྱན་ཡིན་ན་ ཕུལ་བྱུང་ཡིན་པའི་རྒྱུ་མཚན་གསལ་པོར་བཀོད་ནས་ རང་རྩོམ་ཤོ་ལོ་ཀ་གཅིག་གིས་བསྟོད།
རྩ་བ་ལས། ཁྱོད་ཀྱི་ཞལ་ནི་ཁྱོད་ཉིད་ལ། །མཐོང་གི་ཟླ་བ་མཁའ་ལ་མཐོང་། །འདི་ཉིད་ཁོ་ན་ཐ་དད་དེ། །གཞན་མེད་ཅེས་འདི་ཕུལ་བྱུང་དཔེ། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྒྱུ་མཚན: རྩ་བ་ འདི་ནང་ ཁྱོད་ ཀྱི་ ཞལ་ (དཔེ་ཅན) དང་ ཟླ་བ་ (དཔེ) གཉིས་ ཀྱི་ བར་ ལུ་ མཛེས་པ་ འོད་ སོགས་ ཡོན་ཏན་ ག་ར་ མཚུངས། ཁྱད་པར་ ཅིག་ཁོ་ན་ - ཞལ་ ཁྱོད་ ལུ་ མཐོང་ ཟླ་བ་ ནམ་མཁའ་ ལུ་ མཐོང་ - གནས་ མ་འདྲཝ་ ཙམ་ ལས་ གཞན་ མེད་ ཟེར་ བརྗོད་དེ་ ཞལ་ ཕུལ་དུ་ བྱུང་བར་ སྟོན་ པས་ ཕུལ་བྱུང་ གི་ དཔེ་ ཨིན།
རང་རྩོམ (དཔེ): ཁྱོད་ ཀྱི་ ཐུགས་རྗེ་ ཁྱོད་ ཉིད་ ལ། །བཞུགས་ ཏེ་ ཆུ་ བོ་ ས་ ལ་ འབབ། །འདི་ ཉིད་ ཁོ་ ན་ ཐ་ དད་ དེ། །གཞན་ མེད་ ཕན་ པའི་ བླ་མ་ མཆོག། །', null, '[{"point": "ཕུལ་བྱུང་ གི་ དཔེ་ (atiśayopamā) ཨིན་པའི་ རྒྱུ་མཚན་: ཞལ་ དང་ ཟླ་བ་ གཉིས་ ཡོན་ཏན་ ཆ་ཚང་ མཚུངས་ ཏེ་ ཁྱད་པར་ གནས་ (ཁྱོད་ ལ་ / མཁའ་ ལ) ཙམ་ ལས་ གཞན་ མེད་ ཟེར་ - དཔེ་ཅན་ ཕུལ་དུ་ བྱུང་བར་ བརྗོད།", "marks": 5}, {"point": "རང་རྩོམ་ ཤོ་ལོ་ཀ་ (ཚིག་རྐང་ བཞི) - ཁྱད་པར་ ཙམ་ཅིག་ ལས་ མཚུངས་ ཟེར་ བསྟོད་པའི་ ཕུལ་བྱུང་ དཔེ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ འགོག་པའི་རྒྱན་གྱི་ཁུངས་ལེགས་པར་བཀོད་ནས་འོག་གི་རྩ་བའི་ཚིག་འགྲེལ་གསལ་བར་རྒྱོབས་ཤིག་གུ།
རྩ་བ་ལས། ལུས་ཕྲ་ཁྱོད་ཀྱི་ཡན་ལག་རྣམས། །འཇམ་པ་ཉིད་དུ་གནས་པ་རྫུན། །གལ་ཏེ་བདེན་པར་འཇམ་པ་ན། །གློ་བུར་དུ་བདག་ཅི་ལ་གདུང་། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཚན་ཉིད: སྙན་ངག་ མེ་ལོང་ ལེའུ་ བར་པ་ ནང་ བཀག་པ་ ཡང་ན་ འགོག་པ་ བརྗོད་ པས་ བརྗོད་བྱའི་ ཁྱད་པར་ ཆེར་ གསལ་བར་ བྱེད་པ་ ལུ་ འགོག་པའི་ རྒྱན་ ཟེར། དུས་ གསུམ་ ལུ་ ལྟོས་ཏེ་ འདས་པ་ ད་ལྟ་ མ་འོངས་པ་ འགོག་པ་ གསུམ་ དང་ དེ་ལས་ ཕྱེ་བའི་ ཡན་ལག་ མང་པོ་ ཡོད།
ཚིག་འགྲེལ: ལུས་ ཕྲ་བ་ (བུ་མོ) ཁྱོད་ ཀྱི་ ཡན་ལག་ ཚུ་ འཇམ་པ་ ཨིན་ ཟེར་ བ་ རྫུན་ ཨིན། གལ་ཏེ་ ངོ་མ་ འཇམ་ ན་ ཁྱོད་ ལུ་ རེག་པ་ ཙམ་ གྱིས་ ང་ གློ་བུར་ དུ་ ག་ཅི་ ལུ་ གདུང་ - ཟེར་ འབྲས་བུ་ (གདུང་བ) ཁུངས་ བཀོད་དེ་ འཇམ་པ་ འགོག ངོ་མ་ ལུ་ ཁོ་ ཆགས་པའི་ ཟུག་ གིས་ གདུང་ ཟེར་ ཡིད་འཕྲོག་པའི་ ཤུགས་ ཆེ་བ་ ཤུགས་ ལས་ གོ་བར་ བྱེད།
(ཡན་ལག་ གང་ (དཔེ: ད་ལྟར་ འགོག་པ / འབྲས་བུ་ ལས་ འགོག་པ) ཨིན་ན་ ལོ་པོན་གྱིས་ ངེས་པར་ བལྟ།)', null, '[{"point": "འགོག་པའི་ རྒྱན་ (ākṣepa) གྱི་ མཚན་ཉིད་: བཀག་པ་ (འགོག་པ) བརྗོད་པ་ ལས་ ཁྱད་པར་ གོ་བར་ བྱེད་པ། དུས་ གསུམ་ ལུ་ ལྟོས་ཏེ་ རྣམ་ གསུམ་ (འདས་ ད་ལྟ་ མ་འོངས) སོགས་ དབྱེ་བ།", "marks": 4}, {"point": "རྩ་བའི་ ཚིག་འགྲེལ་: ལུས་ཕྲ་མ་ ཁྱོད་ ཀྱི་ ཡན་ལག་ འཇམ་པ་ ཟེར་ བ་ རྫུན་ - བདེན་པར་ འཇམ་ ན་ ང་ ག་ཅི་ ལུ་ གདུང་ - འབྲས་བུ་ (གདུང་བ) ལས་ རྒྱུ་ (འཇམ་པ) འགོག་ - མཐར་ ཡན་ལག་ གི་ ཡིད་འཕྲོག་ ཤུགས་ ཆེ་བར་ གོ།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ སྟོང་ཉིད་བཅུ་དྲུག་གི་རྐང་གྲངས་མ་ནོར་བར་ཁོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ།
དབུ་མ་ འཇུག་པ་ སེམས་བསྐྱེད་ དྲུག་པ་ ལས་ སྟོང་ཉིད་ བཅུ་དྲུག
༡ ནང་སྟོང་པ་ཉིད། ༢ ཕྱི་སྟོང་པ་ཉིད། ༣ ཕྱི་ནང་སྟོང་པ་ཉིད། ༤ སྟོང་པ་ཉིད་སྟོང་པ་ཉིད། ༥ ཆེན་པོ་སྟོང་པ་ཉིད། ༦ དོན་དམ་པ་སྟོང་པ་ཉིད། ༧ འདུས་བྱས་སྟོང་པ་ཉིད། ༨ འདུས་མ་བྱས་སྟོང་པ་ཉིད། ༩ མཐའ་ལས་འདས་པ་སྟོང་པ་ཉིད། ༡༠ ཐོག་མ་དང་ཐ་མ་མེད་པ་སྟོང་པ་ཉིད། ༡༡ དོར་བ་མེད་པ་སྟོང་པ་ཉིད། ༡༢ རང་བཞིན་སྟོང་པ་ཉིད། ༡༣ ཆོས་ཐམས་ཅད་སྟོང་པ་ཉིད། ༡༤ རང་གི་མཚན་ཉིད་སྟོང་པ་ཉིད། ༡༥ མི་དམིགས་པ་སྟོང་པ་ཉིད། ༡༦ དངོས་པོ་མེད་པའི་ངོ་བོ་ཉིད་སྟོང་པ་ཉིད།', null, '[{"point": "སྟོང་ཉིད་ ༡-༨: ནང་། ཕྱི། ཕྱི་ནང་། སྟོང་པ་ཉིད། ཆེན་པོ། དོན་དམ་པ། འདུས་བྱས། འདུས་མ་བྱས། (རེ་རེ་ལུ་ ༠.༧༥)", "marks": 6}, {"point": "སྟོང་ཉིད་ ༩-༡༦: མཐའ་ལས་འདས་པ། ཐོག་མ་དང་ཐ་མ་མེད་པ། དོར་བ་མེད་པ། རང་བཞིན། ཆོས་ཐམས་ཅད། རང་གི་མཚན་ཉིད། མི་དམིགས་པ། དངོས་པོ་མེད་པའི་ངོ་བོ་ཉིད། (རེ་རེ་ལུ་ ༠.༧༥)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དབུ་མ་ལ་འཇུག་པ་འདི་ཉིད་རྩོམ་པ་པོའི་མཚན་བརྗོད་ནས་དབུ་མ་ལ་འཇུག་པ་ཟེར་དགོ་པའི་ཁུངས་དོན་གསལ་པོར་བཀོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྩོམ་པ་པོ: སློབ་དཔོན་ ཟླ་བ་གྲགས་པ། (ལེགས་སྦྱར་ དུ་ མ་དྷྱ་མ་ཀ་ཨ་བ་ཏཱ་ར)
དབུ་མ: ཡོད་མེད་ རྟག་ཆད་ ཀྱི་ མཐའ་ གཉིས་ དང་ བྲལ་བའི་ ལམ་ - མགོན་པོ་ ཀླུ་སྒྲུབ་ ཀྱི་ དབུ་མ་ རྩ་བ་ ཤེས་རབ་ ཀྱིས་ བསྟན་པའི་ དོན།
འཇུག་པ: གཞུང་ འདི་ དབུ་མ་ རྩ་བ་ ལུ་ འཇུག་པའི་ སྒོ་ ཨིན། དབུ་མ་ རྩ་བ་ ནང་ ཟབ་མོ་ སྟོང་ཉིད་ ཀྱི་ ལྟ་བ་ གཙོ་བོར་ བསྟན་ ཡོད་ ལས་ འཇུག་པ་ འདི་ གིས་ ལྟ་བ་ ཟབ་མོ་ དང་ སྤྱོད་པ་ རྒྱ་ཆེ་བ་ (སེམས་བསྐྱེད་ བཅུ། ཕར་ཕྱིན་ བཅུ) གཉིས་ ཀ་ ཟུང་དུ་ འབྲེལ་ཏེ་ ཁ་སྐོང་ སྦེ་ བཀྲལ། ཡང་ སློབ་མ་ ཚུ་ དབུ་མ་ རྩ་བའི་ དགོངས་པ་ ལུ་ འཇུག་ནིའི་ ཐབས་ ཨིན་ པས་ "དབུ་མ་ ལ་ འཇུག་པ" ཟེར།', null, '[{"point": "རྩོམ་པ་པོ་: སློབ་དཔོན་ ཟླ་བ་གྲགས་པ་ (ཙནྡྲ་ཀཱིརྟི)", "marks": 2}, {"point": "དབུ་མ་: རྟག་ཆད་ / ཡོད་མེད་ ཀྱི་ མཐའ་ གཉིས་ དང་ བྲལ་བ་ - དབུ་མ་ རྩ་བ་ ཤེས་རབ་ (ཀླུ་སྒྲུབ) ཀྱི་ དོན།", "marks": 3}, {"point": "འཇུག་པ་: ཀླུ་སྒྲུབ་ ཀྱི་ དབུ་མ་ རྩ་བ་ ལུ་ འཇུག་པའི་ སྒོ་ - ཟབ་མོ་ (ལྟ་བ - སྟོང་ཉིད) དང་ རྒྱ་ཆེ་བ་ (སྤྱོད་པ - ས་བཅུ། ཕར་ཕྱིན) གཉིས་ ཀྱི་ སྒོ་ ལས་ ཁ་སྐོང་ སྦེ་ འཇུག", "marks": 5}, {"point": "ཁུངས་ (གཞུང་ ནང་ རང་ཉིད་ ཀྱིས་ དབུ་མ་ རྩ་བའི་ དགོངས་པ་ ཇི་བཞིན་ བཤད་ ཟེར་ གསུངས)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ སློབ་དཔོན་ཆེན་པོ་དབྱིག་གཉེན་གྱི་རྣམ་ཐར་མདོ་ཙམ་ཅིག་བཀོད་ནས་ཁོང་ཉིད་འཛམ་གླིང་མཛེས་པའི་རྒྱན་ཡིན་ཚུལ་གྱི་ཁུངས་རྗོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
སློབ་དཔོན་ དབྱིག་གཉེན་ རྒྱ་གར་ ཕུ་རུ་ཥ་པུ་ར་ ལུ་ འཁྲུངས་ ཐོགས་མེད་ ཀྱི་ གཅུང་པོ་ ཨིན། ཉན་ཐོས་ སྡེ་པ་ ལུ་ རབ་ཏུ་ བྱུང་ ཁ་ཆེ་ ལུ་ བྱེ་བྲག་ཏུ་ སྨྲ་བའི་ མངོན་པ་ གསན། མངོན་པ་ མཛོད་ རྩ་བ་ དང་ རང་འགྲེལ་ མཛད། ཕྱིས་ ཐོགས་མེད་ ཀྱིས་ ཐེག་ཆེན་ ལུ་ བཀྲི་སྟེ་ ཉི་ཤུ་པ་ སུམ་ཅུ་པ་ དང་ ཐེག་ཆེན་ གྱི་ མདོ་ ཚུ་ གི་ འགྲེལ་པ་ མང་པོ་ མཛད། མཁས་པ་ ཀུན་མཁྱེན་ གཉིས་པ་ ཟེར་ གྲགས།
རྒྱན་ ཨིན་ཚུལ: འཛམ་གླིང་ མཛེས་པའི་ རྒྱན་ དྲུག - དབུ་མ་ ལུ་ ཀླུ་སྒྲུབ་ དང་ ཨཱརྱ་དེ་བ། མངོན་པ་ ལུ་ ཐོགས་མེད་ དང་ དབྱིག་གཉེན། ཚད་མ་ ལུ་ ཕྱོགས་གླང་ དང་ ཆོས་གྲགས། དབྱིག་གཉེན་ གྱིས་ མངོན་པ་ མཛོད་ མཛད་དེ་ ཉན་ཐོས་ ཀྱི་ མངོན་པ་ དང་ སེམས་ཙམ་ གྱི་ གཞུང་ ཚུ་ གསལ་བར་ མཛད་ པས་ བསྟན་པ་ མཛེས་པར་ བྱེད་པའི་ རྒྱན་ ཨིན།', null, '[{"point": "རྣམ་ཐར་ མདོར་བསྡུས་: ཕུ་རུ་ཥ་པུ་ར་ ལུ་ འཁྲུངས། ཐོགས་མེད་ ཀྱི་ གཅུང་པོ། ཁ་ཆེ་ ལུ་ བྱེ་བྲག་ཏུ་ སྨྲ་བ་ གསན། མངོན་པ་ མཛོད་ རྩ་འགྲེལ། ཐོགས་མེད་ ཀྱིས་ ཐེག་ཆེན་ ལུ་ བཀྲི། ཉི་ཤུ་པ། སུམ་ཅུ་པ། ཀུན་མཁྱེན་ གཉིས་པ།", "marks": 6}, {"point": "འཛམ་གླིང་ མཛེས་པའི་ རྒྱན་ དྲུག་: ཀླུ་སྒྲུབ་ ཨཱརྱ་དེ་བ (དབུ་མ)། ཐོགས་མེད་ དབྱིག་གཉེན (མངོན་པ / སེམས་ཙམ)། ཕྱོགས་གླང་ ཆོས་གྲགས (ཚད་མ)", "marks": 3}, {"point": "ཁུངས་: དབྱིག་གཉེན་ གྱིས་ མངོན་པ་ (ཐེག་པ་ ཆེ་ཆུང་) གི་ གཞུང་ མཛད་དེ་ བསྟན་པ་ གསལ་བར་ མཛད་ པས་ མངོན་པའི་ རྒྱན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ ཁམས་བཅོ་བརྒྱད་ཀྱི་རྐང་གྲངས་བཀོད་ནས་ཁམས་བཅོ་བརྒྱད་པོ་དེ་དག་གིས་ཆོས་ཐམས་ཅད་ཇི་ལྟར་བསྡུ་ཚུལ་བཅས་མདོ་ཙམ་ཞིག་རྗོད་ཅིག (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ།
ཁམས་ བཅོ་བརྒྱད: རྟེན་ དབང་པོ་ དྲུག་ - མིག རྣ་བ། སྣ། ལྕེ། ལུས། ཡིད་ ཀྱི་ ཁམས། ཡུལ་ དྲུག་ - གཟུགས། སྒྲ། དྲི། རོ། རེག་བྱ། ཆོས་ ཀྱི་ ཁམས། བརྟེན་པ་ རྣམ་ཤེས་ དྲུག་ - མིག རྣ་བ། སྣ། ལྕེ། ལུས། ཡིད་ ཀྱི་ རྣམ་པར་ ཤེས་པའི་ ཁམས།
བསྡུ་ཚུལ: གཟུགས་ ཀྱི་ ཆོས་ ཚུ་ དབང་པོ་ ལྔ་ དང་ ཡུལ་ ལྔ་ (ཁམས་ བཅུ) དང་ ཆོས་ཁམས་ ནང་ གི་ རྣམ་རིག་བྱེད་མིན་ ལུ་ འདུ། སེམས་ ཚུ་ ཡིད་ ཁམས་ དང་ རྣམ་ཤེས་ ཁམས་ དྲུག་ ལུ་ འདུ། སེམས་བྱུང་ (ཚོར་བ་ འདུ་ཤེས་ སོགས) ལྡན་མིན་ འདུ་བྱེད་ དང་ འདུས་མ་བྱས་ གསུམ་ ཚུ་ ཆོས་ ཀྱི་ ཁམས་ ལུ་ འདུ། དེ་འབདཝ་ལས་ ཤེས་བྱ་ འདུས་བྱས་ འདུས་མ་བྱས་ ཀྱི་ ཆོས་ ཐམས་ཅད་ ཁམས་ བཅོ་བརྒྱད་ ལུ་ འདུ།', null, '[{"point": "ཁམས་ ༡༨: རྟེན་ དབང་པོ་ ༦ (མིག་ རྣ་བ་ སྣ་ ལྕེ་ ལུས་ ཡིད) ཡུལ་ ༦ (གཟུགས་ སྒྲ་ དྲི་ རོ་ རེག་བྱ་ ཆོས) རྣམ་ཤེས་ ༦ (མིག་ ལས་ ཡིད་ ཀྱི་ རྣམ་ཤེས་ བར)", "marks": 6}, {"point": "ཆོས་ཐམས་ཅད་ བསྡུ་ཚུལ་: གཟུགས་ ཅན་ - ཁམས་ ༡༠ དང་ ཆོས་ཁམས་ ཀྱི་ ཆ། སེམས་ - རྣམ་ཤེས་ ཁམས་ ༧ (ཡིད་ ཁམས་ དང་བཅས)། སེམས་བྱུང་ ལྡན་མིན་ འདུ་བྱེད་ དང་ འདུས་མ་བྱས་ - ཆོས་ ཀྱི་ ཁམས། དེ་འབདཝ་ལས་ འདུས་བྱས་ འདུས་མ་བྱས་ ཆོས་ ག་ར་ ཚུད།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ མངོན་པ་མཛོད་ལ་གནས་ཇི་ཙམ་ཡོད་པ་ཡིན་ནམ། གནས་དེ་དག་གི་རྐང་གྲངས་མ་ནོར་བར་ལེགས་པར་ཁོད་ཅིག (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ།
མངོན་པ་ མཛོད་ ལུ་ གནས་ བརྒྱད་ ཡོད། (རང་འགྲེལ་ ལས་ གང་ཟག་ དགག་པ་ ཟེར་ བའི་ གནས་ དགུ་པ་ ཁ་སྐོང་ སྦེ་ ཡོད།)
༡. ཁམས་ བསྟན་པ། ༢. དབང་པོ་ བསྟན་པ། ༣. འཇིག་རྟེན་ བསྟན་པ། ༤. ལས་ བསྟན་པ། ༥. ཕྲ་རྒྱས་ བསྟན་པ། ༦. ལམ་ དང་ གང་ཟག་ བསྟན་པ། ༧. ཡེ་ཤེས་ བསྟན་པ། ༨. སྙོམས་འཇུག་ བསྟན་པ། (༩. གང་ཟག་ དགག་པ)', null, '[{"point": "གནས་ བརྒྱད་ (དང་ ཁ་སྐོང་ གནས་ ༩ པ་ གང་ཟག་ དགག་པ) ཟེར་ ངོས་འཛིན།", "marks": 3}, {"point": "རྐང་གྲངས་: ༡ ཁམས། ༢ དབང་པོ། ༣ འཇིག་རྟེན། ༤ ལས། ༥ ཕྲ་རྒྱས། ༦ ལམ་དང་གང་ཟག ༧ ཡེ་ཤེས། ༨ སྙོམས་འཇུག (༩ གང་ཟག་དགག་པ) - བསྟན་པ།", "marks": 9}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ གདན་ས་ལྟེ་བ་སྤུངས་ཐང་བདེ་བ་ཆེན་པོའི་ཕོ་བྲང་འདི་ཉིད་བཞེངས་མིའི་བཟོ་བོ་ག་ཨིན་ན། དཔེ་ག་ཅི་ལུ་བལྟ་སྟེ་བཞེངས་བཞེངསམ་ཨིན་ན། རྫོང་གི་འགྱམ་ནམ་ལས་འགོ་བཙུགས་པའི་ཚེས་གྲངས་བཅས་ཁོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (ལོ་པོན་གྱིས་ བལྟ་དགོ)
སྤུངས་ཐང་ བདེ་བ་ཆེན་པོའི་ ཕོ་བྲང་ འདི་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱིས་ བཞེངས་ཏེ་ བཟོ་བོ་ གཙོ་བོ་ ཟོ་བོ་ དཔལ་ལེགས་ བསྐོས་ཡི།
དཔེ: ཞབས་དྲུང་ གི་ བཀའ་ ལྟར་ ཟོ་བོ་ དཔལ་ལེགས་ རྫོང་ཆུང་ (སྤྱི་ལོ་ ༡༣༢༦ ལུ་ བཞེངས) ནང་ གཟིམ་ སྟེ་ སྨོན་ལམ་ བཏབ་པས་ རྨི་ལམ་ ནང་ གུ་རུ་ རིན་པོ་ཆེ་ གི་ ཕོ་བྲང་ ཟངས་མདོག་དཔལ་རི་ མཐོང་། དེ་ ལུ་ དཔེ་ བལྟ་སྟེ་ རྫོང་ བཞེངས་ ཟེར་ ལོ་རྒྱུས་ ཡོད།
ཚེས་གྲངས: མེ་མོ་ གླང་ གི་ ལོ་ (སྤྱི་ལོ་ ༡༦༣༧) ཟླ་ བརྒྱད་པའི་ ཚེས་ བརྒྱད་ ལུ་ ཞབས་དྲུང་ གིས་ རྨང་ བཏིང་སྟེ་ ལཱ་ འགོ་ བཙུགས། ༡༦༣༨ ལུ་ ལེགས་གྲུབ།', null, '[{"point": "བཟོ་བོ་: ཟོ་བོ་ དཔལ་ལེགས (ཞབས་དྲུང་ གིས་ བཟོ་བོ་ གཙོ་བོར་ བསྐོས)", "marks": 4}, {"point": "དཔེ་: ཞབས་དྲུང་ གི་ བཀའ་ ལྟར་ རྫོང་ཆུང་ (༡༣༢༦) ནང་ གཟིམ་ སྟེ་ རྨི་ལམ་ ནང་ གུ་རུ་ རིན་པོ་ཆེ་ གི་ ཕོ་བྲང་ ཟངས་མདོག་དཔལ་རི་ མཐོང་ - དེ་ ལུ་ བལྟ་སྟེ་ བཞེངས།", "marks": 5}, {"point": "ཚེས་གྲངས་: མེ་མོ་གླང་ ལོ་ (སྤྱི་ལོ་ ༡༦༣༧) ཟླ་ ༨ པའི་ ཚེས་ ༨ ལུ་ རྨང་ བཏིང་། ༡༦༣༨ ལུ་ ལེགས་གྲུབ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ སྤ་གྲོ་རྫོང་འདི་དུས་རབས་ནམ་བཞེངསམ་ཨིན་ནའི་སྤྱི་ལོ་བཀོད་ནས་ རྫོང་གི་ས་གཞི་འདི་ གཞི་བདག་ག་གིས་ཕུལཝ་ཨིན་ན་དེའི་ལོ་རྒྱུས་བསྡུས་ཙམ་ཅིག་ཁོད། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (ལོ་པོན་གྱིས་ བལྟ་དགོ)
སྤ་རོ་ རིན་སྤུངས་ རྫོང་ (རིན་ཆེན་སྤུངས་པའི་རྫོང) འདི་ དུས་རབས་ བཅུ་བདུན་པ་ ལུ་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱིས་ སྤྱི་ལོ་ ༡༦༤༤ ལུ་ རྨང་ བཏིང་སྟེ་ ༡༦༤༦ ལུ་ ལེགས་གྲུབ་ རབ་གནས་ མཛད།
ས་གཞི: སྔར་ ས་ཆ་ འདི་ ལུ་ ཧུང་རལ་ རྫོང་ ཟེར་ བའི་ ཐོག་ ལྔ་ ཅན་ ཅིག་ ཡོད། དེ་ བླ་མ་ དྲུང་དྲུང་ (ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོ་ གི་ བརྒྱུད་) གིས་ བཞེངས་ཡི། ཁོང་ གི་ བརྒྱུད་པ་ ཧུང་རལ་ དྲུང་ (རྒྱལ་མཆོག་ དང་ རྒྱལ་འཛོམས) ཚུ་ གིས་ ཞབས་དྲུང་ ལུ་ ཕུལ་ཏེ་ ཞབས་དྲུང་ གིས་ རྫོང་ གསར་པ་ བཞེངས།
རྫོང་ འདི་ ནུབ་ཕྱོགས་ ཀྱི་ ཆོས་སྲིད་ ཀྱི་ ལྟེ་བ་ སྦེ་ སྤ་རོ་ དཔོན་སློབ་ བསྐོས། སྤ་རོ་ ཚེས་བཅུ་ ལུ་ ཐོང་གྲོལ་ བཀྲམ།
(ཕུལ་མི་ ཚུ་ གི་ མིང་ ཁུངས་ མ་འདྲཝ་ ཡོད།)', null, '[{"point": "དུས་རབས་ ༡༧ པ། སྤྱི་ལོ་ ༡༦༤༤ ལུ་ རྨང་ བཏིང་ ༡༦༤༦ ལུ་ ལེགས་གྲུབ་ (རབ་གནས) - རིན་སྤུངས་རྫོང་།", "marks": 5}, {"point": "ས་གཞི་: སྔར་ ཧུང་རལ་ རྫོང་ (ཐོག་ ལྔ) - བླ་མ་ དྲུང་དྲུང་ (ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོ་ གི་ བརྒྱུད་) གི་ ས་; ཁོང་ གི་ བརྒྱུད་པ་ (ཧུང་རལ་ དྲུང་ - རྒྱལ་མཆོག་ དང་ རྒྱལ་འཛོམས) གིས་ ཞབས་དྲུང་ ལུ་ ཕུལ།", "marks": 6}, {"point": "ལོ་རྒྱུས་ བཅུད་བསྡུས་ (སྤ་རོ་ ནུབ་ཕྱོགས་ ཀྱི་ ཆོས་སྲིད་ ལྟེ་བ། དཔོན་སློབ། ཚེས་བཅུ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2018, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

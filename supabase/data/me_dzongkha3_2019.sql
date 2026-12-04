-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དྲི་བ་ཀ༽ སྤྱོད་འཇུག་ལ་ལེའུ་ཇི་ཙམ་ཡོད་པ་རེ་རེའི་མིང་ཙམ་རེ་མ་ནོར་བར་བཀོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
སྤྱོད་འཇུག་ལུ་ ལེའུ་ བཅུ་ ཡོད།
༡. བྱང་ཆུབ་སེམས་ཀྱི་ཕན་ཡོན་བཤད་པ། ༢. སྡིག་པ་བཤགས་པ། ༣. བྱང་ཆུབ་ཀྱི་སེམས་ཡོངས་སུ་གཟུང་བ། ༤. བག་ཡོད་བསྟན་པ། ༥. ཤེས་བཞིན་བསྲུང་བ།
༦. བཟོད་པ་བསྟན་པ། ༧. བརྩོན་འགྲུས་བསྟན་པ། ༨. བསམ་གཏན་བསྟན་པ། ༩. ཤེས་རབ་ཀྱི་ཕ་རོལ་ཏུ་ཕྱིན་པ། ༡༠. བསྔོ་བ།', null, '[{"point": "ལེའུ་ བཅུ་ ཡོད་ཟེར་ ངོས་འཛིན།", "marks": 1}, {"point": "ལེའུ་ ༡-༥: བྱང་ཆུབ་སེམས་ཀྱི་ཕན་ཡོན། སྡིག་པ་བཤགས་པ། བྱང་ཆུབ་སེམས་ཡོངས་སུ་གཟུང་བ། བག་ཡོད་བསྟན་པ། ཤེས་བཞིན་བསྲུང་བ།", "marks": 5}, {"point": "ལེའུ་ ༦-༡༠: བཟོད་པ། བརྩོན་འགྲུས། བསམ་གཏན། ཤེས་རབ། བསྔོ་བ། (མིང་ མ་ནོར་བ་ གོ་རིམ་ བཞིན)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ ངོ་མཚར་བའི་གཏམ་བདུན་དང་སྦྱར་ནས་རྒྱལ་སྲས་ཞི་བའི་ལྷའི་རྣམ་ཐར་གསལ་བ་ཞིག་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྒྱལ་སྲས་ ཞི་བ་ལྷ་ ནི་ ལྷོ་ཕྱོགས་ རྒྱལ་པོ་ གོ་ཆ་ དགེ་བ་ གི་ སྲས་ ཞི་བའི་གོ་ཆ་ ཨིན། ཁྲི་ལུ་ བཏེགས་ནིའི་ ཉིན་ཕྱི་ཁ་ རྨི་ལམ་ནང་ འཇམ་དཔལ་ ཁྲི་ཁར་ བཞུགས་ཏེ་ "ང་གི་ ཁྲི་ ཁྱོད་ཀྱིས་ ག་དེ་སྦེ་ བཞེས་" ཟེར་ གསུངས་པར་ བརྟེན་ རྒྱལ་སྲིད་ སྤངས་ཏེ་ ནཱ་ལེནྡྲ་ ལུ་ རབ་ཏུ་བྱུང་ མཚན་ ཞི་བ་ལྷ་ ཐོགས་ཅི།
ངོ་མཚར་བའི་གཏམ་ བདུན:
༡. ལྷག་པའི་ལྷ་ འཇམ་དཔལ་ དངོས་སུ་ མཉེས་ཏེ་ ཆོས་ གསན།
༢. ནཱ་ལེནྡྲ་ ལུ་ ཕྱི་ལྟར་ ཟ་ ཉལ་ འཆག་ གསུམ་ ལས་ མ་མཛད་པས་ "བུ་སུ་ཀུ" ཟེར་ བརྙས་ཅི། ཆོས་ གསུང་ནི་ ཞུ་བའི་ སྐབས་ སྤྱོད་འཇུག་ གསུངས་ ལེའུ་ ༩ པའི་ སྐབས་ ནམ་མཁའ་ ལུ་ འཕགས་ཏེ་ མི་མངོན་ པར་ གྱུར། སྤྱོད་པ་ བཟང་པོ་ མཛད།
༣. ཡུལ་ གཅིག་ ནང་ ཆོས་ ལུགས་ མ་མཐུན་པའི་ རྩོད་པ་ ཞི་བར་ མཛད།
༤. ཤར་ཕྱོགས་ ལུ་ སྤྲང་པོ་ མང་པོ་ ཟས་ དང་ ཆོས་ ཀྱིས་ རྗེས་སུ་ བཟུང་།
༥. རྒྱལ་པོ་ ཨ་རི་བི་ཤ་ན་ གི་ བློན་པོ་ བྱས་ཏེ་ ཤིང་གི་ རལ་གྲི་ བཟུང་ནས་ རྒྱལ་ཁབ་ ཆོས་ལྡན་ དུ་ བཅོས།
༦. མུ་སྟེགས་པ་ (ཤཾ་ཀ་ར་དེ་བ) དང་ རྩོད་པ་ དང་ རྫུ་འཕྲུལ་ ཀྱིས་ ཕམ་པར་ མཛད་དེ་ ཆོས་ ལུ་ བཀོད།
༧. མཐའ་མ་ སྤྲང་པོ་ དང་ དཀའ་ཐུབ་ཅན་ ཚུ་ ཆོས་ ལུ་ བཀོད་དེ་ འགྲོ་བའི་ དོན་ མཛད།
(ཆོས་འབྱུང་ མ་འདྲཝ་ ནང་ གོ་རིམ་ དང་ མིང་ ཁྱད་པར་ ཡོདཔ་ལས་ ལོ་པོན་གྱིས་ བལྟ།)', null, '[{"point": "རྣམ་ཐར་ གཞི་: ལྷོ་ཕྱོགས་ སཽ་རཥྚྲ་ གི་ རྒྱལ་བུ་ (ཞི་བའི་གོ་ཆ)། རྒྱལ་སྲིད་ མ་བཞེས་པར་ འཇམ་དཔལ་གྱི་ ལུང་བསྟན་ ལྟར་ ནཱ་ལེནྡྲ་ ལུ་ རབ་བྱུང་ (ཞི་བ་ལྷ)", "marks": 3}, {"point": "ངོ་མཚར་བའི་གཏམ་ བདུན་ (རེ་རེ་ལུ་ ༡): ༡ ལྷག་པའི་ལྷ་ (འཇམ་དཔལ) མཉེས་པ། ༢ ནཱ་ལེནྡྲ་ ལུ་ སྤྱོད་པ་ བཟང་པོ་ (བུ་སུ་ཀུ་ ཟེར་ བརྙས་ཀྱང་ སྤྱོད་འཇུག་ གསུངས) ༣ རྩོད་པ་ ཞི་བར་ མཛད་པ། ༤ ཤར་ཕྱོགས་ སྤྲང་པོ་ ཚུ་ རྗེས་སུ་ བཟུང་བ། ༥ རྒྱལ་པོ་ ཨ་རི་བི་ཤ་ན་ གི་ བློན་པོ་ (ཤིང་གི་ རལ་གྲི) ༦ མུ་སྟེགས་པ་ ཕམ་པར་ མཛད་པ། ༧ ལྷོ་ཕྱོགས་ ལུ་ འགྲོ་དོན་ / སྤྲང་པོ་ ཚུ་ ཆོས་ལུ་ བཀོད་པ།", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ བཤེས་སྤྲིངས་ལས་འཕགས་པའི་ནོར་བདུན་ཞེས་གསུངས་ཡོད་མི་འདི་ འགྲོ་བ་མིའི་ལུས་རྟེན་ཐོབ་ཚད་ཅིགཔོ་ལུ་འཕགས་པའི་ནོར་བདུན་པོ་ཚང་ངམ་མི་ཚང་དཔེ་ཁྱོད་རང་ལ་བཞག་ནས་ཚང་ན་ཚང་བའི་ཁུངས་དོན་གསལ་བར་བཀོད་དེ་ནོར་གཞན་རྣམས་ཕལ་པ་ཡིན་ཚུལ་བཅས་ཞོག།
དད་དང་ཚུལ་ཁྲིམས་ཐོས་དང་གཏོང་བ་དང་། །དྲི་མེད་ངོ་ཚ་ཤེས་དང་ཁྲེལ་ཡོད་དང་། །ཤེས་རབ་ནོར་བདུན་ལགས་པར་ཐུབ་པས་གསུངས། །ནོར་གཞན་ཕལ་པ་དོན་མ་མཆིས་རྟོགས་མཛོད། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
རྩ་ཚིག་ ལས་ དད་པ་ ཚུལ་ཁྲིམས་ ཐོས་པ་ གཏོང་བ་ ངོ་ཚ་ཤེས་པ་ ཁྲེལ་ཡོད་པ་ ཤེས་རབ་ ཚུ་ འཕགས་པའི་ ནོར་ བདུན་ ཨིན་ཟེར་ ཐུབ་པས་ གསུངས་ཡོད།
མི་ལུས་ ཐོབ་ ཚད་ ཅིག་པོ་ ལུ་ ནོར་བདུན་ རང་བཞིན་གྱིས་ ཚང་ མི་ཚང་། མི་ལུས་ འདི་ ནོར་བདུན་ བསྒྲུབ་ཚུགས་པའི་ རྟེན་ ཨིན་ རུང་ དད་པ་ མེད་མི་ ཚུལ་ཁྲིམས་ ཉམས་མི་ ཐོས་པ་ མེད་མི་ ཚུ་ ཡང་ ཡོདཔ་ཨིན། དཔེར་ན་ ང་ རང་ལུ་ དཀོན་མཆོག་ལུ་ དད་པ་ དང་ བསླབ་པ་ ལྔ་ ཡོད་རུང་ ཤེས་རབ་ དང་ གཏོང་བ་ ཆ་ཚང་ མ་ ལང་ པས་ ཉམས་ལེན་ ཐོག་ལས་ འཕེལ་དགོ།
ནོར་ གཞན་ (གསེར་ དངུལ་ ས་ ཁང་ སོགས) ཚུ་ ཚེ་འདི་ ཙམ་ ལུ་ ཕན། མི་རྟག། ཆོམ་རྐུན་ མེ་ ཆུ་ གིས་ འཕྲོག་ ཉེན། ཉོན་མོངས་ (སེར་སྣ ཆགས་པ) འཕེལ། འཆི་ བའི་ དུས་ ཁྱེར་ མི་ ཚུགས། འཕགས་ནོར་ ནི་ མི་ ཟད། ཕྱི་མར་ ཡང་ མཐོ་རིས་ དང་ ཐར་པའི་ རྒྱུ་ ཨིནམ་ལས་ ནོར་ གཞན་ ཕལ་པ་ ཨིན།', null, '[{"point": "ནོར་བདུན་ ངོས་འཛིན་: དད་པ། ཚུལ་ཁྲིམས། ཐོས་པ། གཏོང་བ། ངོ་ཚ་ཤེས་པ། ཁྲེལ་ཡོད་པ། ཤེས་རབ།", "marks": 3}, {"point": "ལུས་རྟེན་ ཐོབ་ ཙམ་གྱིས་ མི་ཚང་ - ནོར་བདུན་ འདི་ ཐོས་བསམ་ དང་ ཉམས་ལེན་ ལས་ བསྐྱེད་དགོཔ། རང་ལུ་ དཔེ་ བཞག་སྟེ་ ཚང་ མ་ཚང་ ཁུངས་དོན།", "marks": 4}, {"point": "ནོར་གཞན་ ཕལ་པ་ ཨིན་ཚུལ་: མི་རྟག། ཕྱི་མ་ལུ་ མི་ཁྱེར། འཕྲོག་ ཉེན། ཉོན་མོངས་ འཕེལ། འཕགས་ནོར་ ཚེ་ རབས་ ཕྱི་མ་ ལུ་ ཡང་ ཕན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ འོག་གི་རྩ་ཚིག་གི་གོ་དོན་གསལ་བར་བཀོད་དེ་ ཆོས་ལྡན་གྱི་ཞིང་དུ་སྐྱེ་མཁན་མཐའ་དག་ལ་འཁོར་ལོ་ཆེན་པོ་བཞི་ངེས་པར་ཡོད་མེད་ཀྱི་དོགས་པ་ཆོད་པར་གྱིས་ཤིག།
མཐུན་པར་འགྱུར་བའི་ཡུལ་དུ་གནས་པ་དང་། །སྐྱེས་བུ་དམ་པ་ལ་ནི་བརྟེན་པ་དང་། །བདག་ཉིད་ལེགས་སྨོན་སྔོན་ཡང་བསོད་ནམས་བགྱིས། །འཁོར་ལོ་ཆེན་པོ་བཞི་ནི་ཁྱོད་ལ་མངའ། ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ།
རྩ་ཚིག་ གི་ གོ་དོན: ཆོས་ སྒྲུབ་ནི་ ལུ་ མཐུན་པའི་ ཡུལ་ དུ་ གནས་པ། བླ་མ་ དང་ དགེ་བའི་ བཤེས་གཉེན་ སྐྱེས་བུ་ དམ་པ་ ལ་ བརྟེན་པ། བདག་ཉིད་ ཀྱིས་ ཆོས་ ལུ་ ལེགས་པར་ སྨོན་ཞིང་ ཡིད་ ཕྱོགས་པ། ཚེ་ སྔ་མ་ ལས་ བསོད་ནམས་ བསགས་པ་ ཚུ་ འཁོར་ལོ་ཆེན་པོ་ བཞི་ ཨིན། ཀླུ་སྒྲུབ་ ཀྱིས་ རྒྱལ་པོ་ ལུ་ "ཁྱོད་ ལ་ མངའ" ཟེར་ བསྔགས་ཏེ་ བརྩོན་དགོ་ཟེར་ བསྐུལ།
དོགས་པ་ གཅོད་ཚུལ: ཆོས་ལྡན་ གྱི་ ཞིང་ དུ་ སྐྱེས་ ཚད་ ལུ་ འཁོར་ལོ་ དང་པོ་ (མཐུན་པའི་ ཡུལ) ཚང་ ཡོད་རུང་ ལྷག་མ་ གསུམ་ ངེས་པར་ མེད། དཔེར་ན་ འབྲུག་ ལུ་ སྐྱེས་ ཡོད་རུང་ བླ་མ་ མ་བསྟེན་ ཆོས་ ལུ་ མ་ སྨོན་ མི་ ཡང་ ཡོད། དེ་འབདཝ་ལས་ བཞི་ཆ་ ཚང་ནི་ འདི་ སྔོན་ གྱི་ བསོད་ནམས་ དང་ ད་ལྟའི་ འབད་བརྩོན་ ལུ་ རག་ལས།', null, '[{"point": "འཁོར་ལོ་ཆེན་པོ་ བཞི་: ༡ མཐུན་པའི་ ཡུལ་ དུ་ གནས་པ། ༢ སྐྱེས་བུ་ དམ་པ་ ལ་ བརྟེན་པ། ༣ བདག་ཉིད་ ལེགས་པར་ སྨོན་པ། ༤ སྔོན་ བསོད་ནམས་ བསགས་པ། (གོ་དོན་ དང་བཅས)", "marks": 6}, {"point": "ཆོས་ལྡན་ ཞིང་ དུ་ སྐྱེས་ ཚད་ ལུ་ བཞི་ཆ་ ངེས་པར་ མེད་ - ཡུལ་ ཙམ་ ཚང་ རུང་ བླ་མ་ བསྟེན་ནི་ སྨོན་ལམ་ བསོད་ནམས་ ཚུ་ རང་རང་ གི་ ལས་ དང་ འབད་བརྩོན་ ལུ་ རག་ལས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ རྫས་ཀྱི་རང་བཞིན་བརྗོད་པའི་རྒྱན་གྱི་ཐོག་ནས་འབྲུག་རྒྱལ་ཁབ་ལུ་བསྟོད་པའི་རྩོམ་ཤོ་ལོ་ཀ་གཅིག་རྩོམས་ཤིག། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྫས་ ཀྱི་ རང་བཞིན་ བརྗོད་པ་ ཟེར་ མི་ འདི་ ཡུལ་ ཡང་ན་ དངོས་པོ་ གཅིག་ གི་ རང་བཞིན་ ངོ་མ་ ཁ་ བསྒྱུར་ མ་ བཏང་བར་ ཇི་བཞིན་ དུ་ མཛེས་པར་ བརྗོད་པ་ ཨིན།
དཔེར་བརྗོད་ (ཚིག་རྐང་ བཞི): གངས་རིའི་ ཕྲེང་བས་ བྱང་ ཕྱོགས་ དཀར་བར་ མཛེས། །ནགས་ཚལ་ ལྗང་ཁུའི་ གོས་ བཟང་ ས་ ལ་ གཡོགས། །ཆུ་བོ་ དྭངས་མ་ ལྷོ་ ཕྱོགས་ ཀུན་ དུ་ འབབ། །འབྲུག་ ཡུལ་ ལྷ་ ཡི་ ཞིང་ ཁམས་ འདི་ ལ་ བསྟོད། །
(ལན་ གཞན་ ཡང་ བཏུབ - རྫས་ ཀྱི་ ཁྱད་ཆོས་ མ་ བསྒྱུར་བར་ བརྗོད་ ཡོད་ མེད་ ལུ་ སྐུགས་ བྱིན)', null, '[{"point": "རྫས་ཀྱི་ རང་བཞིན་བརྗོད་པ་ ངོས་འཛིན་: དངོས་པོ་ (རྫས) གཅིག་ གི་ རང་བཞིན་ ཁྱད་ཆོས་ ཚུ་ མ་བསྒྱུར་བར་ དངོས་སུ་ གསལ་བར་ བརྗོད་པ། (རང་བཞིན་བརྗོད་པ་ བཞི་ - རིགས། བྱ་བ། ཡོན་ཏན། རྫས)", "marks": 3}, {"point": "ཤོ་ལོ་ཀ་ ཚིག་རྐང་ བཞི་ (ཚིག་འབྲུ་ མཉམ) - འབྲུག་ གི་ རྫས་ (ཡུལ་ ས་ རི་ ཆུ་ ནགས་ཚལ་ སོགས) ཀྱི་ རང་བཞིན་ ཁྱད་ཆོས་ ངེས་པར་ བཀོད།", "marks": 5}, {"point": "སྙན་ཚིག་ དང་ དག་ཆ་", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དོན་རྒྱན་སོ་ལྔ་པའི་རྐང་གྲངས་བཀོད་ནས་དེ་རྣམས་ཐུན་མོང་བའི་རྒྱན་ཡིན་ཚུལ་དང་དོན་རྒྱན་ཡིན་པའི་ཁུངས་དོན་གསལ་པོར་ཁོད་ཅིག། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ། ལེགས་སྦྱར་ མིང་ ཡང་ བཀོད་ཡོད)
༡ རང་བཞིན་བརྗོད་པ (svabhāvokti) ༢ དཔེ (upamā) ༣ གཟུགས་ཅན (rūpaka) ༤ གསལ་བྱེད (dīpaka) ༥ བསྐོར་བ (āvṛtti) ༦ འགོག་པ (ākṣepa) ༧ དོན་གཞན་བཀོད་པ (arthāntaranyāsa) ༨ ལྡོག་པ (vyatireka) ༩ ཁྱད་པར་དུ་སྣང་བ (vibhāvanā) ༡༠ མདོར་བསྡུས་པ (samāsokti) ༡༡ ཧ་ཅང་བརྗོད་པ (atiśayokti) ༡༢ རྣམ་པར་རྟོག་པ (utprekṣā) ༡༣ རྒྱུ (hetu) ༡༤ ཕྲ་མོ (sūkṣma) ༡༥ ཆ་ཤས (leśa) ༡༦ གོ་རིམ (yathāsaṅkhya) ༡༧ དགའ་ལྡན (preyas) ༡༨ ཉམས་ལྡན (rasavat) ༡༩ གཟི་བརྗིད་ལྡན (ūrjasvin) ༢༠ རྣམ་གྲངས་བརྗོད་པ (paryāyokta) ༢༡ ལེགས་པར་སྦྱར་བ (samāhita) ༢༢ རྒྱ་ཆེ་བ (udātta) ༢༣ བསྙོན་པ (apahnuti) ༢༤ སྦྱར་བ (śleṣa) ༢༥ ཁྱད་པར་བརྗོད་པ (viśeṣokti) ༢༦ མཉམ་སྦྱོར (tulyayogitā) ༢༧ འགལ་བ (virodha) ༢༨ སྐབས་མིན་བསྟོད་པ (aprastutapraśaṃsā) ༢༩ ཟོལ་བསྟོད (vyājastuti) ༣༠ ངེས་པར་བསྟན་པ (nidarśana) ༣༡ ལྷན་ཅིག་བརྗོད་པ (sahokti) ༣༢ བརྗེ་བ (parivṛtti) ༣༣ ཤིས་བརྗོད (āśīḥ) ༣༤ འདྲེས་པ (saṅkīrṇa) ༣༥ བསམ་པ་ཅན (bhāvika)
ཐུན་མོང་བའི་ རྒྱན: སྙན་ངག་ མེ་ལོང་ ལེའུ་ དང་པོ་ ནང་ ཡོན་ཏན་ བཅུ་ ནི་ ཤར་ཕྱོགས་ (བཻ་དརྦྷ) ལུགས་ ཀྱི་ ཐུན་མོང་ མ་ཡིན་པའི་ རྒྱན་ ཨིན། ལེའུ་ བར་པའི་ དོན་རྒྱན་ ༣༥ ནི་ ལུགས་ གཉིས་ ཀ་ ལུ་ མཐུན་པར་ ལག་ལེན་ འཐབ་ཚུགས་ པས་ ཐུན་མོང་བའི་ རྒྱན་ ཨིན།
དོན་རྒྱན: དེ་ཚུ་ གིས་ སྒྲ་ ཡང་ན་ ཡི་གེའི་ སྦྱོར་བ་ (སྒྲ་རྒྱན་ - ལེའུ་ ཐ་མ) ལུ་ མེན་པར་ བརྗོད་བྱའི་ དོན་ ལུ་ མཛེས་པ་ བསྐྱེད་ པས་ དོན་རྒྱན་ ཟེར།', null, '[{"point": "དོན་རྒྱན་ སོ་ལྔ་ གི་ མིང་ (༣༥ ཆ་ཚང་ ཡོད་ན་ ༦; ༢༥ ཡན་ ༤; ༡༥ ཡན་ ༢)", "marks": 6}, {"point": "ཐུན་མོང་བའི་ རྒྱན་ ཨིན་ཚུལ་: ལུགས་ གཉིས་ (ཤར་ ལྷོ་ / བཻ་དརྦྷ་ གཽ་ཌ) ཀ་ ལུ་ མཐུན་པར་ ལག་ལེན་ འཐབ་པའི་ རྒྱན། (ཡོན་ཏན་ བཅུ་ ནི་ ཐུན་མོང་ མ་ཡིན་པ)", "marks": 2}, {"point": "དོན་རྒྱན་ ཨིན་ཚུལ་: སྒྲ་ / ཚིག་ ལུ་ མེན་པར་ བརྗོད་བྱའི་ དོན་ ལུ་ མཛེས་པ་ བསྐྱེད། (སྒྲ་རྒྱན་ དང་ ཁྱད་པར)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ ས་བཅུའི་རྐང་གྲངས་མ་ནོར་བར་རེ་རེ་བཞིན་དུ་བཀོད་དེ་ས་རེ་རེ་བཞིན་གྱིས་སྤང་བྱ་གང་སྤང་བ་ཡིན་ནམ་གསལ་བར་ཁོད་ཅིག། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ས་བཅུ: ༡ རབ་ཏུ་དགའ་བ། ༢ དྲི་མ་མེད་པ། ༣ འོད་བྱེད་པ། ༤ འོད་འཕྲོ་བ། ༥ སྦྱང་དཀའ་བ། ༦ མངོན་དུ་གྱུར་པ། ༧ རིང་དུ་སོང་བ། ༨ མི་གཡོ་བ། ༩ ལེགས་པའི་བློ་གྲོས། ༡༠ ཆོས་ཀྱི་སྤྲིན།
སྤང་བྱ: ས་དང་པོ་ ཐོབ་པ་ དང་ མཉམ་དུ་ ཆོས་ཉིད་ མངོན་སུམ་ རྟོགས་ཏེ་ མཐོང་ལམ་ གྱིས་ སྤང་བྱ་ ཀུན་བརྟགས་ ཀྱི་ ཉོན་མོངས་ (འཇིག་ཚོགས་ ལ་ ལྟ་བ། ཚུལ་ཁྲིམས་ དང་ བརྟུལ་ཞུགས་ མཆོག་ཏུ་ འཛིན་པ། ཐེ་ཚོམ་ ལ་སོགས) སྤོང་། ས་ གཉིས་པ་ ལས་ བདུན་པ་ བར་ སྒོམ་ལམ་ གྱིས་ སྤང་བྱ་ ལྷན་སྐྱེས་ ཀྱི་ ཉོན་མོངས་ རིམ་གྱིས་ སྤོང་ཞིང་ ས་ བརྒྱད་པ་ ལུ་ ཉོན་མོངས་ ཀྱི་ དྲི་མ་ རྩ་བ་ ནས་ ཟད། ས་ བརྒྱད་པ་ ལས་ བཅུ་པ་ བར་ ཤེས་བྱའི་ སྒྲིབ་པ་ སྤོང་། སངས་རྒྱས་ ཀྱི་ ས་ ལུ་ སྒྲིབ་པ་ གཉིས་ བག་ཆགས་ དང་བཅས་ ཟད།
(ས་ རེ་རེ་ ལུ་ ཕར་ཕྱིན་ རེ་ ལྷག་པར་ འགྱུར - སྦྱིན་པ་ ལས་ ཡེ་ཤེས་ བར) གྲུབ་མཐའ་ མ་འདྲཝ་ ལུ་ སྤང་བྱའི་ དབྱེ་བ་ ཁྱད་པར་ ཡོདཔ་ལས་ ལོ་པོན་གྱིས་ བལྟ།', null, '[{"point": "ས་བཅུ་ མིང་ (རེ་རེ་ལུ་ ༠.༥): རབ་ཏུ་དགའ་བ། དྲི་མ་མེད་པ། འོད་བྱེད་པ། འོད་འཕྲོ་བ། སྦྱང་དཀའ་བ། མངོན་དུ་གྱུར་པ། རིང་དུ་སོང་བ། མི་གཡོ་བ། ལེགས་པའི་བློ་གྲོས། ཆོས་ཀྱི་སྤྲིན།", "marks": 5}, {"point": "ས་དང་པོ་: མཐོང་སྤང་ (འཇིག་ཚོགས་ལ་ལྟ་བ། ཚུལ་ཁྲིམས་བརྟུལ་ཞུགས་མཆོག་འཛིན། ཐེ་ཚོམ་ སོགས་ ཀུན་བརྟགས་ ཀྱི་ ཉོན་མོངས) སྤོང་།", "marks": 2}, {"point": "ས་ ༢-༧: སྒོམ་སྤང་ ལྷན་སྐྱེས་ ཉོན་མོངས་ རིམ་གྱིས་ སྤོང་། ས་ ༨ པ་ལུ་ ཉོན་སྒྲིབ་ ཟད། ས་ ༨-༡༠: ཤེས་སྒྲིབ་ སྤོང་། སངས་རྒྱས་ ས་ ལུ་ སྒྲིབ་གཉིས་ བག་ཆགས་ དང་བཅས་ སྤངས།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ དབུ་མ་འཇུག་པ་འདི་ དབུ་མ་རང་རྒྱུད་པའི་གཞུང་ཡིན་ནམ། དབུ་མ་ཐལ་འགྱུར་པའི་གཞུང་གང་ཡིན་གྱི་ཁུངས་ཁ་གསལ་བཀོད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
དབུ་མ་ འཇུག་པ་ འདི་ དབུ་མ་ ཐལ་འགྱུར་པའི་ གཞུང་ ཨིན། རྩོམ་པ་པོ་ སློབ་དཔོན་ ཟླ་བ་གྲགས་པ་ ནི་ སངས་རྒྱས་བསྐྱངས་ ཀྱི་ ལུགས་ བསྐྱངས་ཏེ་ ཐལ་འགྱུར་ གྱི་ ལུགས་ གསལ་བར་ མཛད་མི་ ཨིན།
ཁུངས: ༡. སེམས་བསྐྱེད་ དྲུག་པ་ ནང་ སློབ་དཔོན་ ལེགས་ལྡན་འབྱེད་ ཀྱིས་ སངས་རྒྱས་བསྐྱངས་ ལུ་ རང་རྒྱུད་ ཀྱི་ གཏན་ཚིགས་ མ་ བཀོད་ ཟེར་ བཀག་པ་ ལུ་ ལན་ བཏབ་སྟེ་ དབུ་མ་པ་ ལུ་ རང་རྒྱུད་ ཀྱི་ ཕྱོགས་ མི་དགོས། ཕ་རོལ་པོའི་ ཁས་བླངས་ ལུ་ ཐལ་བ་ བཀོད་དེ་ ལོག་རྟོག་ འགོག་ཟེར་ བཞེད།
༢. ཀུན་རྫོབ་ ཀྱི་ བདེན་པ་ འཇིག་རྟེན་ ལུ་ གྲགས་པ་ ལྟར་ མ་ དཔྱད་པར་ ཁས་ ལེན་ ཡང་ ཐ་སྙད་ དུ་ ཡང་ རང་མཚན་ གྱིས་ གྲུབ་པ་ མི་ བཞེད། སེམས་ཙམ་པའི་ ཀུན་གཞི་ དང་ རང་རིག་ བཀག་སྟེ་ ཕྱི་དོན་ ཐ་སྙད་ དུ་ བཞེད།
༣. དེ་ལས་ བརྟེན་ བོད་ དང་ འབྲུག་ གི་ མཁས་པ་ ཚུ་ གིས་ ཐལ་འགྱུར་ གྱི་ གཞུང་ གཙོ་བོ་ སྦེ་ བཤད།', null, '[{"point": "ལན་: ཐལ་འགྱུར་པའི་ གཞུང་ ཨིན། རྩོམ་པ་པོ་ ཟླ་བ་གྲགས་པ་ ཐལ་འགྱུར་ གྱི་ ཤིང་རྟ་ ཨིན།", "marks": 3}, {"point": "ཁུངས་ ༡: ལེའུ་ ༦ པ་ ནང་ ལེགས་ལྡན་འབྱེད་ ཀྱི་ རང་རྒྱུད་ ཀྱི་ རྗེས་དཔག་ (རང་རྒྱུད་ ཀྱི་ གཏན་ཚིགས) བཀག་སྟེ་ ཕ་རོལ་པོ་ ཁས་བླངས་ ལུ་ ཐལ་བ་ འཕེན་པའི་ ཚུལ།", "marks": 4}, {"point": "ཁུངས་ ༢: ཐ་སྙད་ དུ་ ཡང་ རང་གི་ མཚན་ཉིད་ ཀྱིས་ གྲུབ་པ་ མི་ བཞེད། ཀུན་རྫོབ་ འཇིག་རྟེན་ གྲགས་པ་ ལྟར་ མ་ དཔྱད་པར་ འཇོག ཀུན་གཞི་ དང་ རང་རིག་ མི་ བཞེད། (ཕྱི་དོན་ ཐ་སྙད་ དུ་ བཞེད)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ དབང་པོ་ཉེར་གཉིས་ཀྱི་རྐང་གྲངས་མ་ནོར་བར་འཁོད་ནས་སོ་སྐྱེ་ཐ་མལ་པ་ལ་དབང་པོ་ཇི་ཙམ་ལྡན་ཚུལ་བཅས་ཞོག། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མངོན་པ་ མཛོད་ གནས་ གཉིས་པ་ ལས་ དབང་པོ་ ཉི་ཤུ་རྩ་གཉིས:
དབང་པོ་ དྲུག - མིག རྣ་བ། སྣ། ལྕེ། ལུས། ཡིད། མཚན་ གྱི་ དབང་པོ་ གཉིས - མོ། ཕོ། སྲོག་ གི་ དབང་པོ། ཚོར་བའི་ དབང་པོ་ ལྔ - བདེ་བ། སྡུག་བསྔལ། ཡིད་བདེ། ཡིད་མི་བདེ། བཏང་སྙོམས། དགེ་བའི་ དབང་པོ་ ལྔ - དད་པ། བརྩོན་འགྲུས། དྲན་པ། ཏིང་ངེ་འཛིན། ཤེས་རབ། ཟག་མེད་ ཀྱི་ དབང་པོ་ གསུམ - མི་ཤེས་པ་ ཀུན་ཤེས་པར་ བྱེད་པ། ཀུན་ཤེས་པ། ཀུན་ཤེས་པ་ དང་ ལྡན་པ།
སོ་སོ་སྐྱེ་བོ་ ལུ་ ཟག་མེད་ ཀྱི་ ལམ་ མ་ སྐྱེས་ པས་ ཟག་མེད་ ཀྱི་ དབང་པོ་ གསུམ་ མེད། དེ་འབདཝ་ལས་ མང་ཤོས་ ལྡན་ན་ ༡༩ (འདོད་ཁམས་ ཀྱི་ མཚན་ གཉིས་ ཀ་ ལྡན་པ) ཨིན། མཚན་ གཅིག་ ཅན་ ལུ་ ༡༨། གཟུགས་ཁམས་ དང་ གཟུགས་མེད་ ཁམས་ ཀྱི་ སོ་སྐྱེ་ ལུ་ དེ་ལས་ ཉུང་།', null, '[{"point": "དབང་པོ་ ༢༢: མིག་ རྣ་བ་ སྣ་ ལྕེ་ ལུས་ ཡིད་ (༦)། མོ་ ཕོ་ (༢)། སྲོག (༡)། བདེ་བ་ སྡུག་བསྔལ་ ཡིད་བདེ་ ཡིད་མི་བདེ་ བཏང་སྙོམས་ (༥)། དད་པ་ བརྩོན་འགྲུས་ དྲན་པ་ ཏིང་ངེ་འཛིན་ ཤེས་རབ་ (༥)། མི་ཤེས་པ་ཀུན་ཤེས་པར་བྱེད་པ། ཀུན་ཤེས་པ། ཀུན་ཤེས་པ་དང་ལྡན་པ་ (༣)", "marks": 8}, {"point": "སོ་སྐྱེ་ ལུ་ ཟག་མེད་ ཀྱི་ དབང་པོ་ གསུམ་ མེད། མང་ཤོས་ ༡༩ (འདོད་ཁམས་ ཀྱི་ མཚན་གཉིས་པ) ཕྱིར་ ལྡན་ཚུགས། ཁམས་ དང་ རྟེན་ ལུ་ བལྟ་སྟེ་ ཉུང་བ་ ཡོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ སྲིད་པའི་རྩ་བར་ཕྲ་རྒྱས་དྲུག་ཟེར་གསུངས་ཡོད་ན་ཕྲ་རྒྱས་ཀྱི་རྐང་གྲངས་འདྲེན་ནས་དེ་དྲུག་པོས་སྲིད་པར་ཇི་ལྟར་འཁྲུལ་ཚུལ་རང་བློས་དཔགས་ནས་གསལ་བར་ཁོད་ཅིག། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ།
མངོན་པ་ མཛོད་ གནས་ ལྔ་པ་ ལས་ "སྲིད་པའི་ རྩ་བ་ ཕྲ་རྒྱས་ དྲུག" ཟེར་ གསུངས། ཕྲ་རྒྱས་ དྲུག ༡ འདོད་ཆགས། ༢ ཁོང་ཁྲོ། ༣ ང་རྒྱལ། ༤ མ་རིག་པ། ༥ ལྟ་བ། ༦ ཐེ་ཚོམ། (ལྟ་བ་ ལྔ་ ལུ་ ཕྱེ་ན་ བཅུ)
འཁྲུལ་ཚུལ: མ་རིག་པས་ ཕུང་པོ་ ལུ་ ང་ དང་ བདག་ ཟེར་ འཛིན། དེ་ལས་ རང་ ལུ་ ཕན་མི་ ལུ་ འདོད་ཆགས། གནོད་མི་ ལུ་ ཁོང་ཁྲོ། གཞན་ ལས་ མཐོ་བར་ ང་རྒྱལ། ལས་རྒྱུ་འབྲས་ ལུ་ ལོག་ལྟ་ དང་ ཐེ་ཚོམ་ སྐྱེ། ཉོན་མོངས་ འདི་ཚུ་ ཕྲ་ཞིང་ རྗེས་སུ་ འབྲང་ སྟེ་ རྒྱས་པར་ འགྱུར། དེ་ཚུ་ གི་ དབང་གིས་ ལས་ བསགས་ ལས་ ཀྱིས་ ཡང་སྲིད་ འཕེན་ཏེ་ ཁམས་གསུམ་ འཁོར་བ་ ནང་ ཡང་ ཡང་ སྐྱེ། ཕྲ་རྒྱས་ མེད་ན་ ལས་ ཡོད་རུང་ སྐྱེ་བ་ མི་ ལེན་ པས་ སྲིད་པའི་ རྩ་བ་ ཨིན། (དཔེ: ས་བོན་ ལུ་ ཆུ་ དང་ ས་ མ་ཚང་ན་ མྱུ་གུ་ མི་ སྐྱེ)', null, '[{"point": "ཕྲ་རྒྱས་ དྲུག་: འདོད་ཆགས། ཁོང་ཁྲོ། ང་རྒྱལ། མ་རིག་པ། ལྟ་བ (ལོག་པ)། ཐེ་ཚོམ། (རེ་རེ་ལུ་ ༡)", "marks": 6}, {"point": "སྲིད་པའི་ རྩ་བ་ ཨིན་ཚུལ་: ལས་ བསགས་ནི་ ལུ་ རྒྱུ་ བྱེད། ཕྲ་རྒྱས་ མེད་ན་ ལས་ ཡོད་རུང་ ཡང་སྲིད་ མི་ འཕེན། (མཛོད་ གནས་ ལྔ་པ)", "marks": 3}, {"point": "འཁྲུལ་ཚུལ་ རང་བློས་ (མ་རིག་པ་ ལས་ ང་ བདག་ཏུ་ འཛིན → ཆགས་སྡང་ ང་རྒྱལ → ལས → འཁོར་བ) དཔེ་ དང་བཅས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ སློབ་དཔོན་དབྱིག་གཉེན་གྱི་རྣམ་ཐར་མདོར་བསྡུས་ཙམ་བཀོད་དེ་ ཁོང་གིས་གསུངས་པའི་མངོན་པ་མཛོད་འདི་མངོན་པ་འོག་མ་ཡིན་པའི་ཁུངས་བཅས་ཞོག། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
སློབ་དཔོན་ དབྱིག་གཉེན་ རྒྱ་གར་ ནུབ་བྱང་ ཕུ་རུ་ཥ་པུ་ར་ ལུ་ འཁྲུངས། ཐོགས་མེད་ ཀྱི་ གཅུང་པོ་ ཨིན། དང་པོ་ ཉན་ཐོས་ སྡེ་པ་ ལུ་ རབ་ཏུ་བྱུང་། ཁ་ཆེ་ ལུ་ བྱེ་བྲག་ཏུ་ སྨྲ་བའི་ མངོན་པ་ (བྱེ་བྲག་ བཤད་ མཚོ) ལེགས་པར་ གསན། ལོག་ ལྷོད་ཞིནམ་ལས་ མངོན་པ་ མཛོད་ ཀྱི་ རྩ་བ་ (ཚིགས་བཅད་ ༦༠༠ ཙམ) དང་ མདོ་སྡེ་པའི་ ལུགས་ ཀྱི་ རང་འགྲེལ་ མཛད། ཕྱིས་ ཐོགས་མེད་ ཀྱི་ ཐབས་ ཀྱིས་ ཐེག་ཆེན་ ལུ་ ཞུགས་ཏེ་ ཉི་ཤུ་པ། སུམ་ཅུ་པ། རབ་བྱེད་ བརྒྱད་ སོགས་ མཛད། ཀུན་མཁྱེན་ གཉིས་པ་ ཟེར་ གྲགས་ ཤིང་ འཛམ་གླིང་ མཛེས་པའི་ རྒྱན་ དྲུག་ ནང་ ཚུད།
མངོན་པ་ འོག་མ: མངོན་པ་ མཛོད་ ཀྱིས་ ཉན་ཐོས་ སྡེ་པ་ (བྱེ་བྲག་ཏུ་ སྨྲ་བ་ དང་ མདོ་སྡེ་པ) ཀྱི་ ལུགས་ ལྟར་ ཕུང་ཁམས་ སྐྱེ་མཆེད་ ལས་ ཉོན་མོངས་ ལམ་ འབྲས་ བསྟན་ཡོདཔ་ལས་ ཐེག་པ་ འོག་མའི་ མངོན་པ་ ཨིན། ཐོགས་མེད་ ཀྱི་ མངོན་པ་ ཀུན་བཏུས་ ནི་ ཐེག་ཆེན་ གྱི་ ལུགས་ ལྟར་ བསྟན་ པས་ མངོན་པ་ གོང་མ་ ཟེར།', null, '[{"point": "དབྱིག་གཉེན་ རྣམ་ཐར་: ཕུ་རུ་ཥ་པུ་ར་ ལུ་ འཁྲུངས། ཐོགས་མེད་ ཀྱི་ གཅུང་པོ། ཁ་ཆེ་ ལུ་ བྱེ་བྲག་ཏུ་ སྨྲ་བའི་ མངོན་པ་ (བྱེ་བྲག་བཤད་མཚོ) གསན། མངོན་པ་ མཛོད་ རྩ་བ་ དང་ རང་འགྲེལ་ མཛད། ཕྱིས་ ཐོགས་མེད་ ཀྱིས་ ཐེག་ཆེན་ ལུ་ བཀྲི། ཉི་ཤུ་པ་ སུམ་ཅུ་པ་ སོགས། ཀུན་མཁྱེན་ གཉིས་པ་ / རྒྱན་དྲུག་ ནང་ ཚུད།", "marks": 7}, {"point": "མངོན་པ་ འོག་མ་ ཨིན་ཚུལ་: ཉན་ཐོས་ (བྱེ་སྨྲ་ / མདོ་སྡེ་པ) ཀྱི་ ལུགས་ ལྟར་ ཆོས་ ཀྱི་ རྣམ་གཞག་ བསྟན་ - ཐོགས་མེད་ ཀྱི་ མངོན་པ་ ཀུན་བཏུས་ (ཐེག་ཆེན) གོང་མ་ དང་ ཁྱད་པར།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ འབྲུག་རྒྱལ་ཁབ་ཏུ་སྔར་ནས་ད་བར་དམ་པའི་ཆོས་ཀྱི་བསྟན་པ་འདི་ཉིད་ཡར་རྒྱས་དང་འགྱུར་བ་ཇི་ལྟར་འགྱོ་ཡོད་ཚུལ་ཁ་གསལ་ཁོད་ཅིག། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. སྔ་དར: དུས་རབས་ བདུན་པ་ ལུ་ བོད་ རྒྱལ་པོ་ སྲོང་བཙན་སྒམ་པོས་ མཐའ་འདུལ་ ལྷ་ཁང་ གི་ ནང་ལས་ སྤ་རོ་ སྐྱེར་ཆུ་ དང་ བུམ་ཐང་ བྱམས་པ་ ལྷ་ཁང་ བཞེངས། དུས་རབས་ བརྒྱད་པ་ ལུ་ གུ་རུ་ རིན་པོ་ཆེ་ བུམ་ཐང་ གི་ རྒྱལ་པོ་ སིནྡྷུ་རཱ་ཛ་ གི་ ན་ཚ་ སེལ་ནི་ ལུ་ བྱོན་ (སྐུ་རྗེས)། སྟག་ཚང་ སོགས་ ལུ་ སྒྲུབ་པ་ མཛད་ ཆོས་ དར།
༢. བར་དར: གླང་དར་མ་ གིས་ བོད་ ལུ་ བསྟན་པ་ བསྣུབས་ རྗེས་ བླ་མ་ དང་ རྒྱལ་བུ་ ལ་ལོ་ འབྲུག་ ལུ་ བྱོན། དུས་རབས་ བཅུ་གསུམ་ པ་ ལས་ ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོས་ འབྲུག་པ་ བཀའ་བརྒྱུད་ དར་སྤེལ། ལྷ་པ། གནས་རྙིང་པ། ཀློང་ཆེན་རབ་འབྱམས། གཏེར་སྟོན་ པདྨ་གླིང་པ་ ཚུ་ གིས་ ཆོས་ དར།
༣. ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ (༡༦༡༦ ལུ་ བྱོན) གྱིས་ ཆོས་སྲིད་ ལུགས་གཉིས་ ཀྱི་ གཞུང་ བཙུགས། རྗེ་མཁན་པོ་ དང་ གཞུང་ གྲྭ་ཚང་། རྫོང་ ཚུ་ ཆོས་ དང་ སྲིད་ ཀྱི་ ལྟེ་བ་ བཟོ།
༤. རྒྱལ་བརྒྱུད་ (༡༩༠༧) ལས་ ད་ལྟ་ བར: ལྷ་ཁང་ དགོན་སྡེ་ གསར་བཞེངས་ ཉམས་གསོ། བཤད་གྲྭ་ སྒྲུབ་གྲྭ་ ཨ་ནི་ དགོན་པ་ ཚུ་ འཕེལ། རྩ་ཁྲིམས་ ཆེན་མོ་ (༢༠༠༨) དོན་ཚན་ ༣ པ་ ནང་ ནང་པ་ སངས་རྒྱས་པའི་ ཆོས་ ནི་ འབྲུག་ གི་ ནང་ཆོས་ ཀྱི་ ཤུལ་བཞག་ ཨིན་ཟེར་ བཀོད། འགྱུར་བ: གྲྭ་ཚང་ ལུ་ དེང་སང་ གི་ ཤེས་ཡོན་ ཡང་ སྦྱོང་། ཆོས་ དང་ སྲིད་ སོ་སོར་ (གྲྭ་ཚང་ གིས་ ཆོས་ཕྱོགས)། མི་སེར་ གྱི་ ཆོས་ ཀྱི་ གོ་བ་ ཡར་རྒྱས་ ཀྱི་ ལཱ།', null, '[{"point": "སྔ་དར་: དུས་རབས་ ༧ པ་ སྲོང་བཙན་སྒམ་པོས་ སྐྱེར་ཆུ་ (སྤ་རོ) དང་ བྱམས་པ་ (བུམ་ཐང) ལྷ་ཁང་ བཞེངས། དུས་རབས་ ༨ པ་ གུ་རུ་ རིན་པོ་ཆེ་ བྱོན་ (བུམ་ཐང་ སྐུ་རྗེས། སྟག་ཚང)", "marks": 4}, {"point": "བར་དར་: གླང་དར་མ་ གི་ བསྟན་པ་ བསྣུབས་ རྗེས་ བླ་མ་ ཚུ་ བྱོན། དུས་རབས་ ༡༣ ལས་ ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོ (འབྲུག་པ)། ལྷ་པ། ཀློང་ཆེན་པ། པདྨ་གླིང་པ (༡༤༥༠-༡༥༢༡) སོགས་ རྙིང་མ་ གཏེར་སྟོན།", "marks": 4}, {"point": "ཞབས་དྲུང་ (༡༦༡༦) ལས་ ཆོས་སྲིད་ ལུགས་ གཉིས། རྗེ་མཁན་པོ་ དང་ གཞུང་གྲྭ་ཚང་། རྫོང་ ཚུ།", "marks": 3}, {"point": "ད་ལྟ་: རྒྱལ་བརྒྱུད་ (༡༩༠༧)། རྩ་ཁྲིམས་ (༢༠༠༨) དོན་ཚན་ ༣ - ནང་ཆོས་ རྒྱལ་ཁབ་ ཀྱི་ ནང་ཆོས་ ཤུལ་བཞག གྲྭ་ཚང་ ལྷན་ཚོགས། བཤད་གྲྭ། ཨ་ནི་ དགོན་པ། འགྱུར་བ་ (ཚན་རིག་ དང་ དེང་སང་ གི་ སློབ་སྦྱོང)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ ནང་པའི་སངས་རྒྱས་ཀྱི་བསྟན་པ་འདི་ཉིད་ཀྱིས་མ་ཁྱབ་པའི་འབྲུག་རྒྱལ་ཁབ་ཀྱི་གཡུས་ཟུར་གྱི་ས་ཆ་ཡོད་མེད་སྐོར་རང་གིས་གང་ཤེས་ཁོད་ཅིག། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ནང་པ་ སངས་རྒྱས་པའི་ བསྟན་པ་ འདི་ འབྲུག་ ལུ་ དུས་རབས་ བདུན་པ་ ལས་ དར་ཏེ་ ཞབས་དྲུང་ གི་ དུས་ ལས་ རྫོང་ཁག་ ག་ར་ ལུ་ གྲྭ་ཚང་ དང་ ལྷ་ཁང་ དགོན་པ་ བཙུགས་ ཡོད་ པས་ ས་ཁོངས་ ཕལ་ཆེར་ ཁྱབ་ ཡོད།
ཨིན་རུང་ ཡུལ་ ལ་ལོ་ ནང་ བསྟན་པ་ མ་ དར་ བའི་ ཧེ་མ་ ལས་ ཡོད་པའི་ བོན་ དང་ ལྷ་བོན་ གྱི་ ལམ་སྲོལ་ (ཕོ་བོན་ དང་ ཡུལ་ ལྷ་ གཞི་བདག་ ལུ་ མཆོད་པ) ད་ལྟོ་ ཡང་ ཡོད། ལྷོ་ཕྱོགས་ ལུ་ ཧིན་དུ་ ཆོས་ལུགས་ བསྟེན་ མི་ མི་སྡེ་ ཡོད། དེ་འབདཝ་ལས་ ནང་ཆོས་ ཀྱི་ བསྟན་པ་ ཡུལ་ ག་ར་ ལུ་ ཁྱབ་ རུང་ མི་ ག་ར་ ནང་པ་ མེན།
རྩ་ཁྲིམས་ ཆེན་མོ་ དོན་ཚན་ ༧ པ་ ནང་ མི་སེར་ ག་ར་ ལུ་ ཆོས་ལུགས་ ཀྱི་ རང་དབང་ ཡོད་ཟེར་ བཀོད་ཡོད་ པས་ ཆོས་ལུགས་ མ་འདྲཝ་ ལུ་ གུས་ཞབས་ འབད་དགོ།
(སྐུགས: དོན་ཚན་ ཁ་གསལ་ དང་ ཁུངས་ ལྡན་པ་ ལུ་ བྱིན། ཡུལ་ གང་ ཡང་ ཡོད་ ཟེར་ ཡང་ན་ མེད་ ཟེར་ ཡང་ ཁུངས་ ལྡན་ན་ བཏུབ)', null, '[{"point": "ནང་པའི་ བསྟན་པ་ ས་ཁོངས་ ཕལ་ཆེར་ ལུ་ ཁྱབ་ (ལྷ་ཁང་ དགོན་པ་ ཡུལ་ ག་ར་ ལུ་ ཡོད། རྫོང་ཁག་ ༢༠ ལུ་ གྲྭ་ཚང)", "marks": 4}, {"point": "ཡུལ་ ལ་ལོ་ ནང་ བོན་ / ལྷ་བོན་ གྱི་ ལམ་སྲོལ་ ད་ལྟོ་ ཡང་ (བུམ་ཐང་ ཁེང་ ཤར་ཕྱོགས་ ལུ་ ཕོ་བོན་ སོགས)། ལྷོ་ཕྱོགས་ ལུ་ ཧིན་དུ་ ཆོས་ལུགས་ ཀྱི་ མི་སྡེ།", "marks": 5}, {"point": "རྩ་ཁྲིམས་ དོན་ཚན་ ༧.༤ - ཆོས་ལུགས་ རང་དབང་། ཆོས་ལུགས་ མ་འདྲཝ་ ལུ་ གུས་ཞབས། རང་གི་ བསམ་འཆར་ རྒྱུ་མཚན་ དང་བཅས་ ཁ་གསལ་ཏོག་ཏོ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from a PDF whose font drops stacked letters; repaired by hand: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2019, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

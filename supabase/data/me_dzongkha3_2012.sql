-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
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

དྲི་བ་ཀ༽ བསྐལ་པ་སྟོང་དུ་བསགས་པ་ཡི། །སྦྱིན་དང་བདེ་གཤེགས་མཆོད་ལ་སོགས། །ལེགས་སྤྱད་གང་ཡིན་དེ་ཀུན་ཀུན། །ཁོང་ཁྲོ་གཅིག་གིས་འཇོམས་པར་བྱེད། །ཞེ་སྡང་ལྟ་བུའི་སྡིག་པ་མེད། །བཟོད་པ་ལྟ་བུའི་དཀའ་ཐུབ་མེད། །དེ་བས་བཟོད་ལ་ནན་ཏན་དུ། །སྣ་ཚོགས་ཚུལ་གྱིས་བསྒོམ་པར་བྱ། །ཟེར་མི་ རྩ་ཚིག་གི་གོ་དོན་འགྲེལ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འདི་ སྤྱོད་འཇུག་ ལེའུ་དྲུག་པ་ བཟོད་པའི་ལེའུ་གི་ འགོ་ཐོག་གི་ རྩ་ཚིག་ཨིན།
ཚིགས་བཅད་དང་པོ: བསྐལ་པ་སྟོང་ཕྲག་མང་པོའི་རིང་ལུ་ བསགས་ཡོད་པའི་ སྦྱིན་པ་དང་ བདེ་བར་གཤེགས་པ་ (སངས་རྒྱས) མཆོད་པ་ ལ་སོགས་པའི་ ལེགས་སྤྱད་ (དགེ་བ) ཡོད་ཚད་ ཆ་མཉམ་ བྱང་ཆུབ་སེམས་དཔའ་ལུ་ ཁོང་ཁྲོ་ ཐེངས་གཅིག་ ལངས་པ་གིས་ འཇོམས་ (འབྲས་བུ་སྨིན་ནིའི་ནུས་པ་ཉམས) བཅུགཔ་ཨིན།
ཚིགས་བཅད་གཉིས་པ: དེ་འབདཝ་ལས་ ཞེ་སྡང་བཟུམ་གྱི་ སྡིག་པ་ ཆེ་བ་ གཞན་མེད། ཞེ་སྡང་གི་ གཉེན་པོ་ བཟོད་པ་ བཟུམ་གྱི་ དཀའ་ཐུབ་ (སྦྱང་དཀའ་བའི་ཉམས་ལེན) གཞན་མེད། དེ་འབདཝ་ལས་ ཐབས་ སྣ་ཚོགས་ (གནོད་བྱེད་ ལུ་ བྱམས་ སྙིང་རྗེ། ཞེ་སྡང་ གི་ ཉེས་དམིགས་ བསམ་ ནི། དགྲ་ བཤེས་གཉེན་ ཨིན་ ཟེར་ བསམ་ ནི་ སོགས) ཀྱིས་ བཟོད་པ་ ནན་ཏན་དུ་ བསྒོམ་དགོ།
དོན་བསྡུ: ཞེ་སྡང་ནི་ ཚེ་འདི་དང་ ཕྱི་མའི་ བདེ་བ་ འཇོམས་མི་ དགྲ་ ཨིན། བཟོད་པ་ ནི་ བྱང་སེམས་ཀྱི་ ཡོན་ཏན་ ཚུ་ སྲུང་མི་ གོ་ཆ་ ཨིན།', null, '[{"point": "ཚིགས་བཅད་དང་པོ (སྤྱོད་འཇུག་ ༦.༡): བསྐལ་པ་སྟོང་ལུ་བསགས་པའི་ སྦྱིན་པ་དང་ སངས་རྒྱས་མཆོད་པ་སོགས་ དགེ་བ་ཆ་མཉམ་ ཁོང་ཁྲོ་ཐེངས་གཅིག་གིས་ འཇོམས།", "marks": 4}, {"point": "ཚིགས་བཅད་གཉིས་པ (༦.༢): ཞེ་སྡང་བཟུམ་གྱི་སྡིག་པ་ཆེ་བ་མེད། བཟོད་པ་བཟུམ་གྱི་དཀའ་ཐུབ་མེད། དེ་འབདཝ་ལས་ ཐབས་སྣ་ཚོགས་ཀྱིས་ བཟོད་པ་ནན་ཏན་དུ་བསྒོམ་དགོ།", "marks": 4}, {"point": "ལེའུ་དྲུག་པ་ བཟོད་པའི་ལེའུ་གི་ འགོ་ - ཞེ་སྡང་གི་ཉེས་དམིགས་དང་ བཟོད་པའི་ཕན་ཡོན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ བཤེས་སྤྲིངས་འདི་བཤད་ནི་གི་དོན་ལུ་ དཔེའི་སྒོ་ནས་ཉན་པར་བསྐུལ་བ་དང་། དོན་གྱི་སྒོ་ལས་ཉན་པར་བསྐུལ་ཚུལ་གཉིས་ ག་དེ་སྦེ་གསུངས་ཏེ་ཡོད་གོ? (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ཚིགས་བཅད་ཀྱི་ གོ་རིམ་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
བཤེས་སྤྲིངས་ཀྱི་ ཐོག་མར་ སློབ་དཔོན་ཀླུ་སྒྲུབ་ཀྱིས་ རྒྱལ་པོ་ བདེ་སྤྱོད་བཟང་པོ་ ལུ་ ཉན་པར་བསྐུལ་བ་ གཉིས་ གསུངས་ཡོད།
དོན་གྱི་སྒོ་ནས: "ཡོན་ཏན་ཡོན་ཏན་ལྡན་པ་ ..." ཟེར་ ཁྱོད་ ཡོན་ཏན་ ལྡན་པ་ ཅིག་ ཨིན་ པས་ ང་ གིས་ འཕགས་པ་ (སངས་རྒྱས) གི་ གསུང་ ལས་ བྱུང་ བའི་ བསོད་ནམས་ ཀྱི་ རྒྱུ་ ཆོས་ དང་ ལྡན་ པའི་ ཚིགས་བཅད་ འདི་ ཚུ་ ཁྱོད་ ཀྱིས་ ཉན་ པར་ འོས་ ཟེར། བརྗོད་བྱ་ ཆོས་ ཨིན་ པའི་ དོན་ གྱི་ སྒོ་ ནས་ བསྐུལ་བ་ ཨིན།
དཔེའི་སྒོ་ནས: "ཇི་ལྟར་ ཤིང་ ལས་ བྱས་ པའི་ བདེ་གཤེགས་ སྐུ། །ཇི་འདྲ་ འང་ རུང་ མཁས་པ་ མཆོད་ བྱེད་ ལྟར།" ཟེར་ ཤིང་ ལས་ བཟོ་ ཡོད་ པའི་ སངས་རྒྱས་ ཀྱི་ སྐུ་ བཟང་ངན་ ག་ཅི་ ཨིན་ རུང་ མཁས་པ་ ཚུ་ གིས་ མཆོད་ བཟུམ་ ང་ གི་ སྙན་ངག་ ཞན་ ཡང་ དམ་ཆོས་ ལུ་ བརྟེན་ ཏེ་ བྲིས་ ཡོད་ པས་ མ་ བརྙས་ པར་ ཉན་ ཞུ་ ཟེར། དེ་ མ་ཚད་ ཟླ་བའི་ འོད་ ཁང་པ་ དཀར་པོ་ ལུ་ ཕོག་ ན་ ལྷག་པར་ མཛེས་ བཟུམ་ ཁྱོད་ ཀྱིས་ ཆོས་ ཤེས་ ཟིན་ ཡང་ ང་ གི་ ཚིག་ ཐོས་ ན་ ལྷག་པར་ གསལ་ ཟེར་ བའི་ དཔེ་ ཡང་ ཡོད།', null, '[{"point": "དོན་གྱི་སྒོ་ནས་ བསྐུལ་བ (ཚིགས་བཅད་ ༡): ཡོན་ཏན་ལྡན་པ་ (རྒྱལ་པོ) ཁྱོད་ལུ་ བསོད་ནམས་ཀྱི་རྒྱུ་ འཕགས་པའི་ གསུང་ ལས་ བྱུང་བའི་ ཚིགས་བཅད་ ཉན་པར་འོས་ - ཆོས་ཀྱི་ དོན་ གལ་ཆེ།", "marks": 4}, {"point": "དཔེའི་སྒོ་ནས་ བསྐུལ་བ (ཚིགས་བཅད་ ༢): ཤིང་ ལས་ བཟོ་བའི་ བདེ་གཤེགས་ ཀྱི་ སྐུ་ ཡང་ མཁས་པ་ཚུ་གིས་ མཆོད། དེ་བཟུམ་ ང་ གི་ ཚིགས་ ངན་ ཡང་ ཆོས་ ལུ་ བརྟེན་ པས་ མ་ བརྙས།", "marks": 4}, {"point": "ཚིགས་བཅད་ ༣: ཟླ་འོད་ ཁང་པ་ དཀར་པོ་ ལུ་ ལྷག་པར་ མཛེས་ བཟུམ་ ཤེས་ ཟིན་ ཡང་ ཡང་ ཐོས་ ན་ ལྷག་པར་ གསལ་ - ཁ་སྐོང་ དཔེ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ ང་བཅས་ཀྱི་ དབུ་ཁྲིདཔ་ ག་ལུ་འབད་རུང་ དེ་ལུ་གཞི་བཞག་སྟེ་ བྱ་བའི་རང་བཞིན་བརྗོད་པའི་ དཔེར་བརྗོད་ཤོ་ལོ་ཀ་གཅིག་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
བྱ་བའི་རང་བཞིན་བརྗོད་པ: མི་ཅིག་གི་ བྱ་བ་ (སྤྱོད་ལམ) ཇི་བཞིན་པ་ མིག་མདུན་ལུ་ མཐོང་བ་བཟུམ་ བརྗོད་པ་ཨིན།
དཔེར་བརྗོད (དཔེ - རྒྱལ་ཁབ་ཀྱི་ དབུ་ཁྲིདཔ):
ཉི་མ་ཤར་བའི་དུས་སུ་ལས་ཁུངས་ཕེབས། །མི་སེར་ཞུ་བ་ཐུགས་བརྩེའི་སྙན་གྱིས་གསན། །
ལམ་འཕྲང་གཡུས་ཚོ་ཞབས་ཀྱིས་གཟིགས་བསྐོར་མཛད། །འབྲུག་གི་མ་འོངས་བཀའ་སློབ་ཞལ་ནས་གསུང་། །', null, '[{"point": "བྱ་བའི་རང་བཞིན་བརྗོད་པ: དབུ་ཁྲིདཔ་ཅིག་གི་ བྱ་བ་ (གཞུང་གི་ལས་ཀ། མི་སེར་ཚུ་ལུ་ གཟིགས་བསྐོར། ཞུ་བ་ཉན་པ། བཀོད་རྒྱ) ཇི་བཞིན་ མིག་མདུན་ལུ་ཡོད་བཟུམ་ བརྗོད་ཡོདཔ།", "marks": 6}, {"point": "ཤོ་ལོ་ཀ་ (རྐང་པ་བཞི) ཚད་མཉམ་ ཚིག་སྙན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ སེམས་ལྡན་རབ་རྟོག: ཉིན་གུང་ཉི་མས་གདུངས་པ་ཡི། །གླང་པོ་དག་ནི་མཚོར་འཇུག་པ། །ཉི་མའི་ཕྱོགས་གྱུར་པདྨ་རྣམས། །གཞོམ་པར་འདོད་པ་ཡིན་ནམ་སྙམ། །
སེམས་མེད་རབ་རྟོག: འདི་ནི་བདག་གི་རིང་བ་དག །འགོག་བྱེད་རྣ་བའི་རྒྱན་བཞིན་ཏེ། །ཁྱོད་ཀྱི་མིག་གིས་རྣ་བ་ཡི། །ཨུཏྤལ་དག་ལ་འགོངས་པ་འདྲ། །
རྒྱན་འདི་གཉིས་ཀྱི་ ཁྱད་རྣམ་ སོ་སོར་ཕྱེས་ཏེ་ འདི་གཉིས་གང་རུང་གི་ དཔེར་བརྗོད་ཅིག་རྐྱབ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
རབ་ཏུ་རྟོག་པའི་རྒྱན་ (utprekṣā) ནི་ ཡུལ་ ཅིག་ གི་ བྱ་བ་ ཡང་ན་ ཡོན་ཏན་ ལུ་ ངོ་བོ་ གཞན་ ཅིག་ "ཨིན་ནམ" ཟེར་ བརྟགས་ཏེ་ བརྗོད་ པ་ ཨིན།
སེམས་ལྡན་རབ་རྟོག: བརྟགས་ཡུལ་ སེམས་ཅན་ ཨིན། དཔེར་ན: ཉིན་གུང་ ཉི་མ་ གིས་ ཚ་གདུང་ ཕོག་ པའི་ གླང་པོ་ ཚུ་ མཚོ་ ནང་ འཛུལ་ མི་ འདི་ ཚ་གདུང་ སེལ་ ནིའི་ དོན་ ལུ་ མེན་ པར་ ཉི་མའི་ ཕྱོགས་ ཀྱི་ པདྨ་ ཚུ་ གཞོམ་ (ཉི་མ་ ལུ་ ལན་ ལོག་ ནི) ནིའི་ དོན་ ལུ་ ཨིན་ནམ་ སྙམ་ ཟེར་ གླང་པོའི་ བྱ་བ་ ལུ་ སེམས་ ཀྱི་ དགོས་པ་ བརྟགས་ཡོད།
སེམས་མེད་རབ་རྟོག: བརྟགས་ཡུལ་ སེམས་མེད་ ཨིན། དཔེར་ན: ཁྱོད་ཀྱི་ མིག་ རིངམོ་ ཚུ་ རྣ་བ་ ཚུན་ ལྷོད་ མི་ འདི་ རྣ་བ་ ལུ་ བཏགས་ པའི་ ཨུཏྤལ་ (རྣ་རྒྱན) ཚུ་ ལུ་ འགོང་ (འགྲན) བར་ འགྱོ་ བཟུམ་ ཟེར་ སེམས་ མེད་ པའི་ མིག་ ལུ་ བྱ་བ་ བརྟགས།
ཁྱད་པར: སེམས་ལྡན་ ལུ་ ཡུལ་ རང་ ལུ་ འདོད་པ་ ཡོད་ པ་ བཟུམ་ བརྟགས། སེམས་མེད་ ལུ་ སེམས་ མེད་ པའི་ ཡུལ་ ལུ་ སེམས་ ཡོད་ པའི་ བྱ་བ་ བཏགས།
དཔེར་བརྗོད (སེམས་མེད - དཔེ):
རླུང་གིས་བསྐྱོད་པའི་དར་ལྕོག་ཕྱོགས་བཅུར་གཡོ། །ཆོས་ཀྱི་གཏམ་དེ་འཇིག་རྟེན་ཀུན་ལ་སྒྲོག་པ་འདྲ། །', null, '[{"point": "རབ་རྟོག (utprekṣā): ཡུལ་ཅིག་ ངོ་བོ་ གཞན་ཅིག་ ཨིན་ནམ་ ཟེར་ བརྟགས་ཏེ་ བརྗོད་པ། \"ཡིན་ནམ་སྙམ། བཞིན། འདྲ\" ཟེར་ཚིག་གིས་ མངོན།", "marks": 3}, {"point": "སེམས་ལྡན་: བརྟགས་ཡུལ་ སེམས་ཅན་ (གླང་པོ) གི་ བྱ་བ་ - ཉི་མ་ ཕྱོགས་ཀྱི་ པདྨ་ གཞོམ་ནི་ ཨིན་ནམ་ཟེར། སེམས་མེད་: བརྟགས་ཡུལ་ སེམས་མེད་ (མིག) - རྣ་བ་ ལུ་ འགོང་ (འགྲན) བཟུམ།", "marks": 3}, {"point": "རང་ གིས་ གཉིས་ ལས་ གཅིག་ གི་ དཔེར་བརྗོད་ ཤོ་ལོ་ཀ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ ཁྱོད་ཀྱི་མིག་དག་དམར་གྱུར་ཅིང་། །མཆུ་ཡི་ཡལ་འདབ་གཡོ་བ་དང་། །སྨིན་མ་འཁྱོག་སྟེ་དེ་ལྟ་ནའང་། །ཉེས་པ་མེད་པས་བདག་མི་འཇིགས། །ཟེར་མི་འདི་ རྒྱུ་འགོག་པ་ ཟེར་སླབ་ཨིན་པས། དེའི་སྐབས་ དགག་བྱ་དང་འགོག་བྱེད་གཉིས་ ག་ཅི་ཨིན་ན་ ངོས་འཛིན་འབད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ཚིགས་བཅད་ཀྱི་ དོན: ཁྱོད་ ཀྱི་ མིག་ དམར་ ཏེ་ མཆུའི་ ཡལ་འདབ་ གཡོ་ སྨིན་མ་ ཡང་ འཁྱོག་ སྟེ་ ཁྲོ་བའི་ རྣམ་པ་ བསྟན་ རུང་ ང་ ལུ་ ཉེས་པ་ མེད་ པས་ ང་ མི་འཇིགས།
རྒྱུ་འགོག་པ: འགོག་པའི་རྒྱན་ (ākṣepa) གྱི་ ནང་གསེས་ ཨིན་ ཏེ་ རྒྱུ་མཚན་ ཅིག་ བཀོད་ དེ་ འབྲས་བུ་ ཅིག་ འགོག་ པ།
དགག་བྱ: ཁྲོ་བའི་ རྟགས་ ཚུ་ མཐོང་ སྟེ་ ཡོང་ དགོ་ པའི་ "འཇིགས་པ" (ང་ འཇིགས་ ནི) - འདི་ འགོག་ ཡུལ་ ཨིན།
འགོག་བྱེད: "ཉེས་པ་ མེད་ པས" - ང་ ལུ་ ཉེས་པ་ མེད་ པའི་ རྒྱུ་མཚན་ འདི་ གིས་ འཇིགས་པ་ འགོག་ པ་ ཨིན།', null, '[{"point": "རྒྱུ་འགོག་པ (hetvākṣepa): རྒྱུ་ (རྒྱུ་མཚན) བཀོད་དེ་ འབྲས་བུ་ ཅིག་ འགོག་ པ།", "marks": 2}, {"point": "དགག་བྱ: འཇིགས་པ་ (ང་ འཇིགས་ ནི) - མིག་ དམར། མཆུ་ གཡོ། སྨིན་མ་ འཁྱོག་ - ཁྲོ་བའི་ རྟགས་ ཡོད་ ཀྱང་ འཇིགས་ མི་ དགོ།", "marks": 4}, {"point": "འགོག་བྱེད: \"ཉེས་པ་མེད་པས\" - རང་ ལུ་ ཉེས་པ་ མེད་ པའི་ རྒྱུ་མཚན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ཁྱོད་ཀྱི་གདོང་དང་པད་མ་སྟེ། །འདི་གཉིས་ཀྱི་ནི་ཁྱད་པར་ཡང་། །པད་མ་ཆུ་ལས་སྐྱེས་པ་དང་། །ཁྱོད་གདོང་ཁྱོད་ལ་བརྟེན་པའོ། །ཟེར་བའི་ རྩ་བ་དོན་འཛིན་འབད་དེ་ དཔེར་བརྗོད་རྐྱབ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ ངོས་འཛིན་ བལྟ་དགོ)
རྩ་བའི་ དོན: ཁྱོད་ ཀྱི་ གདོང་པ་ དང་ པདྨ་ གཉིས་ མཛེས་ པའི་ ཐད་ ཁྱད་པར་ ག་ནི་ཡང་ མེད། ཁྱད་པར་ ཅིག་ ཡོད་ མི་ ཡང་ པདྨ་ ཆུ་ ལས་ སྐྱེསཔ་ དང་ ཁྱོད་ ཀྱི་ གདོང་ ཁྱོད་ ལུ་ བརྟེན་ ཡོདཔ་ ཙམ་ ཨིན། དཔེ་ དང་ དཔེ་ཅན་ ཆ་ཚང་ མཚུངས་ ཏེ་ ཁྱད་པར་ གནས་ ཙམ་ ལས་ མེད་ ཟེར་ བའི་ དཔེ་ (དཔེའི་རྒྱན་ ནང་གསེས་ - Daṇḍin''s atiśayopamā ཟེར་ Claude གིས་ ངོས་འཛིན་ - ལོ་པོན་གྱིས་ བལྟ)།
དཔེར་བརྗོད (དཔེ):
ཁྱོད་ཀྱི་གསུང་དང་ཀ་ལ་པིང་ཀ་གཉིས། །སྙན་པའི་ཆ་ལ་ཁྱད་པར་ཅི་ཡང་མེད། །
ཁྱད་པར་གཅིག་ནི་དེ་ནི་ནགས་ན་གནས། །ཁྱོད་གསུང་ཆོས་ཀྱི་གྲྭ་ཚང་ནང་ན་གྲགས། །', null, '[{"point": "རྩ་བའི་ དོན: གདོང་པ་ དང་ པདྨ་ གཉིས་ མཛེས་ པ་ ལུ་ ཁྱད་པར་ མེད། ཁྱད་པར་ གཅིག་ ཁོ་ན་ - པདྨ་ ཆུ་ ལས་ སྐྱེས། གདོང་ ཁྱོད་ ལུ་ བརྟེན་ - ཕུལ་བྱུང་ གི་ དཔེ་ (atiśayopamā) ཟེར་ Claude གིས་ ངོས་འཛིན།", "marks": 4}, {"point": "རང་ གིས་ བརྩམས་ པའི་ དཔེར་བརྗོད་ - གཉིས་ཀ་ མཚུངས་ ཏེ་ གནས་ ཙམ་ གྱི་ ཁྱད་པར།", "marks": 4}, {"point": "ཚིག་སྙན་ རྐང་པ་ ཚད་མཉམ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ འབྲས་བུ་སངས་རྒྱས་ས་ལུ་ སྐུའི་དབྱེ་བ་ གཉིས་དང་ གསུམ་ བཞི་ ལྔ་འབད་འདོད་ཚུལ་ རེ་རེ་བཞིན་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འབྲས་བུ་ སངས་རྒྱས་ ཀྱི་ ས་ ལུ་ སྐུའི་ དབྱེ་བ:
གཉིས: ཆོས་སྐུ་ - སྤྲོས་བྲལ་ ཡེ་ཤེས། རང་དོན་ ཕུན་ཚོགས། གཟུགས་སྐུ་ - གདུལ་བྱའི་ ངོར་ སྣང་ བ། གཞན་དོན་ ཕུན་ཚོགས། (དབུ་མ་འཇུག་པ་ ལེའུ་ ༡༡ - "ཞི་བ་ སྐུ་ ནི་ ...")
གསུམ: ཆོས་སྐུ། ལོངས་སྤྱོད་རྫོགས་པའི་སྐུ་ (འཕགས་པ་ བྱང་སེམས་ ཀྱི་ ངོར་ མཚན་དཔེ་ དང་ ལྡན་ པ)། སྤྲུལ་པའི་སྐུ་ (སོ་སོ་སྐྱེ་བོ་ ཡང་ མཐོང་ བ - མཆོག་གི་སྤྲུལ་སྐུ། བཟོ་བོ། སྐྱེ་བ་ སྤྲུལ་སྐུ)།
བཞི: སྐུ་གསུམ་ ལུ་ ངོ་བོ་ཉིད་ཀྱི་སྐུ་ (སྐུ་གསུམ་ ངོ་བོ་ དབྱེར་མེད་ ཀྱི་ ཆ) ཁ་སྐོང་ - མངོན་རྟོགས་རྒྱན་ ལྟར་ ངོ་བོ་ཉིད་སྐུ། ཡེ་ཤེས་ཆོས་སྐུ། ལོངས་སྐུ། སྤྲུལ་སྐུ།
ལྔ: སྐུ་བཞི་ ལུ་ མི་འགྱུར་ རྡོ་རྗེའི་ སྐུ་ ཁ་སྐོང་ (ཡང་ན་ མངོན་པར་ བྱང་ཆུབ་ པའི་ སྐུ) - གསང་སྔགས་ ཀྱི་ ལུགས། ཆོས་སྐུ། ལོངས་སྐུ། སྤྲུལ་སྐུ། ངོ་བོ་ཉིད་སྐུ། མི་འགྱུར་རྡོ་རྗེའི་སྐུ།
འདོད་ཚུལ: འདི་ ཚུ་ ངོ་བོ་ ལུ་ ཐ་དད་ མེན་ པར་ ལྡོག་པ་ (ཕྱེ་ ཚུལ) གི་ ཁྱད་པར་ ཙམ་ ཨིན།', null, '[{"point": "གཉིས: ཆོས་སྐུ་ (རང་དོན) དང་ གཟུགས་སྐུ་ (གཞན་དོན)།", "marks": 3}, {"point": "གསུམ: ཆོས་སྐུ། ལོངས་སྤྱོད་རྫོགས་པའི་སྐུ། སྤྲུལ་པའི་སྐུ - གཟུགས་སྐུ་ ཕྱེ།", "marks": 3}, {"point": "བཞི: ཁ་སྐོང་ ངོ་བོ་ཉིད་སྐུ་ (སྐུ་གསུམ་ དབྱེར་མེད་ / ཆོས་སྐུ་ ཕྱེ་ སྟེ་ ངོ་བོ་ཉིད་སྐུ་ དང་ ཡེ་ཤེས་ཆོས་སྐུ)།", "marks": 3}, {"point": "ལྔ: ཁ་སྐོང་ མི་འགྱུར་རྡོ་རྗེའི་སྐུ་ ཡང་ན་ མངོན་པར་བྱང་ཆུབ་པའི་སྐུ་ (ལུགས་ མ་འདྲཝ)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2012 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ སྦྱོར་ལམ་གྱི་མཚན་ཉིད་དང་། དབྱེ་བ་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཚན་ཉིད: སྦྱོར་ལམ་ ཟེར་ མི་ ཚོགས་ལམ་ མཐར་ཕྱིན་ པའི་ རྗེས་ དང་ མཐོང་ལམ་ གྱི་ སྔོན་ ལུ་ བདེན་པ་ བཞི་ (ཐེག་ཆེན་ ལུ་ སྟོང་ཉིད) ལུ་ ཞི་གནས་ དང་ ལྷག་མཐོང་ ཟུང་འཇུག་ གི་ བསྒོམ་ བྱུང་ ཤེས་རབ་ ཀྱིས་ དོན་སྤྱི་ ཚུལ་ དུ་ རྟོགས་ པའི་ ངེས་པར་ འབྱེད་ པའི་ ཆ་ དང་ མཐུན་ པའི་ མངོན་རྟོགས་ ཨིན། མཐོང་ལམ་ དང་ "སྦྱོར་བ" (མཐུད་) བྱེད་ པས་ སྦྱོར་ལམ་ ཟེར།
དབྱེ་བ་ བཞི: ༡. དྲོད་ - འཕགས་ ལམ་ ཡེ་ཤེས་ ཀྱི་ མེ་ འབྱུང་ ནིའི་ སྔ་ལྟས་ དྲོད་ བཟུམ། ༢. རྩེ་མོ་ - གཡོ་ བའི་ དགེ་རྩ་ ཚུ་ ལས་ མཆོག་ ཏུ་ གྱུར་ པ། ༣. བཟོད་པ་ - ཟབ་མོའི་ དོན་ ལུ་ མི་ སྐྲག་ པའི་ བཟོད་པ་ ཐོབ། ངན་སོང་ ལུ་ མི་ ལྟུང་། ༤. ཆོས་མཆོག་ - འཇིག་རྟེན་ པའི་ ཆོས་ ཀྱི་ མཆོག་ མཐོང་ལམ་ ཐད་ཀར་ བསྐྱེད་ ནུས། (རེ་རེ་ ལུ་ ཆུང་ འབྲིང་ ཆེ་ གསུམ་ ཡང་ ཕྱེ།)', null, '[{"point": "མཚན་ཉིད: ཚོགས་ལམ་ གྱི་ རྗེས་ དང་ མཐོང་ལམ་ གྱི་ སྔོན་ - བདེན་པ་ (སྟོང་ཉིད / བདེན་བཞི) ལུ་ ཞི་ལྷག་ ཟུང་འཇུག་ གི་ དོན་སྤྱི་ ཚུལ་ དུ་ རྟོགས་ པ་ - ངེས་འབྱེད་ ཆ་ མཐུན།", "marks": 4}, {"point": "དབྱེ་བ་ བཞི: དྲོད། རྩེ་མོ། བཟོད་པ། ཆོས་མཆོག", "marks": 4}, {"point": "རེ་རེའི་ དོན: དྲོད་ - ཡེ་ཤེས་ མེ་ གི་ སྔ་ལྟས། རྩེ་མོ་ - དགེ་རྩ་ མི་ ཉམས་ པའི་ རྩེ། བཟོད་པ་ - སྟོང་ཉིད་ ལུ་ མི་ སྐྲག ཆོས་མཆོག་ - འཇིག་རྟེན་ པའི་ ཆོས་ ཀྱི་ མཆོག", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2012 printed Q4 as 35 marks for three items and Q5 as 15."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ཟག་བཅས་དང་། ཟག་མེད་ཟེར་གཉིས་ཡོད་པའི་ནང་ལས། ཟག་བཅས་ཀྱི་མཚན་ཉིད། མཚན་གཞི། ངོ་བོ། དབྱེ་བ་དང་བཅས་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཛོད་ གནས་དང་པོ་ ལྟར་ ཆོས་ ཚུ་ ཟག་བཅས་ དང་ ཟག་མེད་ གཉིས་ ཡོད། "ཟག་བཅས་ ཆོས་ རྣམས་ ལམ་ མ་གཏོགས། །འདུས་བྱས་ ..." ཟེར།
མཚན་ཉིད: ཟག་པ་ (ཉོན་མོངས) ཚུ་ དེ་ ལུ་ དམིགས་ ཏེ་ ཡང་ན་ མཚུངས་ལྡན་ གྱི་ སྒོ་ ནས་ རྒྱས་པར་ འགྱུར་ བའི་ ཆོས་ - ལམ་ གྱི་ བདེན་པ་ མ་གཏོགས་ པའི་ འདུས་བྱས་ ཀྱི་ ཆོས།
མཚན་གཞི: ཉེར་ལེན་ གྱི་ ཕུང་པོ་ ལྔ་ (ང་ ཡི་ ལུས་སེམས)། སྡུག་བསྔལ་ གྱི་ བདེན་པ་ དང་ ཀུན་འབྱུང་ གི་ བདེན་པ།
ངོ་བོ: འཁོར་བ་ དང་ སྡུག་བསྔལ་ གྱི་ གཞི་ ཨིན་ ཏེ་ ཉོན་མོངས་ ཀྱིས་ བསྐྱེད་ ཅིང་ ཉོན་མོངས་ འཕེལ་ བའི་ རྟེན། མཛོད་ ལྟར་ མིང་ གཞན: ཉེར་ལེན་ གྱི་ ཕུང་པོ། རྩོད་པ་ དང་ བཅས་པ། སྡུག་བསྔལ། ཀུན་འབྱུང་། འཇིག་རྟེན། ལྟ་བའི་ གནས། སྲིད་པ།
དབྱེ་བ: ཁམས་ ཀྱི་ སྒོ་ ནས་ འདོད་ཁམས། གཟུགས་ཁམས། གཟུགས་མེད་ ཁམས་ ཀྱི་ ཟག་བཅས་ གསུམ། ཡང་ན་ ཕུང་པོ་ ལྔ་ (གཟུགས། ཚོར། འདུ་ཤེས། འདུ་བྱེད། རྣམ་ཤེས) གི་ ཟག་བཅས་ ཆ། (ལོ་པོན་གྱིས་ ཁ་སྐོང)', null, '[{"point": "མཚན་ཉིད: ཟག་པ་ (ཉོན་མོངས) དེ་ལུ་ དམིགས་ཏེ་ ཡང་ན་ མཚུངས་ལྡན་ གྱིས་ རྒྱས་པར་ འགྱུར་ བའི་ ཆོས་ - ལམ་ བདེན་ མ་གཏོགས་ པའི་ འདུས་བྱས། (མཛོད་ ༡.༤)", "marks": 3}, {"point": "མཚན་གཞི: ཉེར་ལེན་ གྱི་ ཕུང་པོ་ ལྔ་ (སྡུག་བསྔལ་ དང་ ཀུན་འབྱུང་ བདེན་པ)།", "marks": 3}, {"point": "ངོ་བོ: འཁོར་བ་ (སྡུག་བསྔལ) གི་ གཞི་ - ཉོན་མོངས་ འཕེལ་ བའི་ རྟེན། མིང་གཞན: ཉེར་ལེན་ཕུང་པོ། རྩོད་བཅས། སྡུག་བསྔལ། ཀུན་འབྱུང་། འཇིག་ལྟའི་གནས། སྲིད་པ།", "marks": 3}, {"point": "དབྱེ་བ: ཁམས་ གསུམ་ (འདོད། གཟུགས། གཟུགས་མེད) ཀྱི་ ཟག་བཅས། ཡང་ན་ ཕུང་པོ་ ལྔ་ ལས།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2012 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ སྒྲ་སྒྱུར་མར་པའི་ སྒྲུབ་བརྒྱུད་ཀྱི་ཀ་ཆེན་གཅིག་པུར་གྱུར་པ་ རྣལ་འབྱོར་གྱི་དབང་ཕྱུག་ཆེན་པོ་ རྗེ་བཙུན་མི་ལ་རས་པ་ གདུལ་བྱའི་དོན་དུ་ སྤ་གྲོ་སྟག་ཚང་སེང་ཕུག་ཏུ་བྱོན་ནས་ བཞུགས་པའི་ལོ་རྒྱུས་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་རྒྱུས་ ཁ་རྒྱུན་ ཨིན་ པས་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྗེ་བཙུན་ མི་ལ་རས་པ་ ཟེར་ མི་ སྒྲ་སྒྱུར་ མར་པ་ ལོ་ཙཱ་བ་ གི་ སློབ་མ་ ཨིན་ ཏེ་ མར་པའི་ བཤད་བརྒྱུད་ དང་ སྒྲུབ་བརྒྱུད་ ཀྱི་ ནང་ ལས་ སྒྲུབ་བརྒྱུད་ ཀྱི་ ཀ་ཆེན་ ཨིན། ཁོང་ གིས་ སྡིག་པ་ སྦྱོང་ ནིའི་ དཀའ་སྤྱད་ མཛད་ ཞིནམ་ལས་ ཚེ་ གཅིག་ ལུ་ ཟུང་འཇུག་ གི་ གོ་འཕང་ བརྙེས།
ཁ་རྒྱུན་ ལྟར་ རྗེ་བཙུན་ གྱིས་ བླ་མའི་ བཀའ་ དང་ གདུལ་བྱའི་ དོན་ དུ་ ལྷོ་མོན་ སྤ་གྲོ་ སྟག་ཚང་ ལུ་ བྱོན་ ཏེ་ སེང་ཕུག་ (སེང་གེ་ ཕུག) ནང་ ཐུགས་དམ་ བཞུགས། སྟག་ཚང་ ནི་ སྔོན་ གུ་རུ་ རྡོ་རྗེ་གྲོ་ལོད་ ཀྱིས་ བདུད་ བཏུལ་ ཏེ་ སྒྲུབ་པ་ མཛད་ ས་ ཨིན་ པས་ ཁོང་ ཡང་ དེ་ ལུ་ སྒྲུབ་པ་ མཛད་ ཅིང་ ས་ ཕྱོགས་ ཀྱི་ ལྷ་ སྲིན་ དང་ མི་ ཚུ་ ལུ་ ཆོས་ གསུངས་ ཏེ་ ཕན་ ཐོགས། དེ་ ལས་ སྟག་ཚང་ འདི་ མཁས་གྲུབ་ མང་པོ་ (ཕ་དམ་པ་ སངས་རྒྱས། མ་ཅིག་ ལབ་སྒྲོན། ཐང་སྟོང་ རྒྱལ་པོ། ཞབས་དྲུང་ སོགས) གི་ སྒྲུབ་གནས་ དང་ བཀའ་བརྒྱུད་ ཀྱི་ བྱིན་རླབས་ ཞུགས་ སའི་ གནས་ ཅིག་ ལུ་ གྱུར། (ལོ་ཚིགས་ དང་ ཁ་རྒྱུན་ གྱི་ ཞིབ་ཕྲ་ ལོ་པོན་གྱིས་ ཁ་སྐོང)', null, '[{"point": "མི་ལ་རས་པ་ (༡༠༤༠/༥༢-༡༡༢༣ ཙམ): སྒྲ་སྒྱུར་ མར་པའི་ སློབ་མ། སྒྲུབ་བརྒྱུད་ ཀྱི་ ཀ་ཆེན།", "marks": 3}, {"point": "སྟག་ཚང་: གུ་རུ་ རྡོ་རྗེ་གྲོ་ལོད་ ཀྱི་ གནས། མི་ལ་ ཡང་ སེང་ཕུག་ ལུ་ ཐུགས་དམ་ བཞུགས་ ཟེར་ ཁ་རྒྱུན།", "marks": 4}, {"point": "གདུལ་བྱའི་ དོན་ - སྒྲུབ་པ་ དང་ ཆོས་ གསུང་། (ཁ་རྒྱུན་ ལྟར་ ཐོན་ ཡོད་ པའི་ ལོ་རྒྱུས་ ཁ་གསལ)", "marks": 4}, {"point": "འབྲུག་ ལུ་ བཀའ་བརྒྱུད་ དར་ ནིའི་ ས་བོན་ / སྟག་ཚང་ ལུ་ འབྲེལ་བ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2012 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2012, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ ཁྱད་པར་བརྗོད་པའི་རྒྱན་གྱི་གོ་དོན་གསལ་པོར་བཀོད་དེ་ རང་གིས་དཔེར་བརྗོད་ཤོ་ལོ་ཀ་གཅིག་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
གོ་དོན: ཁྱད་པར་བརྗོད་པའི་རྒྱན་ (viśeṣokti) ཟེར་མི་ ཡུལ་ཅིག་ལུ་ ཡོན་ཏན་ ཡང་ན་ རྐྱེན་ ཅིག་ མེད་པ་ (མ་ཚང་བ) བརྗོད་དེ་ ཡིན་ཡང་ ལས་ ཀ་ འགྲུབ་ ཚུགས་ཟེར་ ཁྱད་པར་ (ནུས་པ་ ལྷག་པ) མངོན་པར་ བརྗོད་པ་ཨིན། དཔེར་ན་ སྙན་ངག་ མེ་ལོང་ ལྟར་ "དགའ་བའི་ལྷ་ ལུ་ ལུས་ མེད་ ཀྱང་ འཇིག་རྟེན་ གསུམ་ ཆ་མཉམ་ རྒྱལ" ཟེར་ བ།
དཔེར་བརྗོད (དཔེ):
མཚོན་ཆ་མེད་ཅིང་དམག་དཔོན་མེད་ན་ཡང་། །ཞི་བདེའི་ཐབས་ཀྱིས་དགྲ་རྣམས་དབང་དུ་བསྡུས། །
ནོར་གྱི་མཛོད་ཆེན་མེད་ཀྱང་བྱམས་པའི་ནོར། །འབྲུག་གི་རྒྱལ་པོས་ཕྱོགས་བཅུར་འབྱུང་བར་མཛད། །', null, '[{"point": "གོ་དོན: ཡུལ་ཅིག་ལུ་ ཡོན་ཏན་ ཡང་ན་ རྒྱུ་ ཅིག་ མ་ཚང་ཡོད་པ་ སླབ་སྟེ་ དེ་ལས་ ཁྱད་པར་ (ལྷག་པའི་ནུས་པ) མངོན་པར་ བརྗོད་པ (viśeṣokti) - དཔེ: ལུས་མེད་ ཀྱང་ དགའ་བའི་ལྷ་ གིས་ འཇིག་རྟེན་ ཆ་མཉམ་ ཕམ།", "marks": 4}, {"point": "རང་ གིས་ བརྩམས་པའི་ ཤོ་ལོ་ཀ་ - མ་ཚང་བ་ དང་ ལྷག་པའི་ ནུས་པ་ གཉིས་ཀ་ ཡོདཔ།", "marks": 4}, {"point": "ཚིག་སྙན་ རྐང་པ་ ཚད་མཉམ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "New question written by Claude to replace a real one that could not be read with certainty from the scan: check before publishing.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་དང་ བླ་མ་ལྷ་པ་གཉིས་ཀྱི་བར་ན་ མ་མཐུན་པ་བྱུང་ཚུལ་དང་ དེ་ག་དེ་སྦེ་མཇུག་བསྡུ་ཡོད་ཚུལ་གྱི་ལོ་རྒྱུས་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་ཚིགས་ དང་ ས་གནས་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ (སྤྱི་ལོ་ ༡༡༨༤-༡༢༥༡) ཁམས་ ལུ་ འཁྲུངས་ ཏེ་ ར་ལུང་ ལུ་ འགྲོ་བའི་མགོན་པོ་ གཙང་པ་རྒྱ་རས་ ཀྱི་ ཞབས་ཏོག་ ཞུ་ མི་ དབོན་རས་ དར་མ་སེང་གེ་ ལུ་ ཆོས་ ཞུས། གཙང་པ་རྒྱ་རས་ ཀྱི་ ལུང་བསྟན་ ལྟར་ སྤྱི་ལོ་ ༡༢༢༢ ཙམ་ ལུ་ ལྷོ་མོན་ (ད་ལྟོའི་ ཐིམ་ཕུ་ ཕྱོགས) ལུ་ བྱོན།
མ་མཐུན་པ་ བྱུང་ཚུལ: དེ་བསྒང་ ཝང་ཡུལ་ དང་ སྤ་རོ་ ཕྱོགས་ ལུ་ ལྷ་པ་ བཀའ་བརྒྱུད་ (རྒྱལ་བ་ ལྷ་ནང་པ་ གི་ བརྒྱུད་འཛིན) ཀྱི་ བླ་མ་ ལྷ་པ་ དང་ ཁོང་ གི་ འཁོར་ ཚུ་ དབང་ ཆེ། ཁོང་ ཚུ་ གིས་ ཕ་ཇོ་ གི་ ཆོས་ལུགས་ དར་ ནི་ ལུ་ མ་ དགའ་ སྟེ་ ཁྲལ་ དང་ བཙན་ཤེད་ ཀྱི་ ཐོག་ ལས་ བར་ཆད་ བཟོ། ལོ་རྒྱུས་ ལྟར་ གཉིས་ ཀྱི་ བར་ ནུས་མཐུ་ (སྔགས་ ཀྱི་ མཐུ) འགྲན་ཟླ་ བྱུང་།
མཇུག་བསྡུ་ཚུལ: ཕ་ཇོ་ གིས་ ཡེ་ཤེས་ མགོན་པོ་ སོགས་ སྲུང་མའི་ མཐུ་ སྟོབས་ ཀྱིས་ རྒྱལ་ ཏེ་ ལྷ་པའི་ རྫོང་ (རྡོ་སྔོན་ རྫོང་ - ཕྱིས་ བཀྲ་ཤིས་ཆོས་རྫོང་ གི་ ས་ - སོགས) ཉམས། ཕ་ཇོ་ གིས་ ཡུམ་ སོ་ནམ་ དཔལ་འཛོམ་ དང་ བཅས་ སྲས་ བཞི་ ཐིམ་ཕུ་ ཕྱོགས་ ཀྱི་ ས་གནས་ སོ་སོ་ ལུ་ བསྐོས་ ཏེ་ འབྲུག་པ་བཀའ་བརྒྱུད་ ཀྱི་ བསྟན་པ་ ཏན་ཏན་ བཙུགས། ལྷ་པ་ ཚུ་ ཕྱིས་ ཞབས་དྲུང་ གི་ སྐབས་ བླ་མ་ལྔ་སྡེ་ ནང་ ཚུད་ ཞིང་ ཐ་མ་ ཕམ།', null, '[{"point": "ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ (༡༡༨༤-༡༢༥༡): གཙང་པ་རྒྱ་རས་ ཀྱི་ ལུང་བསྟན་ (དབོན་རས་ དར་མ་སེང་གེ་ གི་ བཀའ) ལྟར་ ༡༢༢༢ ཙམ་ ལུ་ ལྷོ་མོན་ ལུ་ བྱོན།", "marks": 3}, {"point": "བླ་མ་ལྷ་པ: ལྷ་པ་བཀའ་བརྒྱུད་ (རྒྱལ་བ་ ལྷ་ནང་པ / འབྲི་གུང་ བརྒྱུད) - ཝང་ དང་ སྤ་རོ་ ཕྱོགས་ ལུ་ དབང་ ཆེ། ཕ་ཇོ་ ལུ་ མ་དགའ་ སྟེ་ མ་མཐུན་ པ།", "marks": 4}, {"point": "རྩོད་པ་ / ནུས་མཐུ་ འགྲན་ཟླ: ཕ་ཇོ་ གིས་ མཐུ་ སྟོབས་ (མགོན་པོ་ སོགས) ཀྱིས་ རྒྱལ། ལྷ་པའི་ རྫོང་ ཚུ་ (རྡོ་སྔོན་ རྫོང་ སོགས) ཉམས།", "marks": 4}, {"point": "མཇུག: འབྲུག་པ་ བཀའ་བརྒྱུད་ ཀྱི་ བསྟན་པ་ ཐིམ་ཕུ་ ཕྱོགས་ ལུ་ དར། ལྷ་པ་ ཕྱིས་ ཞབས་དྲུང་ གི་ སྐབས་ བླ་མ་ལྔ་སྡེ་ ནང་ ཚུད།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "New question written by Claude to replace a real one that could not be read with certainty from the scan: check before publishing.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
commit;

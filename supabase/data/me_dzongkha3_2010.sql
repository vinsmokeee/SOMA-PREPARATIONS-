-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'abhidharmako-a', 'Abhidharmakośa' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'bodhicary-vat-ra', 'Bodhicaryāvatāra' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'history-of-the-dharma', 'History of the Dharma' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'letter-to-a-friend', 'Letter to a Friend' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'poetics', 'Poetics' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ མཆོད་པ་ལུ། ཡིད་ཀྱི་སྤྲུལ་པའི་མཆོད་པ་དང་། སྨོན་ལམ་སྟོབས་ཀྱི་མཆོད་པ་གཉིས་ཀྱི་ཁྱད་པར་ དཔེ་དང་སྦྲགས་ཏེ་ ཁུངས་བཀོད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
སྤྱོད་འཇུག་ ལེའུ་ གཉིས་པ་ (སྡིག་པ་བཤགས་པ) ནང་ ཡན་ལག་བདུན་པའི་ མཆོད་པ་ ལུ་ ཕུལ་ཐངས་ མ་འདྲཝ་ ཡོད།
ཡིད་ཀྱི་སྤྲུལ་པའི་མཆོད་པ: ང་ ལུ་ ཕུལ་ ནིའི་ ནོར་ མེད་ པས་ འཇིག་རྟེན་ ནང་ ཡོད་ པའི་ བདག་པོས་ མ་ བཟུང་ བའི་ མེ་ཏོག་ འབྲས་བུ་ ནགས་ཚལ་ ཆུ་ མཚོ་ རི་བོ་ རིན་པོ་ཆེ་ ཚུ་ དང་ ཁྲུས་ཁང་ ཁྲུས་གསོལ་ ན་བཟའ་ རྒྱན་ དྲི་ བདུག་སྤོས་ སོགས་ ཡིད་ ཀྱིས་ དམིགས་ ཏེ་ སྤྲུལ་ ཞིནམ་ལས་ སངས་རྒྱས་ བྱང་སེམས་ ལུ་ ཕུལ། དཔེ: "ཚལ་ཆེན་ཆུ་སྐྱེས་རྣམས་ ..." ཟེར་ ཡིད་ ཀྱིས་ བླངས་ ཏེ་ ཕུལ་ བ།
སྨོན་ལམ་སྟོབས་ཀྱི་མཆོད་པ: ཀུན་ཏུ་བཟང་པོ་ དང་ འཇམ་དཔལ་ དབྱངས་ བཟུམ་ གྱི་ བྱང་སེམས་ ཚུ་ གིས་ ཕུལ་ མི་ མཆོད་སྤྲིན་ བསམ་ གྱིས་ མི་ ཁྱབ་ པ་ ཚུ་ རང་ གི་ ནུས་པ་ ལས་ འདས་ ཀྱང་ "དེ་ བཟུམ་ གྱི་ མཆོད་པ་ འབྱུང་ བར་ ཤོག" ཟེར་ སྨོན་ལམ་ གྱི་ སྟོབས་ ཀྱིས་ ཕུལ་ བ། དཔེ: "ཇི་ལྟར་ འཇམ་དཔལ་ ལ་སོགས་ པས། །རྒྱལ་བ་ རྣམས་ ལ་ མཆོད་མཛད་ པ། །དེ་ བཞིན་ བདག་ གིས་ ..." (ལོ་པོན་གྱིས་ ཚིགས་བཅད་ ཨང་ བལྟ)
ཁྱད་པར: ཡིད་སྤྲུལ་ ནི་ རང་ གིས་ ཡིད་ ལུ་ དམིགས་ ཏེ་ ཕུལ་ ཚུགས་ པ། སྨོན་པའི་ མཆོད་པ་ ནི་ རང་ གིས་ དམིགས་ མ་ ཚུགས་ པའི་ བླ་ན་མེད་པའི་ མཆོད་པ་ སྨོན་ལམ་ ལུ་ བརྟེན་ ཏེ་ ཕུལ་ བ་ ཨིན། གཉིས་ཀ་ ལུ་ ཀུན་སློང་ དད་པ་ དང་ བྱང་སེམས་ དགོ།', null, '[{"point": "ཡིད་ཀྱི་སྤྲུལ་པའི་མཆོད་པ (སྤྱོད་འཇུག་ ལེའུ་ ༢): བདག་པོས་ མ་ བཟུང་ བའི་ མེ་ཏོག་ ནགས་ཚལ་ རི་རྒྱལ་ རིན་ཆེན་ སོགས་ དང་ ཁྲུས་ཁང་ གོས་ རྒྱན་ སོགས་ རང་གི་ ཡིད་ ཀྱིས་ སྤྲུལ་ ཏེ་ ཕུལ།", "marks": 4}, {"point": "སྨོན་ལམ་སྟོབས་ཀྱི་མཆོད་པ: རང་ གི་ ནུས་པ་ ལས་ འདས་ པའི་ མཆོད་པ་ - ཀུན་ཏུ་བཟང་པོ་ / འཇམ་དཔལ་ གྱིས་ ཕུལ་ བཟུམ་ གྱི་ མཆོད་སྤྲིན་ འབྱུང་ བར་ ཤོག་ ཟེར་ སྨོན་ལམ་ གྱི་ ཐོག་ ལས་ ཕུལ།", "marks": 4}, {"point": "ཁྱད་པར: དང་པོ་ རང་ གིས་ དམིགས་ ཏེ་ ཕུལ། གཉིས་པ་ སྨོན་ལམ་ གྱི་ ནུས་པ་ ལུ་ བརྟེན་ - བླ་ན་མེད་པའི་ མཆོད་པ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ སོ་ཤིང་དང་ནི་མཆིལ་མ་དང་། །དོར་བ་ན་ནི་དགབ་པར་བྱ། །གཅིན་ལ་སོགས་པ་ལོངས་སྤྱོད་པའི། །ཆུ་དང་ཐང་ལ་དོར་བ་སྨད། །ཁ་བཀང་བ་དང་སྒྲ་བཅས་དང་། །ཁ་གདངས་ནས་ནི་བཟའ་མི་བྱ། །ཟེར་མིའི་འགྲེལ་བཤད་རྒྱབ། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འདི་ སྤྱོད་འཇུག་ ལེའུ་ ལྔ་པ་ ཤེས་བཞིན་ བསྲུང་ བའི་ ལེའུ་ ནང་ བྱང་སེམས་ ཀྱི་ སྤྱོད་ལམ་ བསླབ་ པའི་ ཚིགས་བཅད་ ཨིན།
ཚིག་ དོན: སོ་ཤིང་ (སོ་ བཀྲུ་ ནི་ གི་ ཤིང) དང་ མཆིལ་མ་ དོར་ བ་ ཅིན་ མི་ གཞན་ གྱིས་ མཐོང་ སྟེ་ སྐྱུག་བྲོ་ མ་ བསྐྱེད་ ནི་ ལུ་ ས་ ཡང་ན་ རྫས་ ཀྱིས་ དགབ་ དགོ། གཅིན་ ལ་སོགས་ པའི་ མི་ གཙང་ བ་ ཚུ་ མི་ གཞན་ གྱིས་ ལོངས་ སྤྱོད་ པའི་ ཆུ་ ཡང་ན་ ཐང་ (ས་ གཞི) ལུ་ དོར་ ནི་ ནི་ སྨད་ པ་ (ཉེས་པ) ཨིན། དེ་ མ་ཚད་ ཟས་ ཟ་ བའི་ སྐབས་ ཁ་ བཀང་ སྟེ་ དང་ སྒྲ་ དང་ བཅས་ ཏེ་ ཁ་ གདངས་ ཏེ་ ཟ་ མི་ བཏུབ།
དགོས་པ: བྱང་སེམས་ ཀྱི་ སྤྱོད་ལམ་ གཞན་ གྱི་ སེམས་ མ་ སུན་ པར་ དད་པ་ བསྐྱེད་ ནི་ ཨིན་ ཏེ་ འཇིག་རྟེན་ པ་ མ་ དད་ པ་ བསྐྱེད་ པ་ ཚུ་ སྤང་ དགོ། ཆུ་ དང་ ས་ ལུ་ ཀླུ་ གཞི་བདག་ ཚུ་ ཡང་ ཡོད་ པས་ མི་ གཙང་ བ་ བསྐྱུར་ ནི་ ཨིན་ རུང་ སྐྱོན་ ཨིན། དེང་སང་ གི་ སྐབས་ ཀྱི་ ཁོར་ཡུག་ གཙང་སྦྲ་ དང་ ཡང་ འབྲེལ།', null, '[{"point": "ཚིགས་བཅད་ཀྱི་གནས: སྤྱོད་འཇུག་ ལེའུ་ ལྔ་པ་ (ཤེས་བཞིན་བསྲུང་བ) - གཞན་ གྱི་ སེམས་ མ་ སུན་ པའི་ སྤྱོད་ལམ།", "marks": 2}, {"point": "སོ་ཤིང་ དང་ མཆིལ་མ་ དོར་ བ་ ཅིན་ ས་ ཡང་ན་ རྫས་ ཀྱིས་ དགབ་ དགོ། གཅིན་ ལ་ སོགས་ པ་ ལོངས་སྤྱོད་ པའི་ ཆུ་ དང་ ཐང་ ལུ་ དོར་ བ་ སྨད།", "marks": 4}, {"point": "ཁ་ བཀང་ སྟེ་ དང་ སྒྲ་ དང་ བཅས་ ཁ་ གདངས་ ཏེ་ ཟ་ མི་ བཏུབ - ལེགས་ པའི་ སྤྱོད་ལམ།", "marks": 3}, {"point": "དགོས་པ: གཞན་ ལུ་ ཕན་ ཞིང་ དད་པ་ མ་ ཉམས་ པ།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'bodhicary-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཀ༽ ཚེ་ནི་གནོད་མང་རླུང་གིས་བཏབ་པ་ཡི། །ཆུ་ཡི་ཆུ་བུར་བས་ཀྱང་མི་རྟག་ན། །དབུགས་རྔུབ་དབུགས་འབྱུང་གཉིད་ཀྱིས་ལོག་པ་ལས། །སད་ཁོམ་གང་ལགས་དེ་ནི་ངོ་མཚར་ཆེ། །ཟེར་བའི་ དཔེ་ཚིགས་བཅད་འདི་ལུ་གཞི་བཞག་སྟེ་ ཁྱོད་རའི་ བློ་འབྱུར་གྱིས་འབད་ ལོ་རྒྱུས་དོན་མཚམས་གཉིས་ནང་ཚུདཔ་འབད་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་རྒྱུས་ མ་འདྲཝ་ བཏུབ། ལོ་པོན་གྱིས་ བལྟ་དགོ)
(དོན་མཚམས་ ༡) བུམ་ཐང་ ལུ་ ཞིང་པ་ ཀརྨ་ ཟེར་ མི་ ཅིག་ ཡོད། ཁོ་ གིས་ "ང་ ད་རུང་ ན་གཞོན་ ཨིན། ཆོས་ ནི་ རྒས་ ཞིནམ་ལས་ འབད་ ནི" ཟེར་ ལོ་ ལྟར་ ལཱ་ ཁོ་ན་ ལུ་ བརྩོན། ཉིནམ་ ཅིག་ ཁོ་ གི་ ཆ་རོགས་ ན་ཚོད་ མཉམ་ མི་ ཅིག་ སྔ་དྲོ་ ཉལ་ཁྲི་ ལས་ མ་ ལོག་ པར་ གཉིད་ ནང་ ར་ ཤི། ཀརྨ་ གིས་ སློབ་དཔོན་ ཀླུ་སྒྲུབ་ ཀྱི་ "ཚེ་ ནི་ གནོད་ མང་ རླུང་ གིས་ བཏབ་ པ་ ཡི། ཆུ་བུར་ བས་ ཀྱང་ མི་རྟག" ཟེར་ བའི་ བཀའ་ དྲན་ སྟེ་ ཚེ་ ནི་ རླུང་ ནང་ ལུ་ ཡོད་ པའི་ ཆུ་བུར་ བཟུམ་ ནམ་ འཐོར་ ཆ་ མེད་ ཟེར་ ཤེས།
(དོན་མཚམས་ ༢) དེ་ ལས་ ཀརྨ་ གིས་ ཉིནམ་ རེ་རེ་ སད་ ཚུགས་ མི་ ཡང་ ངོ་མཚར་ ཅིག་ ཨིན་ ཟེར་ བསམ་ སྟེ་ ནུབ་མོ་ ཉལ་ ནི་ གི་ ཧེ་མ་ ཉིན་ མཚན་ གྱི་ ལཱ་ བསྐྱར་ ཞིབ་ འབད། སྔ་དྲོ་ སད་ ཞིནམ་ལས་ "ད་རིས་ ཀྱང་ ཚེ་ ཐོབ" ཟེར་ དགའ་ སྟེ་ མཆོད་པ་ ཕུལ། ལཱ་ ཡང་ ཚུལ་མཐུན་ འབད་ ཞིང་ མི་ ལུ་ ཕན་ ཐོགས་ པའི་ དགེ་བ་ འབད། བསླབ་བྱ: ཚེ་ མི་རྟག་ ཅིང་ འཆི་ དུས་ མ་ ངེས་ པས་ དལ་འབྱོར་ གྱི་ ལུས་ འདི་ ད་ལྟ་ ར་ དོན་ ཡོད་ བཟོ་ དགོ།', null, '[{"point": "ཚིགས་བཅད་ཀྱི་དོན: ཚེ་ ལུ་ གནོད་རྐྱེན་ མང་ - རླུང་ གིས་ བཏབ་ པའི་ ཆུ་བུར་ ལས་ ཡང་ མི་རྟག ཉལ་ ཏེ་ དབུགས་ རྔུབ་ འབྱུང་ ཞིང་ སད་ ཚུགས་ མི་ ངོ་མཚར།", "marks": 3}, {"point": "ལོ་རྒྱུས་ (རང་གི་ བློ་འབྱུར) - མི་རྟག་ པ་ དང་ འཆི་བ་ ནམ་ འོང་ ཆ་ མེད་ མངོན་ མི།", "marks": 4}, {"point": "དོན་མཚམས་ གཉིས། བསླབ་བྱ་ (དལ་འབྱོར་ དོན་ཡོད་ བཟོ། ད་ལྟ་ ར་ ཆོས་ འབད)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ ལོག་པར་ལྟ་བ་འཛིན་དང་དུད་འགྲོ་དང་། །ཡི་དྭགས་ཉིད་དང་དམྱལ་བར་སྐྱེ་བ་དང་། །རྒྱལ་བའི་བཀའ་མེད་པ་དང་མཐའ་འཁོབ་ཏུ། །ཀླ་ཀློར་སྐྱེ་དང་གླེན་ཞིང་ལྐུགས་པ་ཉིད། །ཚེ་རིང་ལྷ་ཉིད་གང་ཡང་རུང་བར་ནི། །སྐྱེ་བ་ཞེས་བགྱི་མི་ཁོམ་སྐྱོན་བརྒྱད་པོ། །དེ་དག་དང་བྲལ་ཁོམ་པ་རྙེད་ནས་ནི། །སྐྱེ་བ་བཟློག་པའི་སླད་དུ་འབད་པར་མཛོད། །ཟེར་བའི་ཚིག་ཚུ་ལུ་ ལེགས་སོམ་འབད་ བརྟག་དཔྱད་འབད་དེ་ སྤྱི་དོན་ དོན་མཚམས་གཉིས་ནང་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
(དོན་མཚམས་ ༡) བཤེས་སྤྲིངས་ ནང་ སློབ་དཔོན་ ཀླུ་སྒྲུབ་ ཀྱིས་ ཆོས་ སྒྲུབ་ ནིའི་ སྐབས་ མེད་ པའི་ མི་ཁོམ་པ་ བརྒྱད་ བསྟན་ ཡོད: ༡. ལོག་པར་ལྟ་བ་ འཛིན་ པ་ - ལས་ རྒྱུ་འབྲས་ དང་ དཀོན་མཆོག་ ལུ་ མ་ ཡིད་ཆེས་ པས། ༢-༤. ངན་སོང་ གསུམ་ (དུད་འགྲོ་ - རྨོངས་ པ། ཡི་དྭགས་ - བཀྲེས་ སྐོམ། དམྱལ་བ་ - ཚ་གྲང་) - སྡུག་བསྔལ་ ཆེ་ བས། ༥. རྒྱལ་བའི་ བཀའ་ མེད་ པ་ - སངས་རྒྱས་ མ་ བྱོན་ པའི་ བསྐལ་པ་ མུན་པ། ༦. མཐའ་འཁོབ་ ཀླ་ཀློ་ - ཆོས་ མེད་ པའི་ ཡུལ། ༧. གླེན་ ཞིང་ ལྐུགས་པ་ - དབང་པོ་ མ་ ཚང་ སྟེ་ ཆོས་ མ་ གོ། ༨. ཚེ་རིང་ ལྷ་ - འདུ་ཤེས་ མེད་ པའི་ ལྷ་ སོགས་ ཡུན་རིང་ ཆོས་ ཀྱི་ སེམས་ མེད།
(དོན་མཚམས་ ༢) དེ་ ཚུ་ ནང་ སྐྱེ་ བ་ ཅིན་ ཆོས་ སྒྲུབ་ ནིའི་ ཁོམ་ མེད་ པས་ "མི་ཁོམ་ སྐྱོན་ བརྒྱད" ཟེར། ང་བཅས་ ཀྱིས་ ད་ལྟ་ དེ་ ཚུ་ དང་ བྲལ་ བའི་ ཁོམ་པ་ (དལ་བ) ཐོབ་ ཡོད་ པས་ འདི་ ཆུད་ མ་ ཟོས་ པར་ འཁོར་བ་ ནང་ ལོག་ སྟེ་ སྐྱེ་ ནི་ བཟློག་ ནི་ (ཐར་པ) གི་ དོན་ ལུ་ བརྩོན་ དགོ་ ཟེར་ རྒྱལ་པོ་ ལུ་ བསླབ་བྱ་ གནང་ ཡོད། བརྟག་དཔྱད: དལ་བ་ ཐོབ་ ནི་ དཀའ་ ཞིང་ ཡུན་ མི་ ཐུབ་ པས་ ད་ལྟ་ ར་ ཉམས་ ལེན་ འབད་ དགོ།', null, '[{"point": "མི་ཁོམ་པ་ བརྒྱད: ལོག་ལྟ་ འཛིན་ པ། དུད་འགྲོ། ཡི་དྭགས། དམྱལ་བ། སངས་རྒྱས་ ཀྱི་ བཀའ་ མེད་ པ། མཐའ་འཁོབ་ ཀླ་ཀློ། གླེན་ ཞིང་ ལྐུགས་པ (དབང་པོ་ མ་ཚང)། ཚེ་རིང་ ལྷ།", "marks": 5}, {"point": "རེ་རེ་ མི་ཁོམ་ པའི་ རྒྱུ་མཚན - ཆོས་ སྒྲུབ་ ནིའི་ སྐབས་ མེད།", "marks": 3}, {"point": "མཇུག: དེ་ ཚུ་ དང་ བྲལ་ བའི་ ཁོམ་པ་ ཐོབ་ པས་ སྐྱེ་བ་ བཟློག་ ནི་ (ཐར་པ) ལུ་ བརྩོན། དོན་མཚམས་ གཉིས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ འབྲུག་གི་མངའ་བདག་རྒྱལ་པོ་ལུ་ ཡོན་ཏན་གྱི་རང་བཞིན་བརྗོད་པའི་ དཔེར་བརྗོད་ཤོ་ལོ་ཀ་༢ བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ཡོན་ཏན་ གྱི་ རང་བཞིན་ བརྗོད་ པ་ ནི་ རང་བཞིན་ བརྗོད་ པའི་ རྒྱན་ (svabhāvokti) གྱི་ ནང་གསེས་ ཨིན་ ཏེ་ ཡུལ་ གྱི་ ཡོན་ཏན་ དཔེ་ མེད་ པར་ ཇི་བཞིན་ དུ་ བརྗོད་ པ་ ཨིན།
དཔེར་བརྗོད (དཔེ):
ཐུགས་རྗེའི་སྤྱན་གྱིས་མི་སེར་ཀུན་ལ་གཟིགས། །མཁྱེན་རབ་ཡངས་པས་རྒྱལ་ཁབ་ཕྱུག་ལམ་སྟོན། །
སྐུ་ངལ་མ་བརྩིས་ས་ཕྱོགས་ཀུན་ཏུ་བསྐོར། །ཞབས་བརྟན་མངའ་བདག་རྒྱལ་པོའི་ཡོན་ཏན་ཡིན། །
དྲང་བདེན་ཁྲིམས་ཀྱིས་ཆེ་ཆུང་མཉམ་པར་སྐྱོང་། །ཞི་བདེའི་ལམ་ནས་ཕྱི་ནང་འབྲེལ་བ་བཟང་། །
བརྩེ་བའི་གསུང་གིས་ན་གཞོན་ཡིད་སེམས་གསོ། །འབྲུག་མི་ཀུན་གྱི་སྐྱབས་གནས་གཅིག་པུ་ཡིན། །', null, '[{"point": "ཡོན་ཏན་གྱི་རང་བཞིན་བརྗོད་པ: ཡུལ་ (རྒྱལ་པོ) གི་ ཡོན་ཏན་ (ཐུགས་རྗེ། མཁྱེན་རབ། བརྩོན་འགྲུས། དྲང་བདེན) ཇི་བཞིན་ དངོས་སུ་ བརྗོད།", "marks": 4}, {"point": "ཤོ་ལོ་ཀ་ གཉིས་ - རྐང་པ་ ཚད་མཉམ།", "marks": 4}, {"point": "ཞེ་ས་ དང་ ཚིག་སྙན།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ རྨོངས་པའི་དཔེ: ལུས་ཕྲ་ཁྱོད་གདོང་རི་བོང་ཅན། །ཞེས་བཏགས་ཁྱོད་གདོང་བསམ་པ་ཡིས། །ཟླ་བ་ཡི་ཡང་རྗེས་སུ་བསྙེགས། །ཞེས་འདི་རྨོངས་པའི་དཔེ་རུ་བཤད། །
ཐེ་ཚོམ་གྱི་དཔེ: པད་ནང་བུང་བ་འཁོར་རམ་ཅི། །ཁྱོད་གདོང་ལ་མིག་གཡོའམ་ཅི། །བདག་གི་སེམས་ནི་རྣམ་པར་གཡོ། །ཞེས་པ་འདི་ནི་ཐེ་ཚོམ་དཔེ། །
འདི་གཉིས་ལུ་ མ་འདྲ་བའི་ཁྱད་རྣམ་ ག་ཅིར་ཡོད་ག? སོ་སོར་ཕྱེས་ཏེ་ ཁུངས་དག་པར་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
གཉིས་ཀ་ དཔེ་རྒྱན་ (upamā) གྱི་ ནང་གསེས་ ཨིན་ ཏེ་ དཔེ་ དང་ དཔེ་ཅན་ ཆ་ མཚུངས་ པ་ ལས་ ཤེས་པ་ ཐོན་ ཐངས་ མ་འདྲཝ་ ཡོད།
རྨོངས་པའི་དཔེ: ལུས་ཕྲ་ མོ་ (བུ་མོ) ཁྱོད་ ཀྱི་ གདོང་ ཟླ་བ་ (རི་བོང་ཅན) དང་ ཆ་ མཚུངས་ པས་ ཁྱོད་ ཀྱི་ གདོང་ ཨིན་ ཟེར་ བསམ་ སྟེ་ ཟླ་བ་ གི་ རྗེས་ སུ་ ཡང་ བསྙེགས། མཚུངས་ ཏེ་ རྨོངས་ ནས་ དཔེ་ ལུ་ དཔེ་ཅན་ ཨིན་ ཟེར་ ནོར་ ཏེ་ ངེས་པར་ བཟུང་ བ།
ཐེ་ཚོམ་གྱི་དཔེ: པདྨ་ ནང་ བུང་བ་ འཁོར་ བ་ ཨིན་ ན། ཁྱོད་ ཀྱི་ གདོང་ ལུ་ མིག་ གཡོ་ བ་ ཨིན་ ན། ཟེར་ གཉིས་ ཀྱི་ བར་ ལུ་ ངེས་པ་ མ་ ཐོབ་ པར་ སེམས་ གཡོ་ བ།
ཁྱད་པར: ༡. རྨོངས་པ་ ལུ་ ཤེས་པ་ ཕྱོགས་ གཅིག་ ལུ་ ངེས་ (ནོར་ བའི་ ངེས་པ)། ཐེ་ཚོམ་ ལུ་ ཕྱོགས་ གཉིས་ ཀྱི་ བར་ གཡོ། ༢. རྨོངས་པ་ ལུ་ བྱ་བ་ (རྗེས་སུ་ བསྙེགས) འབྱུང་། ཐེ་ཚོམ་ ལུ་ "འམ་ཅི" ཟེར་ དྲི་ ཚིག་ གིས་ མངོན། ༣. གཉིས་ཀ་ ལུ་ མཚུངས་ པ་ ཤུགས་ ཆེ་ བའི་ ཁུངས་ ལས་ དཔེ་ཅན་ བསྟོད།', null, '[{"point": "རྨོངས་པའི་དཔེ (mohopamā): དཔེ་ཅན་ (གདོང) ལུ་ དཔེ་ (ཟླ་བ) ཨིན་ ཟེར་ ནོར་ ཏེ་ ངེས་པར་ འཛིན་ - ཟླ་བ་ ལུ་ ཁྱོད་གདོང་ ཟེར་ རྗེས་སུ་ བསྙེགས།", "marks": 4}, {"point": "ཐེ་ཚོམ་གྱི་དཔེ (saṃśayopamā): པད་ནང་ བུང་བ་ ཨིན་ ན་ གདོང་ ལུ་ མིག་ ཨིན་ ན་ ཟེར་ གཉིས་ ཀྱི་ བར་ སེམས་ གཡོ་ - ངེས་པ་ མེད།", "marks": 4}, {"point": "ཁྱད་པར: ནོར་ བའི་ ངེས་པ་ དང་ ཐེ་ཚོམ་ (མ་ ངེས་པ) - གཉིས་ཀ་ དཔེ་རྒྱན་ གྱི་ ནང་གསེས།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ ནི་ཏམྦི་ནི་ཁྱོད་ལ་ནི། །སྐེད་པ་ཡོད་ཅེས་ངེས་པར་ནུས། །འོ་མ་འཛིན་པའི་ཁུར་གནས་པ། །རྣམ་པ་གཞན་དུ་སྲིད་མ་ཡིན། །ཟེར་མི་ ངེས་པ་ཕུལ་བྱུང་གི་རྩ་ཚིག་ལུ་བལྟ་སྟེ་ དཔེར་བརྗོད་ལེགས་སོམ་ཅིག་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ཕུལ་བྱུང་ གི་ རྒྱན་ ནི་ ཡུལ་ ཅིག་ གི་ ཡོན་ཏན་ འཇིག་རྟེན་ གྱི་ ཚད་ ལས་ འདས་ པར་ བརྗོད་ པ་ ཨིན། དེ་ གི་ ནང་གསེས་ ཐེ་ཚོམ་ ཕུལ་བྱུང་ དང་ ངེས་པ་ ཕུལ་བྱུང་ ཡོད།
རྩ་ཚིག: ནི་ཏམྦི་ནི་ (ཕྲེད་ སྦོམ་ པའི་ བུ་མོ) ཁྱོད་ ཀྱི་ སྐེད་པ་ ཕྲ་ དྲགས་ ཏེ་ མིག་ ལུ་ མི་ མཐོང་ བཟུམ་ ཨིན་ (ཕུལ་བྱུང)། ཨིན་ རུང་ ནུ་མ་ (འོ་མ་ འཛིན་ པ) གི་ ཁུར་ ལྗིད་ ཡོད་ མི་ ཅིག་ གནས་ ཚུགས་ མི་ འདི་ སྐེད་པ་ མེད་ ན་ མི་ སྲིད་ པས་ སྐེད་པ་ ཡོད་ ཟེར་ ངེས་པར་ ཤེས་ ཚུགས། ཕུལ་བྱུང་ གི་ ནང་ ཐེ་ཚོམ་ ཡོད་ མི་ འདི་ རྟགས་ ཀྱིས་ ངེས་པ་ བཟོ་ བས་ ངེས་པ་ ཕུལ་བྱུང་ ཨིན།
དཔེར་བརྗོད (དཔེ):
ཁྱོད་ཀྱི་བརྩེ་བ་མཁའ་ལས་ཡངས་གྱུར་པས། །མཐའ་ཡི་ཚད་ནི་མཐོང་བ་མ་མཆིས་ཀྱང་། །
ཕྱོགས་བཅུའི་འགྲོ་བ་ཀུན་ལ་བདེ་བ་སྐྱེས། །དེ་ལས་ཁྱོད་ཀྱི་ཐུགས་རྗེ་ཡོད་པར་ངེས། །', null, '[{"point": "ཕུལ་བྱུང (atiśayokti): འཇིག་རྟེན་ གྱི་ ཚད་ ལས་ འདས་ པར་ བརྗོད། ངེས་པ་ཕུལ་བྱུང: ཕུལ་ དུ་ བྱུང་ བའི་ དོན་ ལུ་ ཐེ་ཚོམ་ བསལ་ ཏེ་ ངེས་པ་ བརྗོད།", "marks": 3}, {"point": "རྩ་ཚིག་ གི་ དོན: སྐེད་པ་ ཕྲ་ དྲགས་ ཏེ་ མེད་ བཟུམ་ ཨིན་ རུང་ ནུ་མའི་ ཁུར་ གནས་ ཚུགས་ པས་ སྐེད་པ་ ཡོད་ ཟེར་ ངེས་པར་ ཤེས་ - རྟགས་ ཀྱིས་ ངེས།", "marks": 3}, {"point": "རང་ གི་ དཔེར་བརྗོད་ - ཕུལ་བྱུང་ དང་ ངེས་པ་ གཉིས་ཀ་ ཡོད།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ གལ་ཏེ་གཤེགས་ན་གཤེགས་པར་མཛོད། །ཁྱོད་ཀྱི་བགྲོད་པས་བདག་ལ་ནི། །གདུང་བ་ཡུན་རིང་འབྱུང་མི་འགྱུར། །འདི་ལ་ཁྱོད་ནི་དོགས་མི་འཚལ། །ཟེར་མི་འདི་ལུ་ "རྗེས་གནང་གི་འགོག་པ" ཟེར་སླབ་ཨིན་པས། འདི་ག་དེ་སྦེ་ཨིན་ན? རྩ་ཚིག་འདི་ལུ་བལྟ་སྟེ་ ཁུངས་བཤད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འགོག་པའི་ རྒྱན་ ནི་ སླབ་ འདོད་ པའི་ དོན་ ཅིག་ འགོག་ པ་ བཟུམ་ ཅིག་ གི་ ཐོག་ ལས་ ཁྱད་པར་ དུ་ མངོན་ པ་ ཨིན། རྗེས་གནང་ གི་ འགོག་པ་ ནི་ ཚིག་ ཐོག་ ལས་ ཆོག་ཐམ་ (རྗེས་གནང) བྱིན་ ཏེ་ དོན་ ཐོག་ ལས་ དེ་ འགོག་ པ་ ཨིན།
རྩ་ཚིག་ གི་ དོན: བྱམས་ པའི་ མི་ ཅིག་ ཐག་རིང་ ལུ་ འགྱོ་ ནི་ འབད་ བའི་ སྐབས་ "ཁྱོད་ གཤེགས་ ནི་ ཨིན་ པ་ ཅིན་ གཤེགས་ ཞུ། ཁྱོད་ འགྱོ་ བ་ ལས་ ང་ ལུ་ གདུང་བ་ ཡུན་རིང་ མི་ འབྱུང་། འདི་ ལུ་ ཁྱོད་ ཀྱིས་ དོགས་པ་ མ་ བཟོ" ཟེར། ཚིག་ ཐོག་ ལས་ ཆོག་ཐམ་ བྱིན་ རུང་ "གདུང་བ་ ཡུན་རིང་ མི་ འབྱུང" ཟེར་ མི་ འདི་ ཁྱོད་ མེད་ པར་ ང་ ཡུན་རིང་ མི་ སྡོད་ (ཤི་ ནི) ཟེར་ བའི་ དོན་ ཤུགས་ ལས་ བསྟན་ ཏེ་ ཁོ་ འགྱོ་ ནི་ འགོག་ ཡོད། དེ་འབདཝ་ལས་ རྗེས་གནང་ གི་ འགོག་པ་ ཨིན།', null, '[{"point": "འགོག་པའི་རྒྱན (ākṣepa): བརྗོད་ འདོད་ དོན་ ཅིག་ འགོག་ པའི་ ཚུལ་ གྱིས་ བརྗོད། རྗེས་གནང་གི་འགོག་པ: ཕྱི་ལྟར་ ཆོག་ཐམ་ (རྗེས་གནང) བྱིན་ ཏེ་ ནང་དོན་ ལུ་ འགོག", "marks": 4}, {"point": "རྩ་ཚིག: \"གཤེགས་ ན་ གཤེགས་ པར་ མཛོད\" ཟེར་ ཆོག་ཐམ་ བྱིན། \"གདུང་བ་ ཡུན་རིང་ མི་ འབྱུང\" - ཁྱོད་ མེད་ ན་ ང་ ཡུན་ མི་ ཐུབ་ (འཆི) ཟེར་ ཤུགས་ ལས་ བསྟན་ ཏེ་ འགྲོ་ ནི་ འགོག", "marks": 4}, {"point": "ཁུངས་ དང་ ཚིག་ གསལ་པོ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ འདོད་ཆགས་ལུ་དབྱེ་བ་ སྲིད་པའི་འདོད་ཆགས་དང་། འདོད་པའི་འདོད་ཆགས་ཟེར་མི་གཉིས་ཀྱི་ ཁྱད་པར་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཛོད་ གནས་ ལྔ་པ་ (ཕྲ་རྒྱས) ལྟར་ ཕྲ་རྒྱས་ དྲུག་ ལས་ འདོད་ཆགས་ ལུ་ ཁམས་ ཀྱི་ སྒོ་ ནས་ གཉིས་ སུ་ ཕྱེ་ སྟེ་ ཕྲ་རྒྱས་ བདུན་ བརྩི།
འདོད་པའི་འདོད་ཆགས: འདོད་ཁམས་ ཀྱི་ འདོད་ཆགས་ - གཟུགས་ སྒྲ་ དྲི་ རོ་ རེག་ བྱ་ ཟེར་ བའི་ ཕྱི་ གི་ འདོད་ཡོན་ ལྔ་ ལུ་ ཆགས་ ཞེན་ འབད་ བ། ཡུལ་ ཕྱི་ ལུ་ ཕྱོགས།
སྲིད་པའི་འདོད་ཆགས: གཟུགས་ཁམས་ དང་ གཟུགས་མེད་ ཁམས་ ཀྱི་ འདོད་ཆགས་ - ཁམས་ གོང་མ་ ལུ་ འདོད་ཡོན་ ལྔ་ ལུ་ ཆགས་ པ་ མེད་ ཀྱང་ རང་ གི་ བསམ་གཏན་ (ཏིང་ངེ་འཛིན) དང་ རང་ གི་ ལུས་ (སྲིད་པ) ལུ་ ཞེན་ པ། ཡུལ་ ནང་ ལུ་ ཕྱོགས།
མིང་ གི་ རྒྱུ་མཚན: ཁམས་ གོང་མ་ གི་ འདོད་ཆགས་ ནང་ ཁ་ ཕྱོགས་ ཡོད་ པ་ དང་ ཁམས་ གོང་མ་ ཐར་པ་ ཨིན་ ཟེར་ བསམ་ མི་ ཚུ་ གི་ ལོག་རྟོག་ བཀག་ ནི་ ལུ་ "སྲིད་པ" (འཁོར་བ) ཟེར་ བཏགས།
ཁྱད་པར་ བསྡོམས: ཁམས་ (འདོད་ཁམས / ཁམས་ གོང་མ)། ཡུལ་ (ཕྱི་ འདོད་ཡོན / ནང་ ཏིང་འཛིན་ དང་ ལུས)། སྤང་ ཐངས་ (ས་ སོ་སོ་ གི་ ལམ)།', null, '[{"point": "འདོད་པའི་འདོད་ཆགས (kāmarāga): འདོད་ཁམས་ ཀྱི་ འདོད་ཆགས་ - ཕྱི་ གི་ འདོད་ཡོན་ ལྔ་ ལུ་ ཞེན་ པ།", "marks": 4}, {"point": "སྲིད་པའི་འདོད་ཆགས (bhavarāga): གཟུགས་ དང་ གཟུགས་མེད་ ཁམས་ ཀྱི་ འདོད་ཆགས་ - ནང་ དུ་ ཕྱོགས་ ཏེ་ ཏིང་ངེ་འཛིན་ དང་ རང་ ལུས་ (སྲིད་པ) ལུ་ ཞེན།", "marks": 4}, {"point": "ཁྱད་པར་ དང་ མིང་ གི་ རྒྱུ་མཚན: ཁམས། ཡུལ་ (ཕྱི / ནང)། སྙོམས་འཇུག་ ཐར་པ་ ཨིན་ ཟེར་ ནོར་ བ་ བཀག་ ནི་ ལུ་ སྲིད་པ་ ཟེར། (མཛོད་ གནས་ ལྔ་པ)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2010 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ང་རྒྱལ་གྱི་ དབྱེ་བ་བདུན་པོ་བྲིས་ཏེ་ གོ་དོན་ ཁ་གསལ་བཤད། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ཆོས་སྐད་ ཀྱི་ མིང་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཛོད་ གནས་ ལྔ་པ་ ལྟར་ ང་རྒྱལ་ ལུ་ རྣམ་པ་ བདུན་:
༡. ང་རྒྱལ་ - རང་ ལས་ དམན་ པ་ ལས་ ང་ ཁྱད་འཕགས་ ཟེར་ ཁེངས། (ཡང་ན་ མཉམ་ པ་ དང་ མཉམ་ ཟེར)
༢. ལྷག་པའི་ ང་རྒྱལ་ - རང་ དང་ མཉམ་ པ་ ལས་ ང་ ལྷག་ ཟེར། ཡང་ན་ རང་ ལས་ ལྷག་ པ་ དང་ ང་ མཉམ་ ཟེར།
༣. ང་རྒྱལ་ ལས་ ཀྱང་ ང་རྒྱལ་ - རང་ ལས་ ལྷག་ པ་ ལས་ ཡང་ ང་ ལྷག་ ཟེར་ ཁེངས།
༤. ངར་ འཛིན་ པའི་ ང་རྒྱལ་ - ཉེར་ལེན་ གྱི་ ཕུང་པོ་ ལྔ་ ལུ་ "ང། ང་ གི" ཟེར་ བཟུང་ སྟེ་ ཁེངས།
༥. མངོན་པའི་ ང་རྒྱལ་ - ཡོན་ཏན་ (ས་ ལམ། མངོན་ཤེས) མ་ ཐོབ་ པ་ ཐོབ་ ཟེར་ ཁེངས།
༦. ཅུང་ཟད་ སྙམ་ པའི་ ང་རྒྱལ་ - ཧ་ཅང་ ལྷག་ པ་ ལས་ ང་ ཅུང་ཟད་ ཙམ་ ལས་ མ་ དམན་ ཟེར་ ཁེངས།
༧. ལོག་པའི་ ང་རྒྱལ་ - ཡོན་ཏན་ མེད་ པ་ (ཡང་ན་ ཉེས་པ) ལུ་ ཡོན་ཏན་ ཨིན་ ཟེར་ ཁེངས།
ཉེས་དམིགས: ང་རྒྱལ་ གྱིས་ ཡོན་ཏན་ གྱི་ ཆུ་ མི་ ཚུད་ - "ང་རྒྱལ་ མཐོ་ སྒང་ ལུ་ ཡོན་ཏན་ གྱི་ ཆུ་ མི་ འཁྱིལ"།', null, '[{"point": "ང་རྒྱལ་ (māna) དང་ ལྷག་པའི་ང་རྒྱལ (atimāna): དམན་ པ་ ལས་ ཁྱད་འཕགས། མཉམ་ པ་ ལས་ ལྷག / ལྷག་ པ་ དང་ མཉམ་ ཟེར་ ཁེངས།", "marks": 3}, {"point": "ང་རྒྱལ་ལས་ཀྱང་ང་རྒྱལ (mānātimāna) དང་ ངར་འཛིན་པའི་ང་རྒྱལ (asmimāna): ལྷག་ པ་ ལས་ ཡང་ ལྷག ཕུང་པོ་ ལུ་ ང་ ཟེར་ ཁེངས།", "marks": 3}, {"point": "མངོན་པའི་ང་རྒྱལ (abhimāna) དང་ ཅུང་ཟད་སྙམ་པའི་ང་རྒྱལ (ūnamāna): མ་ ཐོབ་ པ་ ཐོབ་ ཟེར། ཧ་ཅང་ ལྷག་ པ་ ལས་ ཅུང་ཟད་ ཙམ་ དམན།", "marks": 3}, {"point": "ལོག་པའི་ང་རྒྱལ (mithyāmāna): ཡོན་ཏན་ མེད་ པ་ ལུ་ ཡོད་ ཟེར་ ཁེངས། བདུན་ ཆ་ཚང་ དང་ དཔེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2010 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ འབྲུག་ཆེན་ངག་དབང་ཆོས་རྒྱལ་གྱི་ སྐོར་ལས་ གནས་སྟངས་ཅིག་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་ཚིགས་ དང་ གདུང་རབས་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
འབྲུག་ཆེན་ ངག་དབང་ཆོས་རྒྱལ་ ནི་ ར་ལུང་ འབྲུག་པའི་ གདུང་རྒྱུད་ ལས་ འཁྲུངས་ (སྤྱི་ལོ་ ༡༤༦༥-༡༥༤༠ ཟེར་ ཡིག་ཚང་ ལ་ལུ) ཞིང་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱི་ མེས་པོ་ (ཡབ་མེས་ ཀྱི་ ཡབ་མེས) ཨིན།
ལྷོ་ ལུ་ བྱོན་ ཚུལ: ཁོང་ ལྷོ་མོན་ ལུ་ ཐེངས་ མང་ པོ་ (ཡིག་ཚང་ ལ་ལུ་ ལྟར་ དྲུག) བྱོན་ ཏེ་ སྤ་རོ་ དང་ ཐིམ་ཕུ་ ཕྱོགས་ ལུ་ ཆོས་ གསུངས་ ཞིང་ འབྲུག་པ་ བཀའ་བརྒྱུད་ ཀྱི་ སྦྱིན་བདག་ དང་ སློབ་མ་ མང་ པོ་ བཟོ།
མཛད་པ: སྤ་རོ་ ཚོང་འདུས་ ལུ་ འབྲུག་ཆོས་སྡིང་ ལྷ་ཁང་ (ཐེངས་ ལྔ་པ་ ལུ་ བྱོན་ པའི་ སྐབས་ སྤྱི་ལོ་ ༡༥༢༥ ཟེར) དང་ ཐིམ་ཕུ་ ལུ་ སྤང་རི་ཟམ་པ་ (ཕྱིས་ ཞབས་དྲུང་ གིས་ ཡང་ བཞུགས) སོགས་ བཏབ།
ཕྱི་ ལུ་ ཕན་ཐོགས: ཁོང་ གི་ གདུང་ བརྒྱུད་ དང་ སྲས་ ཚུ་ གིས་ ལྷོ་ ལུ་ འབྲུག་པའི་ བསྟན་པ་ སྐྱོང་ སྟེ་ སྦྱིན་བདག་ ཚུ་ དང་ འབྲེལ་བ་ བཟང་ པས་ ཕྱིས་ ༡༦༡༦ ལུ་ ཞབས་དྲུང་ བྱོན་ པའི་ སྐབས་ གདན་འདྲེན་ དང་ ཞབས་ཏོག་ ཞུ་ མི་ ཚུ་ ཡོད། དེ་འབདཝ་ལས་ ཁོང་ ནི་ འབྲུག་ ལུ་ འབྲུག་པ་ བཀའ་བརྒྱུད་ དར་ ནིའི་ ཟམ་པ་ ཅིག་ ཨིན།', null, '[{"point": "ངག་དབང་ཆོས་རྒྱལ (༡༤༦༥-༡༥༤༠ ཟེར): ར་ལུང་ འབྲུག་ཆེན་ གྱི་ གདུང་ - ཞབས་དྲུང་ གི་ མེས་པོ།", "marks": 3}, {"point": "ལྷོ་ ལུ་ ཐེངས་ མང་ པོ་ (དྲུག་ ཙམ) བྱོན་ ཏེ་ ཆོས་ གསུངས། སྦྱིན་བདག་ ཚུ་ འབྲེལ།", "marks": 3}, {"point": "ལྷ་ཁང་ བཏབ: སྤ་རོ་ འབྲུག་ཆོས་སྡིང་ (༡༥༢༥)། ཐིམ་ཕུ་ སྤང་རི་ཟམ་པ་ སོགས།", "marks": 4}, {"point": "སྲས་ བརྒྱུད་ ཀྱིས་ འབྲུག་པའི་ བསྟན་པ་ སྐྱོང་ - ཞབས་དྲུང་ བྱོན་ ནིའི་ གཞི།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC question typed from a scan - compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2010 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2010, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ བོད་ཀྱི་ཆོས་རྒྱལ་སྲོང་བཙན་སྒམ་པོས་ སྤ་རོ་སྐྱེར་ཆུ་ལྷ་ཁང་དང་ བུམ་ཐང་བྱམས་པའི་ལྷ་ཁང་ ག་དེ་སྦེ་ དང་ ག་ཅི་གི་དོན་ལུ་ བཞེངས་ཡོདཔ་ཨིན་ན་ ལོ་རྒྱུས་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་ཚིགས་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
བོད་ ཀྱི་ ཆོས་རྒྱལ་ སྲོང་བཙན་སྒམ་པོ་ (སྤྱི་ལོ་ དུས་རབས་ ༧ པ) གིས་ རྒྱ་ བཟའ་ ཀོང་ཇོ་ དང་ བལ་ བཟའ་ ཁྲི་བཙུན་ གདན་ དྲངས་ ཞིནམ་ལས་ རྒྱ་ བཟའ་ གིས་ ནག་རྩིས་ ཀྱི་ ཐོག་ ལས་ བོད་ ཀྱི་ ས་ གཞི་ སྲིན་མོ་ གན་རྐྱལ་ དུ་ ཉལ་ བ་ བཟུམ་ ཡོད་ པ་ དང་ དེ་ གིས་ ཆོས་ དར་ ནི་ ལུ་ གེགས་ བཟོ་ ཟེར་ མཁྱེན།
དེ་ མནན་ ནི་ གི་ དོན་ ལུ་ ཆོས་རྒྱལ་ གྱིས་ ལྷ་ས་ ཇོ་ཁང་ (སྙིང་ག) དང་ རུ་གནོན། མཐའ་འདུལ། ཡང་འདུལ་ གྱི་ ལྷ་ཁང་ ཚུ་ ཉིན་ གཅིག་ ལུ་ བཞེངས་ ཟེར་ བའི་ ཁ་རྒྱུན་ ཡོད་ (ལྷ་ཁང་ ༡༠༨ ཟེར)།
ལྷོ་ཕྱོགས་ ལུ: སྤ་རོ་ སྐྱེར་ཆུ་ ལྷ་ཁང་ - སྲིན་མོའི་ རྐང་པ་ གཡོན་ མནན་ ནི་ ལུ། བུམ་ཐང་ བྱམས་པའི་ ལྷ་ཁང་ - སྲིན་མོའི་ པུས་མོ་ གཡོན་ མནན་ ནི་ ལུ་ བཞེངས་ ཟེར། ལོ་ ཚིགས་ སྤྱི་ལོ་ ༦༣༨ / ༦༥༩ ཟེར་ ཡིག་ཚང་ ལ་ལུ་ ནང་ ཐོན།
དགོས་པ་ དང་ གལ་ཆེ: སྲིན་མོ་ མནན་ ཏེ་ ཆོས་ དར་ ནིའི་ གེགས་ སེལ་ ནི། འབྲུག་ ལུ་ ཆོས་ ཀྱི་ ལྷ་ཁང་ ཐོག་མ་ ཚུ་ ཨིན་ པས་ ཆོས་ ཀྱི་ ས་བོན་ བཏབ། ཕྱིས་ གུ་རུ་ རིན་པོ་ཆེ་ དང་ བླ་མ་ གཞན་ ཚུ་ གིས་ ཡང་ བྱོན་ ཏེ་ བྱིན་རླབས་ གནང་། ད་ལྟོ་ ཡང་ སྐྱེར་ཆུ་ དང་ བྱམས་པའི་ ལྷ་ཁང་ ཚུ་ འབྲུག་ གི་ གནས་ ཆེ་ཤོས་ ཨིན།', null, '[{"point": "སྲོང་བཙན་སྒམ་པོ (དུས་རབས་ ༧ པ): བོད་ ཀྱི་ ཆོས་རྒྱལ། རྒྱ་ བཟའ་ ཀོང་ཇོ་ གིས་ ས་ གཞི་ སྲིན་མོ་ གན་རྐྱལ་ དུ་ ཉལ་ བ་ མཁྱེན།", "marks": 3}, {"point": "མཐའ་འདུལ་ ཡང་འདུལ་ གྱི་ ལྷ་ཁང་ ༡༠༨ - སྲིན་མོའི་ ཡན་ལག་ མནན་ ནི་ ལུ།", "marks": 3}, {"point": "སྐྱེར་ཆུ་ (སྤ་རོ) - སྲིན་མོའི་ རྐང་པ་ གཡོན་ (ཕྱི) ལུ། བྱམས་པའི་ལྷ་ཁང་ (བུམ་ཐང) - པུས་མོ་ གཡོན་ ལུ།", "marks": 4}, {"point": "དགོས་པ: ཆོས་ དར་ ནིའི་ གེགས་ བསལ། འབྲུག་ ལུ་ ཆོས་ ཀྱི་ ས་བོན་ ཐོག་མ། ད་ལྟོ་ཡང་ མཆོད་རྟེན་ / གནས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "New question written by Claude to replace a real one that could not be read with certainty from the scan: check before publishing.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
commit;

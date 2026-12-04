-- ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'abhidharmako-a', 'Abhidharmakośa' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'history-of-the-dharma', 'History of the Dharma' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'letter-to-a-friend', 'Letter to a Friend' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'madhyamak-vat-ra', 'Madhyamakāvatāra' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'buddhist-studies'), 'poetics', 'Poetics' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ ལན་ངེས་པར་དུ་བྲི་དགོ།

དྲི་བ་ཁ༽ རྟག་དང་མངོན་པར་ཞེན་དང་གཉེན་པོ་མེད། །ཡོན་ཏན་གཙོ་ལྡན་གཞི་ལས་འབྱུང་བའི་ལས། །དགེ་དང་མི་དགེ་རྣམ་ལྔ་ཆེན་པོ་སྟེ། །དེ་བས་དགེ་བའི་སྤྱོད་ལ་བརྩོན་པར་བགྱི། །ཞེས་པའི་སྐབས་ ལས་དགེ་སྡིག་ག་ཅི་ཨིན་རུང་ འབྲས་བུ་ལྕི་ཡང་རྣམ་པ་ལྔ་འབད་ འབྱུང་ཚུལ་སྐོར་ ཁ་གསལ་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འདི་ བཤེས་སྤྲིངས་ནང་ སློབ་དཔོན་ཀླུ་སྒྲུབ་ཀྱིས་ རྒྱལ་པོ་ལུ་ ལས་ཀྱི་འབྲས་བུ་ ལྕི་ཡང་ ག་དེ་སྦེ་ འབྱུང་ཚུལ་ བསླབ་བྱ་ གནང་མི་ ཚིགས་བཅད་ ཨིན།
ལས་ ཅིག་ ལྕི་བ་ (འབྲས་བུ་ ཆེ་ ཞིང་ ངེས་པར་ སྨིན་ནི) ལུ་ འགྱུར་ནིའི་ རྒྱུ་ ལྔ་ ཡོད:
༡. རྟག་པ་ - ལས་ དེ་ ཐེངས་ཅིག་ ཙམ་ མེན་པར་ ཡང་ཡང་ རྒྱུན་དུ་ འབད་ མི།
༢. མངོན་པར་ཞེན་པ་ - ཀུན་སློང་ དྲག་པོ་ (ཆགས་ སྡང་ ཡང་ན་ དད་པ་ ཤུགས་ཆེ་བ) གིས་ ཞེན་ཏེ་ འབད་ མི།
༣. གཉེན་པོ་མེད་པ་ - མི་དགེ་བ་ ལུ་ འགྱོད་པ་ དང་ སྡོམ་སེམས་ ཀྱི་ གཉེན་པོ་ མེད་ མི། (དགེ་བ་ ལུ་ ལོག་ལྟ་ དང་ འགྱོད་པ་ ཀྱི་ གཉེན་པོ་ མ་ ཕོག་ མི།)
༤. ཡོན་ཏན་གྱི་ཞིང་ - དཀོན་མཆོག་གསུམ་ བླ་མ་ དགེ་འདུན་ བཟུམ་ ཡོན་ཏན་ ལྡན་པའི་ ཡུལ་ ལུ་ བརྟེན་ཏེ་ འབད་ མི།
༥. གཙོ་ལྡན་ / ཕན་འདོགས་པའི་ཞིང་ - ཕ་མ་ བཟུམ་ ཕན་ བཏགས་ མི་ ཡུལ་ ལུ་ བརྟེན་ཏེ་ འབད་ མི།
རྒྱུ་ དེ་ཚུ་ དང་ ལྡན་ པའི་ དགེ་བ་ གིས་ བདེ་བ་ ཆེན་པོ་ དང་ མི་དགེ་བ་ གིས་ སྡུག་བསྔལ་ ཆེན་པོ་ བསྐྱེད། མ་ ལྡན་ པ་ ཅིན་ འབྲས་བུ་ ཡང་བ་ ཨིན། དེ་འབདཝ་ལས་ ཞིང་ ཁྱད་པར་ཅན་ ལུ་ དགེ་བ་ རྒྱུན་དུ་ ཀུན་སློང་ བཟང་པོས་ འབད་ ཞིནམ་ལས་ མི་དགེ་བ་ ལུ་ འགྱོད་ སྡོམ་ གྱི་ གཉེན་པོ་ བསྟེན་ དགོ།', null, '[{"point": "ཚིགས་བཅད་ཀྱི་དོན: ལས་དགེ་བ་དང་མི་དགེ་བ་ཚུ་ རྒྱུ་ལྔ་དང་ལྡན་པ་ཅིན་ ལས་ཆེན་པོ་ (ལྕི་བ) ལུ་འགྱུར་ - དེ་འབདཝ་ལས་ དགེ་བའི་སྤྱོད་པ་ལུ་ བརྩོན་དགོ་ཟེར།", "marks": 3}, {"point": "ལྕི་བའི་རྒྱུ་ ༣: རྟག་ (ཡང་ཡང་ རྒྱུན་དུ་ འབད་བ)། མངོན་པར་ཞེན་ (ཀུན་སློང་ དྲག་པོ་ ཆགས་ཞེན་ཆེ་བ)། གཉེན་པོ་མེད་ (འགྱོད་པ་ སྡོམ་སེམས་ མེད་པ / དགེ་བ་ལུ་ བསྔོ་བ་ སོགས་མེད)།", "marks": 4}, {"point": "ལྕི་བའི་རྒྱུ་ ༢: ཡོན་ཏན་གྱི་ཞིང་ (དཀོན་མཆོག་གསུམ་ དགེ་འདུན་ བླ་མ) དང་ གཙོ་ལྡན་ཕན་འདོགས་པའི་ཞིང་ (ཕ་མ) ལུ་བརྟེན་ཏེ་ འབད་བ། དེ་མེད་པ་ཅིན་ ཡང་བ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'letter-to-a-friend'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ སྙན་ངག་ཟེར་མི་འདི་ གོ་དོན་ག་ཅི་བཟུམ་ཅིག་ལུ་སླབ་ཨིན་ན་དང་། སྙན་ངག་གི་ལུས་ལུ་ ཚིགས་བཅད་ ལྷུག་པ་ སྤེལ་མ་གསུམ་ ཟེར་ཡོད་མི་ལས་ ཚིགས་བཅད་ཟེར་བའི་གོ་དོན་ དཔེ་དང་བཅས་ ཁ་གསལ་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
སྙན་ངག: ལེགས་སྦྱར་ ལུ་ ཀཱ་བྱ་ ཟེར། ཚིག་ སྙན་ ཞིང་ དོན་ མཛེས་ པའི་ ངག་ ལུ་ ཟེར་ ཏེ་ ཉན་ མི་ གི་ ཡིད་ དགའ་ བ་ བསྐྱེད། སློབ་དཔོན་ དབྱུག་པ་ཅན་ གྱི་ སྙན་ངག་ མེ་ལོང་ ལྟར་ སྙན་ངག་ ལུ་ ལུས་ དང་ རྒྱན་ གཉིས་ ཡོད། ལུས་ ནི་ "དོན་ གྱི་ རྣམ་བཅད་ ཚིག་ གི་ ཕྲེང་" ཟེར་ བརྗོད་ འདོད་ པའི་ དོན་ དང་ ལྡན་ པའི་ ཚིག་ གི་ ཕྲེང་བ་ ཨིན། དེ་ ལུ་ ཚིགས་བཅད། ལྷུག་པ། སྤེལ་མ་ གསུམ་ ཡོད།
ཚིགས་བཅད: "ཚིགས་བཅད་ རྐང་པ་ བཞི་ ལྡན་ ཏེ" ཟེར་ རྐང་པ་ བཞི་ དང་ ལྡན་ ཞིང་ རྐང་པ་ རེ་ རེ་ ལུ་ ཚིག་འབྲུ་ གི་ གྲངས་ (ཡང་ན་ མཱ་ཏྲ་ གི་ ཚད) ངེས་ པའི་ ཚིག་ ལུ་ ཟེར། དེ་ ལུ་ ཡི་གེ་ གྲངས་ ངེས་ པའི་ "བྱེད་" (vṛtta) དང་ མཱ་ཏྲ་ ངེས་ པའི་ "རིགས་" (jāti) གཉིས་ ཡོད། ལྷུག་པ་ ནི་ རྐང་པ་ མེད་ པའི་ ཚིག་ (rgyun chags) ཨིན། སྤེལ་མ་ ནི་ ཚིགས་བཅད་ དང་ ལྷུག་པ་ བསྲེས་ པ།
དཔེ (ཚིག་འབྲུ་ བདུན་ མ):
འབྲུག་ཡུལ་རི་བོ་ཀ་བའི་ཞྭ་མོ་གྱོན། །ཆུ་བོ་ཟླ་ཤེལ་དཀྲིས་ལྟར་དལ་གྱིས་འབབ། །
ནགས་ཚལ་བྱ་ཕོ་ཀླུ་སྒྲ་སྙན་པོས་གྲོལ། །ཞི་བདེའི་ལྗོངས་འདིར་སྐྱེ་བ་བསོད་ནམས་ཆེ། །', null, '[{"point": "སྙན་ངག་ (kāvya): ཚིག་ སྙན་ ཞིང་ དོན་ ཟབ་ པའི་ ངག་ - ལུས་ (ཚིག་ དང་ དོན་ གྱི་ ཕྲེང་བ) དང་ རྒྱན་ གཉིས་ ལྡན་ ཏེ་ ཉན་ མི་ གི་ ཡིད་ འཕྲོག་ པ།", "marks": 3}, {"point": "ལུས་ གསུམ: ཚིགས་བཅད་ (padya)། ལྷུག་པ་ (gadya)། སྤེལ་མ་ (campū)།", "marks": 2}, {"point": "ཚིགས་བཅད: རྐང་པ་ བཞི་ ལྡན་ ཞིང་ རྐང་པ་ རེ་ རེ་ ལུ་ ཡི་གེ་ (ཚིག་འབྲུ) གི་ གྲངས་ ཚད་ ངེས་ པ - ཡི་གེ་ གྲངས་ ཀྱི་ བྱེད་ (vṛtta) དང་ མཱ་ཏྲ་ གི་ རིགས་ (jāti)།", "marks": 3}, {"point": "དཔེ: རྐང་པ་ བཞི་ ཚད་ མཉམ་ གྱི་ ཤོ་ལོ་ཀ་ ཅིག།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ག༽ བྱ་བ་ཐོག་མའི་གསལ་བྱེད་ཀྱི་རྒྱན་གྱི་ མཚན་ཉིད་བྲིས་ཞིནམ་ལས་ དཔལ་མི་དབང་མངའ་ཞབས་མཆོག་དང་ སྐྱབས་རྗེ་རྗེ་མཁན་རིན་པོ་ཆེའི་ མཛད་རྣམ་ལུ་གཞི་བཞག་སྟེ་ རྒྱན་འདིའི་ དཔེར་བརྗོད་ཅིག་གསར་རྩོམ་འབད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཚན་ཉིད: གསལ་བྱེད་ཀྱི་རྒྱན་ (dīpaka) ཟེར་ མི་ རིགས་ ཡོན་ཏན་ བྱ་བ་ རྫས་ ཀྱི་ ཚིག་ ཅིག་ ཚིགས་བཅད་ ཀྱི་ ས་ གཅིག་ ལུ་ བཀོད་ རུང་ མར་མེ་ ཅིག་ གིས་ ཁང་པ་ ཆ་མཉམ་ གསལ་ བཟུམ་ ཚིག་ གཞན་ ཚུ་ ག་ར་ ལུ་ དོན་ འབྲེལ་ བཅུག་ པ་ ཨིན། ས་ ཐོག་མ་ (རྐང་པ་ དང་པ) ལུ་ བྱ་ཚིག་ བཀོད་ ཅིན་ ཐོག་མའི་ བྱ་བ་ གསལ་བྱེད་ ཟེར།
དཔེར་བརྗོད (དཔེ):
སྐྱོང་ངོ་མི་དབང་མངའ་ཞབས་ཀྱིས་ནི་རྒྱལ་ཁབ་ཀུན། །རྗེ་མཁན་རིན་པོ་ཆེ་ཡིས་ཐུབ་བསྟན་ཡིད་བཞིན་ནོར། །
ཕྱག་གཉིས་ཟུང་གིས་མི་སེར་བདེ་སྐྱིད་དཔལ་དང་ནི། །ཐུགས་རྗེའི་སྤྱན་གྱིས་འགྲོ་བ་ཡོངས་ཀྱི་མ་འོངས་དོན། །
(བྱ་ཚིག་ "སྐྱོང" ཐོག་མར་ ཡོད་ ཅིང་ ཤུལ་ མའི་ རྐང་པ་ ག་ར་ ལུ་ སྦྲེལ།)', null, '[{"point": "གསལ་བྱེད་ (dīpaka) ཀྱི་ མཚན་ཉིད: རིགས། ཡོན་ཏན། བྱ་བ། རྫས་ ཀྱི་ ཚིག་ ཅིག་ ས་ གཅིག་ ལུ་ བཀོད་ དེ་ ཚིག་ གཞན་ ག་ར་ ལུ་ མར་མེ་ བཟུམ་ ཕན་ པ་ (སྦྲེལ་ བ)།", "marks": 3}, {"point": "ཐོག་མའི་བྱ་བ་གསལ་བྱེད: བྱ་ཚིག་ (བྱ་བ) རྐང་པ་ དང་པ་ ལུ་ བཀོད་ དེ་ ཤུལ་ མའི་ རྐང་པ་ ཚུ་ ལུ་ ཡང་ སྦྲེལ།", "marks": 3}, {"point": "དཔེར་བརྗོད: མི་དབང་ མངའ་ཞབས་ དང་ རྗེ་མཁན་ གཉིས་ཀ་ ལུ་ བྱ་ཚིག་ གཅིག་ ཐོག་མ་ ལུ་ - ཤོ་ལོ་ཀ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ བསྡུས་པའི་གཟུགས་ཅན་དང་ མ་བསྡུས་པའི་གཟུགས་ཅན་གཉིས་ལུ་ ཁྱད་པར་ག་དེ་སྦེ་ཡོདཔ་ཨིན་ན་ དཔེར་བརྗོད་བཅས་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
གཟུགས་ཅན་ (rūpaka) ནི་ དཔེ་ དང་ དཔེ་ཅན་ ཁྱད་པར་ མེད་ པར་ ངོ་བོ་ གཅིག་ ཏུ་ བརྗོད་ པ་ ཨིན། དབྱུག་པ་ཅན་ ལྟར་ དེ་ ལུ་ བསྡུས་པ་ དང་ མ་བསྡུས་པ་ ཟེར་ ཚིག་ སྦྱོར་ ཐངས་ ཀྱི་ ཁྱད་པར་ ཡོད།
བསྡུས་པའི་གཟུགས་ཅན: དཔེ་ཅན་ དང་ དཔེ་ ཚིག་ སྡུད་ (ཚིག་ གཅིག) ནང་ བསྡུས་ ཏེ་ བརྗོད། དཔེ: "འཛུམ་མདངས་མེ་ཏོག་གིས་བརྒྱན་པའི། །མིག་བུང་གཡོ་བའི་གདོང་ཟླ་འདི།"
མ་བསྡུས་པའི་གཟུགས་ཅན: དཔེ་ཅན་ དང་ དཔེ་ ཚིག་ སོ་སོར་ བཀོད་ དེ་ "ཡིན། ནི" ཟེར་ སྦྲེལ། དཔེ: "སོར་མོ་རྣམས་ནི་ལོ་འདབ་ཡིན། །སེན་མོའི་འོད་ནི་མེ་ཏོག་ཡིན།"
ཁྱད་པར: ངོ་བོ་ ལུ་ གཟུགས་ཅན་ ཨིན་ པ་ མཚུངས་ ཀྱང་ ཚིག་ སྡུད་ ཡོད་ མེད་ ཀྱིས་ ཕྱེ། (བསྡུས་ མ་བསྡུས་ ཀྱི་ གཟུགས་ཅན་ ཡང་ ཡོད།)', null, '[{"point": "བསྡུས་པའི་གཟུགས་ཅན (samasta-rūpaka): དཔེ་ཅན་ དང་ དཔེ་ ཚིག་ གཅིག་ ཏུ་ བསྡུས་ (ཚིག་སྡུད) ཏེ་ བརྗོད་ པ - དཔེ: \"གདོང་ཟླ། མིག་བུང་\"།", "marks": 3}, {"point": "མ་བསྡུས་པའི་གཟུགས་ཅན (asamasta): དཔེ་ཅན་ དང་ དཔེ་ སོ་སོར་ ཕྱེ་ སྟེ་ \"ཡིན\" ཟེར་ བརྗོད་ པ - དཔེ: \"ཁྱོད་ཀྱི་གདོང་ནི་ཟླ་བ་ཡིན\"།", "marks": 3}, {"point": "ཁྱད་པར་ གསལ་པོ་ དང་ རང་ གི་ དཔེར་བརྗོད་ གཉིས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ ང་བཅས་འབྲུག་རྒྱལ་ཁབ་ཀྱི་ རྫོང་ཁའི་ངག་གཤིས་ལུ་ སྙན་ངག་དང་འབྲེལ་བའི་ སྙན་ཚིག་སླབ་ཐངས་ཀྱི་ ལམ་སྲོལ་མ་འདྲཝ་ག་དེ་སྦེ་ར་འདུག་གོ? དེ་ཚུ་ གཞུང་གི་ཁ་ཐུག་ལས་ ཉམས་སྲུང་དང་གོང་འཕེལ་གྱི་ཕྱག་ལཱ་ཚུ་ ག་དེ་སྦེ་རང་ གནང་དོ་ཡོདཔ་ཨིན་ན་ བསམ་འཆར་བྲིས། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - བསམ་འཆར་གྱི་ དྲི་བ་ ཨིན་ པས་ ལན་ བསམ་ཚུལ་ མ་འདྲཝ་ བཏུབ། ལོ་པོན་གྱིས་ བལྟ་དགོ)
རྫོང་ཁའི་ ངག་གཤིས་ ནང་ སྙན་ཚིག་ སླབ་ཐངས་ ཀྱི་ ལམ་སྲོལ་ མ་འདྲཝ་ ཡོད: ༡. ལོ་ཟེ་ - ལོ་རྒྱུས་ དང་ བསྟོད་ཚིག་ ཚིགས་བཅད་ ཀྱི་ ཐོག་ ལས་ རིང་པོ་ སྦེ་ སླབ་ ཐངས། ༢. ཚངས་མོ་ - རྐང་པ་ བཞི་ ཡོད་ པའི་ དཔེ་ དང་ དོན་ ཕྱེ་ སྟེ་ ཕན་ཚུན་ ལན་ ལོག་ སླབ་ ཐངས། ༣. ཁ་ཤགས་ / བཤད་པ་ - སྟོན་མོ་ དང་ དུས་ཆེན་ ནང་ ཚིག་ སྙན་ པའི་ ཞུ་བ། ༤. གཞས་ (གཞུང་སྒྲ། བོད་སྒྲ། སྒོར་གཞས) - ཚིག་ སྙན་ ཡོད་ པའི་ གླུ། ༥. སྐྱིད་ སྡུག་ གི་ སྐབས་ ཀྱི་ བཀྲ་ཤིས་ ཚིག་ (བཀྲ་ཤིས་ སྨོན་ལམ)།
གཞུང་ གི་ ཉམས་སྲུང་ དང་ གོང་འཕེལ: རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ ཀྱིས་ ཚིག་མཛོད་ དང་ བརྡ་སྤྲོད་ དེབ་ བཏོན། སློབ་གྲྭ་ ནང་ རྫོང་ཁ་ སྙན་ངག་ དང་ ལོ་ཟེ་ སློབ་ཚན་ ནང་ བཙུགས། ཟློས་གར་ རིག་གཞུང་ སློབ་གྲྭ་ དང་ རྒྱང་བསྒྲགས་ ཀྱིས་ གཞས་ དང་ ལོ་ཟེ་ ཉམས་ སྲུང་། འགྲན་བསྡུར་ དང་ ཞིབ་འཚོལ་ ཀྱིས་ ཁ་རྒྱུན་ ཡིག་ཐོག་ ལུ་ བཀོད།
བསམ་འཆར: ལམ་སྲོལ་ འདི་ཚུ་ ངོ་རྐྱང་ གི་ ཁྱད་ཆོས་ ཨིན་ པས་ ན་གཞོན་ ཚུ་ གིས་ ཡང་ སྦྱང་ དགོ། ཡིག་ཐོག་ དང་ བརྙན་ཐོག་ ལུ་ བཀོད་ དེ་ བཞག་ ནི་ ཁག་ཆེ།', null, '[{"point": "སྙན་ཚིག་ སླབ་ཐངས་ ཀྱི་ ལམ་སྲོལ: ལོ་ཟེ། ཚངས་མོ། ཁ་ཤགས། བཤད་པ་/ ཚིག་སྙན་ གྱི་ ཞུ་བ། གཞས་ (གཞུང་སྒྲ། སྒོར་གཞས) - དཔེ་ དང་ བཅས།", "marks": 4}, {"point": "གཞུང་ གི་ ཉམས་སྲུང་ (Claude གིས་ ཤེས་ ཚད): རྫོང་ཁ་གོང་འཕེལ་ལྷན་ཚོགས་ (DDC) གི་ དཔེ་དེབ་ དང་ ཚིག་མཛོད། སློབ་གྲྭའི་ སློབ་ཚན། རྒྱལ་ཡོངས་ ཟློས་གར་ རིག་གཞུང་ (RAPA)། རྒྱང་བསྒྲགས་ (BBS) - ལོ་པོན་གྱིས་ དུས་མཐུན་ བཟོ།", "marks": 4}, {"point": "རང་ གི་ བསམ་འཆར་ (བཟང་ཉེས་ དང་ གྲོས་འཆར)།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཀ༽ སྐྱེ་བོ་འདི་ཀུན་བདེ་བ་མངོན་འདོད་ཅིང་། །མི་རྣམས་བདེ་བའང་ལོངས་སྤྱོད་མེད་མིན་ལ། །ལོངས་སྤྱོད་ཀྱང་ནི་སྦྱིན་ལས་འབྱུང་མཁྱེན་ནས། །ཐུབ་པས་དང་པོ་སྦྱིན་པའི་གཏམ་མཛད་དོ། །སྙིང་རྗེ་དམན་ཞིང་ཤིན་ཏུ་རྩུབ་སེམས་ཅན། །རང་དོན་ལྷུར་ལེན་ཉིད་དུ་འགྱུར་བ་གང་། །དེ་དག་གི་ཡང་འདོད་པའི་ལོངས་སྤྱོད་རྣམས། །སྡུག་བསྔལ་ཉེར་ཞིའི་རྒྱུར་གྱུར་སྦྱིན་ལས་བྱུང་། །ཞེས་པའི་ཚིགས་བཅད་གཉིས་ཀྱི་འགྲེལ་བཤད་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
འདི་ དབུ་མ་ལ་འཇུག་པ་ སེམས་བསྐྱེད་ དང་པ་ (རབ་ཏུ་དགའ་བ) གི་ སྐབས་ སྦྱིན་པའི་ ཕར་ཕྱིན་ གྱི་ ཕན་ཡོན་ བསྟན་ པའི་ ཚིགས་བཅད་ ཨིན།
ཚིགས་བཅད་ དང་པོ: འགྲོ་བ་ ག་ར་ བདེ་བ་ ཐོབ་ ནི་ ལུ་ མངོན་པར་ འདོད། མི་ ཚུ་ གི་ བདེ་བ་ ཡང་ ཟས་ གོས་ ནོར་ བཟུམ་ གྱི་ ལོངས་སྤྱོད་ མེད་ པར་ མི་ འབྱུང་། ལོངས་སྤྱོད་ དེ་ ཡང་ སྔོན་ གྱི་ སྦྱིན་པ་ ལས་ འབྱུང་ བ་ ཨིན་ པ་ ཐུབ་པ་ (སངས་རྒྱས) གིས་ མཁྱེན་ ཏེ་ ཆོས་ གསུང་ བའི་ ཐོག་མར་ སྦྱིན་པའི་ གཏམ་ གསུངས། སྦྱིན་པ་ ནི་ མི་ ཆ་མཉམ་ ལུ་ འབད་ བཏུབ་ པའི་ དགེ་བ་ ཨིན།
ཚིགས་བཅད་ གཉིས་པ: སྙིང་རྗེ་ ཆུང་ ཞིང་ སེམས་ རྩུབ་ ཏེ་ རང་དོན་ ཁོ་ན་ ལྷུར་ ལེན་ མི་ སེམས་ཅན་ ཚུ་ གིས་ ཡང་ འདོད་ པའི་ ལོངས་སྤྱོད་ - སྡུག་བསྔལ་ ཉེ་བར་ ཞི་ བའི་ རྒྱུ་ - དེ་ ཚུ་ སྦྱིན་པ་ ལས་ བྱུང་ བ་ ཨིན། དེ་འབདཝ་ལས་ སྙིང་རྗེ་ ཆུང་ མི་ ཚུ་ གིས་ ཡང་ རང་ བདེ་བ་ འདོད་ ན་ སྦྱིན་པ་ གཏོང་ དགོ་ ཟེར་ བསྐུལ།
དོན་བསྡུ: སྦྱིན་པ་ ནི་ འཇིག་རྟེན་ གྱི་ བདེ་བ་ དང་ བྱང་ཆུབ་ ཀྱི་ ས་བོན་ ཨིན། ས་ དང་པོ་ ལུ་ སྦྱིན་པའི་ ཕར་ཕྱིན་ ལྷག་པར་ འགྱུར།', null, '[{"point": "ཚིགས་བཅད་དང་པོ (འཇུག་པ་ ༡.༡༠): སྐྱེ་བོ་ ག་ར་ བདེ་བ་ འདོད། མི་ ཚུ་ གི་ བདེ་བ་ ལོངས་སྤྱོད་ མེད་ པར་ མི་ འབྱུང་། ལོངས་སྤྱོད་ སྦྱིན་པ་ ལས་ འབྱུང་ བ་ མཁྱེན་ ཏེ་ ཐུབ་པས་ ཐོག་མར་ སྦྱིན་པའི་ གཏམ་ གསུངས།", "marks": 5}, {"point": "ཚིགས་བཅད་གཉིས་པ (༡.༡༡): སྙིང་རྗེ་ དམན་ ཞིང་ སེམས་ རྩུབ་ རང་དོན་ ཁོ་ན་ ལུ་ བརྩོན་ མི་ ཚུ་ གི་ ཡང་ སྡུག་བསྔལ་ ཞི་ བའི་ རྒྱུ་ ལོངས་སྤྱོད་ སྦྱིན་པ་ ལས་ བྱུང་།", "marks": 5}, {"point": "ས་ དང་པོ་ ལུ་ སྦྱིན་པའི་ ཕར་ཕྱིན་ ལྷག་པར་ གྱུར་ པ་ དང་ འབྲེལ་བ།", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ ས་དང་པོ་ནས་ས་ལྔ་པའི་བར་གྱི་ སའི་མིང་དང་ མིང་དེ་སྦེ་བཞག་དགོ་པའི་རྒྱུ་མཚན་ཁ་གསལ་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. རབ་ཏུ་དགའ་བ: འཕགས་པའི་ ས་ ཐོག་མར་ ཐོབ་ ཞིང་ ཆོས་ཉིད་ མངོན་སུམ་ དུ་ མཐོང་། བྱང་ཆུབ་ ལུ་ ཉེ་ བ་ དང་ སེམས་ཅན་ གྱི་ དོན་ འགྲུབ་ ཚུགས་ པ་ མཐོང་ སྟེ་ དགའ་བ་ ཆེན་པོ་ སྐྱེས་ པས། (སྦྱིན་པ་ ལྷག)
༢. དྲི་མ་མེད་པ: ཚུལ་ཁྲིམས་ ཕུན་སུམ་ཚོགས་ ཏེ་ རྨི་ལམ་ ནང་ ཡང་ ཚུལ་ཁྲིམས་ འཆལ་ བའི་ དྲི་མ་ མེད་ པས། (ཚུལ་ཁྲིམས་ ལྷག)
༣. འོད་བྱེད་པ: ཤེས་བྱའི་ བུད་ཤིང་ ཆ་མཉམ་ སྲེག་ པའི་ ཡེ་ཤེས་ ཀྱི་ མེ་ འོད་ འབྱུང་ ཞིང་ ཉི་མ་ ནུབ་ པའི་ སྐབས་ ཀྱི་ འོད་ ཟངས་མདོག་ བཟུམ་ ཞི་ བའི་ འོད་ སྣང་ པས། (བཟོད་པ་ ལྷག)
༤. འོད་འཕྲོ་བ: བྱང་ཆུབ་ ཕྱོགས་ ཀྱི་ ཆོས་ ལས་ ཡེ་ཤེས་ ཀྱི་ འོད་ཟེར་ འཕྲོ་ ཞིང་ ཉོན་མོངས་ ཀྱི་ བུད་ཤིང་ སྲེག་ པས། (བརྩོན་འགྲུས་ ལྷག)
༥. སྦྱང་དཀའ་བ / ཤིན་ཏུ་སྦྱང་དཀའ: བདུད་ ཆ་མཉམ་ གྱིས་ ཐུབ་ དཀའ་ ཞིང་ བདེན་པ་ བཞི་ མཁྱེན་ པ་ དང་ སེམས་ཅན་ སྨིན་ པར་ བྱེད་ པ་ ལུ་ སེམས་ མ་ འཁྲུགས་ པར་ སྦྱང་ དགོ་ མི་ དཀའ་ བ་ ཐུབ་ པས། (བསམ་གཏན་ ལྷག)', null, '[{"point": "ས་དང་པོ་ རབ་ཏུ་དགའ་བ: བདེན་པ་ ཐོག་མར་ མཐོང་ ཞིང་ བྱང་ཆུབ་ ལུ་ ཉེ་བ་ དང་ གཞན་དོན་ འགྲུབ་ ཚུགས་ པས་ དགའ་བ་ ཆེན་པོ་ སྐྱེས།", "marks": 3}, {"point": "ས་གཉིས་པ་ དྲི་མ་མེད་པ: ཚུལ་ཁྲིམས་ འཆལ་ བའི་ དྲི་མ་ (ཕྲ་མོ་ ཡང) དང་ བྲལ།", "marks": 2}, {"point": "ས་གསུམ་པ་ འོད་བྱེད་པ: ཤེས་བྱའི་ བུད་ཤིང་ སྲེག་ པའི་ ཡེ་ཤེས་ ཀྱི་ མེ་ འོད་ (ཞི་འོད) འབྱུང་ - བཟོད་པ།", "marks": 2}, {"point": "ས་བཞི་པ་ འོད་འཕྲོ་བ: བརྩོན་འགྲུས་ ལས་ བྱང་ཕྱོགས་ ཀྱི་ ཡེ་ཤེས་ འོད་ཟེར་ འཕྲོ་ - ཉོན་མོངས་ སྲེག", "marks": 2}, {"point": "ས་ལྔ་པ་ སྦྱང་དཀའ་བ: བསམ་གཏན་ མཐར་ཕྱིན་ ཏེ་ བདུད་ ཀྱིས་ ཐུབ་ དཀའ་ / སེམས་ཅན་ སྨིན་ པ་ དང་ རང་སེམས་ སྲུང་ བ་ གཉིས་ སྦྱང་ དཀའ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'madhyamak-vat-ra'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ང༽ མྱོང་ངེས་པའི་ལས་ཀྱི་གོ་དོན་དང་། དེ་ལུ་ མཐོང་ཆོས་མྱོང་འགྱུར། སྐྱེས་ནས་མྱོང་འགྱུར། ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ཟེར་ བརྩི་ནི་ཡོད་མི་གི་ གོ་དོན་ཁ་གསལ་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - ལོ་པོན་གྱིས་ བལྟ་དགོ)
མངོན་པ་མཛོད་ གནས་བཞི་པ་ (ལས) ལྟར་ ལས་ ལུ་ མྱོང་བ་ ངེས་ པ་ དང་ མ་ངེས་ པ་ གཉིས་ ཡོད།
མྱོང་ངེས་པའི་ལས: ཀུན་སློང་ དྲག་པོ་ དང་ ཡང་ཡང་ འབད་ བ་ ཡང་ན་ ཡོན་ཏན་ གྱི་ ཞིང་ ལུ་ བརྟེན་ ཏེ་ བསགས་ པའི་ ལས་ - གཉེན་པོས་ མ་ བཅོམ་ ན་ འབྲས་བུ་ ངེས་པར་ མྱོང་ དགོ་ མི། དེ་ ལུ་ མྱོང་ བའི་ དུས་ ཀྱི་ སྒོ་ ནས་ གསུམ་:
༡. མཐོང་ཆོས་མྱོང་འགྱུར་ - ཚེ་ འདི་ ནང་ བསགས་ པའི་ ལས་ ཀྱི་ འབྲས་བུ་ ཚེ་ འདི་ ར་ སྨིན་ མི། དཔེར་ན་ དགེ་འདུན་ ལུ་ གནོད་པ་ སྐྱེལ་ ཏེ་ ཚེ་ འདི་ ར་ ལུས་ ཕོ་མོ་ འགྱུར་ བ་ བཟུམ་ (ལོ་པོན་གྱིས་ ཁ་སྐོང)།
༢. སྐྱེས་ནས་མྱོང་འགྱུར་ - ཚེ་ འདི་ ནང་ བསགས་ ཏེ་ ཚེ་ རྗེས་མ་ (ཚེ་ གཉིས་པ) ལུ་ སྨིན་ མི། དཔེར་ན་ མཚམས་མེད་ ལྔ་ (ཚེ་ ཕྱི་མ་ ལུ་ དམྱལ་བ)།
༣. ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར་ - ཚེ་ གསུམ་པ་ ལས་ ཕར་ ཚེ་ གཞན་ ཅིག་ ལུ་ སྨིན་ མི།
དེ་ མ་ཚད་ མྱོང་ མ་ ངེས་ པའི་ ལས་ ཡང་ ཡོད་ པས་ མཛོད་ ལྟར་ "ལས་ རྣམ་ པ་ བཞི" ཡང་ ན་ ལྔ་ ཟེར་ བརྩི། ལས་ མ་ ངེས་ པ་ ཚུ་ གཉེན་པོས་ ཉམས་ ཚུགས།', null, '[{"point": "མྱོང་ངེས་པའི་ལས: ཀུན་སློང་ དྲག་པོ་ དང་ ཞིང་ ཁྱད་པར་ཅན་ ལས་ བསགས་ པའི་ ལས་ ཅིག་ འབྲས་བུ་ ངེས་པར་ མྱོང་ དགོ་ མི། (མ་ངེས་པ་ - མྱོང་ མ་ ངེས་ ལས་ ཀྱི་ ཁྱད་པར)", "marks": 3}, {"point": "མཐོང་ཆོས་མྱོང་འགྱུར: ཚེ་ འདི་ ནང་ བསགས་ ཏེ་ ཚེ་ འདི་ ར་ སྨིན།", "marks": 3}, {"point": "སྐྱེས་ནས་མྱོང་འགྱུར: ཚེ་ འདི་ ནང་ བསགས་ ཏེ་ ཚེ་ ཕྱི་མ་ (ཐ་མག་ ཚེ་ གཉིས་པ) ལུ་ སྨིན།", "marks": 3}, {"point": "ལན་གྲངས་གཞན་ལ་མྱོང་འགྱུར: ཚེ་ གསུམ་པ་ ཡན་ཆད་ ཀྱི་ ཚེ་ གཞན་ ལུ་ སྨིན།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཅ༽ སྒྲ་ལུ་དབྱེ་བ་ཅིན་ ལུང་དུ་སྟོན་པ་དང་མི་སྟོན་པ། ཤེས་རྒྱུད་ཀྱིས་ཟིན་པ་དང་མ་ཟིན་པ། སྙན་པ་དང་མི་སྙན་པའི་སྒོ་ལས་ རྣམ་པ་བརྒྱད་འབད་ དབྱེ་ནི་ཡོད་མི་དེ་ གོ་དོན་ག་དེ་སྦེ་ཨིན་ན་ དཔེ་དང་བཅས་བྲིས། (སྐུགས་ ༡༢)', 'ལན་གྱི་དཔེ (outline - དཔེ་ ཚུ་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
མཛོད་ གནས་དང་པོ་ ལྟར་ "སྒྲ་ ནི་ རྣམ་པ་ བརྒྱད་ ཡིན་ ནོ" ཟེར། ཕྱེ་ ཐངས་ གསུམ་:
༡. ཟིན་པ་ དང་ མ་ཟིན་པ་ - སྒྲ་ བྱུང་ ས་ འབྱུང་བ་ ཆེན་པོ་ ཚུ་ སེམས་ཅན་ གྱི་ ཤེས་རྒྱུད་ ཀྱིས་ ཟིན་ པ་ (ལུས་ ཀྱི་ ཆ) ཨིན་ ན་ ཟིན་ པ་ - དཔེ: མིའི་ ཁ་སྐད། ལག་ཐལ་ རྡུང་ སྒྲ། མ་ཟིན་ པ་ - དཔེ: ཆུ་ དང་ རླུང་ གི་ སྒྲ། ཤིང་ གི་ སྒྲ།
༢. ལུང་དུ་སྟོན་པ་ (སེམས་ཅན་ དུ་ སྟོན་ པ) དང་ མི་སྟོན་པ་ - དོན་ ཅིག་ བརྡ་ སྟོན་ པའི་ ངག་ སྒྲ་ དང་ མི་ སྟོན་ པའི་ སྒྲ། དཔེ: སྐད་ཆ་ (སྟོན) དང་ ལག་ཐལ་ (མི་སྟོན)། མ་ཟིན་ པ་ ལས་ སྟོན་ པ་ - སྤྲུལ་པ་ ཡང་ན་ ཤིང་ ལས་ བྱུང་ བའི་ ཆོས་ སྒྲ་ བཟུམ།
༣. སྙན་པ་ དང་ མི་སྙན་པ་ - ཉན་ མི་ གི་ ཡིད་ དུ་ འོང་ བ་ དང་ མི་ འོང་ བ།
དེ་ ཚུ་ བསྡོམས་ ཏེ་ ༢ x ༢ x ༢ = ༨: ཟིན་པ་ སྟོན་པ་ སྙན་པ། ཟིན་པ་ སྟོན་པ་ མི་སྙན་པ། ཟིན་པ་ མི་སྟོན་པ་ སྙན་པ། ཟིན་པ་ མི་སྟོན་པ་ མི་སྙན་པ། མ་ཟིན་པ་ སྟོན་པ་ སྙན་པ། མ་ཟིན་པ་ སྟོན་པ་ མི་སྙན་པ། མ་ཟིན་པ་ མི་སྟོན་པ་ སྙན་པ། མ་ཟིན་པ་ མི་སྟོན་པ་ མི་སྙན་པ། (ལུགས་ ལ་ལུ་ ཟིན་པ་ དང་ སྟོན་པ་ ཕྱེ་ ཐངས་ མ་འདྲཝ་ ཡོད་ - ལོ་པོན་གྱིས་ བལྟ)', null, '[{"point": "ཟིན་པ (upātta): སེམས་ཅན་ གྱི་ ཤེས་རྒྱུད་ ཀྱིས་ ཟིན་ པའི་ འབྱུང་བ་ ལས་ བྱུང་ བ (ཁ་ ལས་ སྒྲ། ལག་ཐལ)། མ་ཟིན་པ: ཤེས་རྒྱུད་ ཀྱིས་ མ་ཟིན་ པའི་ འབྱུང་བ་ ལས་ (ཆུ་ སྒྲ། རླུང་ སྒྲ)།", "marks": 4}, {"point": "ལུང་དུ་སྟོན་པ (sattvākhya): དོན་ བརྡ་ སྟོན་ པའི་ སེམས་ཅན་ གྱི་ ངག་ སྒྲ། མི་སྟོན་པ: དོན་ བརྡ་ མི་ སྟོན་ པ།", "marks": 3}, {"point": "སྙན་པ དང་ མི་སྙན་པ: ཡིད་ དུ་ འོང་ བ་ དང་ མི་ འོང་ བ།", "marks": 2}, {"point": "༢ x ༢ x ༢ = བརྒྱད - དཔེ་ དང་ བཅས་ (མཛོད་ ༡.༡༠)།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'abhidharmako-a'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 6.0, 1 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.0, 2 from me_q where key = 'Q4e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.0, 3 from me_q where key = 'Q4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཀ༽ འབྲུག་རྒྱལ་ཁབ་ཀྱི་མིང་ལུ་ མོན་ཡུལ། ལྷོ་ལྗོངས། སྨན་ལྗོངས། ཙན་དན་བཀོད་པའི་ལྗོངས། འབྲུག་ཡུལ། ཟེར་ བཞག་དགོ་པའི་ ཁུངས་དང་དགོས་པ་ཁ་གསལ་བྲིས། (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ཁུངས་ ཚུ་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
༡. མོན་ཡུལ / ལྷོ་མོན: བོད་ ལས་ བལྟ་ བ་ ཅིན་ ལྷོ་ཕྱོགས་ ལུ་ ཡོད་ པས་ "ལྷོ"། "མོན" ཟེར་ མི་ སྔོན་ ནང་པའི་ ཆོས་ མ་ དར་ བའི་ (མུན་པ) ཡུལ་ ཟེར་ བའི་ དོན་ ཨིན་ ཟེར། མིང་ འདི་ ཡུན་རིང་ བོད་ ཀྱི་ ཡིག་ཚང་ ནང་ ལག་ལེན་ འཐབ། (ལྷོ་མོན་ཁ་བཞི་ - སྒོ་ ཁ་ བཞི་ ཡོད་ པའི་ ལྷོ་མོན་ ཡང་ ཡོད)
༢. ལྷོ་ལྗོངས: བོད་ ཀྱི་ ལྷོ་ཕྱོགས་ ཀྱི་ ལྗོངས་ - ས་ཁོངས་ ཀྱི་ སྒོ་ ནས།
༣. སྨན་ལྗོངས (ལྷོ་ལྗོངས་སྨན་ལྗོངས): རི་ནགས་ ནང་ སྨན་ རྩི་ཤིང་ སྣ་ཚོགས་ མང་ པོ་ སྐྱེ་ ས་ ཨིན་ པས་ བོད་ ཀྱི་ ཚོང་པ་ དང་ སྨན་པ་ ཚུ་ གིས་ བཏགས་ ཟེར།
༤. ཙན་དན་བཀོད་པའི་ལྗོངས (ལྷོ་མོན་ཙན་དན་ལྗོངས): ཙན་དན་ (ཡང་ན་ ཤུག་པ) ཤིང་ མང་ པོ་ སྐྱེ་ བའི་ ལྗོངས་ ཨིན་ པས།
༥. འབྲུག་ཡུལ: གཙང་པ་རྒྱ་རས་ ཀྱིས་ ནམ་འབྲུག་ ལུ་ འབྲུག་ སྒྲ་ ཐོས་ ཏེ་ བརྒྱུད་པ་ ལུ་ འབྲུག་པ་ ཟེར་ བཏགས། འབྲུག་པ་ བཀའ་བརྒྱུད་ ཀྱི་ བསྟན་པ་ ཕ་ཇོ་ འབྲུག་སྒོམ་ཞིག་པོ་ དང་ ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ གྱིས་ ལྷོ་ ལུ་ དར་ བཅུག་ སྟེ་ ཆོས་སྲིད་ གཅིག་ ཏུ་ བསྡམས་ པས་ "འབྲུག་ཡུལ" ཟེར་ ད་ལྟོ་ གི་ མིང་ ཆགས།
དགོས་པ: མིང་ ཚུ་ གིས་ ས་ཁོངས་ (ལྷོ)། རང་བཞིན་ (སྨན། ཙན་དན)། ཆོས་ལུགས་ (འབྲུག) ཀྱི་ ཁྱད་ཆོས་ སྟོན།', null, '[{"point": "ལྷོ་མོན / མོན་ཡུལ: བོད་ ཀྱི་ ལྷོ་ཕྱོགས། \"མོན\" - ཆོས་ མ་ དར་ བའི་ (མུན་པ) ཡུལ་ ཟེར་ བོད་ ཀྱི་ ལྟ་ཕྱོགས།", "marks": 3}, {"point": "ལྷོ་ལྗོངས་ སྨན་ལྗོངས: སྨན་ རྩི་ཤིང་ མང་ བའི་ ལྷོ་ཕྱོགས་ ཀྱི་ ལྗོངས།", "marks": 3}, {"point": "ཙན་དན་བཀོད་པའི་ལྗོངས (ལྷོ་ཙན་དན་ལྗོངས): ཙན་དན་ / ཤུག་པ་ ཤིང་ མང་ བའི་ ལྗོངས།", "marks": 3}, {"point": "འབྲུག་ཡུལ: འབྲུག་པ་ བཀའ་བརྒྱུད་ ཀྱི་ བསྟན་པ་ དར་ བའི་ ཡུལ་ - གཙང་པ་རྒྱ་རས་ ཀྱི་ ནམ་འབྲུག་ ལྟས་ དང་ ཕ་ཇོ་ / ཞབས་དྲུང་ གི་ སྐབས་ ལས།", "marks": 4}, {"point": "མིང་ རེ་རེ་ གི་ དགོས་པ་ (ས་ཁོངས། རང་བཞིན། ཆོས་ལུགས) བསྡོམས།", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q5a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་ དྲི་བ་གཉིས་ལས་ གཅིག་གདམ་ཁ་རྐྱབ་སྟེ་ལན་བྲིས།

དྲི་བ་ཁ༽ དཔལ་འབྲུག་པ་རིན་པོ་ཆེ་ ཞབས་དྲུང་ངག་དབང་རྣམ་རྒྱལ་མཆོག་ བོད་ར་ལུང་ལུ་བཞུགས་མི་ཅིག་ཨིན་རུང་ ང་བཅས་ ལྷོ་འབྲུག་ལུ་འབྱོན་དགོ་པའི་ རྒྱུ་རྐྱེན་མ་འདྲཝ་ ག་དེ་སྦེ་ར་བྱུང་ནུག་གོ? (སྐུགས་ ༡༤)', 'ལན་གྱི་དཔེ (outline - ལོ་ཚིགས་ དང་ མིང་ ཚུ་ ལོ་པོན་གྱིས་ བལྟ་དགོ)
ཞབས་དྲུང་ ངག་དབང་རྣམ་རྒྱལ་ (སྤྱི་ལོ་ ༡༥༩༤-༡༦༥༡) ནི་ འབྲུག་པའི་ གདུང་རྒྱུད་ ལས་ འཁྲུངས་ ཏེ་ ཀུན་མཁྱེན་ པདྨ་དཀར་པོའི་ སྐྱེ་བ་ ཟེར་ ངོས་འཛིན་ ཞུ་ སྟེ་ ར་ལུང་ གདན་ས་ ལུ་ བཞུགས།
རྒྱུ་རྐྱེན་ ༡ - སྐྱེ་བའི་ རྩོད་པ: ཀུན་མཁྱེན་ གྱི་ སྐྱེ་བ་ ལུ་ ཕྱོགས་ ལ་ལུ་ གིས་ དཔག་བསམ་དབང་པོ་ ངོས་འཛིན་ འབད་ དེ་ ཆོང་རྒྱས་ སྡེ་པ་ གིས་ ཞུ་ སྟེ་ གཙང་སྡེ་སྲིད་ ཀརྨ་ཕུན་ཚོགས་རྣམ་རྒྱལ་ གྱིས་ རྒྱབ་སྐྱོར་ འབད།
རྒྱུ་རྐྱེན་ ༢ - གཙང་སྡེ་སྲིད་ ཀྱི་ བཀའ་ཁྲལ: དུས་ཚིགས་ ཅིག་ ལུ་ འཁྲུག་ཆ་ བྱུང་ སྟེ་ སྡེ་སྲིད་ ཀྱིས་ ཉེས་ཆད་ དང་ ར་ལུང་ གི་ ནང་རྟེན་ (རང་བྱོན་ ཁ་ས་རྤ་ཎི་ སོགས) བཏང་ དགོ་ ཟེར་ བཀའ་ཁྲལ་ བཏང་ ཞིང་ ཞབས་དྲུང་ བཟུང་ ནིའི་ ཐབས་ ཡང་ བཟོ།
རྒྱུ་རྐྱེན་ ༣ - ལུང་བསྟན: ཡེ་ཤེས་མགོན་པོ་ (ལྕམ་དྲལ) ཕོ་རོག་ གི་ རྣམ་པ་ ལུ་ བྱོན་ ཏེ་ ལྷོ་ཕྱོགས་ ལུ་ ཁྲིད་ ཟེར་ བའི་ དག་སྣང་ དང་ ཕྱི་ ལྷ་ སྲུང་མ་ ཚུ་ གིས་ ལྷོ་ ལུ་ གདན་ས་ ཕུལ་ ནི་ ཟེར་ བའི་ ལུང་བསྟན་ བྱུང་།
རྒྱུ་རྐྱེན་ ༤ - ལྷོ་ཕྱོགས་ ཀྱི་ སྦྱིན་བདག: ལྷོ་ ལུ་ ཕ་ཇོ་ གི་ བརྒྱུད་འཛིན་ དང་ འབྲུག་པའི་ སྦྱིན་བདག་ ཚུ་ ཡོད་ ཅིང་ ཁོང་ ཚུ་ གིས་ གདན་འདྲེན་ ཞུ།
དེ་ ལས་ སྤྱི་ལོ་ ༡༦༡༦ ལུ་ ལྷོ་ ལུ་ བྱོན་ ཏེ་ ཐིམ་ཕུ་ ཕྱོགས་ ལུ་ བཞུགས་ ཞིང་ ༡༦༡༩ ལུ་ ལྕགས་རི་ དགོན་པ་ བཏབ། མཐར་ འབྲུག་ ཆོས་སྲིད་ ཀྱི་ ལམ་ལུགས་ གཞི་ བཙུགས།', null, '[{"point": "རྒྱབ་ལྗོངས: ཞབས་དྲུང་ (༡༥༩༤-༡༦༥༡) ཀུན་མཁྱེན་ པདྨ་དཀར་པོའི་ སྐྱེ་བ་ ཟེར་ ར་ལུང་ གི་ གདན་ས་ ལུ་ བཞུགས།", "marks": 3}, {"point": "སྐྱེ་བ་ ངོས་འཛིན་ གྱི་ རྩོད་པ: དཔག་བསམ་དབང་པོ་ ལུ་ ཕྱོགས་ ལ་ལུ་ དང་ གཙང་སྡེ་སྲིད་ (ཀརྨ་ཕུན་ཚོགས་རྣམ་རྒྱལ) གིས་ རྒྱབ་སྐྱོར།", "marks": 4}, {"point": "གཙང་སྡེ་སྲིད་ ཀྱིས་ ར་ལུང་ གི་ ནང་རྟེན་ (རང་བྱོན་ཁ་ས་རྤ་ཎི) བཀའ་ཁྲལ་ དང་ ཞབས་དྲུང་ བཟུང་ ནིའི་ ཉེན་ཁ།", "marks": 3}, {"point": "ལྷ་ (ཡེ་ཤེས་མགོན་པོ་ ཕོ་རོག་ གི་ རྣམ་པ) དང་ བླ་མའི་ ལུང་བསྟན། ལྷོ་ ལུ་ འབྲུག་པ་ སྦྱིན་བདག་ ཚུ་ གི་ གདན་འདྲེན། ༡༦༡༦ ལུ་ བྱོན།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'history-of-the-dharma'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "Real RCSC text from the PDF text layer: compare with the RCSC PDF.", "Re-marked to the 2025 layout (see the docstring): 2011 printed Q4 as 35 marks for three items and Q5 as 15.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Dzongkha category, Paper III (Buddhist Studies)", "year": 2011, "url": "https://rcsc.gov.bt/question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q5b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'Q5b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 7.0, 1 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 3.5, 2 from me_q where key = 'Q5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 3.5, 3 from me_q where key = 'Q5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'analytical', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ལྔ་ལས་ གང་རུང་གསུམ་ལུ་ལན་རྐྱབ།

དྲི་བ་ཁ༽ ཁྱོད་ཀྱི་ཞལ་རས་ཟླ་བ་བཞིན། །དཀར་ཞིང་མཛེས་པས་འགྲོ་ཀུན་དགའ། །ཟེར་བའི་དཔེར་བརྗོད་འདི་ རྒྱན་ག་ཅིའི་དཔེར་བརྗོད་ཨིན་ན་ ངོས་འཛིན་འབད་དེ་ རྒྱུ་མཚན་བཀོད་ཞིནམ་ལས་ ཁྱོད་ཀྱིས་ཡང་ རྒྱན་དེའི་དཔེར་བརྗོད་ཅིག་ གསར་རྩོམ་འབད། (སྐུགས་ ༡༠)', 'ལན་གྱི་དཔེ (frame - ལོ་པོན་གྱིས་ བལྟ་དགོ)
ངོས་འཛིན: འདི་ ཆོས་ཀྱི་དཔེ་ (དཔེ་རྒྱན་ གྱི་ ནང་གསེས་ དང་པ - dharmopamā) ཨིན།
རྒྱུ་མཚན: དཔེ་ཅན་ - ཁྱོད་ཀྱི་ ཞལ་རས། དཔེ་ - ཟླ་བ། མཚུངས་པ་ གསལ་བྱེད་ - "བཞིན"། མཚུངས་ཆོས་ - "དཀར་ཞིང་མཛེས་པ" ཟེར་ ཚིག་ ཐོག་ ལུ་ ཐད་ཀར་ བརྗོད་ ཡོདཔ་ ལས་ ཆོས་ (ཡོན་ཏན) བརྗོད་ པའི་ དཔེ་ ཨིན། (མཚུངས་ཆོས་ མ་ བརྗོད་ པར་ ཤེས་ བཅུག་ པ་ ཅིན་ དངོས་པོའི་ དཔེ་ ཟེར།)
དཔེར་བརྗོད (དཔེ):
བླ་མའི་གསུང་ནི་ཀ་ལ་པིང་ཀ་བཞིན། །སྙན་ཞིང་འཇམ་པས་ཉན་པའི་ཡིད་ལ་བབ། །', null, '[{"point": "ཆོས་ཀྱི་དཔེ (dharmopamā): དཔེ་ (ཟླ་བ) དང་ དཔེ་ཅན་ (ཞལ་རས) གཉིས་ཀྱི་ མཚུངས་ཆོས་ (དཀར་ཞིང་མཛེས་པ) ཚིག་ཐོག་ལུ་ དངོས་སུ་ བརྗོད་ཡོདཔ།", "marks": 4}, {"point": "མཚུངས་པ་གསལ་བྱེད་ཀྱི་སྒྲ་ \"བཞིན\" ཡོད། དཔེ། དཔེ་ཅན། མཚུངས་ཆོས། གསལ་བྱེད་ བཞི་ ངོས་འཛིན།", "marks": 2}, {"point": "རང་གིས་ བརྩམས་པའི་ དཔེར་བརྗོད་ - མཚུངས་ཆོས་ དངོས་སུ་ བརྗོད་ཡོདཔ། ཤོ་ལོ་ཀ་ ཚད་མཉམ།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'buddhist-studies'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'buddhist-studies') and t.slug = 'poetics'), (select id from public.exam_papers where code = 'me-dzongkha-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Buddhist Studies: a lopen (Buddhist Studies teacher) must check the model answer and marking guide before publishing; a fluent Dzongkha/Chöke reader must check the language.", "New question written by Claude to replace a real one whose expected answer could not be fixed with certainty: check before publishing.", "Claude is NOT sure of every detail here (see the docstring): the marking guide is a frame for the lopen to complete."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Dzongkha category, Buddhist Studies): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'Q3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Correct meaning of the root text, accurate terms and points, relevant explanation.', 5.0, 1 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Answers each part asked, in a clear order (verse, word meaning, overall meaning).', 2.5, 2 from me_q where key = 'Q3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language (སྐད་ཡིག)', 'Correct Chöke or Dzongkha, spelling and honorifics.', 2.5, 3 from me_q where key = 'Q3b';
commit;

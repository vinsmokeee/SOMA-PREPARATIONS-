-- ME Paper I (General, Dzongkha): BCSE 2019, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'comprehension', 'Comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'essay', 'Essay' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'formal-writing', 'Formal writing' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'language-and-spelling', 'Language and spelling' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'pr-cis', 'Précis' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'dzongkha'), 'translation', 'Translation' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་དོན་ཚན་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་གཞི་བཞག་སྟེ་སྐུགས་བྱིན་ནི་ཨིན)

༡- གཞུང་སྐྱོང་ལེགས་ལྡན་ལམ་ལུགས་ལུ་བརྟེན་ཏེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ ག་དེ་སྦེ་ར་ འབྱུངམ་ཨིན་ན་ ཁུངས་དོན་བཅས་བཀོད།', 'ལན་གྱི་དཔེ་ (outline)

མགོ་བཙུགས། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་དོག་ ༩ ཡོད་མི་ནང་ གཞུང་སྐྱོང་ལེགས་ལྡན་འདི་ ཀ་དོག་གཅིག་ཨིན། གཞུང་སྐྱོང་ལེགས་ལྡན་ཟེར་མི་འདི་ ཁ་གསལ་དང་ འགན་འཁྲི་ ཁྲིམས་ལུགས་ལུ་གཞི་བཞག་མི་ མི་མང་བཅའ་མར་གཏོགས་ཚུགསཔ་ ཉོ་ལོག་མེད་པའི་ གཞུང་ཅིག་ཨིན།

ག་དེ་སྦེ་ འབྱུངམ་ཨིན་ན།
༡. གཞུང་གིས་ ཁ་གསལ་དང་ འགན་འཁྲི་ཅན་གྱི་ ལཱ་འབད་བ་ཅིན་ མི་མང་གི་ ཡིད་ཆེས་ ཡར་འཕར་འགྱོཝ་ཨིན། (ཉོ་ལོག་བཀག་སྡོམ་ལྷན་ཚོགས་ དང་ རྒྱལ་གཞུང་རྩིས་ཞིབ་དབང་འཛིན།)
༢. ཁྲིམས་ཀྱི་ཞབས་ཏོག་ མི་ག་ར་ལུ་ འདྲ་མཉམ་སྦེ་ ཐོབ་པ་ཅིན་ སེམས་ཁར་ ཞི་བདེ་དང་ ཉེན་སྲུང་ ཐོབ་ཨིན།
༣. གཞུང་གི་ ཞབས་ཏོག་ (G2C) མགྱོགས་དྲགས་དང་ ལྟག་ཆ་མེད་པར་ ཐོབ་པ་ཅིན་ མི་མང་གི་ ཚེ་སྲོག་ ལཱ་སླ་ཨིན།
༤. ས་གནས་གཞུང་སྐྱོང་ (རྒེད་འོག་ ཚོགས་ཆུང་) བརྒྱུད་དེ་ མི་མང་གིས་ རང་སོའི་ ལས་འཆར་ནང་ བཅའ་མར་གཏོགས་ཚུགས།
༥. སྲིད་བྱུས་ག་ར་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ བརྟག་དཔྱད་ཀྱི་ལག་ཆས་ཀྱིས་ བརྟག་ཞིབ་འབད་དེ་ རྒྱུ་དངོས་ ཁྱད་རིག་ ཁོར་ཡུག་ ལམ་སྲོལ་ཚུ་ ཆ་སྙོམས་སྦེ་ བཞག་ཚུགས།
༦. ཞི་གཡོག་ཚུ་ གཙང་སྦྲ་དང་ ལཱ་ཁྱད་ཚད་ལྡནམ་ཅིན་ ཞབས་ཏོག་གི་ སྤུས་ཚད་ ཡར་དྲག་འགྱོཝ་ཨིན།

ཁུངས། འབྲུག་གི་རྩ་ཁྲིམས་ཆེན་མོའི་ དོན་ཚན་ ༩ པའི་ ཡིག་ཆ་ ༢ པ་ནང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ འབྱུང་ཐབས་ཀྱི་ གནས་སྟངས་བཟོ་དགོ་ཟེར་ བཀོད་དེ་ཡོད། མི་དབང་མངའ་བདག་རིན་པོ་ཆེ་གིས་ཡང་ ཞི་གཡོག་ཚུ་ལུ་ གཙང་སྦྲ་དང་ ལཱ་ཁྱད་ཚད་ལྡན་ ཞབས་ཏོག་བསྒྲུབ་དགོ་པའི་ བཀའ་སློབ་ ཡང་ལས་ཡང་དུ་ གནང་ཡོད།

མཇུག་བསྡུ། གཞུང་སྐྱོང་ལེགས་ལྡན་འདི་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ རྨང་གཞི་ཨིནམ་ལས་ གཞུང་དང་ མི་མང་ ག་ར་གིས་ ཁ་གསལ་ འགན་འཁྲི་ ཁྲིམས་ལུགས་ཚུ་ བརྩི་མཐོང་འབད་ བ་ཅིན་ རྒྱལ་ཁབ་ ཞི་བདེ་དང་ དགའ་སྐྱིད་ཀྱི་ ངང་ལུ་ གནས་ཚུགས།', null, '[{"point": "མགོ་བཙུགས། གཞུང་སྐྱོང་ལེགས་ལྡན་ (ཁ་གསལ་དང་ འགན་འཁྲི། ཁྲིམས་ལུགས། མི་མང་བཅའ་མར་གཏོགས་ནི། ལཱ་ཁྱད་ཚད་) དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ངོ་སྤྲོད། ཀ་དོག་ ༩ ལས་ཅིག་ཨིནམ།", "marks": 6}, {"point": "ག་དེ་སྦེ་འབྱུངམ་ཨིན་ན་ - ལྟག་ཆ་མེད་པའི་ གཞུང་ཞབས་ཏོག ཁ་གསལ་དང་ ཉོ་ལོག་མེདཔ་ (ACC, RAA)། སྲིད་བྱུས་ཚུ་ GNH གི་ ལག་ཆས་ཀྱིས་ བརྟག་དཔྱད། ཁྲིམས་ཀྱི་ཞབས་ཏོག་ འདྲ་མཉམ།", "marks": 10}, {"point": "ཁུངས་དོན་དང་དཔེ་ - རྩ་ཁྲིམས་ཆེན་མོ་ (དོན་ཚན་ ༩)། G2C ཞབས་ཏོག ས་གནས་གཞུང་སྐྱོང་། ཞི་གཡོག་བཅོས་བསྒྱུར། མི་དབང་མངའ་བདག་རིན་པོ་ཆེའི་ བཀའ་སློབ།", "marks": 8}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'essay', 'འོག་གི་འབྲི་རྩོམ་དོན་ཚན་ ༢ ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཚིག་འབྲུ་ ༥༠༠ དེ་ཅིག་གི་ནང་འཁོད་ལུ་ འབྲི་རྩོམ་ཅིག་བྲིས། (སྐུགས་ཀྱི་ཚད་གཞི་ བརྗོད་དོན་ ཚིག་སྦྱོར་ འབྲི་བཀོད་ཚུ་ལུ་གཞི་བཞག་སྟེ་སྐུགས་བྱིན་ནི་ཨིན)

༢- དམངས་གཙོའི་གཞུང་སྒྲིང་སྒྲིང་འབད་ བཞག་ནིའི་དོན་ལུ་ གཞུང་སྐྱོང་མི་ སྲིད་དོན་ཚོགས་པ་ཚུ་ གཞུང་སྐྱོང་དང་ལྡོག་ཕྱོགས་ནང་ལུ་ ཉམས་མྱོང་ཡོད་མི་ར་ དགོཔ་ཁག་ཆེ། ཟེར་བའི་ཐོག་ལུ་ རྩོད་གླེང་འབྲི་རྩོམ་ཅིག་བྲིས།', 'ལན་གྱི་དཔེ་ (outline - རྩོད་གླེང)

མགོ་བཙུགས། དམངས་གཙོའི་ལམ་ལུགས་ནང་ སྲིད་དོན་ཚོགས་པ་ཚུ་གིས་ གཞུང་སྐྱོང་དང་ ལྡོག་ཕྱོགས་ ཨ་རྟག་ར་ བརྗེ་སོར་འབདཝ་ཨིན། གཞུང་སྐྱོང་དང་ ལྡོག་ཕྱོགས་ནང་ ཉམས་མྱོང་ཡོད་མི་ར་ དགོཔ་ཁག་ཆེ་ཟེར་མི་འདི་ ཆ་ཤས་ཅིག་ ཁས་ལེན་ཨིན་རུང་ ཡོངས་རྫོགས་ ཁས་མི་ལེན།

ཉམས་མྱོང་ཡོད་མི་ ཁག་ཆེ་བའི་ རྒྱུ་མཚན།
༡. གཞུང་སྐྱོང་ཐངས་ ཁྲིམས་དང་ བྱ་རིམ་ ཆ་འཇོག་ལམ་ལུགས་ཚུ་ ཤེས་ཡོདཔ་ལས་ ལཱ་ མགྱོགས་དྲགས་ འབད་ཚུགས།
༢. ལྡོག་ཕྱོགས་ནང་ ཉམས་མྱོང་ཡོད་མི་ཚུ་གིས་ གཞུང་ལུ་ ལྟ་རྟོག་ ལེགས་ཤོམ་འབད་ཚུགས།
༣. ཉམས་མྱོང་ཡོད་མི་ཚུ་གིས་ སྲིད་བྱུས་ བརྟན་ཏོག་ཏོ་སྦེ་ བཞག་ཚུགས་པའི་ཁར་ མི་མང་དང་ ཕྱི་རྒྱལ་གྱི་ ཡིད་ཆེས་ ཐོབ།

ཉམས་མྱོང་རྐྱངམ་གཅིག་ མ་ཚད་པའི་ རྒྱུ་མཚན།
༡. དམངས་གཙོའི་ ནུས་ཤུགས་འདི་ མི་སེར་གྱི་ གདམ་ཁ་ཨིན། ཚོགས་པ་གསརཔ་ཚུ་ལུ་ གོ་སྐབས་མ་བྱིན་པ་ཅིན་ དམངས་གཙོ་ ཉམས་འགྱོ་ནི།
༢. ཚོགས་པ་གསརཔ་ཚུ་གིས་ བསམ་འཆར་གསརཔ་དང་ ཤུགས་གསརཔ་ འབག་འོངམ་ཨིན། (སྤྱི་ལོ་ ༢༠༡༣ དང་ ༢༠༡༨ ལུ་ ཚོགས་པ་གསརཔ་ གཞུང་སྐྱོང་ལུ་ ཐོན་ཡོད།)
༣. ཉམས་མྱོང་འདི་ ཚོགས་པ་ལུ་ མེན་པར་ མི་ངོམ་ (འཐུས་མི་) ཚུ་ལུ་ཡོདཔ་ཨིན། ཞི་གཡོག་དང་ ལས་སྡེ་ཚུ་གིས་ཡང་ རྒྱབ་སྐྱོར་འབདཝ་ཨིན།

མཇུག་བསྡུ། དམངས་གཙོའི་གཞུང་ སྒྲིང་སྒྲིང་བཞག་ནིའི་དོན་ལུ་ ཉམས་མྱོང་ཡང་ དགོ་ ཨིན་རུང་ གཙོ་བོ་ར་ རྩ་བ་གསུམ་ལུ་ དམ་ཚིག་ ཁྲིམས་ལུགས་ བརྩི་མཐོང་ མི་མང་ལུ་ ཞབས་ཏོག་ ཁ་གསལ་དང་ འགན་འཁྲི་ ཚུ་ ཁག་ཆེ། མི་སེར་གྱིས་ ཚོགས་པ་ ག་འདི་ཨིན་རུང་ ལཱ་ཁྱད་ཚད་ཅན་ དམ་ཚིག་ཅན་ གདམ་དགོ།', null, '[{"point": "མགོ་བཙུགས། རྩོད་གླེང་གི་ བརྗོད་དོན་དང་ རང་གི་ ལྟ་བ་ ཁ་གསལ་ (ཁས་ལེན་ ཡང་ན་ ཁས་མི་ལེན)", "marks": 6}, {"point": "ཉམས་མྱོང་ཡོད་མི་ དགོཔ་ཁག་ཆེ་བའི་ རྒྱུ་མཚན་ - སྲིད་བྱུས་ ལག་ལེན་ གཞུང་སྐྱོང་ཐངས་ ལྡོག་ཕྱོགས་ཀྱི་ ལཱ་ཤེས། བརྟན་ཏོག་ཏོ། ཡིད་ཆེས།", "marks": 9}, {"point": "ལྡོག་ཕྱོགས་ཀྱི་ རྒྱུ་མཚན་ - ཚོགས་པ་གསརཔ་ལུ་ བསམ་འཆར་དང་ ཤུགས་གསརཔ། མི་སེར་གྱིས་ བཙག་འཐུ་ནང་ གདམ་ཁ། ༢༠༡༣ དང་ ༢༠༡༨ ལུ་ ཚོགས་པ་གསརཔ་ གཞུང་སྐྱོང་ལུ་ཐོན་མི་ དཔེ།", "marks": 9}, {"point": "མཇུག་བསྡུ་དང་ འབྲི་བཀོད་ ཚིག་སྦྱོར།", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'essay'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'E2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'E2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 12.0, 1 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 7.5, 2 from me_q where key = 'E2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 10.5, 3 from me_q where key = 'E2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཐིམ་ཕུག་རྫོང་ཁག་ ཀ་ཝང་རྒེད་འོག་ གཡུས་གཟི་ལུང་ཁ་ལས་ པདྨ་ལྷ་འཛིན་ ཨིནམ་བཟོ་སྟེ་ འོག་གི་དྲི་བ་གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཞུ་ཡིག་ཅིག་བྲིས།

༡- རྫོང་ཁག་ས་ཁྲམ་འགོ་དཔོན་ལུ་ ཁྱོད་ཀྱིས་ ས་ཅིག་ཉོ་ཡོད་མི་འདི་ ས་ཁྲམ་སྤོ་གནང་དགོ་པའི་སྐོར་ལས་ ཞུ་ཡིག་ཅིག་བྲིས།
(ཞུ་ཡིག་ནང་ལུ་ ཞུ་ཡིག་ཕུལ་མི་དང་ ཕུལ་སའི་ ཡུལ་གྱི་ཁ་བྱང་། ཞུ་ཡིག་ཕུལ་བའི་ཟླ་ཚེས། ཉོ་བཙོང་འཐབ་པའི་ ས་ཆའི་ངོས་འཛིན་དང་ ཉོ་བཙོང་འཐབ་མི་ ར་ཕན་གཉིས་ཀྱི་ངོ་སྤྲོད། ཉོ་བཙོང་འཐབ་ཡོད་པའི་སྒྲུབ་བྱེད་ཡི་གུ་དང་ ཟླ་ཚེས་ཚུ་ ཁ་གསལ་ཚུད་དགོ།)', 'ལན་གྱི་དཔེ།

ཞུ་མི། པདྨ་ལྷ་འཛིན། གཡུས་ གཟི་ལུང་ཁ། ཀ་ཝང་རྒེད་འོག ཐིམ་ཕུག་རྫོང་ཁག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ...... ཁ་པར་ ......          སྤྱི་ཚེས། ......

སྐུ་མདུན།
རྫོང་ཁག་ས་ཁྲམ་འགོ་དཔོན་མཆོག
ཐིམ་ཕུག་རྫོང་ཁག། ཐིམ་ཕུ།

དོན་ཚན། ས་ཁྲམ་ སྤོ་གནང་ནིའི་ ཞུ་ཡིག།

ཞུ་དོན། ང་ པདྨ་ལྷ་འཛིན་གྱིས་ ཀ་ཝང་རྒེད་འོག་ ...... ས་ཡུལ་ལུ་ཡོད་པའི་ ས་ཁྲམ་ཨང་ ...... ས་ཚད་ ...... ཌེ་སི་མཱལ་ (ཞིང་ས) འདི་ ས་བདག་ ...... (མིང) ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ...... ལས་ སྤྱི་ཚེས་ ...... ལུ་ ཉོ་བཙོང་གན་རྒྱ་བཟོ་སྟེ་ དངུལ་ཀྲམ་ ...... ལུ་ ཉོ་ཡོདཔ་ཨིན། ཉོ་བཙོང་འདི་ དཔང་པོ་ ...... དང་ ...... གི་ མདུན་ལུ་ བཟོ་ཡོདཔ་ཨིན།

དེ་འབདཝ་ལས་ ས་ཆ་འདི་ ས་ཁྲམ་ ང་གི་ མིང་ཐོག་ལུ་ སྤོ་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན།

ཟུར་སྦྲགས།
༡. ཉོ་བཙོང་གན་རྒྱ་གི་ འདྲ་བཤུས།
༢. ར་ཕན་གཉིས་ཀྱི་ ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་ འདྲ་བཤུས།
༣. ས་ཁྲམ་ (ལག་ཁྱེར) གི་ འདྲ་བཤུས་དང་ ས་ཁྲམ་སྤོ་ནིའི་ འབྲི་ཤོག
༤. རྒེད་འོག་བདག་སྐྱོང་གི་ ངོས་ལེན་ཡི་གུ།

ཞུ་མི།
(མཚན་རྟགས)
པདྨ་ལྷ་འཛིན།', null, '[{"point": "ཞུ་ཡིག་གི་ འབྲི་བཀོད་ - ཞུ་མིའི་ཁ་བྱང་ (པདྨ་ལྷ་འཛིན། གཟི་ལུང་ཁ། ཀ་ཝང་རྒེད་འོག) སྤྱི་ཚེས། ལེན་མིའི་ཁ་བྱང་ (རྫོང་ཁག་ས་ཁྲམ་འགོ་དཔོན།) དོན་ཚན།", "marks": 4}, {"point": "ས་ཆའི་ངོས་འཛིན་ - ས་ཁྲམ་ཨང་ ས་ཡུལ་ ས་ཚད་ (ཌེ་སི་མཱལ།) དང་ ཉོ་མི་ བཙོང་མི་ ར་ཕན་གཉིས་ཀྱི་ ངོ་སྤྲོད་ (མིང་ ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ཁ་བྱང)", "marks": 6}, {"point": "ཉོ་བཙོང་གི་ སྒྲུབ་བྱེད་ - ཉོ་བཙོང་གན་རྒྱ་ ཟླ་ཚེས་ གོང་ཚད་ དཔང་པོ་ རྒེད་འོག་གི་ ངོས་ལེན ཟུར་སྦྲགས་ཡིག་ཆ།", "marks": 6}, {"point": "ཞུ་བ་ (ས་ཁྲམ་ སྤོ་གནང་) མཇུག་བསྡུ་ མཚན་རྟགས་ ཚིག་སྦྱོར་ ཞེ་ས།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'ཁྱོད་ ཐིམ་ཕུག་རྫོང་ཁག་ ཀ་ཝང་རྒེད་འོག་ གཡུས་གཟི་ལུང་ཁ་ལས་ པདྨ་ལྷ་འཛིན་ ཨིནམ་བཟོ་སྟེ་ འོག་གི་དྲི་བ་གཉིས་ལས་ ག་འབད་རུང་གཅིག་ གདམ་ཁ་རྐྱབ་སྟེ་ ཞུ་ཡིག་ཅིག་བྲིས།

༢- ཁྱོད་རའི་ཆ་རོགས་ རིག་འཛིན་ ཟེར་མི་འདི་གིས་ ཁྱོད་ལས་ དངུལ་སྐྱིན་འགྲུལ་ལེན་ཞིནམ་ལས་ སྐྱིན་ཚབ་དུས་ཚོད་ཁར་ སྤྲོད་མ་བཏུབ་པར་སྡོདཔ་ལས་ འདི་ལུ་ ཁྲིམས་ཀྱི་རྒྱབ་སྐྱོར་དགོ་པའི་སྐོར་ རྫོང་ཁག་ཁྲིམས་ཀྱི་འདུན་ས་ལུ་ ཞུ་ཚིག་ཅིག་བྲིས།
(ཞུ་ཚིག་ནང་ལུ་ ཞུ་ཡིག་ཕུལ་མི་དང་ ཕུལ་སའི་ ཡུལ་གྱི་ཁ་བྱང་། ཞུ་ཡིག་ཕུལ་བའི་ཟླ་ཚེས། སྐྱིན་འགྲུལ་ག་དེམ་ཅིག་ ལེན་ཡི་ག། ནམ་ལེན་ཡི་ག། སྐྱིན་འགྲུལ་ལེན་ཡོད་པའི་ སྒྲུབ་བྱེད་ཡི་གུ་དང་ཟླ་ཚེས། ར་ཕན་གཉིས་ཀྱི་ཁ་ཚིག་ཚུ་ ག་དེ་སྦེ་ར་བཟོ་ཡོད་ག། དེ་ཚུའི་སྐོར་ ཁ་གསལ་ཚུད་དགོ།)', 'ལན་གྱི་དཔེ།

ཞུ་མི། པདྨ་ལྷ་འཛིན། གཡུས་ གཟི་ལུང་ཁ། ཀ་ཝང་རྒེད་འོག ཐིམ་ཕུག་རྫོང་ཁག ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ...... ཁ་པར་ ......          སྤྱི་ཚེས། ......

སྐུ་མདུན།
དྲང་དཔོན་མཆོག
རྫོང་ཁག་ཁྲིམས་ཀྱི་འདུན་ས། ཐིམ་ཕུ།

དོན་ཚན། སྐྱིན་འགྲུལ་ ལོག་སྤྲོད་ཐབས་ཀྱི་ ཁྲིམས་ཀྱི་ རྒྱབ་སྐྱོར་ ཞུ་ནིའི་ ཞུ་ཚིག།

ཞུ་ཟླ། རིག་འཛིན། ...... གཡུས། ངོ་སྤྲོད་ལག་ཁྱེར་ཨང་ ......

ཞུ་དོན།
༡. ང་གི་ཆ་རོགས་ རིག་འཛིན་གྱིས་ སྤྱི་ཚེས་ ...... ལུ་ ང་ལས་ དངུལ་ཀྲམ་ ...... སྐྱིན་འགྲུལ་སྦེ་ ལེན་ཡི།
༢. ར་ཕན་གཉིས་ཀྱི་ ཁ་ཚིག་ཐོག་ལུ་ སྤྱི་ཚེས་ ...... ཚུན་ཚོད་ (ཟླ་ཝ་ ...... གི་ནང་འཁོད) ལོག་སྤྲོད་ནི་དང་ སྐྱེད་ ...... སྤྲོད་ནི་ཟེར་ སྐྱིན་འགྲུལ་གན་རྒྱ་ (ཡི་གུ) ནང་ དཔང་པོ་ ...... དང་ ...... གི་ མདུན་ལུ་ མཚན་རྟགས་བཀོད་ཡོདཔ་ཨིན།
༣. དུས་ཚོད་ལྷོད་ཞིནམ་ལས་ ང་གིས་ ཁ་ཐོག་ལས་དང་ ཡི་གུའི་ཐོག་ལས་ ཡང་ཡང་ ཞུ་ཡི་ ཨིན་རུང་ ད་ཚུན་ཚོད་ ལོག་སྤྲོད་མ་བཏུབ་པར་ སྡོད་ནུག

དེ་འབདཝ་ལས་ ཁྲིམས་ཀྱི་ ལམ་ལུགས་དང་འཁྲིལ་ཏེ་ སྐྱིན་ཚབ་ ཡོངས་རྫོགས་ ལོག་སྤྲོད་ཐབས་ལུ་ ཁྲིམས་ཀྱི་ རྒྱབ་སྐྱོར་ གནང་གནང་ཟེར་ ཞུ་བ་ཕུལ་ཨིན།

ཟུར་སྦྲགས། སྐྱིན་འགྲུལ་གན་རྒྱ་གི་ འདྲ་བཤུས། ཞུ་མི་གི་ ངོ་སྤྲོད་ལག་ཁྱེར་གྱི་ འདྲ་བཤུས། དཔང་པོའི་ མིང་ཐོ།

ཞུ་མི།
(མཚན་རྟགས)
པདྨ་ལྷ་འཛིན།', null, '[{"point": "ཞུ་ཚིག་གི་ འབྲི་བཀོད་ - ཞུ་མིའི་ཁ་བྱང་ སྤྱི་ཚེས་ ལེན་མིའི་ཁ་བྱང་ (རྫོང་ཁག་ཁྲིམས་ཀྱི་འདུན་ས། ཐིམ་ཕུ།) རྒོལ་ཕྱིར་རྒོལ་ (ཞུ་མི་/ ཞུ་ཟླ) ཁ་གསལ།", "marks": 4}, {"point": "སྐྱིན་འགྲུལ་གྱི་ ཁ་གསལ་ - དངུལ་ག་དེམ་ཅིག ནམ་ལེན་ཡི་ག། ལོག་སྤྲོད་ནིའི་ དུས་ཚོད་དང་ ར་ཕན་གཉིས་ཀྱི་ ཁ་ཚིག", "marks": 6}, {"point": "སྒྲུབ་བྱེད་ - སྐྱིན་འགྲུལ་གན་རྒྱ་ ཡང་ན་ ཡི་གུ། དཔང་པོ། ཟླ་ཚེས། ཡང་ཡང་ ཞུ་རུང་ ལོག་མ་སྤྲོད་མི།", "marks": 6}, {"point": "ཞུ་བ་ (ཁྲིམས་ཀྱི་ རྒྱབ་སྐྱོར་ - སྐྱིན་ཚབ་ ལོག་སྤྲོད་བཅུག་ནི) ཟུར་སྦྲགས་ མཇུག་ མཚན་རྟགས་ ཚིག་སྦྱོར།", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'formal-writing'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'L2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'L2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 8.0, 1 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 5.0, 2 from me_q where key = 'L2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 7.0, 3 from me_q where key = 'L2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'འོག་གི་ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་མཆོག་གི་ མཛད་རྣམ་གྱི་ཆ་ཤས་ཅིག་ བཀོད་ཡོད་མིའི་ནང་ལས་ ཁག་ཆེ་བའི་གནད་དོན་ཚུ་ཚུད་ཡོད་པའི་བཅུད་དོན་ཅིག་ ཚིག་འབྲུ་ ༡༣༠ ལས་ མ་བརྒལཝ་ཅིག་ནང་ བཅུད་བསྡུས་ཏེ་བྲིས།

༉ ང་བཅས་ར་ འབྲུག་རྒྱལ་ཁབ་ནང་ བཀའ་དྲིན་ཅན་གྱི་ བླམ་དང་ དཔོན་ གྲུབ་ཐོབ་ མང་རབས་ཅིག་བྱོན་ཡོད་མི་ཚུ་གི་གྲས་ལས་ ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་མཆོག་ དཔལ་ལྡན་འབྲུག་པ་བཀའ་བརྒྱུད་ཀྱི་ ཆོས་ཀྱི་བསྟན་པ་འབྱུང་སའི་ས་གནས་གཙོ་བོ་འབྲུག་ར་ལུང་ཟེར་ས་ལས་ ལྷོ་མོན་ཙན་དན་བཀོད་པའི་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་འབྱོན་ནིའི་ ཐུགས་བཞེད་དང་ ལུང་བསྟན་དུས་ལུ་བབས་པ་ལུ་བརྟེན་ཏེ་ འབྲུག་གི་ ཁ་མཐོ་སའི་ས་གནས་ ག་ནི་བ་ཁམས་གཙང་པའི་ཁར་ སྔོ་སྨན་དང་ རྩ་ཆུ་ཕུན་སུམ་ཚོགས་པའི་གཡུས་ ལ་ཡག་གླིང་བཞི་ཟེར་ས་ལུ་ཕེབས་གནང་ནུག།

དེ་བསྒང་ ལ་ཡག་གླིང་བཞི་ལུ་ རྒྱུ་ནོར་དང་ ས་གཞིས་ སྟོབས་ཤུགས་ཚུ་ ག་ཅིའི་ཐད་ལས་འབད་རུང་ ག་གིས་ཡང་འགྲན་ཟླ་མེད་པའི་ ཕྱུགཔོ་རྗོད་རིལ་རི་ཅིག་གི་ འབྱིམོ་ག་ནི་བ་ལེགསཔ་ཅིག་ལུ་ བོའུ་ཅུང་ ལྟས་ངན་སྦྲུལ་མགོ་བོང་མཇུག་ཟེར་ མགུ་ཏོ་སྦྲུལ་དང་ མཇུག་མ་བོང་ཀུ་འབད་མི་ཅིག་ འཚའ་ནུག། དེ་བསྒང་ གཡུས་འདི་ཁར་ཡོད་པའི་ མི་ག་ར་གིས་ ད་འབདན་ ང་བཅས་རའི་གཡུས་འདི་ནང་ མ་བཏུབ་པའི་ལྟས་ངན་པ་ སྦོམ་ཅིག་ར་བྱུང་ཡི་གོ། ཟེར་ རྣམ་རྟོག་རྟ་འདེ་ལངས་ཆི་ནུག།

དེའི་སྐབས་ལུ་ ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་གི་ མཐུ་དང་ནུས་པ་ བསམ་གྱིས་མི་ཁྱབ་པ་ལུ་བརྟེན་ཏེ་ ལྟས་ངན་སྦྲུལ་མགོ་བོང་མཇུག་འདི་ བཏུལ་ཞིནམ་ལས་ བོའུ་ཅུང་ངོ་མ་ལུ་གྱུར་ཏེ་ མཇུག་མ་གཡུག་ཅི་ར་ ཡར་འཕར་རྐྱབ་སྟེ་ ཨའི་འབད་སར་ ཨོམ་འཐུང་པར་སོང་ནུག། དེ་བསྒང་ གླིང་བཞི་གི་ བླམ་ཆོསཔ་དང་མི་གནགཔ་ ཕོ་དང་མོ་ རྒསཔ་དང་རྒནམ་ ན་གཞོན་བུཚ་དང་བུམོ་ཚུ་ག་ར་ ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོའི་ མཐུ་དང་ནུས་པ་ལུ་བལྟ་སྟེ་ གནམ་མེད་ས་མེད་ ཡིད་ཆེས་ངལ་རངས་ཏེ། གསེར་དང་དངུལ་ གཡུ་དང་བྱུ་རུ་ གཡག་དང་ལུག་ མར་དར་ཚིལ་ ན་བཟའ་ལ་སོགས་པའི་ འབུལ་བ་བསམ་གྱིས་མི་ཁྱབ་པ་ ཕུལཝ་མ་ཚད་ མཐོང་རྒྱ་ཆེ་བའི་ གླིང་བཞི་བྱ་རྒོད་རྫོང་གིས་གཙོས་པའི་ ཉམས་དགའ་བའི་ གླིང་བཞིའི་ལ་གནས་གེ་ར་ ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ལུ་ དད་པ་དང་མོས་གུས་ ཁོག་པའི་གདིང་ལས་ཡོད་པའི་ དད་པའི་རྟེན་བཟུམ་ཅིག་འབད་ ཕུལ་ནུག་གོ།', 'ལན་གྱི་དཔེ།

ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་མཆོག་ ལུང་བསྟན་དུས་ལུ་ བབས་ཏེ་ འབྲུག་པ་བཀའ་བརྒྱུད་ཀྱི་ གདན་ས་ འབྲུག་ར་ལུང་ལས་ ལྷོ་མོན་འབྲུག་ལུ་ ཕེབས་ཏེ་ སྔོ་སྨན་དང་ རྩ་ཆུ་ ཕུན་སུམ་ཚོགས་པའི་ ལ་ཡག་གླིང་བཞི་ལུ་ བྱོན་ནུག།

དེ་བསྒང་ གླིང་བཞི་གི་ ཕྱུགཔོ་ཅིག་གི་ འབྱིམོ་ལུ་ མགུ་ཏོ་སྦྲུལ་དང་ མཇུག་མ་བོང་ཀུ་ཡོད་པའི་ ལྟས་ངན་བོའུ་ཅུང་ཅིག་ འཚའ་སྟེ་ གཡུས་ཚན་ཚུ་ སེམས་ཁྲལ་ཆེ་ཏོག་ཏོ་ ལངས་ནུག། ཕ་ཇོ་གིས་ མཐུ་ནུས་ཀྱིས་ ལྟས་ངན་འདི་ བཏུལ་ཏེ་ བོའུ་ཅུང་ངོ་མ་ལུ་ གྱུར་ཏེ་ ཨའི་ཁར་ ཨོམ་འཐུང་བར་ སོང་ནུག།

དེ་ལུ་བརྟེན་ཏེ་ གླིང་བཞི་གི་ མི་ག་ར་ ཡིད་ཆེས་སྐྱེས་ཏེ་ གསེར་དངུལ་ ནོར་ལུག་ ན་བཟའ་ལ་སོགས་པའི་ འབུལ་བ་དང་ བྱ་རྒོད་རྫོང་ལ་སོགས་པའི་ གླིང་བཞིའི་ ལ་གནས་ཚུ་ཡང་ དད་པའི་ རྟེན་སྦེ་ ཕ་ཇོ་ལུ་ ཕུལ་ནུག།', null, '[{"point": "ཕ་ཇོ་འབྲུག་སྒོམ་ཞིག་པོ་ ལུང་བསྟན་ལྟར་ འབྲུག་ར་ལུང་ལས་ འབྲུག་ལུ་ ཕེབས་ཏེ་ ལ་ཡག་གླིང་བཞི་ལུ་ བྱོན་ནུག།", "marks": 3}, {"point": "ཕྱུགཔོ་གི་ འབྱིམོ་ལུ་ བོའུ་ཅུང་ ལྟས་ངན་ (སྦྲུལ་མགོ་བོང་མཇུག) འཚའ་སྟེ་ གཡུས་ཚན་ཚུ་ སེམས་ཁྲལ། ཕ་ཇོ་གིས་ མཐུ་ནུས་ཀྱིས་ བཏུལ་ཏེ་ བོའུ་ཅུང་ངོ་མ་ལུ་ གྱུར།", "marks": 4}, {"point": "མི་ཚུ་ ཡིད་ཆེས་སྐྱེས་ཏེ་ འབུལ་བ་དང་ གླིང་བཞིའི་ ལ་གནས་ (བྱ་རྒོད་རྫོང་ལ་སོགས་པ) ཕུལ། ཚིག་འབྲུ་ ༡༣༠ ནང་འཁོད་ རང་གི་ཚིག་ཐོག་ལུ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'pr-cis'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "The rich man''s name (ཕྱུགཔོ་རྗོད་རིལ་རི) could not be confirmed from the page image."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'P1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'P1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'P1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'P1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འོག་ལུ་བཀོད་ཡོད་པའི་དྲི་བ་ ཀ་ དང་ ཁ་ གཉིས་ཆ་རའི་ལན་བྲིས།
ཀ༽ སྐད་ཡིག་གི་དྲི་བ། འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)
༡- རྫོང་ཁ་འདི་ འབྲུག་གི་རྒྱལ་ཡོངས་སྐད་ཡིག་འབད་ སྤྱི་ལོའི་ག་ཅིའི་ནང་ལུ་ རྒྱལཔོ་ག་གིས་ ངོས་འཛིན་གནང་ནུག་གོ?
༢- འབྲུག་པའི་ཡི་གུ་ངོ་མ་འདི་ལུ་ མིང་མ་འདྲཝ་ ག་དེ་སྦེ་ར་ སླབ་སྲོལ་འདུག་གོ?
༣- ཁྱོད་ཆ་ཁྱབ་ཀྱིས་ ཁོ་གི་ནུམོ་ལུ་ སླབ་མ་ད། ཟེར་བའི་རྗོད་ཚིག་ནང་གི་ རྫོང་ཁ་མ་དགཔ་ཚུ་ ལེགས་བཅོས་འབད་དེ་བྲིས།
༤- ཉ་ཁག་ཅུང་སྐེད་པར་རྡོ་ཕོག་ཕོགཔ་བཟུམ། ཟེར་མི་དང་། གཟུགས་དར་ཤིང་བཟུམ། ཟེར་མི་གཉིས་ལས་ བསྟོད་པའི་ཚིག་ ག་འདི་ཨིན་ན་དང་། སྨད་པའི་ཚིག་ ག་འདི་ཨིན་ན་ དབྱེ་བ་ཕྱེས།
༥- སོ་སོ་རྒྱལ་ཁབ་ཀྱི་ལམ་སྲོལ་ཚུ་ རྒྱལ་ཁབ་ང་བཅས་རའི་ནང་ལུ་ དར་ཁྱབ་འགྱོ་དོ། ཟེར་བའི་རྗོད་ཚིག་ནང་གི་ འཛོལ་བ་ཚུ་ ལེགས་བཅོས་འབད་དེ་བྲིས།
ཁ༽ ཡི་གུའི་སྦྱོར་བ་གི་དྲི་བ། འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། (སྐུགས་ ༥x༡=༥)
༡- ཕམ་གྱིས་བསླབ་བྱ་དང་འཁྲིལ་ ལཱ་འབད་འདི་སྡོདཔ་ཨིན། ཟེར་བའི་རྗོད་ཚིག་ནང་ སྦྱོར་བ་མ་དགཔ་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ ལོག་བྲིས།
༢- ཡ་བཏགས་ཡོད་རུང་ ཡ་བཏགས་མེདཔ་བཟུམ་གྱི་ རྗོད་སྒྲ་འཐོན་མི་ ཚིག་གཉིས་བྲིས།
༣- ཧ་སག་ལོང་འབད་ ལཱ་རྩ་འགེངས་སྦེ་དགོ། ཟེར་བའི་རྗོད་ཚིག་ནང་ སྡེབ་དང་སྦྱོར་བ་མ་དགཔ་ཚུ་ བཅོ་ཁ་རྐྱབ་སྟེ་ ལོག་བྲིས།
༤- བརྐྱངས། བྲིས། ཟེར་བའི་ བྱ་ཚིག་གཉིས་ མ་འོངས་པའི་ཡིག་སྡེབ་ནང་ བསྒྱུར་ཏེ་བྲིས།
༥- སྔོན་འཇུག་ ད་ འཇུག་པའི་སྐབས་ མིང་གཞིའི་རྗོད་སྒྲ་ སྒྲ་ཞན་པ་ལས་ དྲག་པོ་ལུ་ སྒྱུར་འགྱོ་མི་ མིང་གཞིའི་ཡི་གུ་ ༢ ཐོ་བཀོད་འབད།', 'a) (ལན་གྱི་དཔེ - རྫོང་ཁ་སློབ་དཔོན་གྱིས་ བལྟ་དགོ)
༡༽ སྤྱི་ལོ་ ༡༩༧༡ ལུ་ མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་ཕྱུག་མཆོག་གིས་ ངོས་འཛིན་གནང་ནུག། (ཁུངས་ལ་ལུ་ ༡༩༦༡ ཟེར་ཡང་ བཀོད་ཡོད།)
༢༽ འབྲུག་ཡིག་ (ཡང་ན་ ལྷོ་ཡིག) ཟེར་ སླབ་སྲོལ་ཡོད། ཡིག་གཟུགས་ལུ་ ཚུགས་ཡིག་དང་ མགྱོགས་ཡིག་ (འཁྱུག་ཡིག) ཟེར་ ཡོད།
༣༽ ཁྱོད་ཆ་ཁྱབ་གིས་ ཁོ་གི་ སྲིངམོ་ལུ་ མ་སླབ། (ཉེ་ཚན་གྱི་ མིང་དང་ བྱེད་སྒྲ་ ངེས་གཏན་མེད། རྫོང་ཁ་སློབ་དཔོན་གྱིས་ བལྟ་དགོ)
༤༽ བསྟོད་པའི་ཚིག - གཟུགས་དར་ཤིང་བཟུམ། (རིང་དྲང་དྲང་) སྨད་པའི་ཚིག - ཉ་ཁག་ཅུང་སྐེད་པར་རྡོ་ཕོག་ཕོགཔ་བཟུམ། (ངེས་གཏན་མེད། སློབ་དཔོན་གྱིས་ བལྟ་དགོ)
༥༽ ཕྱི་རྒྱལ་གྱི་ ལམ་སྲོལ་ཚུ་ ང་བཅས་རའི་ རྒྱལ་ཁབ་ནང་ལུ་ དར་ཁྱབ་འགྱོ་དོ།

b)
༡༽ ཕམ་གྱི་ བསླབ་བྱ་དང་འཁྲིལ་ཏེ་ ལཱ་འབད་དེ་ སྡོདཔ་ཨིན།
༢༽ (དཔེ) ཕྱིཝ། ཁྱིམ། (ཡ་བཏགས་ཡོད་རུང་ རྗོད་སྒྲ་ ཡ་བཏགས་མེདཔ་བཟུམ་ འཐོན་མི - སློབ་དཔོན་གྱིས་ ངེས་གཏན་བཟོ་དགོ)
༣༽ ཧ་སང་ལོང་འབད་ ལཱ་རྩ་འགེངས་སྦེ་ འབད་དགོ། (ངེས་གཏན་མེད)
༤༽ བརྐྱངས → བརྐྱང་། བྲིས → བྲི།
༥༽ ང་ དང་ མ། (དཔེ - དངུལ། དམངས།)', null, '[{"point": "a) ༡ སྤྱི་ལོ་ ༡༩༧༡ མི་དབང་འབྲུག་རྒྱལ་གསུམ་པ། ༢ འབྲུག་ཡིག / ལྷོ་ཡིག (ཚུགས་ཡིག མགྱོགས་ཡིག) ༣ རྗོད་ཚིག་ ཀྲིག་ཀྲི། ༤ བསྟོད་ཚིག་དང་ སྨད་ཚིག་ ཕྱེ་ནི། ༥ རྗོད་ཚིག་ ཀྲིག་ཀྲི།", "marks": 5}, {"point": "b) ༡ ཕམ་གྱི་ བསླབ་བྱ་ ... འབད་དེ་ ༢ ཚིག་ ༢ ༣ རྗོད་ཚིག་ ཀྲིག་ཀྲི། ༤ བརྐྱང་། བྲི། ༥ ང་ མ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'language-and-spelling'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "Grammar answers need a Dzongkha teacher''s confirmation, especially (a) ༡ (some sources say 1961), ༢, ༣, ༤ and (b) ༢, ༣ and ༥."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'G1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'G1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 4.0, 1 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 2.5, 2 from me_q where key = 'G1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 3.5, 3 from me_q where key = 'G1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ཁུངས་དོན་འདྲ་མིན་ སྣ་ཚོགས་ཀྱི་ཐོག་ལས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་བཤདཔ་ཨིན། ཨིན་རུང་ འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག །ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་དང་། རྫ་དཔལ་སྤྲུལ་རིན་པོ་ཆེ་ འཇིགས་མེད་ཆོས་ཀྱི་དབང་པོ་གིས། རྒྱུ་འབྲས་རྣམ་གྲངས་ཤེས་ཀྱང་ཡིད་ཆེས་ཞན། །དམ་ཆོས་ཐོས་པ་མང་ཡང་ཉམས་ལེན་མེད། །ཟེར་གསུངས་དོ་བཟུམ་ བསམ་རྒྱ་ཆུང་བའི་མི་ལ་ལུ་ཅིག་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ རྩ་ལས་ཁས་ལེན་འབད་མི་བཏུབ་པས།

དེ་འབདཝ་ད་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེརཝ་ལ་སོགས་པ་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ ལུང་དང་རིག་པ་ ལེ་ཤ་གསུངས་ཏེ་ཡོདཔ་ལས་ སངས་རྒྱས་ཀྱི་གསུང་འདི་ མ་བདེན་པའི་དཔེ་ རྩ་ལས་མི་སྲིད། དེ་ཡང་ག་ཁྱབ་ཟེར་བ་ཅིན་ སངས་རྒྱས་ཁོ་ར་གིས་ར། རྒྱུ་འབྲས་བསླུ་བ་མེད་པ་འདི། །ཐམས་ཅད་མཁྱེན་པའི་ཁྱད་ཆོས་ཨིན། ཟེར་གསུངས་ཏེ་ཡོདཔ་ཨིན།

ཚེ་སྔ་ཕྱི་ཡོད་པའི་ལོ་རྒྱུས། ཁ་རག་སྒོམ་ཆུང་གིས་ཡང་། སང་དང་འཇིག་རྟེན་ཕྱི་མ་གཉིས། །སྔོན་དུ་གང་འོང་གཏོལ་མེད་དེ། །སང་གི་ཚེ་ལ་མ་འབད་པར། །ཕྱི་མའི་དོན་ལ་འབད་པར་རིགས།། ཟེར་གསུངས་ཏེ་ཡོདཔ་དང་། ཆོས་ནང་ལས། བསད་པ་ཚེ་ཐུང་། བརྡུངས་པ་ནད་མང་། བརྐུ་བ་ནོར་དབུལ། ཟེར་གསུངས་དོ་བཟུམ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོད་མི་འདི་ ལུང་དང་རིག་པ་ག་ཅི་གི་ཐད་ལས་འབད་རུང་ བདེན་ར་བདེན་ཟེར་ཞུ་ནི་ཨིན།

འཇིག་རྟེན་ནང་ལུ་ མིའི་ལུས་རྟེན་ཅིག་འབད་རུང་ ཚེ་དང་ བསོད་ནམས་ དབུལ་ཕྱུག་ མཐོ་དམན་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ རྒྱུ་ཚེ་སྔ་མའི་ དགེ་སྡིག་གི་འབྲས་བུ་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིནམ་ག་གིས་ཡང་ མ་ཤེསཔ་མེད། ས་སྐྱ་པཎ་ཆེན་ཀུན་དགའ་རྒྱལ་མཚན་གྱིས། རིག་པ་ནངས་པར་འཆི་ཡང་བསླབ། །ཚེ་འདིར་མཁས་པར་མ་གྱུར་ཀྱང་། །སྐྱེ་བ་ཕྱི་མར་བཅོལ་བ་ཡི། །ནོར་ལ་རང་ཉིད་ལེན་དང་འདྲ། །ཟེར་གསུངས་དོ་བཟུམ། ད་ལྟོ་ང་བཅས་ར་གིས་ མངོན་སུམ་དུ་ བལྟ་ས་ མཐོང་ས་ལུ་ཡང་ གཞུང་ལས་མཐུན་རྐྱེན་གནང་མི་དང་ སློབ་དཔོན་གྱི་སློབ་སྟོན་ རང་སོའི་བརྩོན་འགྲུས་ཚུ་ ཅོག་འཐད་རུང་ སློབ་ཕྲུག་ཚུ་གི་ཤེས་ཚད་དང་རིག་པ་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ སྔོན་སྦྱང་གི་འཕྲོ་ཡོད་མེད་ཀྱི་ ཁྱད་པར་ཨིན་མི་འདི་གིས་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ རྟགས་མཚན་སྟོནམ་ཨིན།

དེ་བཟུམ་ ཧེ་མར་ སངས་རྒྱས་ཀྱི་སློབ་མ་ འཕགས་པ་ཀ་ཏྱ་ན་ གཡུས་ཅིག་ནང་ བསོད་སྙོམས་ལུ་འབྱོནམ་ད་ ཨམ་སྲུ་ཅིག་གིས་ ཨ་ལོ་ཅིག་ཕང་མར་བཏབ། ཉ་ཤའི་ཚོདམ་ཅིག་བཟའ། རོ་ཁྱི་ཅིག་གིས་ ཉ་གི་རུ་ཏོ་ བཟའ་བར་འོངམ་ད་ རོ་ཁྱི་འདི་ དྲང་སར་གཟིགས་ནུག། དེ་ལུ་ ཁོ་གིས་མངོན་ཤེས་ཀྱིས་གཟིགསཔ་ད་ ཚེ་ཧེ་མར་ ཉ་འདི་ མོ་རའི་ཨ་པ་དང་། རོ་ཁྱི་འདི་ཨའི། ཨ་ལོ་འདི་ དགྲ་བྱང་འཕད་ཨིནམ་མཁྱེན་ཏེ་ ཕ་ཤ་ཟ་ཞིང་མ་ལ་བརྡེག །གསོད་པའི་དགྲ་བོ་པང་དུ་ལེན། །ཆུང་མས་ཁྱོ་ཡི་རུས་པ་འཆའ། །འཁོར་བའི་ཆོས་ལ་གད་མོ་བྲོ། །ཟེར་གསུངས་ཡོད་མི་དེ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ བློ་ཨིན།

དེ་མ་ཚད་ ད་ལྟོ་ང་བཅས་ར་གིས་ མིག་གིས་མཐོང་ ལག་པ་གིས་ཟུན་སར་ མི་ཤི་ཞིནམ་ལས་དངོས་སུ་ སྐྱེ་བ་ལེན་ཏེ་ རྒྱུ་ནོར་དང་ས་གཞིས་ ཕམ་བུ་གཞིས་ཚུ་གི་སྐོར་ལས་ ཁ་གསལ་འབད་སླབ་སྟེ་ སྐྱེ་བ་བཤད་མི་དང་། བླམ་ཚུ་གཤགས་ཏེ་ སྐུ་སྐྱེ་འཁྲུངས་ནི་ཡོད་མི་ཚུ་ ཆ་མཉམ་ མཐོང་ཐོས་སུ་ཡོདཔ་ལས་ ཆོས་དང་འཇིག་རྟེན་ ལུང་དང་རིག་པ་ ག་ཅི་གི་ཐད་ལས་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པར་འགྲུབ་ཨིན།

ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ བཤད་མི་འདི་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཀྱི་དགོངས་པ་ ཆོས་ལུགས་གཞན་དང་ མ་འདྲ་བའི་ཁྱད་ཆོས་ མཐུན་མོང་མ་ཡིན་པ་ཅིག་ཨིན་མི་འདི་ སྔོན་འབྱོན་རྒྱལ་བ་གོང་མ་ འཛམ་གླིང་མཛེས་པའི་རྒྱན་དྲུག་ མཆོག་གཉིས་ལ་སོགས་པའི་ སྐྱེས་བུ་དམ་པ་ ག་ར་གིས་ བརྟགས་ཤིང་དཔྱད་དེ་ བདེན་པར་གྲུབ་སྟེ་ཡོདཔ་ཨིན་ནོ།།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༡- ཡིག་རྒྱུགས་འདི་ནང་ དཔེ་གཏམ་ཅིག་བཀོད་ཡོད་མི་འདི་ གནད་དོན་ག་ཅི་ བསྒྲུབ་ནིའི་དོན་ལུ་ བཀོད་ཡོད་ག་ བྲི་དགོཔ་དང་། ཁྱོད་རའི་ཁ་ཐུག་ལས་ཡང་ དཔེ་གཏམ་འདི་བཙུགས་ཏེ་ བརྗོད་པ་ཅིག་བྲིས།', '༡. དཔེ་གཏམ་ ''མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག'' འདི་ མི་རེ་རེའི་ བསམ་འཆར་ མི་འདྲཝ་ཨིནམ་ལས་ བསམ་རྒྱ་ཆུང་བའི་ མི་ལ་ལུ་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འདི་ ཁས་མི་ལེན་ཟེར་ སྟོན་ནིའི་དོན་ལུ་ བཀོད་དེ་ཡོད། ༢. རྗོད་ཚིག - ཞལ་འཛོམས་ནང་ ག་གིས་ཡང་ བསམ་འཆར་ མ་འདྲཝ་སྦེ་ བཀོད་ཅི། མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག ཟེར་ ཨིནམ་ཨིན།', null, '[{"point": "དཔེ་གཏམ་ - མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག - མི་རེ་རེའི་ བསམ་འཆར་ མི་འདྲཝ་ལས་ ལ་ལུ་གིས་ ཚེ་སྔ་ཕྱི་ ཁས་མི་ལེན་ཟེར་ བསྒྲུབ་ནི། (༡.༥) རང་གི་ཚིག་ཐོག་ལུ་ དཔེ་གཏམ་ བཙུགས་པའི་ རྗོད་ཚིག (༡.༥)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2019b2-c1', 1, null, null, null, null)
  returning id
)
insert into me_q select 'C1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ཁུངས་དོན་འདྲ་མིན་ སྣ་ཚོགས་ཀྱི་ཐོག་ལས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་བཤདཔ་ཨིན། ཨིན་རུང་ འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག །ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་དང་། རྫ་དཔལ་སྤྲུལ་རིན་པོ་ཆེ་ འཇིགས་མེད་ཆོས་ཀྱི་དབང་པོ་གིས། རྒྱུ་འབྲས་རྣམ་གྲངས་ཤེས་ཀྱང་ཡིད་ཆེས་ཞན། །དམ་ཆོས་ཐོས་པ་མང་ཡང་ཉམས་ལེན་མེད། །ཟེར་གསུངས་དོ་བཟུམ་ བསམ་རྒྱ་ཆུང་བའི་མི་ལ་ལུ་ཅིག་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ རྩ་ལས་ཁས་ལེན་འབད་མི་བཏུབ་པས།

དེ་འབདཝ་ད་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེརཝ་ལ་སོགས་པ་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ ལུང་དང་རིག་པ་ ལེ་ཤ་གསུངས་ཏེ་ཡོདཔ་ལས་ སངས་རྒྱས་ཀྱི་གསུང་འདི་ མ་བདེན་པའི་དཔེ་ རྩ་ལས་མི་སྲིད། དེ་ཡང་ག་ཁྱབ་ཟེར་བ་ཅིན་ སངས་རྒྱས་ཁོ་ར་གིས་ར། རྒྱུ་འབྲས་བསླུ་བ་མེད་པ་འདི། །ཐམས་ཅད་མཁྱེན་པའི་ཁྱད་ཆོས་ཨིན། ཟེར་གསུངས་ཏེ་ཡོདཔ་ཨིན།

ཚེ་སྔ་ཕྱི་ཡོད་པའི་ལོ་རྒྱུས། ཁ་རག་སྒོམ་ཆུང་གིས་ཡང་། སང་དང་འཇིག་རྟེན་ཕྱི་མ་གཉིས། །སྔོན་དུ་གང་འོང་གཏོལ་མེད་དེ། །སང་གི་ཚེ་ལ་མ་འབད་པར། །ཕྱི་མའི་དོན་ལ་འབད་པར་རིགས།། ཟེར་གསུངས་ཏེ་ཡོདཔ་དང་། ཆོས་ནང་ལས། བསད་པ་ཚེ་ཐུང་། བརྡུངས་པ་ནད་མང་། བརྐུ་བ་ནོར་དབུལ། ཟེར་གསུངས་དོ་བཟུམ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོད་མི་འདི་ ལུང་དང་རིག་པ་ག་ཅི་གི་ཐད་ལས་འབད་རུང་ བདེན་ར་བདེན་ཟེར་ཞུ་ནི་ཨིན།

འཇིག་རྟེན་ནང་ལུ་ མིའི་ལུས་རྟེན་ཅིག་འབད་རུང་ ཚེ་དང་ བསོད་ནམས་ དབུལ་ཕྱུག་ མཐོ་དམན་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ རྒྱུ་ཚེ་སྔ་མའི་ དགེ་སྡིག་གི་འབྲས་བུ་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིནམ་ག་གིས་ཡང་ མ་ཤེསཔ་མེད། ས་སྐྱ་པཎ་ཆེན་ཀུན་དགའ་རྒྱལ་མཚན་གྱིས། རིག་པ་ནངས་པར་འཆི་ཡང་བསླབ། །ཚེ་འདིར་མཁས་པར་མ་གྱུར་ཀྱང་། །སྐྱེ་བ་ཕྱི་མར་བཅོལ་བ་ཡི། །ནོར་ལ་རང་ཉིད་ལེན་དང་འདྲ། །ཟེར་གསུངས་དོ་བཟུམ། ད་ལྟོ་ང་བཅས་ར་གིས་ མངོན་སུམ་དུ་ བལྟ་ས་ མཐོང་ས་ལུ་ཡང་ གཞུང་ལས་མཐུན་རྐྱེན་གནང་མི་དང་ སློབ་དཔོན་གྱི་སློབ་སྟོན་ རང་སོའི་བརྩོན་འགྲུས་ཚུ་ ཅོག་འཐད་རུང་ སློབ་ཕྲུག་ཚུ་གི་ཤེས་ཚད་དང་རིག་པ་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ སྔོན་སྦྱང་གི་འཕྲོ་ཡོད་མེད་ཀྱི་ ཁྱད་པར་ཨིན་མི་འདི་གིས་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ རྟགས་མཚན་སྟོནམ་ཨིན།

དེ་བཟུམ་ ཧེ་མར་ སངས་རྒྱས་ཀྱི་སློབ་མ་ འཕགས་པ་ཀ་ཏྱ་ན་ གཡུས་ཅིག་ནང་ བསོད་སྙོམས་ལུ་འབྱོནམ་ད་ ཨམ་སྲུ་ཅིག་གིས་ ཨ་ལོ་ཅིག་ཕང་མར་བཏབ། ཉ་ཤའི་ཚོདམ་ཅིག་བཟའ། རོ་ཁྱི་ཅིག་གིས་ ཉ་གི་རུ་ཏོ་ བཟའ་བར་འོངམ་ད་ རོ་ཁྱི་འདི་ དྲང་སར་གཟིགས་ནུག། དེ་ལུ་ ཁོ་གིས་མངོན་ཤེས་ཀྱིས་གཟིགསཔ་ད་ ཚེ་ཧེ་མར་ ཉ་འདི་ མོ་རའི་ཨ་པ་དང་། རོ་ཁྱི་འདི་ཨའི། ཨ་ལོ་འདི་ དགྲ་བྱང་འཕད་ཨིནམ་མཁྱེན་ཏེ་ ཕ་ཤ་ཟ་ཞིང་མ་ལ་བརྡེག །གསོད་པའི་དགྲ་བོ་པང་དུ་ལེན། །ཆུང་མས་ཁྱོ་ཡི་རུས་པ་འཆའ། །འཁོར་བའི་ཆོས་ལ་གད་མོ་བྲོ། །ཟེར་གསུངས་ཡོད་མི་དེ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ བློ་ཨིན།

དེ་མ་ཚད་ ད་ལྟོ་ང་བཅས་ར་གིས་ མིག་གིས་མཐོང་ ལག་པ་གིས་ཟུན་སར་ མི་ཤི་ཞིནམ་ལས་དངོས་སུ་ སྐྱེ་བ་ལེན་ཏེ་ རྒྱུ་ནོར་དང་ས་གཞིས་ ཕམ་བུ་གཞིས་ཚུ་གི་སྐོར་ལས་ ཁ་གསལ་འབད་སླབ་སྟེ་ སྐྱེ་བ་བཤད་མི་དང་། བླམ་ཚུ་གཤགས་ཏེ་ སྐུ་སྐྱེ་འཁྲུངས་ནི་ཡོད་མི་ཚུ་ ཆ་མཉམ་ མཐོང་ཐོས་སུ་ཡོདཔ་ལས་ ཆོས་དང་འཇིག་རྟེན་ ལུང་དང་རིག་པ་ ག་ཅི་གི་ཐད་ལས་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པར་འགྲུབ་ཨིན།

ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ བཤད་མི་འདི་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཀྱི་དགོངས་པ་ ཆོས་ལུགས་གཞན་དང་ མ་འདྲ་བའི་ཁྱད་ཆོས་ མཐུན་མོང་མ་ཡིན་པ་ཅིག་ཨིན་མི་འདི་ སྔོན་འབྱོན་རྒྱལ་བ་གོང་མ་ འཛམ་གླིང་མཛེས་པའི་རྒྱན་དྲུག་ མཆོག་གཉིས་ལ་སོགས་པའི་ སྐྱེས་བུ་དམ་པ་ ག་ར་གིས་ བརྟགས་ཤིང་དཔྱད་དེ་ བདེན་པར་གྲུབ་སྟེ་ཡོདཔ་ཨིན་ནོ།།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༢- འོག་ལུ་ མིང་ཚིག་གསུམ་ བཀོད་ཡོད་མི་གི་ རྗོད་ཚིག་བཟོ། ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག། ཀ- མཐུན་མོང་། ཁ- སྔོན་སྦྱང་། ག- བསླུ་བ།', 'ཀ༽ ཁྲིམས་དང་ ལམ་སྲོལ་འདི་ རྒྱལ་ཁབ་ཀྱི་ མི་ག་རའི་ མཐུན་མོང་གི་ རྒྱུ་དངོས་ཨིན། ཁ༽ ཁོ་ སྔོན་སྦྱང་ ཡོདཔ་ལས་ ཆོས་རྒྱུགས་ནང་ སླ་བསླ་སྦེ་ ཐོན་ཅི། ག༽ མི་ལུ་ བསླུ་བ་ འབད་ནི་འདི་ ལཱ་ངན་ཨིན།', null, '[{"point": "མཐུན་མོང་། སྔོན་སྦྱང་། བསླུ་བ། - ཚིག་རེ་ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་མེན་པ) ༡ རེ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2019b2-c1', 2, null, null, null, null)
  returning id
)
insert into me_q select 'C1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ཁུངས་དོན་འདྲ་མིན་ སྣ་ཚོགས་ཀྱི་ཐོག་ལས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་བཤདཔ་ཨིན། ཨིན་རུང་ འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག །ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་དང་། རྫ་དཔལ་སྤྲུལ་རིན་པོ་ཆེ་ འཇིགས་མེད་ཆོས་ཀྱི་དབང་པོ་གིས། རྒྱུ་འབྲས་རྣམ་གྲངས་ཤེས་ཀྱང་ཡིད་ཆེས་ཞན། །དམ་ཆོས་ཐོས་པ་མང་ཡང་ཉམས་ལེན་མེད། །ཟེར་གསུངས་དོ་བཟུམ་ བསམ་རྒྱ་ཆུང་བའི་མི་ལ་ལུ་ཅིག་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ རྩ་ལས་ཁས་ལེན་འབད་མི་བཏུབ་པས།

དེ་འབདཝ་ད་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེརཝ་ལ་སོགས་པ་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ ལུང་དང་རིག་པ་ ལེ་ཤ་གསུངས་ཏེ་ཡོདཔ་ལས་ སངས་རྒྱས་ཀྱི་གསུང་འདི་ མ་བདེན་པའི་དཔེ་ རྩ་ལས་མི་སྲིད། དེ་ཡང་ག་ཁྱབ་ཟེར་བ་ཅིན་ སངས་རྒྱས་ཁོ་ར་གིས་ར། རྒྱུ་འབྲས་བསླུ་བ་མེད་པ་འདི། །ཐམས་ཅད་མཁྱེན་པའི་ཁྱད་ཆོས་ཨིན། ཟེར་གསུངས་ཏེ་ཡོདཔ་ཨིན།

ཚེ་སྔ་ཕྱི་ཡོད་པའི་ལོ་རྒྱུས། ཁ་རག་སྒོམ་ཆུང་གིས་ཡང་། སང་དང་འཇིག་རྟེན་ཕྱི་མ་གཉིས། །སྔོན་དུ་གང་འོང་གཏོལ་མེད་དེ། །སང་གི་ཚེ་ལ་མ་འབད་པར། །ཕྱི་མའི་དོན་ལ་འབད་པར་རིགས།། ཟེར་གསུངས་ཏེ་ཡོདཔ་དང་། ཆོས་ནང་ལས། བསད་པ་ཚེ་ཐུང་། བརྡུངས་པ་ནད་མང་། བརྐུ་བ་ནོར་དབུལ། ཟེར་གསུངས་དོ་བཟུམ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོད་མི་འདི་ ལུང་དང་རིག་པ་ག་ཅི་གི་ཐད་ལས་འབད་རུང་ བདེན་ར་བདེན་ཟེར་ཞུ་ནི་ཨིན།

འཇིག་རྟེན་ནང་ལུ་ མིའི་ལུས་རྟེན་ཅིག་འབད་རུང་ ཚེ་དང་ བསོད་ནམས་ དབུལ་ཕྱུག་ མཐོ་དམན་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ རྒྱུ་ཚེ་སྔ་མའི་ དགེ་སྡིག་གི་འབྲས་བུ་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིནམ་ག་གིས་ཡང་ མ་ཤེསཔ་མེད། ས་སྐྱ་པཎ་ཆེན་ཀུན་དགའ་རྒྱལ་མཚན་གྱིས། རིག་པ་ནངས་པར་འཆི་ཡང་བསླབ། །ཚེ་འདིར་མཁས་པར་མ་གྱུར་ཀྱང་། །སྐྱེ་བ་ཕྱི་མར་བཅོལ་བ་ཡི། །ནོར་ལ་རང་ཉིད་ལེན་དང་འདྲ། །ཟེར་གསུངས་དོ་བཟུམ། ད་ལྟོ་ང་བཅས་ར་གིས་ མངོན་སུམ་དུ་ བལྟ་ས་ མཐོང་ས་ལུ་ཡང་ གཞུང་ལས་མཐུན་རྐྱེན་གནང་མི་དང་ སློབ་དཔོན་གྱི་སློབ་སྟོན་ རང་སོའི་བརྩོན་འགྲུས་ཚུ་ ཅོག་འཐད་རུང་ སློབ་ཕྲུག་ཚུ་གི་ཤེས་ཚད་དང་རིག་པ་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ སྔོན་སྦྱང་གི་འཕྲོ་ཡོད་མེད་ཀྱི་ ཁྱད་པར་ཨིན་མི་འདི་གིས་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ རྟགས་མཚན་སྟོནམ་ཨིན།

དེ་བཟུམ་ ཧེ་མར་ སངས་རྒྱས་ཀྱི་སློབ་མ་ འཕགས་པ་ཀ་ཏྱ་ན་ གཡུས་ཅིག་ནང་ བསོད་སྙོམས་ལུ་འབྱོནམ་ད་ ཨམ་སྲུ་ཅིག་གིས་ ཨ་ལོ་ཅིག་ཕང་མར་བཏབ། ཉ་ཤའི་ཚོདམ་ཅིག་བཟའ། རོ་ཁྱི་ཅིག་གིས་ ཉ་གི་རུ་ཏོ་ བཟའ་བར་འོངམ་ད་ རོ་ཁྱི་འདི་ དྲང་སར་གཟིགས་ནུག། དེ་ལུ་ ཁོ་གིས་མངོན་ཤེས་ཀྱིས་གཟིགསཔ་ད་ ཚེ་ཧེ་མར་ ཉ་འདི་ མོ་རའི་ཨ་པ་དང་། རོ་ཁྱི་འདི་ཨའི། ཨ་ལོ་འདི་ དགྲ་བྱང་འཕད་ཨིནམ་མཁྱེན་ཏེ་ ཕ་ཤ་ཟ་ཞིང་མ་ལ་བརྡེག །གསོད་པའི་དགྲ་བོ་པང་དུ་ལེན། །ཆུང་མས་ཁྱོ་ཡི་རུས་པ་འཆའ། །འཁོར་བའི་ཆོས་ལ་གད་མོ་བྲོ། །ཟེར་གསུངས་ཡོད་མི་དེ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ བློ་ཨིན།

དེ་མ་ཚད་ ད་ལྟོ་ང་བཅས་ར་གིས་ མིག་གིས་མཐོང་ ལག་པ་གིས་ཟུན་སར་ མི་ཤི་ཞིནམ་ལས་དངོས་སུ་ སྐྱེ་བ་ལེན་ཏེ་ རྒྱུ་ནོར་དང་ས་གཞིས་ ཕམ་བུ་གཞིས་ཚུ་གི་སྐོར་ལས་ ཁ་གསལ་འབད་སླབ་སྟེ་ སྐྱེ་བ་བཤད་མི་དང་། བླམ་ཚུ་གཤགས་ཏེ་ སྐུ་སྐྱེ་འཁྲུངས་ནི་ཡོད་མི་ཚུ་ ཆ་མཉམ་ མཐོང་ཐོས་སུ་ཡོདཔ་ལས་ ཆོས་དང་འཇིག་རྟེན་ ལུང་དང་རིག་པ་ ག་ཅི་གི་ཐད་ལས་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པར་འགྲུབ་ཨིན།

ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ བཤད་མི་འདི་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཀྱི་དགོངས་པ་ ཆོས་ལུགས་གཞན་དང་ མ་འདྲ་བའི་ཁྱད་ཆོས་ མཐུན་མོང་མ་ཡིན་པ་ཅིག་ཨིན་མི་འདི་ སྔོན་འབྱོན་རྒྱལ་བ་གོང་མ་ འཛམ་གླིང་མཛེས་པའི་རྒྱན་དྲུག་ མཆོག་གཉིས་ལ་སོགས་པའི་ སྐྱེས་བུ་དམ་པ་ ག་ར་གིས་ བརྟགས་ཤིང་དཔྱད་དེ་ བདེན་པར་གྲུབ་སྟེ་ཡོདཔ་ཨིན་ནོ།།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༣- སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེར་བའི་ ཚིག་རྐང་གཉིས་ཀྱི་ བཤད་པ་རྐྱབ་ཞིནམ་ལས་ འདི་ ག་གིས་གསུངས་པའི་ལུང་ཨིན་ན་ ཁ་གསལ་བྲིས།', 'བཤད་པ - ཚེ་སྔ་མ་ལུ་ ག་ཅི་བསགས་ཡི་ག་ ཤེས་ནི་ཨིན་པ་ཅིན་ ད་ལྟའི་ ལུས་རྟེན་ (བདེ་སྡུག) ལུ་ བལྟ། ཚེ་ཕྱི་མ་ ག་ཏེ་སྐྱེ་ནི་ཨིན་ན་ ད་ལྟ་ ང་བཅས་ཀྱིས་ བསགས་མི་ ལས་ (དགེ་སྡིག) ལུ་ རག་ལསཔ་ཨིན། ལུང་འདི་ སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ གསུངས་མི་ཨིན།', null, '[{"point": "བཤད་པ་ - ཚེ་སྔ་མ་ལུ་ ག་ཅི་འབད་ཡི་ག་ ད་ལྟའི་ ལུས་ལུ་བལྟ། ཚེ་ཕྱི་མ་ ག་ཏེ་སྐྱེ་ནི་ཨིན་ན་ ད་ལྟའི་ ལས་ལུ་ རག་ལས། (༢) གསུངས་མི་ - སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ། (༡)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2019b2-c1', 3, null, null, null, null)
  returning id
)
insert into me_q select 'C1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ཁུངས་དོན་འདྲ་མིན་ སྣ་ཚོགས་ཀྱི་ཐོག་ལས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་བཤདཔ་ཨིན། ཨིན་རུང་ འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག །ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་དང་། རྫ་དཔལ་སྤྲུལ་རིན་པོ་ཆེ་ འཇིགས་མེད་ཆོས་ཀྱི་དབང་པོ་གིས། རྒྱུ་འབྲས་རྣམ་གྲངས་ཤེས་ཀྱང་ཡིད་ཆེས་ཞན། །དམ་ཆོས་ཐོས་པ་མང་ཡང་ཉམས་ལེན་མེད། །ཟེར་གསུངས་དོ་བཟུམ་ བསམ་རྒྱ་ཆུང་བའི་མི་ལ་ལུ་ཅིག་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ རྩ་ལས་ཁས་ལེན་འབད་མི་བཏུབ་པས།

དེ་འབདཝ་ད་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེརཝ་ལ་སོགས་པ་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ ལུང་དང་རིག་པ་ ལེ་ཤ་གསུངས་ཏེ་ཡོདཔ་ལས་ སངས་རྒྱས་ཀྱི་གསུང་འདི་ མ་བདེན་པའི་དཔེ་ རྩ་ལས་མི་སྲིད། དེ་ཡང་ག་ཁྱབ་ཟེར་བ་ཅིན་ སངས་རྒྱས་ཁོ་ར་གིས་ར། རྒྱུ་འབྲས་བསླུ་བ་མེད་པ་འདི། །ཐམས་ཅད་མཁྱེན་པའི་ཁྱད་ཆོས་ཨིན། ཟེར་གསུངས་ཏེ་ཡོདཔ་ཨིན།

ཚེ་སྔ་ཕྱི་ཡོད་པའི་ལོ་རྒྱུས། ཁ་རག་སྒོམ་ཆུང་གིས་ཡང་། སང་དང་འཇིག་རྟེན་ཕྱི་མ་གཉིས། །སྔོན་དུ་གང་འོང་གཏོལ་མེད་དེ། །སང་གི་ཚེ་ལ་མ་འབད་པར། །ཕྱི་མའི་དོན་ལ་འབད་པར་རིགས།། ཟེར་གསུངས་ཏེ་ཡོདཔ་དང་། ཆོས་ནང་ལས། བསད་པ་ཚེ་ཐུང་། བརྡུངས་པ་ནད་མང་། བརྐུ་བ་ནོར་དབུལ། ཟེར་གསུངས་དོ་བཟུམ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོད་མི་འདི་ ལུང་དང་རིག་པ་ག་ཅི་གི་ཐད་ལས་འབད་རུང་ བདེན་ར་བདེན་ཟེར་ཞུ་ནི་ཨིན།

འཇིག་རྟེན་ནང་ལུ་ མིའི་ལུས་རྟེན་ཅིག་འབད་རུང་ ཚེ་དང་ བསོད་ནམས་ དབུལ་ཕྱུག་ མཐོ་དམན་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ རྒྱུ་ཚེ་སྔ་མའི་ དགེ་སྡིག་གི་འབྲས་བུ་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིནམ་ག་གིས་ཡང་ མ་ཤེསཔ་མེད། ས་སྐྱ་པཎ་ཆེན་ཀུན་དགའ་རྒྱལ་མཚན་གྱིས། རིག་པ་ནངས་པར་འཆི་ཡང་བསླབ། །ཚེ་འདིར་མཁས་པར་མ་གྱུར་ཀྱང་། །སྐྱེ་བ་ཕྱི་མར་བཅོལ་བ་ཡི། །ནོར་ལ་རང་ཉིད་ལེན་དང་འདྲ། །ཟེར་གསུངས་དོ་བཟུམ། ད་ལྟོ་ང་བཅས་ར་གིས་ མངོན་སུམ་དུ་ བལྟ་ས་ མཐོང་ས་ལུ་ཡང་ གཞུང་ལས་མཐུན་རྐྱེན་གནང་མི་དང་ སློབ་དཔོན་གྱི་སློབ་སྟོན་ རང་སོའི་བརྩོན་འགྲུས་ཚུ་ ཅོག་འཐད་རུང་ སློབ་ཕྲུག་ཚུ་གི་ཤེས་ཚད་དང་རིག་པ་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ སྔོན་སྦྱང་གི་འཕྲོ་ཡོད་མེད་ཀྱི་ ཁྱད་པར་ཨིན་མི་འདི་གིས་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ རྟགས་མཚན་སྟོནམ་ཨིན།

དེ་བཟུམ་ ཧེ་མར་ སངས་རྒྱས་ཀྱི་སློབ་མ་ འཕགས་པ་ཀ་ཏྱ་ན་ གཡུས་ཅིག་ནང་ བསོད་སྙོམས་ལུ་འབྱོནམ་ད་ ཨམ་སྲུ་ཅིག་གིས་ ཨ་ལོ་ཅིག་ཕང་མར་བཏབ། ཉ་ཤའི་ཚོདམ་ཅིག་བཟའ། རོ་ཁྱི་ཅིག་གིས་ ཉ་གི་རུ་ཏོ་ བཟའ་བར་འོངམ་ད་ རོ་ཁྱི་འདི་ དྲང་སར་གཟིགས་ནུག། དེ་ལུ་ ཁོ་གིས་མངོན་ཤེས་ཀྱིས་གཟིགསཔ་ད་ ཚེ་ཧེ་མར་ ཉ་འདི་ མོ་རའི་ཨ་པ་དང་། རོ་ཁྱི་འདི་ཨའི། ཨ་ལོ་འདི་ དགྲ་བྱང་འཕད་ཨིནམ་མཁྱེན་ཏེ་ ཕ་ཤ་ཟ་ཞིང་མ་ལ་བརྡེག །གསོད་པའི་དགྲ་བོ་པང་དུ་ལེན། །ཆུང་མས་ཁྱོ་ཡི་རུས་པ་འཆའ། །འཁོར་བའི་ཆོས་ལ་གད་མོ་བྲོ། །ཟེར་གསུངས་ཡོད་མི་དེ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ བློ་ཨིན།

དེ་མ་ཚད་ ད་ལྟོ་ང་བཅས་ར་གིས་ མིག་གིས་མཐོང་ ལག་པ་གིས་ཟུན་སར་ མི་ཤི་ཞིནམ་ལས་དངོས་སུ་ སྐྱེ་བ་ལེན་ཏེ་ རྒྱུ་ནོར་དང་ས་གཞིས་ ཕམ་བུ་གཞིས་ཚུ་གི་སྐོར་ལས་ ཁ་གསལ་འབད་སླབ་སྟེ་ སྐྱེ་བ་བཤད་མི་དང་། བླམ་ཚུ་གཤགས་ཏེ་ སྐུ་སྐྱེ་འཁྲུངས་ནི་ཡོད་མི་ཚུ་ ཆ་མཉམ་ མཐོང་ཐོས་སུ་ཡོདཔ་ལས་ ཆོས་དང་འཇིག་རྟེན་ ལུང་དང་རིག་པ་ ག་ཅི་གི་ཐད་ལས་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པར་འགྲུབ་ཨིན།

ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ བཤད་མི་འདི་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཀྱི་དགོངས་པ་ ཆོས་ལུགས་གཞན་དང་ མ་འདྲ་བའི་ཁྱད་ཆོས་ མཐུན་མོང་མ་ཡིན་པ་ཅིག་ཨིན་མི་འདི་ སྔོན་འབྱོན་རྒྱལ་བ་གོང་མ་ འཛམ་གླིང་མཛེས་པའི་རྒྱན་དྲུག་ མཆོག་གཉིས་ལ་སོགས་པའི་ སྐྱེས་བུ་དམ་པ་ ག་ར་གིས་ བརྟགས་ཤིང་དཔྱད་དེ་ བདེན་པར་གྲུབ་སྟེ་ཡོདཔ་ཨིན་ནོ།།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༤- འོག་གི་མིང་ཚིག་ཚུ་གི་ དོན་དག་བྲིས། ཀ- མི་གཅིག། ཁ- མཐོ་དམན། ག- དབུལ་ཕྱུག།', 'ཀ༽ མི་གཅིག - མི་འདྲཝ་/ ཕྱེ་བ། ཁ༽ མཐོ་དམན - མི་ཚུ་གི་ གོ་གནས་ མཐོ་བ་དང་ དམའ་བ། ག༽ དབུལ་ཕྱུག - དབུལཔོ་དང་ ཕྱུགཔོ།', null, '[{"point": "མི་གཅིག - མི་འདྲཝ། མཐོ་དམན - གོ་གནས་ མཐོ་བ་དང་ དམའ་བ། དབུལ་ཕྱུག - དབུལཔོ་དང་ ཕྱུགཔོ། (༡ རེ)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2019b2-c1', 4, null, null, null, null)
  returning id
)
insert into me_q select 'C1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'འོག་གི་ ཡིག་རྒྱུགས་འདི་ ལྷག་ཞིནམ་ལས་ དྲི་བ་ག་རའི་ལན་བྲིས།

༉ ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ཁུངས་དོན་འདྲ་མིན་ སྣ་ཚོགས་ཀྱི་ཐོག་ལས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་བཤདཔ་ཨིན། ཨིན་རུང་ འཇིག་རྟེན་པའི་དཔེ་གཏམ་ལུ་ མི་མནོ་རིགས་མི་གཅིག། བྱ་སྤུ་རིས་མི་གཅིག །ཟེར་སླབ་སྲོལ་ཡོད་དོ་བཟུམ་དང་། རྫ་དཔལ་སྤྲུལ་རིན་པོ་ཆེ་ འཇིགས་མེད་ཆོས་ཀྱི་དབང་པོ་གིས། རྒྱུ་འབྲས་རྣམ་གྲངས་ཤེས་ཀྱང་ཡིད་ཆེས་ཞན། །དམ་ཆོས་ཐོས་པ་མང་ཡང་ཉམས་ལེན་མེད། །ཟེར་གསུངས་དོ་བཟུམ་ བསམ་རྒྱ་ཆུང་བའི་མི་ལ་ལུ་ཅིག་གིས་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ རྩ་ལས་ཁས་ལེན་འབད་མི་བཏུབ་པས།

དེ་འབདཝ་ད་ ང་བཅས་རའི་སྟོན་པ་ སངས་རྒྱས་ཤཱཀྱ་ཐུབ་པ་མཆོག་གིས་ སྔ་མ་གང་བྱས་ད་ལྟའི་ལུས་ལ་བལྟ། །ཕྱི་མ་གར་སྐྱེ་ད་ལྟའི་ལས་ལ་རག །ཟེརཝ་ལ་སོགས་པ་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ ལུང་དང་རིག་པ་ ལེ་ཤ་གསུངས་ཏེ་ཡོདཔ་ལས་ སངས་རྒྱས་ཀྱི་གསུང་འདི་ མ་བདེན་པའི་དཔེ་ རྩ་ལས་མི་སྲིད། དེ་ཡང་ག་ཁྱབ་ཟེར་བ་ཅིན་ སངས་རྒྱས་ཁོ་ར་གིས་ར། རྒྱུ་འབྲས་བསླུ་བ་མེད་པ་འདི། །ཐམས་ཅད་མཁྱེན་པའི་ཁྱད་ཆོས་ཨིན། ཟེར་གསུངས་ཏེ་ཡོདཔ་ཨིན།

ཚེ་སྔ་ཕྱི་ཡོད་པའི་ལོ་རྒྱུས། ཁ་རག་སྒོམ་ཆུང་གིས་ཡང་། སང་དང་འཇིག་རྟེན་ཕྱི་མ་གཉིས། །སྔོན་དུ་གང་འོང་གཏོལ་མེད་དེ། །སང་གི་ཚེ་ལ་མ་འབད་པར། །ཕྱི་མའི་དོན་ལ་འབད་པར་རིགས།། ཟེར་གསུངས་ཏེ་ཡོདཔ་དང་། ཆོས་ནང་ལས། བསད་པ་ཚེ་ཐུང་། བརྡུངས་པ་ནད་མང་། བརྐུ་བ་ནོར་དབུལ། ཟེར་གསུངས་དོ་བཟུམ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོད་མི་འདི་ ལུང་དང་རིག་པ་ག་ཅི་གི་ཐད་ལས་འབད་རུང་ བདེན་ར་བདེན་ཟེར་ཞུ་ནི་ཨིན།

འཇིག་རྟེན་ནང་ལུ་ མིའི་ལུས་རྟེན་ཅིག་འབད་རུང་ ཚེ་དང་ བསོད་ནམས་ དབུལ་ཕྱུག་ མཐོ་དམན་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ རྒྱུ་ཚེ་སྔ་མའི་ དགེ་སྡིག་གི་འབྲས་བུ་ལས་བརྟེན་ཏེ་ འབྱུངམ་ཨིནམ་ག་གིས་ཡང་ མ་ཤེསཔ་མེད། ས་སྐྱ་པཎ་ཆེན་ཀུན་དགའ་རྒྱལ་མཚན་གྱིས། རིག་པ་ནངས་པར་འཆི་ཡང་བསླབ། །ཚེ་འདིར་མཁས་པར་མ་གྱུར་ཀྱང་། །སྐྱེ་བ་ཕྱི་མར་བཅོལ་བ་ཡི། །ནོར་ལ་རང་ཉིད་ལེན་དང་འདྲ། །ཟེར་གསུངས་དོ་བཟུམ། ད་ལྟོ་ང་བཅས་ར་གིས་ མངོན་སུམ་དུ་ བལྟ་ས་ མཐོང་ས་ལུ་ཡང་ གཞུང་ལས་མཐུན་རྐྱེན་གནང་མི་དང་ སློབ་དཔོན་གྱི་སློབ་སྟོན་ རང་སོའི་བརྩོན་འགྲུས་ཚུ་ ཅོག་འཐད་རུང་ སློབ་ཕྲུག་ཚུ་གི་ཤེས་ཚད་དང་རིག་པ་ཚུ་ མ་འདྲ་མི་དེ་ཡང་ སྔོན་སྦྱང་གི་འཕྲོ་ཡོད་མེད་ཀྱི་ ཁྱད་པར་ཨིན་མི་འདི་གིས་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ རྟགས་མཚན་སྟོནམ་ཨིན།

དེ་བཟུམ་ ཧེ་མར་ སངས་རྒྱས་ཀྱི་སློབ་མ་ འཕགས་པ་ཀ་ཏྱ་ན་ གཡུས་ཅིག་ནང་ བསོད་སྙོམས་ལུ་འབྱོནམ་ད་ ཨམ་སྲུ་ཅིག་གིས་ ཨ་ལོ་ཅིག་ཕང་མར་བཏབ། ཉ་ཤའི་ཚོདམ་ཅིག་བཟའ། རོ་ཁྱི་ཅིག་གིས་ ཉ་གི་རུ་ཏོ་ བཟའ་བར་འོངམ་ད་ རོ་ཁྱི་འདི་ དྲང་སར་གཟིགས་ནུག། དེ་ལུ་ ཁོ་གིས་མངོན་ཤེས་ཀྱིས་གཟིགསཔ་ད་ ཚེ་ཧེ་མར་ ཉ་འདི་ མོ་རའི་ཨ་པ་དང་། རོ་ཁྱི་འདི་ཨའི། ཨ་ལོ་འདི་ དགྲ་བྱང་འཕད་ཨིནམ་མཁྱེན་ཏེ་ ཕ་ཤ་ཟ་ཞིང་མ་ལ་བརྡེག །གསོད་པའི་དགྲ་བོ་པང་དུ་ལེན། །ཆུང་མས་ཁྱོ་ཡི་རུས་པ་འཆའ། །འཁོར་བའི་ཆོས་ལ་གད་མོ་བྲོ། །ཟེར་གསུངས་ཡོད་མི་དེ་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པའི་ བློ་ཨིན།

དེ་མ་ཚད་ ད་ལྟོ་ང་བཅས་ར་གིས་ མིག་གིས་མཐོང་ ལག་པ་གིས་ཟུན་སར་ མི་ཤི་ཞིནམ་ལས་དངོས་སུ་ སྐྱེ་བ་ལེན་ཏེ་ རྒྱུ་ནོར་དང་ས་གཞིས་ ཕམ་བུ་གཞིས་ཚུ་གི་སྐོར་ལས་ ཁ་གསལ་འབད་སླབ་སྟེ་ སྐྱེ་བ་བཤད་མི་དང་། བླམ་ཚུ་གཤགས་ཏེ་ སྐུ་སྐྱེ་འཁྲུངས་ནི་ཡོད་མི་ཚུ་ ཆ་མཉམ་ མཐོང་ཐོས་སུ་ཡོདཔ་ལས་ ཆོས་དང་འཇིག་རྟེན་ ལུང་དང་རིག་པ་ ག་ཅི་གི་ཐད་ལས་ཡང་ ཚེ་སྔ་ཕྱི་ཡོད་པར་འགྲུབ་ཨིན།

ང་བཅས་ར་ ནང་པ་སངས་རྒྱས་པའི་ལུགས་ལུ་ ལས་རྒྱུ་འབྲས་དང་ ཚེ་སྔ་ཕྱི་ཡོདཔ་འབད་ བཤད་མི་འདི་ སངས་རྒྱས་བཅོམ་ལྡན་འདས་ཀྱི་དགོངས་པ་ ཆོས་ལུགས་གཞན་དང་ མ་འདྲ་བའི་ཁྱད་ཆོས་ མཐུན་མོང་མ་ཡིན་པ་ཅིག་ཨིན་མི་འདི་ སྔོན་འབྱོན་རྒྱལ་བ་གོང་མ་ འཛམ་གླིང་མཛེས་པའི་རྒྱན་དྲུག་ མཆོག་གཉིས་ལ་སོགས་པའི་ སྐྱེས་བུ་དམ་པ་ ག་ར་གིས་ བརྟགས་ཤིང་དཔྱད་དེ་ བདེན་པར་གྲུབ་སྟེ་ཡོདཔ་ཨིན་ནོ།།

འོག་ལུ་བཀོད་ཡོད་མི་ དྲི་བ་ག་རའི་ལན་བྲིས། སྐུགས་ ༥x༣=༡༥།
༥- ཚེ་སྔ་ཕྱི་ཡོདཔ་དང་ ཡང་ན་ མེད་པའི་སྒྲུབ་བྱེད་རྩ་ཁུངས་ཅིག་ ཁྱོད་ར་གིས་བཟོ་སྟེ་བྲིས།', '(དཔེ) ཚེ་སྔ་ཕྱི་ཡོདཔ་ཨིན། སྒྲུབ་བྱེད - ཨ་ལོ་ཆུང་ཀུ་ལ་ལུ་གིས་ ཚེ་སྔ་མའི་ ཕམ་དང་ ཡུལ་ས་ རྒྱུ་ནོར་ཚུ་གི་སྐོར་ ཁ་གསལ་སྦེ་ སླབ་ཞིནམ་ལས་ བདེན་པ་ ཐོན་མི་ཚུ་ ཡོདཔ་དང་ བླམ་ཚུ་གི་ སྐུ་སྐྱེ་ ངོས་འཛིན་ཚུ་གིས་ ཚེ་སྔ་ཕྱི་ ཡོདཔ་ སྟོནམ་ཨིན།', null, '[{"point": "རང་གི་ ལྟ་བ་ (ཡོད་ ཡང་ན་ མེད) དང་ སྒྲུབ་བྱེད་ ཚུལ་མཐུན་ ༡-༢ (ལུང་ ཡང་ན་ རིག་པ) ཁ་གསལ།", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'comprehension'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing.", "Item ༥: ''སྒྲུབ་བྱེད་རྩ་ཁུངས'' - the third word could not be confirmed from the page image."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, 'me-general-1-2019b2-c1', 5, null, null, null, null)
  returning id
)
insert into me_q select 'C1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 1.0, 1 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 1.0, 2 from me_q where key = 'C1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 1.0, 3 from me_q where key = 'C1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'translation', 'འོག་ལུ་ཨིང་སྐད་ནང་ཡོད་པའི་ སྲུང་འདི་ རྫོང་ཁའི་ཐོག་ལུ་ སྐད་སྒྱུར་འབད་དེ་བྲིས། (སྐུགས་ ༡༥)

There once lived an old couple who had no children. They had always wanted a son, but when time wore on without issue they lamented that there would be no one to light their funeral pyres. Sad and desolate as they were, they worked hard in the fields to meet their needs. One season, it so happened that no other vegetables grew except pumpkin. All the rest had died or decayed.

"We have to make use of whatever god has given us," thought the old couple. So they did not complain, but thankfully harvested pumpkins. There were seventy-five pumpkins of various sizes and shapes. They kept them in their storeroom and cooked one every day for their meals. They cut some into thin pieces, dried in the sun, and stored for the cold winter months when there would not be any other vegetables.

As time went by, almost all the pumpkins were consumed. The last one came out to be unusually large - the one which they had decided to keep for the last meal. The women came and took it to the kitchen and was about to split it when the pumpkin said, "please, mother, don''t kill me. I am your son."', 'ལན་གྱི་དཔེ།

ཧེ་མ་ ཨ་ལོ་ མེད་པའི་ རྒསཔ་དང་ རྒནམ་ ཆ་ཅིག་ ཡོད་ནུག། ཁོང་གཉིས་ཀྱིས་ བུ་ཅིག་ ཨ་རྟག་ར་ དགོཔ་སྦེ་ སྨོན་ལམ་བཏབ་ཡི་ ཨིན་རུང་ དུས་ཚོད་ ལོ་བསར་ འགྱོ་རུང་ ཨ་ལོ་ མ་སྐྱེསཔ་ལས་ ཤི་ཚེ་ ང་བཅས་ཀྱི་ རོ་ལུ་ མེ་བཀལ་མི་ ག་ཡང་ མེད་ ཟེར་ སྐྱོ་བ་ སྐྱེ་ནུག། ཁོང་གཉིས་ སྐྱོ་སྟེ་ ཁྲབ་ཁྲབ་ ཡོད་རུང་ བཟའ་ཚང་གི་ དགོས་མཁོ་ བསྒྲུབ་ནིའི་དོན་ལུ་ ཞིང་ཁར་ ལཱ་ ཤུགས་ཅན་སྦེ་ འབད་ནུག། དུས་ཚོད་ཅིག་ ཚོད་བསྲེ་གཞན་ ག་ནི་ཡང་ མ་སྐྱེ་བར་ ཕརླུམ་ རྐྱངམ་ཅིག་ སྐྱེ་ནུག། ཚོད་བསྲེ་གཞན་ཚུ་ ག་ར་ ཤི་ནི་ ཡང་ན་ རུལ་ནི་ འབད་ནུག།

"ལྷ་གིས་ བྱིན་མི་ ག་ཅི་ཨིན་རུང་ ལག་ལེན་ འཐབ་དགོ" ཟེར་ རྒསཔ་རྒནམ་གཉིས་ཀྱིས་ བསམ་ནུག། དེ་འབདཝ་ལས་ ཁོང་གཉིས་ཀྱིས་ ཁ་ངུར་ མ་བཏང་བར་ དྲིན་བསམ་ཏེ་ ཕརླུམ་ཚུ་ བསྡུ་ནུག། ཕརླུམ་ ཆེ་ཆུང་དང་ དབྱིབས་ མ་འདྲཝ་ བདུན་ཅུ་ དོན་ལྔ་ ཐོབ་ནུག། ཁོང་གིས་ ཕརླུམ་ཚུ་ མཛོད་ཁང་ནང་ བཞག་སྟེ་ ཉིན་བསར་ ཟ་ནིའི་དོན་ལུ་ གཅིག་རེ་ ཐོང་ཡི། ལ་ལོ་ཅིག་ ཤ་རྒོད་ ཐིག་ཐིག་སྦེ་ བཏོག་སྟེ་ ཉིམ་ལུ་ སྐམ་ཞིནམ་ལས་ ཚོད་བསྲེ་ གཞན་ མེད་པའི་ དགུན་ཁ་གི་ ཟླཝ་ གྲང་ཀྱེམ་ཀྱེམ་ཚུ་གི་དོན་ལུ་ བཞག་ནུག།

དུས་ཚོད་འགྱོ་བའི་ཤུལ་ལས་ ཕརླུམ་ ཕལ་ཆེར་ ག་ར་ ཟ་ཚར་ནུག། མཐའ་མཇུག་གི་ ཟ་ནིའི་དོན་ལུ་ བཞག་ཡོད་པའི་ ཕརླུམ་ མཇུག་མ་འདི་ སྦོམ་ཏོག་ཏོ་ཅིག་ ཨིན་པས། ཨམ་སྲུ་འདི་ ཐབ་ཚང་ནང་ འབག་འོང་སྟེ་ བཅད་ནི་ འབདཝ་ད་ ཕརླུམ་གྱིས་ "ཨམ་ ང་ མ་གསོད། ང་ ཁྱོད་ཀྱི་ བུ་ཨིན།" ཟེར་ སླབ་ནུག།', null, '[{"point": "དོན་ཚན་ ༡ - ཨ་ལོ་མེད་པའི་ རྒསཔ་རྒནམ། བུ་དགོ་རུང་ མ་ཐོབ། ཤི་ཚེ་ རོ་ལུ་ མེ་བཀལ་མི་ མེད། ཞིང་ལཱ། ཕརླུམ་རྐྱངམ་ཅིག་ སྐྱེ།", "marks": 5}, {"point": "དོན་ཚན་ ༢ - ལྷ་གིས་ བྱིན་མི་ལུ་ ལག་ལེན། ཕརླུམ་ ༧༥ བསྡུ་སྟེ་ མཛོད་ཁང་ནང་ བཞག ཉིན་བསར་ གཅིག་ ཐོང་། ཤ་རྒོད་ ཐིག་ཐིག་ བཏོག་ནི།", "marks": 5}, {"point": "དོན་ཚན་ ༣ - མཐའ་མཇུག་གི་ ཕརླུམ་ སྦོམ། ཨམ་གྱིས་ བཅད་ནི་ འབདཝ་ད་ ''ཨམ་ ང་ མ་གསོད། ང་ ཁྱོད་ཀྱི་ བུ་ཨིན།'' ཟེར། སྡེབ་སྦྱོར་དང་ གོ་རིམ།", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'dzongkha'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'dzongkha') and t.slug = 'translation'), (select id from public.exam_papers where code = 'me-general-1'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha question text copied from the PDF (font repaired) and model answer written by Claude: a fluent Dzongkha reader must check both before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (General, Dzongkha): BCSE 2019, batch 2", "source": {"title": "BCSE 2019 Main Examination, General category, Paper I (Dzongkha)", "year": 2019, "url": "https://rcsc.gov.bt/bcse-past-question-papers/"}}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'T1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'T1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content (ནང་དོན།)', 'Answers what is asked with relevant, correct and well-developed points.', 6.0, 1 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Structure (འབྲི་བཀོད།)', 'Correct format for the task (essay, letter, agreement, précis), logical order and paragraphs.', 4.0, 2 from me_q where key = 'T1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language and spelling (སྐད་ཡིག་དང་ཡིག་སྦྱོར།)', 'Correct Dzongkha grammar, honorifics, spelling and punctuation.', 5.0, 3 from me_q where key = 'T1';
commit;

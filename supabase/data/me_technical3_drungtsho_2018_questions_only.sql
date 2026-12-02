-- ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers
begin;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'drungtsho') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ས་ལྟར་ལྕི་བའི་ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྲག་དང་བད་ཀན་འདྲེས་པ།', false, 1), ('B', 'སྐྱ་རྦབ་འོང་དམུ་ཆུས་འདྲེས་པ།', false, 2), ('C', 'བད་ཀན་ཆུ་སེར་འདྲེས་པ།', false, 3), ('D', 'ལྕི་རྟུལ་གྱི་མཚན་ཉིད་ལྡན་པ་བད་ཀན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲིན་གྱི་ནད་གནས་ག་ཏེ་ཡོད་དེ་འབད་རུང་ ...... འདི་ དུག་བཟུམ་སྦེ་སྤང་དགོཔ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རུས་ཁུ་གསུམ།', false, 1), ('B', 'དལ་བར་སྡོད་པ།', false, 2), ('C', 'དཀར་དང་མངར་བག', false, 3), ('D', 'རུལ་བའི་བཞེས་སྒོ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷུན་རྩེ་རྫོང་ཁག་སྨན་ཁང་གི་དྲུང་འཇིགས་མེད་སེངྒེ་གིས་ཞིབ་འཇུག་གཅིག་འབད་བའི་སྐབས་ ཁྲག་ཤེད་མཐོ་བའི་
ནད་ལུ་ ནང་པའི་སྨན་གསུམ་གྱི་ཕན་ཐོགས་ཡོད་ཟེར་ སྤྱི་ལོ་༢༠༡༧སྤྱི་ཟླ་༡༡པའི་ནང་ འབྲུག་རྒྱང་སྒྲགས་ཀྱི་
གནས་ཚུལ་ནང་ལུ་གསལ་སྒྲགས་འབད་ཡི། སྨན་གསུམ་འདི་ག་ཅི་ར་སྨོ་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐྱུ་རུ་༥། ཀོ་བྱི་༡༣། ཨ་གར་༣༥།', false, 1), ('B', 'སྐྱུ་རུ་༢༥། ཀོ་བྱི་༡༣། ཨ་གར་༡༥།', false, 2), ('C', 'སྐྱུ་རུ་༥པ། ཨ་གར་༡༥། ཨ་གར་༣༥།', false, 3), ('D', 'སྐྱུ་རུ་༢༥། ཀོ་བྱི་༡༣། ཨ་གར་༢༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མན་སྦྱོར་ནུས་པ་ཕྱོགས་སྡུས་ལྟར་སྦྱོར་བ་འབད་བའི་སྨན་ཁྱུང་ལྔ་རིལ་བུ་ལུ་སྨན་སྣ་ལྔ་ཡོདཔ་ཨིན། འདི་ཚུ་ག་ཅི་དང་ག་ཅི་ར་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨ་རུ བ་རུ། ཙན་དུག གླ་རྩི། རུ་རྟ།', false, 1), ('B', 'ཨ་རུ། ཙན་དུག གླ་རྩི། ཤུ་དག་ནག་པོ། མ་ནུ།', false, 2), ('C', 'ཨ་རུ། ཤུ་དག ཙན་དུག རྒྱ་སྤོས། སྤང་སྤོས།', false, 3), ('D', 'ཨ་རུ། རུ་རྟ། ཤུ་དག་ནག་པོ། གླ་རྩི། བོང་ནག', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་རླུང་ལྡན་པའི་རྩའི་འཕར་ཚུལ་ནི་ ...... །', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྟོང་ལ་རྒྱུག', false, 1), ('B', 'སྦོམ་ཁེངས་ཀན་རྩ་ཞ།', false, 2), ('C', 'སྟོང་ལ་དལ་བར་འཕར།', false, 3), ('D', 'འཁྱིག་ཅིང་ཞེང་དུ་ལེབ་མོར་འཕར།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'འོར་དང་དམུ་ཆུའི་ནད་ མཛེ་ནད་ མཁྲིས་པ་ཀྵ་ཡའི་ནད་ཀྱིས་མིག་སྤྲིན་དང་ཤ་མདངས་སེརཔོ་འགྱོ་མི་ པགས་ཀོ་ལུ་ཤ་བཀྲ་དང་རྨ་ཤུ་འཐོན་མི་ ཟ་འཁྲུག་ལངས་མི་ པུས་མོ་དང་རྐང་པའི་རུས་ཚིགས་ལུ་ཆུ་སེར་བསགས་བསགསཔ་
རྐངམ་སྦྲིད་མི་དང་རྨ་རྒན་ཚུ་ལུ་ ...... ལུ་གཏར་རྐྱབ་པ་ཅིན་ཕན་ཐོགས།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གདོང་རྩ་གཉིས།', false, 1), ('B', 'ལོང་རྩ་གཉིས།', false, 2), ('C', 'བྱིན་གཞུག་གཉིས།', false, 3), ('D', 'བྱིན་ཀྱོག་གཉིས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླངས་པ་ཆུང་ལ་ཡུན་རིང་བའི་ཆུ་གི་ནད་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚ་བ་རྒྱས་པའི་ཆུ།', false, 1), ('B', 'ཚ་བ་གསར་པའི་ཆུ།', false, 2), ('C', 'ཚ་བ་གབ་པའི་ཆུ།', false, 3), ('D', 'ཚ་བ་འཁྲུགས་པའི་ཆུ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མེ་དང་ཉིམ་གྱིས་དྲོ་བའི་སྐབས་ལུ་ན་ནི་དང་། མགུ་ཏོག་ལྗིད་བཏག་ནི། ཟ་ཁམས་མི་བདེ་ནི། ལྷག་པར་དུ་ཆང་
འཐུངས་པའི་ཤུལ་ལུ་ན་ནི་ཚུ་འོང་པ་ཅིན་ མགོ་ནད་ག་ཅི་འདི་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བད་མཁྲིས་ལྡན་པའི་མགོ་ནད།', false, 1), ('B', 'མགོ་ནད་བད་ཀན་ལས་གྱུར་བ།', false, 2), ('C', 'མགོ་ནད་ཁྲག་ལས་གྱུར་པ།', false, 3), ('D', 'ཡ་མ་མགོ་སྲིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ ...... རྐེདཔ་དཔྱང་དོ་བཟུམ་མའི་ན་ཟུག་འོང་ནི་དང་། ནད་མིག་གསལ་ཏོག་ཏོ་མེདཔ་སྦེ་ན་ནི། རྣམ་ཅོ་འུར་འུར་འབད་དེ་བྱ་རྡུགས་འགྱོ་ནི་ཚུ་འབྱུང་པ་ཅིན་མཁལ་ནད་ག་ཅི་འདི་ངོས་འབད་ནི་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཁལ་ཚད།', false, 1), ('B', 'མཁལ་རླུང་།', false, 2), ('C', 'མཁལ་འགྲམ།', false, 3), ('D', 'མཁལ་འགྲམས་སྨད་དུ་ལྷུང་བ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ ཁ་ཟས་ཟ་རུང་མ་ཟ་རུང་ཁ་ལུ་བྲོཝ་སྐྱུརཔོ་དང་ཁག་ཏིག་གི་བྲོཝ་ཚོར་ནི་དང་ གཟུགས་ཀྱི་དྲོད་
ཚད་རྒྱས་ཏེ་རྔུལ་ནག་འཐོན་ནི། ནུབ་མོ་གཉིད་ལྷག་པར་དུ་ཆུང་ནི་དང་ ཨ་བ་གི་མདོག་སེརཔོ་སྦེ་འཐོན་ནི། ཤ་ཆང་དང་མར་རྙིངམ་བུ་རམ་ལ་སོགས་པའི་ཁ་ཟས་ དྲོད་བག་ཅན་གྱིས་གནོད་པའི་མངོན་རྟགས་བྱུང་པ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཁྲིས་པ་ཁ་ལུད་པ།', false, 1), ('B', 'མཁྲིས་པ་ཚ་བའི་ནད།', false, 2), ('C', 'མཁྲིས་པ་རྩར་རྒྱུག་ཤ་སེར།', false, 3), ('D', 'མེ་དྲོད་མཁྲིས་པ་རླུང་གནས་སུ་གྱུར་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་ཀན་མཁལ་མར་བབས་པའི་སྐབས་ལུ་མཁལ་རྐེད་ན་ནི་དང་དྲི་ཆུ་བཏང་ནི་ལུ་ལཱ་ཁག་བརྐྱབ་ནི། རྣམ་ཅོ་གིས་སྒྲ་ལེགས་ཤོམ་མི་གོ་ནི་དང་ས་རློནམ་དང་གྲང་བའི་རིགས་ཚུ་གིས་ལྷག་པར་གནོད་ནི་ཚུ་འབྱུངམ་ཨིན། དེ་ལས་ནག་
རྟགས་ནང་ལུ་ཕོཝ་མ་བདེ་བའི་ཁར་ལྕི་དྲག་སྦེ་འོང་ནི་དང་། བྱང་ཁོག་ཚ་ནི། ཆུ་ཚན་སྐྱུག་ནི། འཇུ་སྟོབས་ཆུང་ནི་ཚུ་
འབྱུང་པ་ཅིན་ བད་ཀན་དོན་སྣོད་ག་ལུ་བབས་པའི་རྟགས་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྒང་པར་ལྷུང་བ།', false, 1), ('B', 'རྒྱུ་མར་ལྷུང་བ།', false, 2), ('C', 'ཕོ་བར་ལྷུང་བ།', false, 3), ('D', 'ལོང་དུ་ལྷུང་བ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༡ གི་དོན་ལུ་ཨིན།
གོང་གི་བྱང་ཁོག་ཡུལ་ཐིག་གི་དཔེ་རིས་ནང་ལུ་བཀོད་དེ་ཡོད་པའི་ཨང་གྲངས་༡ ལས་ ༥ ཚུན་གྱི་ སྙིང་གི་མིང་ཚུ་མ་འཛོལ་བར་གཞུང་བཞིན་བྲིས། ༼སྐུགས་ ༥ །༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2018-chest.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༢ ཀྱི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།
གོང་གི་དཔེ་རིས་ནང་ལུ་ རྒྱབ་ཚིགས་པ་ཨང་གྲངས་༤ ལས་ ༨ ཚུན་ངོས་འཛིན་འབད་དེ་མིང་བྲིས་ཞིནམ་ལས་
ཚིགས་པ་དེ་ཚུ་ལུ་མེ་བཙའ་རྐྱབ་པ་ཅིན་ནད་གཞི་ག་ཅི་ལུ་ཕན་ཐོགས་ཡོདཔ་སྨོ་? ༼སྐུགས་༢྾༥=༡༠།༽
༡༽ ༤-གསང་དམིགས་ ...... ཕན་ཡོན་ ......
༢༽ ༥- གསང་དམིགས་ ...... ཕན་ཡོན་ ......
༣༽ ༦-གསང་དམིགས་ ...... ཕན་ཡོན་ ......
༤༽ ༧- གསང་དམིགས་ ...... ཕན་ཡོན་ ......
༥༽ ༨- གསང་དམིགས་ ...... ཕན་ཡོན་ ......

(Marks: 5 - set to the latest RCSC layout; the 2018 paper gave 10.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2018-spine.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ དྲི་བ་ཨང་ ༣ དང་ ༤ གི་དོན་ལུ་ལག་ལེན་འཐབ་ནི་ཨིན།
གོང་གི་དཔེ་རིས་ནང་བཀོད་དེ་ཡོད་པའི་གསང་དམིགས་ཨང་གྲངས་ ༡། ༢ དང་༣ ངོས་འཛིན་འབད་ཞིནམ་ལས་
གསང་གམིགས་དེ་ཚུ་ལུ་གསེར་བཅོས་རྐྱབ་པ་ཅིན་ནད་གཞི་ག་ཅི་དྲག་ཚུགས། ༼སྐུགས་༣༽

(Marks: 5 - set to the latest RCSC layout; the 2018 paper gave 3.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2018-skull.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༡༽ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ཨཔ་རྡོརྗེ་་གི་ནད་འདི་མཆིན་ནད་ཨིན་མས་ག? ཨིན་པ་ཅིན་ནད་འདི་གི་གསང་རྟགས་བྲིས།
མེན་པ་ཅིན་མེན་པའི་ཁུངས་བཀལ། ༼སྐུགས ༣༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༢༽ ཨཔ་རྡོརྗེ་ལུ་ཕན་ཐོགས་པའི་སྨན་ ༤ གི་མིང་བྲིས། ༼སྐུགས ༤༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༣༽ མཆིན་པའི་ནད་ལུ་བརྟེན་ མིག་ཏོག་གཡོ་ནི་དང་ཁ་དོག་དམརཔོ་དང་སེརཔོ་ལུ་ག་ཅི་སྦེ་འགྱུར་འགྱོཝ་ཨིན་ན?
ཁུངས་དོན་ཁ་གསལ་སྦེ་བཀལ། ༼སྐུགས་ ༥ །༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༤༽ ཨཔ་རྡོ་རྗེ་གི་རྩའི་འཕར་ཚུལ་དང་ལྕེ་ལུ་བལྟ་བ་ཅིན་ག་དེ་སྦེ་འོང་? ༼སྐུགས ༢༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༥༽ རྡོ་རྗེ་གི་ན་ཚོད་དང་རང་བཞིན་ག་ཅི་ཨིན་མས? བྲིས།༼སྐུགས ༢༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༦༽ རྡོ་རྗེ་གི་ནད་གཞི་འདི་མཆིན་ནད་རླན་གྲངས་ཨིན་པ་ཅིན་ མེ་བཙའ་རྐྱབ་སའི་རྒྱབ་ཀྱི་ཚིགས་པ་ ༢ ཀྱི་མིང་བྲིས།
༼སྐུགས་ ༤༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༧༽ རྡོ་རྗེ་གི་ནད་དྲག་ནི་ལུ་ཕན་པའི་ཟས་དང་གནོད་པའི་ཟས་ཀྱི་བསླབ་བྱ་བྱིན།༼སྐུགས་ ༦༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༨༽ མཆིན་པ་འདི་དོན་སྣོད་ག་གི་ཁོངས་སུ་གཏོགསཔ་སྨོ? མཆིན་པ་དང་ཅིག་ཁར་ཡོད་པའི་སྣོད་གཅིག་གི་མིང་
བྲིས།༼སྐུགས་ ༦༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 8, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༩༽ མཆིན་པ་གནས་སའི་ཡུལ་མ་འཛོལ་བར་གཞུང་བཞིན་བྲིས། ༼སྐུགས ༤༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 9, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༡༠༽ ཨཔ་རྡོ་རྗེ་གི་ནད་འདི་ཚ་གྲང་ག་གི་ཁོངས་སུ་གཏོགསཔ་སྨོ? ༼སྐུགས་ ༣༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 10, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༡༡༽ མཆིན་ནད་ ༡༨ ཡོད་ས་ལས་ མཆིན་ནད་ ༥ གི་མིང་བྲིས། ༼སྐུགས་ ༥༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 11, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༡༢༽ མཆིན་པའི་ནད་ལུ་ཕན་པའི་གཏར་དམིགས་གཉིས་ཀྱི་མིང་ ༣ བྲིས། ༼སྐུགས་ ༣༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 12, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༤༥ རེ་གྲངས་འབད་མི་ཨཔ་རྡོརྗེ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་སྨན་བཅོས་ཡུན་རིངམ་སྦེ་སྨན་བཅོས་
འབད་དེ་འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག དྲི་བའི་ཐོག་ལས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ཨཔ་རྡོརྗེ་གིས་སླབ་
མི་ནང་ལུ་ མཆིན་པའི་སྟེང་གི་རྩིབ་ཐུང་གཡས་ཀྱི་ཐད་ལུ་ན་སྟེ་སྦོ་བ་དང་ མཆིན་པ་མར་འཐེན་དོ་བཟུམ་མའི་རྟགས་མཚན་
འབྱུང་བ། དེ་ལས་སྒྱིད་པ་འཁུམས་ཏེ་རྐེདཔ་མི་བདེ་བ། གཟུགས་ལྕི་དྲག་ནི། བཞེས་སྒོ་ཟ་ཚར་བའི་ཤུལ་ལུ་ན་ནི་དང་ཨ་བ་
སྐམ་ཀྲ་སྦེ་འཐོན་ནི། རོ་སྟོད་གཞན་གྱིས་མནན་བལྟ་བ་ཅིན་ཕན་དོ་བཟུམ་འབད་ནི། གཡལ་མི་འཐོན་ནི། མེ་དང་ཉིམ་གྱིས་
དྲོ་བའི་སྐབས་མགུ་ཏོག་ན་ནི། དཔྱི་མགོ་སྦྲིད་དེ་སྐམ་ཁོལ་འབད་ནི། རྐེད་པ་ཚ་ཤུགས་བརྐྱབ་ནི་དང་ཆུ་རྒྱུས་ཚུ་ག་ར་ན་ནི།
གློ་ཚིལ་ཁྲག་སྦེ་འཐོན་ནི་དང་སྐབས་སུ་རྣག་ཁྲག་འདྲེས་ཏེ་འཐོན་ནི། རྐང་ལག་རེངས་ཏེ་ལྷུ་ཚིགས་དགྱེ་དགུ་འབད་མ་ཤེས་
པར་རིམ་གྱིས་ལྟག་ཀོ་རྒྱབ་ཁར་དགྱེ་སྦེ་འགྱོ་ནི། གཟུགས་ལུ་ཟ་འཕྲུག་ལང་སྟེ་འདར་ནི་དང་། གཞོགས་གཡས་ལྕི་དྲག་
དང་མིག་ཏོ་གི་མདངས་ཆུང་ནི་དང་སྐོམ་དད་ཆེ་རུང་ཁ་ཟས་ག་ཅི་ཟ་རུང་གནོད་པ་འབྱུངམ་མས་ཟེར་ཨིན་མས། བལྟ་བའི་
ཐོག་ལས་བརྟག་པའི་སྐབས་ ཁ་ཟས་ཟ་དགོ་མ་མནོ་བར་ཤ་ལུས་རིམ་གྱིས་སྐམ་པ། མིག་ཏོ་དམརཔོ་དང་གདོང་གི་མདོག་
ཧོནམ་འགྱོ་བ། འབོལ་གོང་སྦོ་སྟེ་མུར་གོང་དང་མཐིལ་བཞི་སེརཔོ་འགྱོ་བ། གདོང་གི་མདོག་སྨུགཔོ་འགྱོ་མི་ཚུ་མཐོང་ནུག།
དྲུང་འཚོ་འདི་གིས་ནད་གཞི་འདི་མཆིན་ནད་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནུག

༡༣༽ མཆིན་པའི་ནད་ཀྱི་རྒྱུ་གཙོ་བོ་ག་ཅི་སྨོ་ ཟས་ཀྱི་རོ་དང་སྤྱོད་ལམ་བྲིས། ༼སྐུགས་ ༣༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case1', 13, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༡༽ གོང་དི་གནང་དོན་ཞིབ་འཇུག་ནང་ལུ་ ནད་རྟགས་ རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། དྲི་ཆུ་། སྲི་བ། ཟེར་མི་ཚུ་གི་
འགྲེལ་བཤད་རྫོང་ཁ་ནང་རྐྱབ། ༼སྐུགས་ ༤༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༢༽ གཟུགས་ལུ་མེ་དྲོད་ཁག་ཆེ་བའི་སྐོར་ལས་བྲིས། ༼སྐུགས་༣༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༣༽ མེ་དྲོད་གསོ་ནིའི་ཐབས་ལམ་དང་ཕན་ཡོན་བྲིས།༼སྐུགས་༢༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༤༽ ཨམ་སངས་རྒྱས་ཀྱི་ནད་འདི་ཚ་གྲང་གི་དབྱེ་ཕྱེ་སྟེ་ ཟས་སྤྱོད་ཀྱི་བསླབ་བྱ་བྱིན། ༼སྐུགས་ ༢༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༥༽ འོག་ལུ་བཀོད་དེ་ཡོད་པའི་གནད་དོན་ཚུ་ཨིན་ ༼√༽མིན་༼×༽ གྱི་རྟགས་བཀལ། ༼སྐུགས་ ༦ །༽
༡༽ ཨམ་སངས་རྒྱས་ཀྱི་ནད་འདི་ཡོངས་གྲུབ་ཚེའི་ནད་ཨིན། ༼ ༽
༢༽ འཕར་རྩ་དྲག་པར་སྦེ་འོང་། ༼༽
༣༽ མེ་དྲོད་ཆུང་བ་མ་ཞུ་ནད་ཀྱི་རྒྱུ་ཨིན། ༼༽
༤༽ མེ་དྲོད་གསུམ་ཡོད། ༼༽
༥༽ དྭངས་སྙིགས་ཕྱེ་བའི་རླུང་འདི་མེ་མཉམ་ཨིན། ༼༽
༦༽ ཁ་བའི་རོ་གིས་མེ་དྲོད་གསོ། ༼༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་༡༠པའི་སྤྱི་ཚེས་༢༧ལུ་ གཡུས་གྱེ་གནས་ཁ་ལས་སྐྱེས་ལོ་༥༤་ལངས་མི་ཨམ་སངས་
རྒྱས་འདི་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བ་ནང་འོང་པའི་སྐབས་ མོ་གི་གཞང་ལུ་འབྲུམ་པ་སྦོམ་སྦེ་རྒྱས་ཏེ་གཞང་བཀག་
པ། ཐུར་སེལ་རླུང་གྱེན་དུ་ལོག་པ་ལས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་མེ་དྲོད་ཆུངཀུ་འགྱོ་བ། ཡན་ལག་ཚུ་ན་སྟེ་ཚ་འཁྱུག་
བརྐྱབ་ནི། རླུང་འཁྱིམ་པ། ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མངམ་འཐོན་པ། ཡན་ལག་གི་རུས་ཚིས་ན་བ། ཆབ་
གསང་བསྡུསཔ་མངམ་སྦེ་འཐོན་ནི་དང་ཆབ་གསང་རྒྱསཔ་ཉུངམ་སྦེ་འཐོན་པ། འཕྲལ་འཕྲལ་བཤལ་ནི་དང་ཡང་ཅིན་ཨ་བ་
སྐམ་སྦེ་འཐོན་པ། དྲི་ཆུ་སྲི་ནི་དང་མཚན་མ་ན་ནི། གཞང་ཁ་གཟེར་ནི་ཚུ་འབྱུང་སྟེ་ལོ་ངོ་གསུམ་དེ་ཅི་སོང་ནུག

༦༽ གོང་གི་གནད་དོན་ལུ་གཞི་བཞག་སྟེ་ འོག་གི་སྨན་བཅོས་བཀོད་འཛིན་ནང་ཁ་གསལ་སྦེ་ ཚུལ་ནང་མཐུན་ཏོག་ཏོ་སྦེ་བཀང་སྟེ་ ནདཔ་འདི་སྨན་ལེན་པར་གཏང་ད། སྨན་ཡིག་འདི་སྨན་སྤྲོད་ཁང་ནང་ལྷོདཔ་ད་ སྨན་སྤྲོད་མི་ཚུ་མགུ་ཐོམ་མ་དགོ་པར་སྨན་སྤྲོད་ཚུགསཔ་སྦེ་དགོཔ་
ཨིན། ༡༽ ཟ་སྨན་དྲོཔ་ ཉིན་མ་ ཕྱིརུ་སྦེ་ ཉིནམ་༡༤་གི་དོན་ལུ་བྱིན། ༢༽ དྲོ་པའི་སྨན་འདི་བསྐོལ་འཐུང་ནིའི་སྨན་ཨིན། ༣༽ ཡན་
ལག་ཚིགས་ཚུ་ནཝ་མས་ བྱུག་སྨན་ཅིག་ཡང་སྤྲོད་ད། ༤༽ མགོ་ཡུ་མཁོར་མས་ གསེར་ཁབ་ཡང་རྐྱབ་དགོ་པས། ༼སྐུགས ༣༣༽
དྲན་གསོ། སྨན་བཅོས་བཀོད་འཛིན་སོ་སོ་མེདཔ་ལས་ དྲི་ཤོག་དང་ཅིག་ཁར་མཉམ་སྦྲགས་སྦེ་སྤྲོད་ཡོད་མི་ སྨན་བཅོས་བཀོད་འཛིན་འདི་
ལག་ལེན་འཐབ། ལེགས་ཤོམ་སྦེ་བཀང་ཞིནམ་ལས་ ལན་ཤོག་དང་ཅིག་ཁར་སྦྲག་བཞག་གནང་།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 33, 3564,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2018 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Traditional Medicine", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2018-case2', 6, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2022-form.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2018 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 20.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 8.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 5.0, 3)) as v(l, d, m, p);
commit;

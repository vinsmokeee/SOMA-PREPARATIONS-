-- ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers
begin;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'drungtsho') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉིནམ་དག་པ་ཅིག་གི་ཧེ་མ་ ནང་སྨན་ལྟེ་བ་ནང་ལུ་ ནདཔ་གཅིག་ དྲུང་འཚོ་གིས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ནད་རྟགས་ནང་
ལུ་ གཟུགས་སྟོད་སྨད་རེས་མོས་བྱས་ནས་ན་བ། མིག་དམར་བ། མཆུ་སྔོ་ནག་ཏུ་སྐྲངས་ སོ་རྐན་རྒྱས། སོ་དང་མུར་འགྲམ་ བྲང་
དང་རོ་སྟོད་ན་བ། སོགས་བྱུང་ནུག། ནད་འདི་ག་ཅི་ཨིན་ན? ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྐང་བམ་གྱི་ནད།', false, 1), ('B', 'རྩ་དཀར་གྱི་ནད།', false, 2), ('C', 'གཞང་འབྲུམ་གྱི་ནད།', false, 3), ('D', 'མཁལ་མར་ཁྲག་མཁྲིས་ཞུགས་པའི་རྟགས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་བཅོས་ནང་ལུ་ ཨ་གར་༢༠། བསམ་འཕེལ་ནོར་བུ། ས་འཛིན་ཉེར་ལྔ། དཔྱད་མཐིལ་བཞི་བསྲེག་ནུག། ནད་འདི་ག་ཅི་ཨིན་
ན? ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གློ་ནད་ཨིན།', false, 1), ('B', 'སྙིང་ནད་ཨིན།', false, 2), ('C', 'རྩ་དཀར་ནད།', false, 3), ('D', 'མཆིན་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཐོང་བ་ཡུལ་རིགས་ལ་བརྟག་པའི་སྐབས་ རྐང་པའི་མཐེ་བོང་དང་ ལག་པའི་གྲུ་མོ་གཟེར་ཞིང་སྐྲངས་པ། སྲ་ལ་སྔོ་ཐིག་བྱུང་བ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲེག་ནད་ཨིན།', false, 1), ('B', 'རྩ་ཏྲེམ་གྱི་ནད་ཨིན།', false, 2), ('C', 'ཆུ་ཏྲེམ་གྱི་ནད་ཨིན།', false, 3), ('D', 'ཏྲེམ་དཀར་གྱི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལུས་ཀྱི་གཞོགས་གཅིག་བེམ་མམ་བེམ་པོ་ལྟར་ཚོར་བ་དང་བྲལ་བ་ ཡང་ན་སྐྲངས་པ་སྙམ་པ་ དྲི་ཆུ་རང་དབང་མེད་པར་ཤོར་བ་
ཡང་ན་བཤང་གཅིན་གཉིས་ཀ་འགག་པ་ ལུས་ཀྱི་རེག་བྱ་མེ་ལྟར་ཚ་བ་ཡང་ན་རྡོ་ལྟར་གྲང་བ་ རྐེད་པ་སོགས་གཞུ་ལྟར་གུག་པ་འམ་
ཡང་ན་རྭ་ཅོ་ལྟར་དགྱེ་ཞིང་ཀྱོག་པ། དགྱེ་གུག་དང་བརྐྱང་བསྐུམ་སོགས་མི་ཐུབ་པ་ཤིང་ལྟར་རེངས་པ་ ཡང་ན་ཀོ་བ་གྱོང་པོ་ལྟར་
འཁུམས་ནས་གཅིག་ཏུ་བསྟུས་པ། སོགས་ནད་རྟགས་ངེས་མེད་སྣ་ཚོགས་སྟོན་མི་འདི་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩ་དཀར་གྱི་ནད་ཨིན།', false, 1), ('B', 'རླུང་ནད་རེངས་པ་ཨིན།', false, 2), ('C', 'རླུང་ནད་འཁུམས་པ་ཨིན།', false, 3), ('D', 'རླུང་ནད་ད་རྒན་ཕྱིར་དགེ་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་འཁོདམ་དང་ཨོམ་ ལ་ཕུག་ ཤིང་འབྲས་མ་སྨིན་པའི་རིགས་ཟ་བ་ ཤ་དང་མར་རྙིངམ་རུལ་བའི་རིགས་ཟ་དྲགས་པ་ ཡུན་རིང་
དུ་དལ་བ་སྦེ་སྡོད་དྲགས་པ་ རོ་མངར་བ་དང་ནུས་པ་ལྕི་བའི་རིགས་བསྟེན་དྲགས་པ་ལས་ནད་སློང་པ་ཅིན་ ནད་ག་ཅི་གི་སྨན་བཅོས་
འབད་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་ནད་ཀྱི་སྨན་བཅོས།', false, 1), ('B', 'མཁྲིས་ནད་ ཀྱི་སྨན་བཅོས།', false, 2), ('C', 'བད་ཀན་ནད་ཀྱི་སྨན་བཅོས།', false, 3), ('D', 'བད་མཁྲིས་ལྡན་པའི་ནད་ཀྱི་སྨན་བཅོས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་ ལྷ་པ་ལས་ཁྲག་འཐོན་ཏེ་ཆད་ར་མ་བཏུབ་པར་ ཁྱོད་འབད་སར་སྨན་བཅོས་འབད་བར་འོང་པ་ཅིན་ ཁྱོད་ཀྱི་གཞུང་
ནང་ལས་འཐོན་པའི་མེ་བཙའི་གསང་དམིགས་ག་ཏེ་ལུ་མེ་བཙའ་རྐྱབ་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྣ་རྩེ་ལུ།', false, 1), ('B', 'སྣ་གཤོང་ལུ།', false, 2), ('C', 'མ་མཆུའི་འོག་ལུ།', false, 3), ('D', 'དཔུང་མགོའི་གསང་ལུ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་གཞི་གསང་རྟགས་ ༼ཅཀ༠༣༽གྱི་ནད་ལུ་སྨན་བཅོས་ཀྱི་རིམ་པ་འགོ་ཐོག་་་་་་་་་་་་་་།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བྱུག་སྨན་གྱིས་བཅོསཔ་ཨིན།', false, 1), ('B', 'ཟ་སྨན་གྱིས་བཅོསཔ་ཨིན།', false, 2), ('C', 'གཏར་གྱིས་བཅོསཔ་ཨིན།', false, 3), ('D', 'ཟས་སྤྱོད་ཀྱིས་བཅོསཔ་ཨིན།།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་ མགུ་ཏོ་གི་སྐྱ་འབུད་འགྱོ་དེ་ ཁྱོད་འབད་སར་སྨན་བཅོས་ཀྱི་ཐབས་ལམ་འཚོལ་བར་འོང་པ་ཅིན་ སྨན་བཅོས་ག་དེ་
སྦེ་འབད་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ར་ཚིལ་གྱི་བྱུག་པ།', false, 1), ('B', 'ཕག་ཚིལ་གྱི་བྱུག་པ།', false, 2), ('C', 'མགོ་བོར་སྣུམ་ཚུགས།', false, 3), ('D', 'ཕྱི་པའི་སྨན་བཅོས་ལུ་མཐོ་གཏུགས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'དོམ་མཁྲིས་བརྒྱད་པ་སྦྱར་བའི་མཁུར་བཀང་། ཡང་ན་ གླ་རྩི། ཚ་ལ། མཚུར་ནག་གསུམ་གྱི་མཁུར་བཀང་། འབད་དེ་སྨན་བཅོས་
འབད་འབདཝ་ཨིན་པ་ཅིན་ འོག་གི་ནད་གཞི་འདི་ག་ཅི་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྕེ་ནད།', false, 1), ('B', 'ཁ་ནད།', false, 2), ('C', 'སོ་ནད།', false, 3), ('D', 'རྙིལ་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནང་སྨན་ལྟེ་བ་ནང་ལུ་ རླུང་ནད་ཡོད་སྦེ་ངོས་འཛིན་འབད་བའི་ཨང་རྒས་སྐྱེས་ལོ་ ༤༥ འི་གྲངས་ནང་འབད་མི་ཅིག་ལུ་ དྲོ་པ་
མཐུན་གཅིག་ ཉིན་མ་མཐུན་གཅིག་ ཕྱི་རུ་སྲིན་སྨན་ འཆི་མེད་སྲིན་སེལ་མཐུན་གཅིག་སྦེ་བཏང་པ་ཅིན་ ཉིནམ་གཅིག་ལུ་ནདཔ་འདི་
གིས་ སྨན་མི་ལི་གཱ་རམ་ག་དེམ་ཅི་ཟ་ནི་ཨིན་མས་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མི་ལི་གཱ་རམ་ ༣༠༠༠།', false, 1), ('B', 'མི་ལི་གཱ་རམ་ ༣༥༠༠།', false, 2), ('C', 'མི་ལི་གཱ་རམ་ ༤༠༠༠།', false, 3), ('D', 'མི་ལི་གཱ་རམ་ ༤༥༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ ལུས་འདར་ཞིང་རོ་སྟོད་དབུགས་ཀྱིས་གང་བ་དང་། ཤུས་ཡང་ཡང་འདེབས་པ། སྨྲ་བ་འཆལ་ཞིང་མགོ་ཡུ་
འཁོར་བ། ནུབ་གཉིད་ཆུང་ལ་ཤེས་པ་གཞན་དུ་འཕྱོ་བའི་ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྙིང་ནད།', false, 1), ('B', 'གློ་ནད།', false, 2), ('C', 'སྙིང་ལ་རླུང་ཞུགས་པ་ནི།', false, 3), ('D', 'གློ་བར་རླུང་ཞུགས་པ་ནི།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟས་དང་སྤྱོད་ལམ་གློ་བུར་འགྲོ་འདུག་གི་བྱ་བ་དྲགས་པ་དང། འཛིང་ག་བཀྱེ་བ་དང་མཆོངས་པ་སོགས་རྩེད་མོ་དྲགས་པ། ཁ་
ཟས་རྩུབ་པ་ལ། ཤིན་ཏུ་འཇིགས་དངངས་སོགས་ཀྱིས་འཁྲུགས་པར་གྱུར་པ། ཟས་སྤྱོད་དེ་གིས་འཁྲུགས་པའི་ ནད་ཀྱི་མིང་ངོས་
འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྱབ་བྱེད་ཀྱི་རླུང་འཁྲུགས་པ།', false, 1), ('B', 'མཁྲིས་པའི་ནད་འཁྲུགས་པ།', false, 2), ('C', 'བད་ཀན་མེ་ཉམས་འཁྲུགས་པ།', false, 3), ('D', 'འདུས་ནད་སྨུག་པོའི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'འཇུ་དཀའ་བའི་ཟས་ཟོས་དྲགས་པ་ལ། དུས་མིན་གཉིད་ལོག་པ་སོགས་ཀྱིས་འཁྲུགས་པར་ཡིན་གྱུར་པ་ཡིན་ཞིང་། དེའི་རྟགས་
སུ་ཟས་ཡི་གར་མི་འོང་བ་དང་། སྐྱུག་ཅིང་ཁ་ཟས་མི་འཇུ་ལ། གསུས་པའི་ཁྲག་མཁྲིས་འདྲས་པའི་ནད་རྟགས་རྣམས་འབྱུང་བ་དང་།
ཡང་ན་སྐྲན་དང་ཕོ་ནད་མ་ཞུ་བ་སོགས་འབྱུང་སླ་བར་འགྱུར་བའི་ནད་ཀྱི་མིང་འདི།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མེ་མཉམ་རླུང་གི་ནད།', false, 1), ('B', 'བད་ཀན་མ་ཞུ་བའི་ནད།', false, 2), ('C', 'བད་ཀན་ལྷན་སྐྲན་ནད།', false, 3), ('D', 'ཕོ་ནད་མ་ཞུ་བའི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱད་པར་དྲི་མ་སྐྱ་གསོབ་བྱུང་ན་མི་འགྱུར་བའི་རྟགས་སུ་མངོན། ཟེར་མི་ ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཁྲིས་པ་ཁ་ལུད་པ་།', false, 1), ('B', 'སྣོད་མཁྲིས་ཁ་ཤོར།', false, 2), ('C', 'མཁྲིས་པ་རྩར་རྒྱུག།', false, 3), ('D', 'མེ་དྲོད་མཁྲིས་པ་རླུང་གནས་སུ་གྱུར་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གཡའ་ཀྱི་ ༧ པ་འདི་མཁྲིས་པའི་ནད་དང་མཁྲིས་པ་ཀྵ་ཡ་ནག་པོའི་ནད་ལུ་ཕན། གཙོ་བཅོས་ མཁྲིས་པ་ཤ་སེར་མིག་སེར་
རམ་ཀྵ་ཡའི་ནད་ཚུ་ལུ་ཕན་ཐོགས་ཡོདཔ་ཨིན། སྨན་འདི་བཟི་མེད་དེ་འབད་རུང་བསིལ་ཡོད་པའི་སྨན་གཅིག་ཨིན། སྨན་འདི་བཏང་
ཐངས་ག་དེ་སྦེ་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲོ་པ་སྨན་ མི་ལི་གཱ་རམ་ ༥༠༠།', false, 1), ('B', 'ཉིན་མ་སྨན་ མི་ལི་གཱ་རམ་ ༥༠༠།', false, 2), ('C', 'ཕྱི་རུ་སྨན་ མི་ལི་གཱ་རམ་ ༥༠༠།', false, 3), ('D', 'ལྟོ་གི་ཤུལ་ལས་སྨན་མི་ལི་གཱ་རམ་ ༥༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྲག་ཤེད་མ་ལུས་གཅོག་པའི་སྤྱི་སྨན་ཡིན།། གཏར་དགོས་གཏར་མི་རུང་ལ་སྨན་འདི་བསྟེན།། ཟེར་མི་སྨན་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐྱུ་རུ་ ༢༥།', false, 1), ('B', 'ཀོ་བྱི་ ༡༣།', false, 2), ('C', 'ཨ་གར་ ༡༥།', false, 3), ('D', 'གསེར་ཐང་ ༡༨།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷ་པ་བསུབས་ཏེ་ སྣ་ཆུ་ཡང་ལས་ཡང་འཛག་ནི་དང་ དྲིམ་གྱི་དབྱེ་བ་གསལ་ཏོག་ཏོ་མི་ཚོར་ནི་ཚུ་གི་ནད་རྟགས་ཚུ་འབྱུང་པ་ཅིན་
ནད་འདི་ག་ཅི་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྣ་ཆམ་གྱི་རྟགས།', false, 1), ('B', 'ཡ་ཁྲག་ནད་ཀྱི་རྟགས།', false, 2), ('C', 'ཡ་སྲིན་ནད་ཀྱི་རྟགས།', false, 3), ('D', 'རླུང་སྣར་ཞུགས་པའི་རྟགས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁལ་མ་བསྣད་འགྲམ་ཆུ་སྲི་ཚ་སྦོས་དང་།། ཡ་མ་ནག་པོའི་སྲིན་ནད་སེལ་བར་བྱེད།། ཟེར་མི་སྨན་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གུར་གུམ་ ༡༣།', false, 1), ('B', 'འཆི་མེད་སྲིན་སེལ།', false, 2), ('C', 'གམ་ཕྱེ་དམར་པོ།', false, 3), ('D', 'ཡ་སྨན་རྡོ་རྗེ་རབ་འཇོམས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་ནད་ཀུན་ལ་དུས་མཐའི་མེ་ལྟ་བུ།། ཁྱད་པར་ཕོ་བའི་མེ་དྲོད་སྐྱེད་པའི་མཆོག། ཟེར་མི་སྨན་འདི་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སེ་འབྲུ་ ༨ པ།', false, 1), ('B', 'སེ་འབྲུ་ ༥ པ།', false, 2), ('C', 'སེ་འབྲུ་ཉི་དཀྱིལ།', false, 3), ('D', 'སེ་འབྲུ་གདངས་གནས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕྱི་ཡི་ནད་ནི་སྦྲུལ་ཤུན་ལྟ་བུར་འབྱེད།། ནང་ནད་བ་མོ་ཉི་ཤར་ཉིད་དང་མཚུངས།། ཟེར་མི་སྨན་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རུ་རྟ་ ༦ པ།', false, 1), ('B', 'ཅོང་ཞི་ ༦ པ།', false, 2), ('C', 'ཟླ་ཤེལ་བདུད་རྩི་མ།', false, 3), ('D', 'བདེ་བྱེད་སྙོམས་ལྡན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་ནད་ཕྱི་ནང་གསང་གསུམ་མ་ལུས་སེལ།། ཟེར་མི་སྨན་འདི་་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨ་གར་ ༣༥།', false, 1), ('B', 'ཨ་གར་ ༨་པ།', false, 2), ('C', 'སྣུམ་ཚུགས།', false, 3), ('D', 'ཤིང་ཀུན་ ༢༥།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁུ་བྱུག་སྐད་ལྟར་སྦོམ་ལ་རིང་བར་འཕར་བའི་རྩ་འདི་ ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མེ་ཁམས་སྙིང་རྩ།', false, 1), ('B', 'ལྕག་ཁམས་བློ་རྩ།', false, 2), ('C', 'ཆུ་ཁམས་མཁལ་རྩ།', false, 3), ('D', 'ཤིང་ཁམས་མཆིན་རྩ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་གིས་སླབ་པའི་ནད་རྟགས་ནང་ལུ་ ཕོཝ་སྦོ་ནི་དང་སྟོང་སྒྲེག་ལངས་ནི། ལྕགས་ལ་སོགས་པ་གིས་འབྲབ་དོ་བཟུམ་
བཟོད་མ་ཚུགསཔ་སྦེ་ན་ནི། སྟོང་སྐྱུག་ལངས་ནི། ཡང་ཅིན་ཕོཝ་སྒྲ་དང་བཅསཔ་སྦེ་འུར་འཁྲོག་འབད་དེ་བཤལ་ནི་ཚུ་འབྱུང་པ་ཅིན་
ནད་གཞི་ག་ཅི་གི་སྨན་གཏང་ནི་སྨོ་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕོ་རླུང་།', false, 1), ('B', 'ཕོ་བའི་བད་ཀན།', false, 2), ('C', 'ཕོ་བ་དུག་ཐབས།', false, 3), ('D', 'ཕོ་བར་མཁྲིས་པ་ལྷུངས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༡༨ སྤྱི་ཟླ་ ༡༠ པའི་སྤྱི་ཚེས་ ༧ ལུ་སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ཨཔ་གཅིག་ ཕྱི་པའི་སྨན་བཅོས་འབད་
དེ་འབད་རུང་དྲག་མ་ཚུགས་པར་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་འོང་ནུག དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་བའི་ཐོག་ལས་བརྟག་
དཔྱད་འབད་བའི་སྐབས་ ནག་རྟགས་ནང་ལུ་ ལག་པའི་སོར་མོའི་ཆུ་བ་ཚུ་བཀུམས་ཏེ་ལགཔ་སྤར་ནི་གི་བྱ་བ་ཉམས་འགྱོ་ནི་དང་
དེའི་རྩ་དང་ཆུ་བ་བརྒྱུད་དེ་ན་ཟུག་འབྱུངམ་ཨིན་མས། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་ཅིག་གི་ནད་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲེག་ནད།', false, 1), ('B', 'གྲུམ་བུའི་ནད།', false, 2), ('C', 'རླུང་ནད་བི་ཤ་ཙི།', false, 3), ('D', 'རྩ་དཀར་གྱི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་སྨན་ཡིག་རྙིངམ་གཅིག་འབག་སྟེ་ཁྱོད་འབད་སར་འོང་ནུག སྨན་ཡིག་དེ་ནང་ལུ་ ཧེ་མའི་དྲུང་འཚོ་གཅིག་གིས་ ཕོ་
བའི་ནད་སྦེ་ངོས་འཛིན་འབད་ནུག། ཨིན་རུང་དྲུང་འཚོ་འདི་གིས་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན་སྨན་ཡིག་ནང་བཀོད་དེ་མེདཔ་ལས་
ཁྱོད་ཀྱིས་ནད་གཞིའི་ཨང་རྟགས་བཀོད་།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཅཁ ༠༠།', false, 1), ('B', 'ཅཆ ༠༠།', false, 2), ('C', 'ཇམ ༠༠།', false, 3), ('D', 'ཇཙ ༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་པའི་ཤེས་པ་སྔར་ལས་དད་པ་ཆེ་བ་དང། ཤེས་པ་རྒྱ་ཆེ་ཞིང་བློ་སྟོབས་སོགས་ཆེ་བ། ལུས་དང་ངག། ཡིད་གསུམ་ཀའི་སྤྱོད་
པ་སྔར་ལས་འགྱུར་ལྡོག་སྣ་ཚོགས་འབྱུང་ཞིང་ གཞན་ཡང་དུས་རྟག་ཏུ་བློ་སེམས་མི་བདེ་བ་དང། སྤྲོ་འཐུང་བ། ཤེས་པ་མི་བརྟན་
པར་འཕྱོ་ཞིང་ལྡིང་བ། ཕྱི་ཡུལ་ཚིགས་པ་དྲུག་བདུན་དང་དཀར་ནག་མཚམས་སུ་བརྫི་ན་ན་བ་དང་། རུས་ཚིགས་ཀུན་ཀྱང་ངེས་མེད་
ན། གཡལ་འབྱུང་བ་དང་སྟོང་སྐྱུག་བྱེད་པ། ཡན་ལག་རེངས་ཤིང་སྒྱིད་པ་སྐྱུར་བ། ཤུས་རིང་འདེབས་པ། ཁམས་མི་བདེ་ཞིང་སེམས་
འཚུབ་པ་སོགས་ཀྱི་ནད་རྟགས་བྱུང་པ་ཅིན་་་་་་་་་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྷའི་གདོན།', false, 1), ('B', 'དྲི་ཟའི་གདོན།', false, 2), ('C', 'ལྷ་མིན་གྱི་གདོན།', false, 3), ('D', 'འབྱུང་པོའི་གདོན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིག་སོགས་དབང་པོ་རྣམས་དང་བློ་གསལ་ཞིང་ སེམས་འཛིན་གྱི་ལས་ལ་སོགས་པ་སྒྲུབ་མི་ཉེས་པ་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་།', false, 1), ('B', 'མཁྲིས་པ།', false, 2), ('C', 'བད་ཀན་།', false, 3), ('D', 'འདུས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྩ་རོ་མ་དང་འབྲེལ་བ་ཡོད་མི་རླུང་འདི་་་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྲོག་འཛིན།', false, 1), ('B', 'འགྱེན་རྒྱུ།', false, 2), ('C', 'མེ་མཉམ།', false, 3), ('D', 'ཁྱབ་བྱེད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐོག་མར་གློ་བར་ཁྲག་དང་ཆུ་སེར་རྒྱས་ནས་རྨ་འདོན་པ། ཐོར་པ་མང་པོ་སྐྱེས་ནས་ཡུན་ལོན་པ་ན་ རྣག་ཏུ་སྨིན་པ། གློ་མིག་ནས་
རྣག་གི་ལུད་པ་ཤ་རུལ་དང་རྣག་ཏུ་འབྱུང་བ། ཡང་ན་སྔོན་པོ་ལྦུ་བ་ཅན་ལུ་བ། ནད་རྟགས་དེ་ཚུ་ཚངམ་སྦེ་ཡོད་པ་ཅིན་ གློ་ནད་ག་ཅི་
ཟེར་མི་འདི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གློ་གཅོང་གི་རྟགས།', false, 1), ('B', 'གློ་རྒྱས་ཀྱི་རྟགས་ཨིན།', false, 2), ('C', 'གློ་ནད་ཐེས་པོའི་རྟགས་ཨིན།', false, 3), ('D', 'གློ་ནད་བུང་ཚང་གི་རྟགས་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཕྱི་པའི་སྨན་ཁང་མེད་སར་ ཁྱོད་ར་རྐྱངམ་ཅིག་སྡོད་པའི་སྐབས་ མི་གཅིག་དྲན་མེད་བརྒྱལ་ཏེ་ ཁྱོད་ཀྱིས་སྨན་བཅོས་འབད་དགོ་
པ་ཅིན་ གློ་འབུར་གྱི་སྨན་བཅོས་ག་དེ་སྦེ་འབད་ནི།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁོང་སྨན་གཏང་ནི།', false, 1), ('B', 'ནདཔ་འདི་ལོག་ཁྱིམ་ནང་བཏང་ནི།', false, 2), ('C', 'ཉེ་འདབས་ཀྱི་ཕྱི་པའི་དྲུང་འཚོ་ལུ་མཐོ་གཏུགས་འབད་ནི།', false, 3), ('D', 'གསོ་བ་རིག་པའི་གཞུང་ལྟར་དུ་ རྐང་ལག་གི་མཐིལ་ཚུ་ལུ་སྐུ་མཉེ་རྐྱབ་ནི།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ནད་རྟགས་ནང་ལུ་ ཐོད་རུས་སྨུག་ནག་གི་མདོག་དང་། སྐྲངས་རྨ་སྲབ་པ་ཞིག་གིས་ཁྱབ་རྒྱ་ཆེ་བ་ནི་ མཛེ་ནད་ག་ཅི་ཟེར་མི་འདི་སྨོ?
༼སྐུགས་ ༥༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མཛེ་ནད་ བད་གྱུར་གླང་ཤུ་ཡང་ཟ་གི་ནད་རྟགས་ཚངམ་སྦེ་བྲིས། ༼སྐུགས་ ༥༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཕོག་ས་ངན་པའི་མགོ་རྨ་གི་གནས་ཀྱི་མིང་ལྔ་ གཞུང་བཞིན་བྲིས། ༼སྐུགས་ ༥༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'གློ་བ་རྩིབ་ལ་མཚོན་ཕོག་ན་ ཞག་ག་དེམ་ཅིག་ལུ་འཆི? ༼སྐུགས་ ༥༽', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༡༽ གསོ་བ་རིག་པ་ལས་གདོན་ནད་ཟེར་མི་འདི་འགྲེལ་བཤད་རྐྱབ། (སྐུགས་ ༡༠)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༢༽ གདོན་ཆེན་ ༡༥ ལས་ གདོན་གང་རུང་ ༡༠ གྱི་མིང་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༣༽ འབྱུང་པོ་སྨྱོ་བྱེད་ཀྱིས་ཟིན་པའི་ནད་རྟགས་ གསོ་བ་རིག་པ་བལྟར་དུ་བྲིས། (སྐུགས་༡༠)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༤༽ བགེགས་རིག་ ༡༠༨༠ གི་རྐང་གྲངས་ གསུམ་ལུ་བསྡུས་ཚུལ་ཡོད་མི་འདི་ བཀོད། (སྐུགས་ ༩)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9, 972,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༥༽ གདོན་ནད་ཀྱི་རྒྱུ་རྐྱེན་ གཞུང་བཞིན་གྲངས་ཁ་ ༦ ཙམ་ལས་མ་ཉུང་བར་བྲིས། (སྐུགས་ ༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༦༽ སེམས་ཁམས་ནད་དང་འབྲེལ་བ་ཡོད་པའི་ རླུང་གི་མིང་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྤྱིར་བཏང་འཛམ་གླིང་ནང་ལུ་ དེ་སང་རྒྱལ་ཁབ་ཡར་རྒྱས་ཀྱི་ལམ་ལུགས་དང་སྟུན་ སེམས་ཁམས་ཀྱི་ནད་ཐོབ་མི་གྲངས་ཁ་ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། སེམས་ཁམས་ནད་ཟེར་མི་འདི་ གྲི་མ་འདྲེ་འཛིན་ལྟར་བློ་འཁྲུལ་བའི་རྣམ་རྟོག་གིས་ ཡིད་ཀྱི་
ཤེས་པ་སོགས་བསམ་པའི་སྣང་ཚུལ་རྒྱུན་ལྡན་ནམ་རང་བབས་སུ་སྡོད་དུ་མི་ཚུགས་པར་གཞན་དབང་གི་གནས་སུ་ཕྱིར་གདོན་པར་བྱ་བའི་
ནད་རིགས་ཏེ་ འབྲས་བུའི་མིང་རྒྱུར་བཏགས་ནས་གདོན་ནད། ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་སེམས་ཁམས་ནད་ཟེར་ངོས་འཛིན་འབད་དེ་
ཡོདཔ་ཨིན། ལོ་བསྟར་གསོ་བའི་དུས་དེབ་དང་འཁྲིལ་བ་ཅིན་ སྤྱི་ལོ་༢༠༡༧ ལས་༢༠༢༡ཚུན་ ལོ་ལྔ་ནང་ལུ་ འཇིགས་མེད་རྡོ་རྗེ་དབང་
ཕྱུག་གཙོ་བསྟེན་སྨན་ཁང་ལུ་ སེམས་ཁམས་ནད་ཐོབ་མི་ ཡོངས་བསྡོམས་ ༢༥༤༨ ལས་ ༡༧༡༧ ཕོ་སྐྱེས་ དང་ ༨༣༡ ཨམ་སྲུ་ཨིན་
མས། དེ་བཟུམ་སྦེ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལྟེ་བའི་ ཕྱི་ནད་སྨན་བཅོས་སྡེ་ཚན་གྱི་ཐོ་དེབ་དང་འཁྲིལ་བ་ཅིན་ སེམས་ཁམས་ནད་
ཐོབ་མི་ ནདཔ་ ༩༨༠ ཐོ་བཀོད་འབད་ས་ལས་ བརྒྱ་དཔྱའ་ ༨༠ ལྷགཔ་ཅིག་ཨམ་སྲུ་ཚུ་ཨིན་མས།

༧༽ ནང་པའི་གསོ་བ་རིག་པ་ལས་ སེམས་ཁམས་ནད་དྲག་ཚུགས་པའི་ དཔྱད་ཀྱི་གསང་དམིགས་ ༥ ལས་མ་ཉུངམ་བྲིས་
(སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case1', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༡༽ བཀོད་རྒྱ། དྲི་བ་ ༡.༡ ལས་ ༡.༦ ཚུན་ དྲི་ཤོག་མཇུག་ལུ་ཟུར་སྦྲགས་སྦེ་ཡོད་པའི་ སྨན་བཅོས་བཀོད་འཛིན་ལག་ལེན་འཐབ་ནི།
གོང་གི་གནད་དོན་ལུ་གཞི་བཞག་སྟེ་ ཟུར་སྦྲགས་སྦེ་ཡོད་པའི་སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ཚུལ་དང་མཐུན་ཏོག་ཏོ་སྦེ་བཀང་སྟེ་ ནདཔ་
འདི་སྨན་ལེན་པར་གཏང་ད། སྨན་ཡིག་འདི་སྨན་སྤྲོད་ཁང་ནང་ལྷོདཔ་ད་ སྨན་སྤྲོད་མི་ཚུ་མགུ་ཐོམ་མ་དགོ་པར་སྨན་སྤྲོད་ཚུགསཔ་སྦེ་དགོཔ་
ཨིན། དྲི་བ་ཨང་གྲངས་ ༡.༡ ལས་ ༡.༦ ཚུན་ སྨན་བཅོས་བཀོད་འཛིན་ལུ་བཀང་ཞིནམ་ལས་ ལན་ཤོག་དང་ཅིག་ཁར་སྦྲགས་བཞག་
གནང་།
༡.༡༽ མོ་གི་ནད་འདི་ངོས་འཛིན་འབད་ཞིནམ་ལས་ གསང་རྟགས་ཚུལ་མཐུནམ་སྦེ་བཀོད། (༦)
༡.༢༽ མོ་གི་ནད་དང་འཁྲིལ་ཏེ་ ཉིནམ་གཅིག་ལུ་སྨན་ཐུན་གསུམ་ དྲོ་པ་ ཉི་མ་ ཕྱི་རུ་སྦེ་བཏང་། (༨)
༡.༣༽ དཔེར་ན་ དྲོ་པ་གི་སྨན་འདི་བསྐོལ་ཏེ་འཐུང་ནིའི་ཨིན་པ་ཅིན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ག་དེ་སྦེ་འབྲི་ནི་? མ་འཛོལ་བར་ཁ་
གསལ་སྦེ་བྲིས། (༤)
༡.༤༽ ཕྱི་རུའི་སྨན་འདི་ བཟི་སྨན་གཅིག་ཨིན་པ་ཅིན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ ཚུལ་མཐུནམ་སྦེ་བཀོད་ཞིནམ་ལས་སྨན་ལེན་པ་
བཏང་། (༦)
༡.༥༽ ཨམ་འདི་གློ་འབརཝ་མས་ གློ་སྨན་འཐུང་ནི་གཅིག་ཡང་སྤྲོད་ད། (༣)
༡.༦༽ བྱུག་སྨན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་བཀོད་ཐངས་ག་དེ་སྦེ་སྨོ? (༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30, 3240,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 1, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2022-form.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 18.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 7.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 4.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༢༽ གོང་གི་ནད་ལྡང་བའི་དུས་ག་ཅི་ཨིན་ན་ ངོས་འཛིན་འབད། (༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༣༽ ཁ་ཁ་ ཟེར་མི་འདི་རྫོང་ཁའི་ནང་འགྲེལ་བཤད་བརྐྱབ། (༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༤༽ གོང་གི་ནད་འདི་ ཚ་གྲང་གཉིས་ལས་ག་ཅི་ཨིན་ན? (༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༥༽ འོག་ལུ་བཀོད་དེ་ཡོད་པའི་གནད་དོན་ཚུ་ ཨིན་ (√) མིན་(×) གྱི་རྟགས་བཀལ། (༧ )
༡༽ ཨམ་ལེགས་མོ་ཀྱི་ནད་འདི་ལྟར་སྣང་འཕྲལ་གྱི་ནད་ཨིན། ( )
༢༽ འཕར་རྩ་དྲག་པར་སྦེ་འོང་། ( )
༣༽ མེ་དྲོད་ཆུང་བ་ མ་ཞུ་བའི་ནད་ཀུན་གྱི་རྒྱུ་ཨིན། ( )
༤༽ ཨམ་ལེགས་མོ་སྤྱི་གཙུག་ལུ་གསེར་བཅོས་འབད་ནུག ( )
༥༽ སྲོད་ཀྱི་དུས་འདི་ དྲོ་པ་ཉིམ་མ་ཤར་བའི་དུས་ཨིན། ( )
༦༽ ཁ་ལ་རོ་ཁ་བ་ཚོར་མི་འདི་གྲང་བའི་མངོན་རྟགས་ཨིན། ( )
༧༽ མོ་གི་ནད་ལུ་ ད་རེས་གསེར་བཅོས་འབད་བཏུབ། ( )', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7, 756,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 4.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༦༽ ཨམ་དགའ་ལེགསམོ་གི་ ནད་གསོག་པའི་དུས་ ནམ་ཨིན་ན? དུས་ཀྱི་མིང་དང་ ཟླཝ་བྲིས་ (༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

སྤྱི་ལོ་ ༢༠༢༢ ཟླ་ ༡༠ པའི་ ཚེས་ ༡༥ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ ཐིམ་ཕུག་འབྱུང་གཞི་ན་ལས་ སྐྱེས་ལོ་
༥༠ ང་གྲངས་ནང་འབད་མི་ ཨམ་དགའ་ལེགས་མོ་ཟེར་མི་འདི་ དྲུང་འཚོ་ཀརྨ་འབད་སར་འགོ་དང་པ་འོང་པའི་སྐབས་ལུ་ མགོ་བོ་དང་
ཚིགས་གཞི་ བྱིན་པའི་ཉྭ་ཚུ་ན་བ། རོ་སྟོད་མི་བདེ་བ་ བརླ་རྐང་དང་རྐེད་པ་བརྡུངས་སྙམ་བྱེད་པ། ཁ་ཁ་ལ་དང་ག་མི་བདེ་བ། གྲང་ཤུམ་
བྱེད་པ། སྲོད་ཀྱི་དུས་ལུ་ཤ་ཚ་ཞིང་རྨི་ལམ་ཟ་ཟི་མང་བའི་རྟགས་དང་བཅས་བདུན་ཕྲག་གཅིག་དེ་ཅིག་སོང་ཡི་ཟེར་ཨིན་མས།

༧༽ རོ་སྟོད་ཟེར་སླབ་པའི་སྐབས་ རོ་སྟོད་ནང་གཟུགས་ཀྱི་ཆ་ཤས་ག་དང་ག་ར་ཚུདཔ་སྨོ? ༤ གི་མིང་བྲིས། (༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2022 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Traditional Medicine", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2022-case2', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2022 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
commit;

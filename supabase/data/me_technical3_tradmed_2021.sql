-- ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers
begin;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'drungtsho') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉིནམ་དག་པ་ཅིག་གི་ཧེ་མ་ ནང་སྨན་ལྟེ་བ་ནང་ལུ་ ནདཔ་གཅིག་ལུ་དྲུང་འཚོ་གིས་ ལག་པའི་རྩ་བལྟ་བའི་སྐབས་ རྩའི་
འཕར་ ཚུལ་ཡང་ རྩ་རྒྱུད་ཕྲ་ལ་ མགྱོགས་པར་འཕར་བ། རླུང་ལྟར་བརྟག་མི་ཐུབ་པར་གཡོ་བ་སྦེ་འཕརཝ་མས་ཟེར་ཨིན་མས།
ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ རྩ་འདི་ག་ཅི་ནད་ཀྱི་རྩ་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཚ་བ་སྨིན་པའི་རྩ།', false, 1), ('B', 'ཁྲག་རླུང་གི་རྩ།', false, 2), ('C', 'ཚ་བ་མ་སྨིན་པའི་རྩ།', false, 3), ('D', 'ཚ་བ་ལུས་ཀུན་རྒྱས་པའི་རྩ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༢༡ སྤྱི་ཟླ་ ༩ པའི་སྤྱི་ཚེས་ ༢༣ ལུ་ ས་གནས་མཐའ་ཟུར་ཅིག་ནང་ལུ་ དྲུང་འཚོ་གཅིག་འབད་སར་ ཚབ་ཆེན་
གྱི་ནདཔ་གཅིག་འོང་སྟེ་ ནད་རྟགས་སླབ་མི་ནང་ལུ་ ནདཔ་འདི་ ལྷེན་སྣའི་འོག་ལུ་ན་གཟུག་གླང་ཐབས་སུ་ཤུགས་སྦེ་རྐྱབ་མས་
ཟེར་ཨིན་མས། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལོང་གི་གླང་ཐབས་ཨིན།', false, 1), ('B', 'རྒྱུ་མའི་གླང་ཐབས་ཨིན།', false, 2), ('C', 'ཕོ་བའི་གླང་ཐབས་ཨིན།', false, 3), ('D', 'མཆིན་པའི་གླང་ཐབསཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'གདོང་དང་ལུས་ཀྱི་བཀྲག་མདངས་ཉམས་ གློ་སྙིང་མི་བདེ་བ་ ལྟག་པའི་ཤ་གྲིམ་ཆད་དོ་བཟུམ་མའི་འཚོར་སྣང་འབྱུང་བ།
ལུས་ཀྱི་ཁྲག་རྩ་ཚུ་སྦོ་སྟེ་སྲ་བར་གྱུར་བ་ ན་ཟུག་ཡོད་པ་ཅིན་་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩ་ཏྲེམ་གྱི་ནད་ཨིན།', false, 1), ('B', 'ཆུ་ཏྲེམ་གྱི་ནད་ཨིན།', false, 2), ('C', 'ཏྲེམ་དཀར་གྱི་ནད་ཨིན།', false, 3), ('D', 'ཏྲེམ་ནག་གི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་འདི་མིག་གིས་བལྟ་བའི་སྐབས་ ལུས་དབྱིབས་སྒུར་པ་ ཤ་སྐེམ་པ་ མདོག་སྔོ་བ་ སྨྲ་བ་མང་། གྲང་ལྷགས་མི་བཟོདཔའི་
ཁར་འགྲྲོ་བའི་ཚེ་སྒྲ་དང་བཅས་འགྲྲོ་བ། ནོར་མེད་པའི་ཁར་ཚེ་ཡང་ཐུང་བ། གཉིད་སྲབ་པ་དང་ལུས་བོངས་ཆུང་བ། ཞབས་བྲོ་དང་
དགོག་བྲོ་འབད་ནི་ལུ་དགའ་བ་ དེ་མ་ཚད་འཐབ་མོ་མདའ་ལ་དགའ་བའི་མི་མཐོང་པ་ཅིན་ མི་འདི་ག་ཅི་གི་མཚན་ཉིད་ཤས་ཆེ་
བའི་མི་སྦེ་ངོས་འཛིན་ནི་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་དང་ལྡན་པའི་མི།', false, 1), ('B', 'མཁྲིས་པ་དང་ལྡན་པའི་མི།', false, 2), ('C', 'བད་ཀན་དང་ལྡན་པའི་མི།', false, 3), ('D', 'རླུང་མཁྲིས་དང་ལྡན་པའི་མི།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་ཆེ་བའི་གུ་རླངས་པ་ཡང་ཆེ་བ། མགོ་ན་བ་ ཤ་ཚ་བ་ ཁ་ལུ་རོ་སྐྱུར་ཁ་བ། ལྕེ་སྟེང་ལུ་བད་
ཀན་ཆེ་བ་ སྣའི་སྒོ་སྐམ་པ། མིག་སྤྲིན་དམར་སེར་གཟེར་བ་གཅིག་ཏུ་འདྲིལ་བ། ནུབ་མོ་གཉིད་ཆུང་ལ་ ཉིན་པར་གཉིད་
ལོག་མི་ཐུབ་པ། སྣབས་ལུད་དམར་སེར་འབྱུང་བའི་ཁར་ དེའི་རོ་ཡང་ཚ་བྲོ་ཆེ་བ་ སྐོམ་དད་ཆེ་བས་ཆུ་འདོད་པ། ཟེར་བའི་
རྟགས་འདི་ཉེས་པ་གསུམ་ལས་ག་འདི་འཁྲུགས་པའི་རྟགས་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 1), ('B', 'མཁྲིས་པ་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 2), ('C', 'བད་ཀན་འཁྲུག་པའི་རྟགས་ཨིན།', false, 3), ('D', 'ཁྲག་མཁྲིས་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྟོན་ཟླ་གསུམ་འདི་ ཟླཝ་ ༧ ༨ ༩ ཨིན་པ་ཅིན་ ཟླཝ་འདི་ནང་ལུ་ཐ་མལ་ནད་མེད་ཀྱི་རྩའི་འཕར་ཚུལ་ག་དེ་སྦེ་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཐུང་ལ་རྩུབ་པར་འཕར།', false, 1), ('B', 'སྦོམ་ལ་རིང་བར་འཕར།', false, 2), ('C', 'འཇམ་ལ་དལ་བར་འཕར།', false, 3), ('D', 'ཐུང་ལ་འཇམ་པར་འཕར།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་ལོ་ ༤༥ ལངས་མི་ ཨཔ་རྡོག་པོ་ལ་གི་ནད་རྟགས་ནང་ལུ་ སྣ་ནང་གི་དབུགས་ཀྱི་རྒྱུ་བ་འགགས་པ། སྣ་ཆུ་ཉོག་པ་
འཛག་པ། སྣ་གིས་དྲི་མི་ཚོར་བ། མགོ་དང་གདོང་ལྕི་ཞིང་ནཝ་མས་ཟེར་ཨིན་མས། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་ཅི
ཨིན་མས།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡ་མ་མགོ་སྲིན།', false, 1), ('B', 'སྣ་སུབས་ཀྱི་ནད།', false, 2), ('C', 'སྣ་ནད་འབྲུམ་འཐོར།', false, 3), ('D', 'སྣ་འཆམ་སྨིན་པའི་དུས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཡ་མ་ཡ་སྲིན་གྱི་ནདཔ་ཅིག་ལུ་སྨན་བྱིན་ཏེ་ སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ ནད་གཞིའི་གསང་རྟགས་འབད་བ་ཅིན་ ག་
དེ་ སྦེ་འབྲི་ནི་སྨོ་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ངཀ༠༠།', false, 1), ('B', 'ངཀ༠༦།', false, 2), ('C', 'ངཀ༠༧།', false, 3), ('D', 'ངཀ༠༨།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནང་སྨན་ལྟེ་བ་ནང་ལུ་ དྲེག་ནད་ངོས་འཛིན་འབད་བའི་ཨ་རྒས་སྐྱེས་ལོ་ ༧༠ དོན་གྲངས་ནང་འབད་མི་ཅིག་ལུ་ དྲེག་ནད་
ཀྱི་སྨན་ དྲོ་པ་མཐུན་གཅིག་ ཉིན་མ་མཐུན་གཅིག་ ཕྱི་རུ་མཐུན་གཅིག་སྦེ་བཏང་པ་ཅིན་ ཉིནམ་གཅིག་ལུ་ཨ་རྒས་འདི་གིས་ སྨན་
མི་ལི་གཱ་རམ་ག་དེམ་ཅི་ཟ་ནི་ཨིན་མས་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མི་ལི་གཱ་རམ་༣༠༠༠།', false, 1), ('B', 'མི་ལི་གཱ་རམ་༣༥༠༠།', false, 2), ('C', 'མི་ལི་གཱ་རམ་༤༠༠༠།', false, 3), ('D', 'མི་ལི་གཱ་རམ་༤༥༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱུ་རྐྱེན་ བཤང་ལམ་བསྣད་དྲགས་པ། གདན་སྲབ་མོར་བཙོག་པུར་འདུག་པ། བཤང་གཅི་དང་འཕྱེན་ བཀག་པ་འམ་ནན་
གྱིས་བཙིར་བ། རྐང་འཁོར་ལ་ཡུན་རིང་དུ་བཞོན་པ། འོག་ལུ་ཡོད་པའི་ནད་ག་འདི་སྐྱེདཔ་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གཞང་འབྲུམ།', false, 1), ('B', 'གཞང་བླུགས།', false, 2), ('C', 'གཞང་སྲིན་གྱི་ནད།', false, 3), ('D', 'ཐུར་སེར་རླུང་འཁྲུགས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གཡའ་ཀྱི་ ༧ པ་འདི་མཁྲིས་པའི་ནད་དང་མཁྲིས་པ་ཀྵ་ཡ་ནག་པོའི་ནད་ལུ་ཕན། གཙོ་བཅོས་ མཁྲིས་པ་ཤ་སེར་
མིག་སེར་རམ་ཀྵ་ཡའི་ནད་ཚུ་ལུ་ཕན་ཐོགས་ཡོདཔ་ཨིན། སྨན་འདི་བཟྱི་མེད་དེ་འབད་རུང་བསིལ་ཡོད་པའི་སྨན་གཅིག་ཨིན།
ལྗིད་ཚད་འབད་བ་ཅིན་ ཕོ་ལེབ་/ཤུབ་ལྡན་རེ་གི་ གཱ་རམ་ ༠.༥ རེ་ཡོདཔ་ཨིན། སྨན་འདི་བཏང་ཐངས་ག་དེ་སྦེ་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲོ་པ་སྨན་ལེབ་ ༣་རེ།', false, 1), ('B', 'ཉིན་མ་སྨན་ལེབ་ ༣་རེ།', false, 2), ('C', 'ཕྱི་རུ་སྨན་ལེབ་ ༣་རེ།', false, 3), ('D', 'ལྟོ་གི་ཤུལ་ལས་སྨན་ལེབ་ ༣་རེ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ ཁ་ལྕེ་གྲེ་བ་སྐམ་ཞིང་ཡི་ག་མི་འོང་བ། ལྕེ་མྱུལ་ལ་སྐད་འགགས་པ། སྐོམ་ཇི་ཙམ་འཐུང་ཀྱང་ངོམས་པ་
མེད་པ། འོག་ལས་ཡོད་པའི་ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྐོམ་ནད།', false, 1), ('B', 'གུ་རམ་གྱི་ནད།', false, 2), ('C', 'སྐད་འགགས་ཀྱི་ནད།', false, 3), ('D', 'ཕྲན་ཚེགས་ཀྱི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ལུ་ ན་ཟུག་གི་ཚོར་བ་མེད་པར་གཟུགས་འགུལ་བསྐྱོད་འབད་ནི་གི་མཐུ་ཉམས་ནི་དང་ རིམ་གྱིས་གཟུགས་
ཕྱོགས་གཅིག་སྐམ་འགྱོ་བའི་ནད་རྟགས་ཚུ་བྱུང་པ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩ་དཀར་གྱི་ནད།', false, 1), ('B', 'གཞོགས་ཕྱེད་སྐམ་པ།', false, 2), ('C', 'ལུས་ཀུན་སྐམ་པ།', false, 3), ('D', 'ཕྱོགས་གཅིག་གུག་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨཔ་སངས་རྒྱ་ཀྱིས་སླབ་མིའི་ ནད་རྟགས་ནང་ལུ་ རྐང་ལག་སྐམ་ཁོལ་བྱེད་པ། ལྡང་དུབ་བྱེད་ཅིང་ཡང་ཡང་མེ་ལྟར་
འབར་བ། བརླ་དང་རྐེད་པ། པུས་མོའི་ཚིགས་དང་བྱིན་ཉྭ་རྣམས་གཟེར་བ། གང་གཟེར་བའི་གནས་ལ་ཟ་འཕྲུག་འབྱུང་བ། འགུལ་
བསྐྱོད་བྱེད་ཚེ་ཆག་སྙམ་བྱེད་ཅིང་ཚོར་བ་མེད་པ། ན་ཟུག་ཀྱང་ལྡང་དུབ་བྱེད་པ། ཁྱོད་ཀྱི་རྩ་བལྟ་བའི་སྐབས་ རྩ་ནི་སྣ་ཐུང་མཁྲང་ལ་
གྲིམས་པར་འཕར་བ། ཆུ་བརྟག་ནང་ལུ་ངེས་མེད་ཚད་པ་འདྲ་བ་སྦེ་ཨིན་མས། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་མས?
ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྲུམ་བུའི་ནད།', false, 1), ('B', 'དྲེག་གི་ནད།', false, 2), ('C', 'ཆུ་སེར་གྱི་ནད།', false, 3), ('D', 'རྩ་དཀར་གྱི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ མགུ་ཏོག་ན་ནི་དང་། བརྗེད་ངས་ཆེ་ནི། ཤེས་པ་འཕྱོ་ཞིང་ལྡིང་ཟེར་ སེམས་བརྟན་ཏོག་ཏོག་མེད་པར་
འཕྱོ་ནི། དོན་དག་ག་ནི་ཡང་མེད་པར་སེམས་སྐྱོ་ནི། རེ་ཅིག་སྐབས་བློའོ་ག་ཅི་ཡང་མ་དྲིས་རུང་མུ་ཅོར་ཟེར་བློའོ་མར་མུར་ལེ་ཤ་སླབ་
ནི། རེ་ཅིག་སྐབས་བློའོ་དྲིས་རུང་ལན་སླབ་ནི་མེདཔ། མ་ཧན་པའི་བློའོ་དང་ཚི་གོ་བའི་སྐབས་འདྲོགས་སྣང་འབྱུང་ནི་དང་ཤུ་ཡིས་
འདེབས་ཟེར་ཧུཤ་ཟེར་བའི་སྒྲ་འཐོན་ནི། ནད་འདི་ལྕི་སུ་ལྕི་སུ་འགྱོ་ནི། དབུགས་ཐུང་ཀུ་འགྱོ་ནི། གཉིད་ལོག་མི་ཚུགས་ནི། དོན་ཧིང་
སྟོངམ་འགྱོཝ་བཟུམ་ཚོར་ནི། ཁོད་སྟོད་གང་ནི་དང་ཁྱད་པར་བྲང་གཞུང་དཀར་ནག་མཚམས་དང་ཚིས་པ་དྲུག་པ་བདུན་པ་ཚུ་ན་བ་
ཅིན་ སྙིང་ནད་ག་ཅི་ཟེར་མི་འདི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྙིང་འཕྱོས།', false, 1), ('B', 'སྙིང་ཆུའི་ནད།', false, 2), ('C', 'རླུང་གི་སྙིང་གཟེར།', false, 3), ('D', 'སྙིང་ལ་ཚ་བ་རྒྱས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཉིནམ་གཅིག་དྲུང་འཚོ་ཁྱོད་འབད་སར་ ནདཔ་གཅིག་ གློ་བུར་དུ་ཕོ་བ་ན་ཟུག་ཆེ་ཞིང་ཕོ་བའི་ཤ་སྒྲིམ་པ་དང་། འཕར་རྩའི་
ཤེད་དང་རྣ་བའི་མཁྲང་ཆ་ཉམས་པ། མིག་གི་རྫི་མ་ཐུར་དུ་ཞོམ་པ། གྱེན་དུ་སྐྱུགས་ཅིང་ཐུར་དུ་བཤལ་བ། ཉྭ་རྣམས་འབྲོས་ཤིང་བ་
སྤུ་ལྡོག་པ་བཅསཀྱི་རྟགས་བྱུང་ནུག ནད་འདི་ག་ཅི་ཨིན་ཟེར་ངོས་འཛིན་འབད་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཕོ་བའི་གླང་འཐབ།', false, 1), ('B', 'ཕོ་བའི་གཉན་གླང་ཆེ་བ།', false, 2), ('C', 'ཕོ་བའི་གཉན་གླང་འབྲིང་།', false, 3), ('D', 'ཕོ་བའི་གཉན་གླང་ཆུང་བ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མ་ཞུ་བའི་ནད་རྟགས་ནང་ལུ་ ཟས་ཀྱི་རོ་ལྕེར་མི་ཚོར་བ། ཕོ་བ་འཚིངས་ལ་སྒྲེག་ཅིང་སྐྱུག་པ། ཟས་གང་མ་ཞུ་བའི་རིགས་
ཀྱིས་ལྷག་པར་ན་བ། གོང་གི་མ་ཞུ་བའི་ནད་རྟགས་འདི་་་་་', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྭངས་མ་མ་ཞུ་བའི་རྟགས་ཨིན།', false, 1), ('B', 'སྙིགས་མ་མ་ཞུ་བའི་རྟགས་ཨིན།', false, 2), ('C', 'མ་ཞུ་སྦེ་སྣབས་ཀྱི་རྟགསཨིན།', false, 3), ('D', 'མ་ཞུ་བསུད་ནད་ཀྱི་རྟགས་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་སྨན་ཡིག་རྙིངམ་གཅིག་འབག་སྟེ་ ཁྱོད་འབད་སར་འོང་ནུག། སྨན་ཡིག་དེ་ནང་ལུ་ ཧེ་མའི་དྲུང་འཚོ་
གཅིག་གིས་དྲོ་པ་སྨན་ཐང་ཆེན་ ༢༥ ཐུན་གཅིག་དང་ ཉིན་མ་བྲག་ཞུན་ ༩ པ་ཐུན་གཅིག་ ཕྱི་རུ་རྟ་ ༦ པ་དང་ཁྱུང་ལྔ་
སྨན་གཉིས་སྡེབ་འབད་ཐུན་གཅིག་བཏང་ནུག། ཨིན་རུང་དྲུང་འཚོ་འདི་གིས་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན་སྨན་ཡིག་ནང་
བཀོད་ དེ་མེདཔ་ལས་ ཁྱོད་ཀྱིས་ནད་གཞིའི་ཨང་རྟགས་བཀོད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཅཁ ༠༠།', false, 1), ('B', 'ཅཆ ༠༠།', false, 2), ('C', 'ཇམ ༠༠།', false, 3), ('D', 'ཇཙ ༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་རུ་ཏོ་ལྷང་ལྷང་ན་ནི་དང་། ཚིགས་ཚུ་ན་སྟེ་བརྐྱང་བསྐུམ་དང་ལམ་འགྱོ་ནི་ དེ་ལས་སྡོད་ནི་ལུ་དཀའ་
ངལ་འབྱུང་ནི། ཚིགས་པའི་ཁ་ཚུ་སྦོ་སྟེ་གཡའ་ནི་དང་ཤུ་ཐོར་འབྱུང་པ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་རུས་ལ་ཞེན་པ།', false, 1), ('B', 'ཆུ་སེར་རུས་ལ་ཞེན་པ།', false, 2), ('C', 'བད་ཀན་རུས་ལ་ཞེན་པ།', false, 3), ('D', 'མཁྲིས་པ་རུས་ལ་ཞེན་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཟུགས་ཀྱི་པགས་ཀོ་གི་མདོག་གཞན་ལུ་གྱུར་ཏེ་དཀར་ཐྱིག་ཁྲཝ་སྦེ་འཐོན་པ་ཅིན་ པགས་ནད་ག་ཅི་ ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཇཚ ༠༠།', false, 1), ('B', 'ཇཚ ༠༡།', false, 2), ('C', 'ཇཚ ༠༢།', false, 3), ('D', 'ཇཚ ༠༣།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བླ་གནས་ཕོག་པའི་སྐབས་ གཏར་ ལ་སོགས་པའི་དཔྱད་ཀྱི་རིགས་རྐྱབ་མ་བཏུབ་སྦེ་ཡོདཔ་ཨིན། དཔེར་ན་ ཚེས་བཞི་
ལུ་དཔྱད་བཅོས་འབད་དགོ་པ་ཅིན་ གཟུགས་ཀྱི་གནས་ག་ཏེ་ལུ་འཛེམ་དགོཔ་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དཔྱི་མིག།', false, 1), ('B', 'ལག་ངར།', false, 2), ('C', 'སྐེད་པར།', false, 3), ('D', 'རྐང་པའི་བོལ་གོང་།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ གཟུགས་གཡའ་སྟེ་པགས་ཀོ་གི་བཀྱག་སྔོ་ནག་ལུ་འགྱུར་བ། སྐྱ་དང་མིག་རྫིམ་ཚུ་འབུད་འགྱོ་བ།
གཟུགས་ཀྱི་སྟོབས་ཉམས་ཏེ་ཤ་སྐམ་འགྱོ་བ། སེན་མོ་གུ་ནག་ཐྱིག་ཆགས་ཆགས་པའི་ནདཔ་གཅིག་ཁྱོད་འབད་སར་འོང་
པ་ཅིན་ ཁྱོད་ཀྱིས་བལྟ་རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་བརྟག་དཔྱད་འབད་དེ་ནད་ག་ཅིག་ཟེར་མི་འདི་ངོས་འཛིན་འབད་དེ་སྨན་
སྤྲོད་ནི་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཁྲིས་ཤ་ལ་རྒྱས་པ།', false, 1), ('B', 'མཁྲིས་རུས་ལ་ཞེན་པ།', false, 2), ('C', 'མཁྲིས་པ་ཀྵ་ཡ་ནག་པོ།', false, 3), ('D', 'མཁྲིས་པགས་ལ་འགྲམས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'མ་ཞུ་བའི་ནད་དྲག་ཚུགས་པའི་སྨན་ལྔ་གི་མིང་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཚ་གྲང་འཁྲུགས་པའི་ནོར་འཁྲུལ་བསལ་ཐབས་ སྦྱོང་བྱེད་བརྟག་ཐབས་རྣམ་བཅུ་ག་ཅི་ར་ཨིན་ན? རེ་རེ་བཞིན་བྲིས།
(སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'གཞུང་ལས་གསུངས་པའི་འདུས་སོ་གསུམ་རེ་རེ་བཞིན་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'འཇམ་རྩི་བཏང་རུང་བའི་ནད་གཞི་གང་རུང་ ༥ གི་མིང་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༡༽ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ཨ་རྒས་ཀརྨ་འདི་ ནད་ག་ཅི་གིས་ན་དོ་བཟུམ་ཅི་འདུག? ནད་འདི་གི་གསང་རྟགས་བྲིས།
(སྐུགས་་་་༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༢༽ ཨ་རྒས་ཀརྨ་ལུ་ཕན་ཐོགས་པའི་སྨན་ ༤ གི་མིང་བྲིས། (སྐུགས་་་་༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༣༽ ཨ་རྒས་ཀརྨ་གི་རྩའི་འཕར་ཚུལ་དང་ལྕེ་ལུ་བལྟ་བ་ཅིན་ག་དེ་སྦེ་འོང? དྲི་ཆུ་བརྟག་པ་ཅིན་ དྲི་ཆུ་ག་དེ་སྦེ་འོང? དེ་སྦེ་
འོང་དགོ་པའི་རྒྱུ་མཚན་རེ་རེ་བཀོད། (སྐུགས་་་་༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༤༽ ཨ་རྒས་ཀརྨ་གི་ན་ཚོད་དང་རང་བཞིན་ག་ཅི་ཨིན་མས? (སྐུགས་་་་༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༥༽ ཨ་རྒས་ཀརྨ་གི་ནད་གཞི་འཇོམས་ཚུགས་པའི་དཔྱད་ག་ཅི་ར་སྨོ? ༢ བྲིས། (སྐུགས་་་་༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༦༽ ཨ་རྒས་ཀརྨ་གི་ནད་དྲག་ནི་ལུ་ཕན་པའི་ཟས་དང་གནོད་པའི་ཟས་ག་ཅི་ར་འདུག? བཞི་རེ་བྲིས། (སྐུགས་་་་༨)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8, 864,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༧༽ ཨ་རྒས་ཀརྨ་ནད་འདི་ལས་དྲག་དགོ་པ་ཅིན་ ཁྱོད་ཀྱིས་ཟས་སྤྱོད་སྤང་བླང་གི་བསླབ་བྱ་ཚུ་ག་ཅི་བཟུམ་བྱིན་ནི་སྨོ་? ལྔ་རེ་
བྲིས། (སྐུགས་་་་༡༠)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༨༽ ཨ་རྒས་ཀརྨའི་ནད་བཅོས་ནིའི་དོན་ལུ་ བཤད་རྒྱུད་སྟར་གསུངས་པའི་སྨན་བཅོས་འབད་ཐངས་ལམ་ལུགས་ཀྱིས་འགོ་རིམ་
མ་འཛོལ་བར་བཀོད། (སྐུགས་་་་༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 8, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༨༠ འགྱོ་མི་ཨ་རྒས་ཀརྨ་འདི་ ཕྱི་པའི་སྨན་ཁང་ནང་ལུ་ སྨན་བཅོས་ཡུན་རིངམ་སྦེ་བསྟེན་ཏེ་སྨན་བཅོས་འབད་དེ་
འབད་རུང་ དྲག་བསྐྱེད་ཆུང་ནི་འདི་གིས་ ནང་སྨན་ལྟེ་བའི་སྨན་ཁང་ནང་ལུ་འོང་པའི་སྐབས་ དྲུང་འཚོ་གིས་བལྟ་རེག་དྲི་གསུམ་གྱི་
ཐོག་ལས་ཞིབ་དཔྱད་འབད་ནུག། དྲི་བའི་ཐོག་ལས་བརྟག་པའི་སྐབས་ ཀརྨ་གིས་སླབ་མི་ནང་ ཁོ་གནས་གཅིག་ནང་ལུ་སྡོད་མ་
ཚུགས་པར་ སྤོ་ཡི་སྤོ་ཡི་འགྱོ་དགོ་མནོ་བས་ཁར་ཤུས་འདེབས་ཏེ་དབུགས་རིངམོ་འཐོན་པ། ཤེས་པ་ཡང་ཞིང་གཏད་མེད་དུ་འཕྱོ་བ་
མགུ་ཡུ་འཁོར་ཏེ་རྣམ་ཅོ་འུར་འཁྲོག་པའི་སྐད་འདོན་པ། ན་ཟུག་གནས་ངེས་མེད་དུ་སྤོ་སྟེ་ན་བ། གཟུགས་གང་སྟེ་བརྩེ་འདར་དང་
འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་གཟུགས་ག་ར་ལུ་ན་ཟུག་གིས་ཁྱབ་སྦེ་ན་བ། རྐངམ་ལགཔ་ཚུ་རེངས་ཏེ་འཁུམས་པ། ཤ་དང་
པགས་ཀོ་ཚུ་སོ་སོར་ཁ་ཕྱེ་དོ་བཟུམ་སྦེ་ན་བ། རུ་ཏོ་དང་རྐངམ་ཆག་དོ་བཟུམ་གྱི་ཚོར་བ་འོང་བ། གཟུགས་ཕར་ཚུར་སྤརཝ་ད་ལྷག་
པར་དུ་ན་ཟུག་ཆེ་བ་དང་བ་སྤུ་བརྩེ་རུམ་རུམ་འབད་བ། ནུབ་མོ་གཉིད་ལོག་མི་བཏུབ་པ། ཧཡེ་འཕྱར་བ། བྱ་རྨྱང་ཟེར་རྐངམ་ལག་
ཡང་ཡང་བརྐྱང་དགོ་མནོ་བ། དོན་དག་ག་ནི་ཡང་མེད་པར་ཙིགཔ་ཟ་བ། དཔྱི་རྐེད་དང་རུས་ཚིགས་ཚུ་བརྡུངས་དོ་བཟུམ་སྦེ་ནཝ་
མས་ཟེར་སླབ་ནུག།

༩༽ ཨ་རྒས་ཀརྨ་ལུ་ཕན་ཐོགས་པའི་དཔྱད་མ་འདྲཝ་རྐྱབ་སའི་གསང་དམིགས་ལེ་ཤ་ཡོད་པའི་ནང་ལས་ གསང་དམིགས་༥
གི་མིང་མ་འཛོལ་བར་བྲིས། (སྐུགས་་་་༡༠)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case1', 9, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༡༽ ནང་པའི་གསོ་བ་རིག་པ་ལས་འབད་བ་ཅིན་ ཁྲག་ཤུགས་མཐོ་མིའི་ནད་གཞི་འདི་གི་མིང་ག་ཅི་སྨོ་ ནད་གཞི་འདི་གི་གསང་
རྟགས་འབད་བ་ཅིན་ག་དེ་སྦེ་འབྲི་ནི་ཡོད། (སྐུགས་་་་་་་་་་་༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༢༽ ནང་པའི་དྲུང་འཚོ་ཚུ་གིས་ ནད་གཞི་འདི་ངོས་འཛིན་འབད་བའི་སྐབས་ རྩ་གི་འཕར་ཚུལ་ཚུ་ག་དེ་སྦེཡོདཔ་ཨིན་ན? སྨན་
ག་ཅི་ར་བྱིན་དོ་ག? (སྐུགས་་་་་་་༨)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8, 864,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༣༽ ཁྲག་ཤུགས་ཀྱི་ནད་ཡོད་པ་ཅིན་ གཞན་མི་ནད་ག་ཅི་ར་ཐོབ་སྲིད་ག? ནད་གཞི་ལྔ་གི་མིང་བྲིས། (སྐུགས་་་་་་་༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༤༽ ཁྲག་ཤུགས་ཡོད་པའི་མི་ལུ་ འཚོ་བ་ཟས་ཀྱི་ནང་ལས་ ཟས་དང་སྤྱོད་ལམ་གྱི་བསླབ་བྱ་ཚུ་ག་དེ་སྦེ་ར་བྱིན་ནི་སྨོ? གསུམ་
གསུམ་ལས་མ་ཉུངམ་ཅིག་བྲིས། (སྐུགས་་་་་་་་་་༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༥༽ ཁྲག་ཤུགས་ཡོད་པ་ཅིན་ ན་བའི་རྟགས་ཚུ་ག་དེ་སྦེ་ར་འཐོན་ནི་ཡོདཔ་སྨོ? ༥ བྲིས། (སྐུགས་་་་་་་༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༦༽ ཁྲག་ཤུགས་ཀྱི་ནད་འདི་ག་ཅི་སྦེ་ཐོབ་ཨིན་ན? ༥ བྲིས། (སྐུགས་་་་་་་༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༧༽ ཁྲག་ཤུགས་མཐོཝ་སྦེ་ཡོད་པ་ཅིན་ག་ཅི་སྦེ་ཉེན་ཁ་ཡོདཔ་སྨོ? རྒྱབ་ཁུངས་གསུམ་བཀལ། (སྐུགས་་་་་༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༨༽ སྤྱིར་བཏང་ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་གི་ལྕེ་ དྲི་ཆུ་ མིག་ཏོ་ གདོང་ཚུ་ལུ་བལྟ་བ་ཅིན་ མངོན་རྟགས་ཚུ་ག་དེ་སྦེ་ར་འོང?
རེ་རེ་ལས་མ་ཉུངམ་སྦེ་བྲིས། (སྐུགས་་་་་་་༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 8, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༩༽ ཁྲག་ཤུགས་མཐོ་བའི་ནད་འདི་ གསོ་བ་རིག་པ་ལས་ ཚ་གྲང་གཉིས་ག་གི་ཁོངས་སུ་གཏོགསཔ་སྨོ? (སྐུགས་་་་་་་༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 9, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

འཛམ་གླིང་ནང་ལུ་ ལོ་བསྟར་བཞིན་དུ་ མི་ས་ཡ་༧.༦ དེ་ཅིག་ཁྲག་ཤུགས་མཐོ་བའི་ནད་གཞི་ལུ་བརྟེན་ཤི་རྐྱེན་བྱུང་དོ་
ཡོདཔ་དང་ བརྒྱ་ཆ་ལས་འབད་བ་ཅིན་ འཛམ་གླིང་གི་མི་རློབས་༡༣.༥% དེ་ཅི་ཨིན་མས། ལོ་བསྟར་གསོ་བའི་གནས་དེབ་དང་
འཁྲིལཝ་ད་ འབྲུག་རྒྱལ་ཁབ་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་མིའི་གངས་ཁ་འདི་ འདས་པའི་ལོ་དག་པ་ཚུ་ནང་ལུ་ ཡར་
སེང་སོང་ཡོདཔ་དང་ དེ་ཡང་ སྤྱི་ལོ་༢༠༡༢ ལོ་ནང་ ཁྲག་ཤུགས་མཐོ་བའི་མི་གྲངས་༢༧༠༢༣ ཡོད་ས་ལས་ སྤྱི་ལོ་༢༠༡༦
ནང་ གངས་ཁ་འདི་༣༠༢༦༠ ལུ་ཡར་སེང་སོང་ནུག། ད་ལྟོ་ ཁྲག་ཤུགས་ཀྱི་གནས་ཚད་འདི་ གཞན་ནད་གཞི་ཚུ་དང་འཕྱདཔ་ད་
བརྒྱ་ཆ་ ༣༥.༧% སྦེ་ཡོདཔ་ཨིན། ནང་པའི་སྨན་ཁང་ནང་ལུ་ཡང་ ཁྲག་ཤུགས་མཐོ་བའི་ནདཔ་འོང་ནིའི་གངས་ཁ་དེ་ཡང་ ལོ་
བསྟར་བཞིན་དུ་ཡར་སེང་འགྱོ་དོ་ཡོདཔ་ཨིན། གནད་དོན་འདི་ལུ་བརྟེན་ གསོ་བའི་ལས་ཁུངས་དང་ འབྲུག་གཞུང་ལུ་ ཟད་འགྲྲོ་
ཐེབས་སྦེ་ར་ཕོག་དོ་ཡོདཔ་ཨིན།

༡༠༽ འོག་ལས་བཀོད་དེ་ཡོད་པའི་གནད་དོན་ཚུ་ ཨིན་༼√༽ མིན་༼×༽གྱི་རྟགས་བཀལ། དྲི་བ་འདྲ་བཤུས་བརྐྱབ་མི་
དགོ། (སྐུགས་་་་་་་༡༠)
ཀ) ཁྲག་ཤུགས་ཟེར་མི་འདི་ ཁྲག་གི་ལྡང་ཚད་ལས་ལྷག་འགྱོ་མི་ལུ་སླབ་ཨིན།
ཁ) ཁྲག་ཤུགས་ཟེར་མི་འདི་ ཁྲག་རྩ་གི་འཕར་ཚད་ཡར་སེང་འགྱོ་མི་ལུ་སླབ་ཨིན།
ག) ཁྲག་ཤུགས་ཀྱི་ནད་འདི་ གཅིག་གི་གཅིག་ལུ་མ་འབུ་བའི་ནད་གཅིག་ཨིན།
ང) ཁྲག་ཤུགས་ཀྱི་ནད་འདི་ མང་ཆེ་བ་ལོ་ན་རྒན་ཤོས་ཚུ་གི་ཐོབ་ཨིན།
ཅ) ཁྲག་ཤུགས་ཀྱི་ནད་ཡོད་པ་ཅིན་ ཧོན་ཚོད་ཟ་ནི་མི་འོང་།
ཆ) ཚད་ལྡན་གྱི་ཁྲག་ཤུགས་འདི་ ༡༢༠/༨༠ (120/80mm Hg) ཨིན།
ཇ) མཁལ་མའི་ནད་ཡོད་རུང་ ཁྲག་ཤུགས་མཐོཝ་སྦེ་འོང་།
ཉ) ཁྲག་ཤུགས་འདི་རླུང་དང་འབྲེལ་བ་ཡོད།
ཏ) ཚ་གང་དང་སྡུག་བསྔལ་གྱིས་ཁྲག་ཤུགས་འཛེགསཔ་ཨིན།
ཐ) གཟུགས་ཁར་ཚིལ་ལུ་བཏགས་མི་ལུ་རྟེན་ཁྲག་ཤུགས་ཀྱི་ནད་ཐོབ་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2021 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Traditional Medicine", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2021-case2', 10, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2021 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
commit;

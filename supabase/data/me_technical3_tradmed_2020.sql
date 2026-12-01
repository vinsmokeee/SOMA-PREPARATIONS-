-- ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers
begin;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'drungtsho') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༢༠ སྤྱི་ཟླ་ ༡༢ པའི་ཚེས་ ༣༡ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ཨཔ་དཔལ་
འབྱོར་ཟེར་མི་གཅིག་ ལག་མཐྱིལ་དང་སོར་མོ་འབྲེལ་བའི་ཆུ་བ་རྣམས་འཁུམས་པ། ལག་སོར་འགུལ་བསྐྱོད་ཀྱི་བྱ་བ་ཉམས་པ་བཅས་ཀྱི་
རྟགས་དང་ལྡན་པའི་ནདཔ་གཅིག་ཁྱོད་འབད་སར་ སྨན་བཅོས་འབད་བར་འོང་པ་ཅིན་ ནད་གཞི་ག་ཅི་ཨིན་ཟེར་ངོས་འཛིན་འབད་ནི་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩ་དཀར་གྱི་ནད།', false, 1), ('B', 'རླུང་གི་ནད་གཞི།', false, 2), ('C', 'གྲེག་གི་ནད་གཞི།', false, 3), ('D', 'གྲུམ་བུའི་ནད་གཞི།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་ལོ་ ལྔ་བཅུ་ང་གྲངས་ནང་འབད་མི་ནདཔ་གཅིག་ མགར་ས་གཞི་རྟེན་སྨན་ཁང་གི་ ནང་སྨན་སྡེ་ཕྲན་ནང་ལུ་འོང་སྟེ་ དྲུང་འཚོ་གིས་ཞིབ་
དཔྱད་འབད་བའི་སྐབས་ ནདཔ་ཟ་ཁམས་མི་བདེ་བ། གཟུགས་སྦོ་ཞིང་སྐྲངས་པ། གཟུགས་ཤ་ལུ་རྨེན་བུ་ཐར་ཐོར་སྦེ་སྐྱེད་པའི་མངོན་རྟགས་
ལྡན་པའི་ནདཔ་འོང་པ་ཅིན་ ནད་གཞི་འདི་ག་ཅི་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་ཤ་ལ་ཞུགས་པའི་རྟགས།', false, 1), ('B', 'རླུང་རྩ་ལ་ཞུགས་པའི་རྟགས།', false, 2), ('C', 'རླུང་ཚིལ་ལ་ཞུགས་པའི་རྟགས།', false, 3), ('D', 'རླུང་ཁྲག་ལ་ཞུགས་པའི་རྟགས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'རླུང་དང་ཁྲག་ ནད་པའི་པུས་མོ་ལུ་བབས་ནས་པུས་མོ་སྐྲངས་པ། ནད་དེ་གི་མིང་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གྲུམ་བུ།', false, 1), ('B', 'དྲེག་ནད།', false, 2), ('C', 'ཆུ་སེར་རྒྱས་པ།', false, 3), ('D', 'རླུང་ནད་ཅེ་སྤྱང་མགོ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', '[Question 6 is missing from the RCSC paper. Drungtsho: write a new multiple choice question here.]', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'Option A', false, 1), ('B', 'Option B', false, 2), ('C', 'Option C', false, 3), ('D', 'Option D', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨམ་ཆོས་སྒྲོན་འདི་ ཐྱིམ་ཕུག་རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ དྲུང་འཚོ་མཁས་མཆོག་གཅིག་གིས་ བལྟ་རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་
བལྟ་བའི་སྐབས་ མོ་གི་ན་ལུགས་ནང་ལུ་ ལུས་འདར་བ། ལུས་སྟོད་རྒྱངས་ཤིང་ཤེས་པ་འཁྲུལ་བ། སྨྲ་འཆལ་བ་སྟེ་འབྲེལ་མེད་ཀྱི་གཏམ་
མང་དུ་སྨྲ་བ། མགོ་བོ་འཁོར་ཞིང་མཚན་མོ་གཉིད་ཆུང་བ། དུས་རྒྱུན་དུ་ཤུས་འདེབས་པ་བཅས་ཀྱི་རྟགས་བྱུང་མས་ཟེར་ཨིན་མས། ཁྱོད་ཀྱི་
འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན་ ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁྲག་རླུང་།', false, 1), ('B', 'མགོ་རླུང་།', false, 2), ('C', 'སྙིང་རླུང་།', false, 3), ('D', 'སྲོག་རླུང་།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་ མགོ་རླུང་ནད་ཀྱིས་ཤུགས་སྦེ་ན་སྟེ་ ཁྱོད་འབད་སར་སྨན་བཅོས་འབད་བར་འོང་པ་ཅིན་ འོག་ལུ་འཁོད་དེ་ཡོད་པའི་ཁུ་བའི་སྦྱོར་
བ་ག་འདི་བསྟེན་དགོ་པའི་བསླབ་བྱ་བྱིན་ནི་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཤི་བ་མ་ཡིན་པའི་རུས་པ་སྣ་ཚོགས་ཆུར་བསྡུས་པའི་ཁུ་བ།', false, 1), ('B', 'གོ་སྙོད། ཛཱ་ཏི་ བཅས་ཆ་སྙོམས་བྱས་ཏེ་ཆུར་བསྡུས་པའི་ཐང་།', false, 2), ('C', 'སྲེ་ལོང་གི་རུས་པ་ སོག་ཡུ་ གཞུག་ཆུང་བཅས་བསྡུས་པའི་ཁུ་བ།', false, 3), ('D', 'ལུག་ཐོང་གི་མགོ་རྙིང་པའི་བསྡུས་ཁུ་ལ་ཤིང་ཀུན་སྒ་བཅའི་ཁ་ཚར་བཏབ་པའི་ཁུ་བ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་ལོ་ ༣༥ ལངས་མི་ཨཔ་བཀྲིས་འདི་ ཁྱོད་འབད་སར་འོང་པའི་སྐབས་ལུ་ ནད་པའི་ཤ་མདོག་སྔོ་ཞིང་ གཟུགས་ཀྱི་གཞོག་གཡས་ངོས་ན་
བ། མགོ་བོ་ན་བ། མིག་ཚ་བ། མཆིལ་མ་སྐ་ལ་འདྲིལ་བ། བཅས་ཀྱི་རྟགས་བྱུང་སྟེ་ ཟླ་ངོ་ ༣ ལྷག་ཙམ་སོང་ཡོདཔ་ཨིན་མས། ཁྱོད་ཀྱི་བལྟ་
རེག་དྲི་གསུམ་གྱི་ཐོག་ལས་ ནད་གཞི་ངོས་འཛིན་འབད་དེ་ སྨན་བཅོས་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྙིང་ལ་མཁྲིས་པ་ཞུགས་པའི་ནད་ཨིན།', false, 1), ('B', 'གློ་བར་མཁྲིས་པ་ཞུགས་པའི་ནད་ཨིན།', false, 2), ('C', 'མཆིན་པར་མཁྲིས་པ་ཞུགས་པའི་ནད་ཨིན།', false, 3), ('D', 'མཆེར་པར་མཁྲིས་པ་ཞུགས་པའི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མན་རྒྱུད་ནང་བསྟན་པའི་ ནད་རྟགས་ནང་ལུ་ ལུས་སྟོད་རྒྱངས་པ། མགོ་བོ་འཁོར་བ། ཟས་ལ་དང་ག་མེད་པ། བེ་སྣབས་མདོག་སྔོ་ལྗོབ་ཅན་
མང་དུ་ལུ་བ། ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'སྙིང་ལ་བད་ཀན་བབས་པའི་ནད་ཨིན།', false, 1), ('B', 'གློ་བར་བད་ཀན་བབས་པའི་ནད་ཨིན།', false, 2), ('C', 'མཆིན་པར་བད་ཀན་བབས་པའི་ནད་ཨིན།', false, 3), ('D', 'མཆེར་པར་བད་ཀན་བབས་པའི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་ནད་ཚ་བ་འདི་ གཉེན་པོ་སྨན་གྱི་སྦྱོར་བ་བསྟེན་ཏེ་བཅོས་པའི་རྗེས་སུ་ གཤམ་འཁོད་ཀྱི་གཏར་རྩ་གང་རུང་གཅིག་གཏར་དགོཔ་ཨིན་
མས། དྲུང་འཚོ་ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ གཤམ་འཁོད་ཀྱི་གཏར་རྩ་ ག་ལུ་གཏར་རྐྱབ་མ་བཏུབ་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རུ་ཐུང་།', false, 1), ('B', 'སྣོད་ཀ།', false, 2), ('C', 'རྩེ་ཆུང་།', false, 3), ('D', 'གཤའ་རིངས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་དྲུང་འཚོ་འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ཡི་ག་འཆུས་པ། བཞེས་སྒོ་ག་ཅི་བཟའ་སྟེ་འབད་རུང་ཞུ་མ་ཚུགས་པ།
བཞེས་སྒོ་ཟ་ཚརཝ་ཅིག་ན་བ་དང་ བཞེས་སྒོ་མ་ཟ་བ་སྡོད་པ་ཅིན་བདེ་ཏོག་ཏོ་འོང་དོ་བཟུམ་ཚོར་མི་འདི་ ནད་གཞི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བད་ཀན་ལྷན།', false, 1), ('B', 'བད་ཀན་འཇུ་སྐེམ།', false, 2), ('C', 'བད་ཀན་མེ་མཉམ།', false, 3), ('D', 'བད་ཀན་ལྕགས་དྲེག།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་རེས་ནངས་པ་ གུ་རམ་གྱི་ཚད་གཞི་ཡར་འཕར་འགྱོ་མི་ལུ་ ཕྱི་པའི་སྨན་བཅོས་ལས་ Diabetes དང་ནང་པའི་སྨན་བཅོས་ལས་གཅིན་སྙི་
ཟ་ཁུའི་ནད་ ཡང་ན་རྫོང་ཁའི་ནང་ལུ་ གུ་རམ་གྱི་ནད་ཟེར་དར་ཁྱབ་སོང་ཡོདཔ་ཨིན། དེ་ལུ་ གསོ་བ་རིག་པ་ལས་ ནད་གཞིའི་གསང་ཨང་ག་
དེ་འབྲི་ནི་ཡོད?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཇམ ༠༠།', false, 1), ('B', 'ཇན ༠༠།', false, 2), ('C', 'ཉཁ ༠༠།', false, 3), ('D', 'ཉཀ ༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ རྩའི་འཕར་ཚུལ་གྱི་དཔེ་རིས་ཨིན། དྲི་བ་ ༡༦ དང་ ༡༧ གི་དོན་ལུ་ལག་ལེན་འཐབ།
སྤྱི་ལོ་ ༢༠༢༠ སྤྱི་ཟླ་ ༨ པའི་སྤྱི་ཚེས་ ༢༣ ལུ་ རི་སེར་བུའི་སྨན་ཁང་ནང་ སྐྱེས་ལོ་ ༧༠ བདུན་གྲངས་ནང་འབད་མི་ ཨམ་ཚེ་རིང་ ཟེར་མི་
གཅིག་ ནང་པའི་སྨན་ཁང་ནང་ སྨན་བཅོས་འབད་བར་འོང་སྟེ་ དྲུང་འཚོ་གཅིག་གིས་རྩ་བལྟ་བའི་སྐབས་ རྩའི་འཕར་ཚུལ་ གོང་གི་དཔེ་རིས་
ན་བཟུམ་སྦེ་འཕརཝ་མས་ཟེར་ དྲུང་འཚོ་རྡོརྗེ་ལ་གིས་སྨན་བཅོས་བཀོད་འཛིན་ནང་བྲིས་བཞག་ནུག། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ཨམ་ཚེ་རིང་གི་
རྩའི་འཕར་ཚུལ་འདི་ག་དེ་སྦེ་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2020-pulse.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྒྱས་པར་འཕར་བའི་རྩ།', false, 1), ('B', 'མགྱོགས་པར་འཕར་བའི་རྩ།', false, 2), ('C', 'འབུལ་བར་འཕར་བའི་རྩ།', false, 3), ('D', 'ལྷོད་པར་འཕར་བའི་རྩ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ རྩའི་འཕར་ཚུལ་གྱི་དཔེ་རིས་ཨིན། དྲི་བ་ ༡༦ དང་ ༡༧ གི་དོན་ལུ་ལག་ལེན་འཐབ།
དེ་ལས་ རྩའི་འཕར་ཚུལ་ལུ་དམིགས་ཏེ་ ཨམ་ཚེ་རིང་གི་ནད་གཞི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2020-pulse.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཆུ་སེར་ནད།', false, 1), ('B', 'གྲང་བའི་ནད།', false, 2), ('C', 'ཚ་བའི་ནད།', false, 3), ('D', 'ཚང་གྲང་མཐུན་མོང་གི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨང་རྒས་སྐྱེས་ལོ་ ༨༠ བརྒྱ་གྲངས་ནང་འབད་མི་གཅིག་གི་ན་ལུགས་ནང་ལུ་ དཔྱི་མིག་སྤར་མ་ཚུགས་པར་ན་སྟེ་ གཟུགས་ལྕི་དྲག་སྦེ་དགྱེ་
དགུ་དཀའ་བ། མཚང་ར་འཐུ་མ་ཚུགས་པར་ན་བ་དང་ རྐང་པ་སྦྲིད་པ། བཙོག་པུར་སྦེ་སྡོད་མ་ཚུགས་པ་དང་ གློ་འབར་ནི་དང་སྦྲིད་པ་བྱུང་
བའི་སྐབས་ ཧེང་བཀལ་ན་གཟུག་རྐྱབ་མས་ཟེར་ཨིན་མས། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན་ མན་རྒྱུད་ལྟར་དུ་ངོས་འཛིན་
འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཁལ་ནད།', false, 1), ('B', 'མཁལ་རླུང་།', false, 2), ('C', 'མཁལ་ཚད།', false, 3), ('D', 'མཁལ་འགྲམས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་གི་ནད་རྟགས་ནང་ལུ་ ཕོཝ་སྦོ་ནི་དང་སྟོང་སྒྲེག་ལངས་ནི། ལྕགས་ལ་སོགས་པ་གིས་འབྲབ་དོ་བཟུམ་བཟོད་མ་ཚུགསཔ་སྦེ་ན་ནི།
སྟོང་སྐྱུག་ལངས་ནི། ཡང་ན་སྒྲ་དང་བཅས་འུར་འཁྲོག་འབད་དེ་བཤལ་ནི་ཚུ་འབྱུང་པ་ཅིན་ འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ཕོ་ནད་ གསང་རྟགས་
ག་འདི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཅཆ ༠༠།', false, 1), ('B', 'ཅཆ ༠༡།', false, 2), ('C', 'ཅཆ ༠༢།', false, 3), ('D', 'ཅཆ ༠༣།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ མུར་འགྲམས་ན་ནི། དཔྱལཝ་དང་སྨིན་མཚམས་ དེ་ལས་སོ་ན་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། མགུ་ཏོ་དང་མིག་ཏོག་ན་
ཞིང་ཚ་བ། ཁ་ཁག་དྲག་ཚོར་ནི་དང་མཁྲིས་པ་སྐྱུག་ནི། རྩེ་ཆུང་རྒྱངས་ནི། མགུ་ཏོག་ལྕི་དྲག་འབད་ནི་དང་མག་མོག་ཐལ་ཏེ་དྲན་པ་མི་གསལ་
བ་ལ་སོགས་པའི་རྟགས་བྱུང་ན་ ནད་འདི་ག་ཅི་གི་ནད་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མགོ་ནད་སྤྱི།', false, 1), ('B', 'མགོ་ནད་བད་གྱུར།', false, 2), ('C', 'མགོ་ནད་ཁྲག་གྱུར།', false, 3), ('D', 'མགོ་ནད་མཁྲིས་གྱུར།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་གི་ན་ལུགས་ གློག་བཟུམ་སྦེ་གཟེར་འཁྱུག་རྐྱབ་ནི། ཁྱད་པར་དུ གཟུགས་མདུན་རྒྱབ་ན་ནི་དང་མིག་ཏོ་རབ་རིབ་འབད་ནི།
མགུ་འཐོམ་ནི། དྲོད་དུགས་དང་མགུ་ཏོ་བསྡམ་བཞག་པ་ཅིན་ཕན་དོ་བཟུམ་ཚོར་ནི། མི་ལ་ལུ་གཅིག་ལུ་མགུ་ཏོག་ཕྱེད་ཀ་སྦེ་ན་ནི། རྣམ་ཅོ་འུར་
སྐད་རྐྱབ་ནི། རྩ་དལ་བ་སྦེ་འཕར་ནི་དང་ཆུ་གི་ཀུ་ཡ་སྲབ་པ་འོང་ནི། སྐབས་སུ་ལུས་གྲང་དང་རླུང་བསིལ་ཕོག་པའི་སྐབས་ཤུགས་སྦེ་ན་ནི་ཚུ་
བྱུངམ་མས་ཟེར་ཨིན་མས། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་ཅི་ཨིན་མས་ ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡ་མ་ནག་པོ།', false, 1), ('B', 'ཡ་མ་དཀར་པོ།', false, 2), ('C', 'ཡ་མ་མགོ་སྲིན།', false, 3), ('D', 'མགོ་ནད་རྙིང་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རྒས་ སྐྱེས་ལོ་ ༨༠ ལངས་མི་གཅིག་ རྒྱུན་དུ་གློ་ལོང་ཞིང་གློ་ཁོག་དཀའ། དགོངས་དང་ཐོ་རངས་ལུ་གློ་ཚིལ་ལྦུ་སོབ་ཅན་འཐོན་ནི། མིག་
ཏོ་དམརཔོ་འགྱོ་ནི། ལྕྨེ་དང་ཁུར་ཚོས་ཚུ་སྨུག་པོར་འགྱོ་ནི། སྐད་འཛེར་བ།སྟོད་རྒྱངས་པ། དབུགས་སྣ་ཐུང་བ། སྐབས་སུ་གློ་ཚིལ་དམརཔོ་སྦེ་
འཐོན་པ། རོ་སྟོད་ལྕི་ལ་ཁེངས་པ། ལུད་པ་ཐོན་ཚེ་ཅུང་བདེ་སྙམ་ཚོར། ཤ་སྐམ་ཞིང་ཤེད་ཆུང་བ། ལྐོདམ་ནང་ལས་བྱི་ལིའི་སྒྲ་དང་འདྲ་བ་འབྱུང་
བ། ཟས་དང་སྨན་གྱིས་ཕན་སྐྱེད་ཆུང་། གནམ་བྱཱར་ལུ་བདེ་ལ་ དགུན་ལུ་ན་བ་དང་ ཉིན་མོར་བདེ་ལ་ ནུབ་མོ་མང་སུ་ཅིག་ནཝ་མས་ཟེར་
བཤད་ནི་འདུག། ཁྱོད་ཀྱི་འབད་བ་ཅིན་ནད་འདི་ག་ཅི་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'གློ་བའི་ནད་སྤྱི།', false, 1), ('B', 'གློ་ནད་ཐེང་པོ།', false, 2), ('C', 'གློ་ནད་སྐྱ་རྦབ།', false, 3), ('D', 'གློ་གཅོང་གི་ནད་།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིག་མདོག་དམརཔོ་འགྱོ་ནི་དང་ གདོང་ལ་སྔོ་ཐྱིག་བྱུང་ནི། རྩིབ་སྟེང་ལུ་ཟུག་གཟེར་དང་ཕོ་མཆིན་གང་སྙམ་སེམས་པ། ཁ་ཟས་འཇུ་དཀའ་
ལ་ཟོས་ཚེ་ན་བ་དང་བྲུན་སྐམ་པར་འགྱུར། བོལ་གོང་སྐྲངས་ཤིང་མུར་གོང་དང་མཐྱིལ་བཞི་སེར་པོར་འགྲྲོ། ཡུན་ལོན་ཚེ་ མཆིན་པ་རུལ་ཞིང་
དུད་ཁུ་ལྟ་བུ་ ཁ་ལས་ཁྲག་སྐྱུགས་པ། ནད་གཞི་འདི་ཕྱི་པའི་ནང་ལས་འབད་བ་ཅིན་ ཆང་ལས་བརྟེན་ མཆིན་པ་མེདཔ་འགྱོ་བའི་ནད་གཞི་
(ALD) ཟེར་སླབ་མས། གསོ་བ་རིག་པ་ནང་ལས་འབད་བ་ཅིན་ ནད་གཞི་འདི་གི་མིང་ག་ཅི་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཆིན་ནད།', false, 1), ('B', 'མཆིན་ནད་ལྡེམ་བུ།', false, 2), ('C', 'མཆིན་ནད་ཕེབ་རྒན།', false, 3), ('D', 'མཆིན་ནད་དུག་ཐབས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ འབྲུམ་པ་ཆེར་རྒྱས་ནས་གཞང་བཀག་པ། ཐུར་སེལ་གྱི་རླུང་གྱེན་དུ་ལོག་པས་ཉེས་པ་གཞན་ཚུ་འཁྲུགས་ཏེ་དྲོད་ཆུང་བ།
ཡན་ལག་ན་བ། རླུང་འཁྱིམ་པས་ཁོང་པ་སྦོ་སྟེ་མགུ་ཡུག་འཁོར། ཟས་ཀྱི་དང་ག་ཞན་པ་ལས་ཡི་ག་འཆུས་པ། ཤ་སྐམ་པ། མཆིལ་མ་མང།
ཡན་ལག་གི་རུས་ཚིགས་ན་བ། རྒྱུན་གཏན་གྱི་གཅིན་མང་ལ་གཤང་བ་ཉུང་བ་དང་། ཡང་ན་འཁྲུ་བ་འམ་སྐམ་པ། འཕྲལ་འཕྲལ་དྲི་ཆུ་སྲི་ཞིང་
མཚན་མ་ན་འབྲབ་བྱེད་པ་དང་། གཞང་ཁ་གཟེར་བ་བཅས་ཀྱི་རྟགས་བྱུང་བ། ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མ་ཞུ་བའི་ནད།', false, 1), ('B', 'གཞང་འབྲུམ་གྱི་ནད།', false, 2), ('C', 'གཞང་རླུགས་ཀྱི་ནད།', false, 3), ('D', 'ཐུར་སེར་རླུང་འཁྲུགས་པའི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྷེན་སྣའི་འོག་ལུ་ན་གཟུག་གླང་ཐབས་སུ་ཤུགས་སྦེ་རྐྱབ་མི་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྷ་རུ་རྩེའི་ནད་ཨིན།', false, 1), ('B', 'རྒྱུ་མའི་གླང་ཐབས་ཨིན།', false, 2), ('C', 'ཕོ་བའི་གླང་ཐབས་ཨིན།', false, 3), ('D', 'ལོང་གི་གླང་ཐབས་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་གི་མདོག་དམར་སེར་དྲི་དུགས་ཆེ་བའི་གུ་རླངས་པ་ཆེ་བ། མགོ་ན་བ་ ཤ་ཚ་བ་ ཁ་ལུ་རོ་སྐྱུར་ཁ་བ། ལྕྨེ་སྟེང་ལུ་བད་ཀན་ཆེ་བ་ སྣའི་སྒོ་
སྐམ་པ། མིག་སྤྲིན་དམར་སེར་གཟེར་བ་གཅིག་ཏུ་འདྲིལ་བ། ནུབ་མོ་གཉིད་ཆུང་ལ་ ཉིན་པར་གཉིད་ལོག་མི་ཐུབ་པ། སྣབས་ལུད་དམར་སེར་
འབྱུང་བའི་ཁར་ དེའི་རོ་ཡང་ཚ་བྲོ་ཆེ་བ་ སྐོམ་དད་ཆེ་བས་ཆུ་འདོད་པ། ཟེར་བའི་རྟགས་འདི་ཉེས་པ་གསུམ་ལས་ག་འདི་འཁྲུགས་པའི་
རྟགས་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 1), ('B', 'བད་ཀན་འཁྲུག་པའི་རྟགས་ཨིན།', false, 2), ('C', 'མཁྲིས་པ་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 3), ('D', 'ཁྲག་མཁྲིས་འཁྲུགས་པའི་རྟགས་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བད་རླུང་ལྡན་པའི་ནདཔ་ཅིག་ སྨན་བཅོས་འབད་བར་ཁྱོད་འབད་སར་འོང་སྟེ་ ཟས་སྤྱོད་སྤང་བླང་གི་བསླབ་བྱ་བྱིན་དགོ་པ་ཅིན་ འོག་ལས་
ཡོད་པའི་ཤ་ ག་འདི་སྤང་དགོཔ་སྦེ་སླབ་དགོཔ་སྨོ?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བྱ་ཤ།', false, 1), ('B', 'ལུག་ཤ་ཨིན།', false, 2), ('C', 'ཕག་ཤ་ཨིན།', false, 3), ('D', 'གཡག་ཤ་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'ཁྱོད་ར་ ས་གནས་མཐའ་ཟུར་གཅིག་གི་ནང་སྨན་སྡེ་ཕྲན་ནང་ལུ་ དྲུང་འཚོ་སྦེ་གནས་སོར་གཏང་ནུག། ཁྱོད་ཀྱི་ཁང་མིག་ནང་ལུ་ སྐྱེས་ལོ་ ༣༠
སོ་གྲངས་ནང་འབད་མི་ཨམ་སྲུ་ནདཔ་གཅིག་ ཉིནམ་དག་པ་ཅིག་གི་ཧེ་མ་ལས་ ལུས་དང་སེམས་གཉིས་ཀ་ལྕི་བས་འགུལ་བསྐྱོད་དཀའ་བ།
ཟས་མི་འཇུ་བ། དང་ག་མེད་པ། ཁ་མངལ་བ། ཕོ་དང་མཁལ་རྐེད་མི་བདེ་བ། ཚིགས་ཀྱི་མཚམས་ལྷོད་པ་སྦེ་འོང་མས་ཟེར་སླབ་ནུག། ཁྱོད་
ཀྱི་ནདཔ་འདི་སྨན་བཅོས་འབད། (སྐུགས་ ༥)
ཀ༽ དང་པ་ར་ ནདཔ་འདི་ག་དེ་སྦེ་གདོང་ལེན་འབད་དེ་ བལྟ་ནི? ཁ་གསལ་སྦེ་བྲིས། (སྐུགས་ ༡)
ཁ༽ མོ་གི་ནད་གཞི་འདི་ག་ཅི་ཨིན་མས། (སྐུགས་ ༡)
ག༽ མོ་གི་རྩའི་འཕར་ཐངས་ག་དེ་སྦེ་འདུག། (སྐུགས་ ༡)
ང༽ མོ་གི་ཆུ་བརྟག་བལྟ་ཅིན་ ག་དེ་སྦེ་འོང་། (སྐུགས་ ༡)
ཅ༽ མོ་གི་ནད་གཞི་དྲག་ཚུགས་པའི་སྨན་ག་ཅི་ར་སྨོ? (སྐུགས་ ༡)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'བྱིས་པ་ལོ་ ༥ ལངས་མི་གཅིག་ གཟུགས་ཀྱི་དྲོད་མེ་བཟུམ་སྦེ་ཚ་དྲོད་འབར་ནི་དང་། འཕར་རྩ་རྒྱུག་པར་འཕར་བ། རྔུལ་ནག་འདོན་པ། བ་སྤུ་
ཟྱིང་པ་དང་སྣ་ཆུ་འཛག་པ། སྐོམ་གྱི་རིག་འཐུང་འདོད་པ། གཟུགས་དང་ཡན་ལག་རྨྱོང་འདོད་པ། ལ་སོགས་པའི་མངོན་རྟགས་དང་བཅས་
ཁྱོད་འབད་སར་འོང་ནུག། ནདཔ་འདི་སྨན་བཅོས་འབད། (སྐུགས་ ༥)
ཀ༽ ཨ་ལོའི་ནད་གཞི་ག་ཅི་ཨིན་མས། གསང་རྟགས་བྲིས། (སྐུགས་ ༡)
ཁ༽ མངོན་རྟགས་ནང་ལུ་ རྨྱོང་ ཟེར་མི་འདི་ག་ཅི་སྨོ? རྫོང་ཁ་ནང་བྲིས། (སྐུགས་ ༡)
ག༽ ཨ་ལོ་གི་ནད་དྲག་ཚུགས་པའི་ནུས་པ་ཡོད་པའི་སྨན་གཅིག་བྱིན། (སྐུགས་ ༡)
ང༽ ནད་འདི་ཚ་གྲང་གང་གི་ཁོངས་སུ་གཏོགསཔ་ཨིན་ན? (སྐུགས་ ༡)
ཅ༽ བྱིས་པ་འདི་ སྐོམ་གྱི་རིགས་འཐུང་འདོད་པའི་ཁུངས་ གསོ་བ་རིག་པ་ལྟར་དུ་བྲིས། (སྐུགས་ ༡)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'རྡོ་རྗེ་གིས་སླབ་དོ་བཟུམ་འབད་བ་ཅིན་ ཟླཝ་དག་པ་ཅིག་གི་ཧེ་མ་ ཁོ་གི་ནད་འདི་ལྡང་བའི་སྐབས་ལུ་ སྙིང་འདར་བ། མགུ་ཏོག་བཟྱི་ཐོམ་བྱེད་
པ། གང་ཡང་དྲན་པ་མི་གསལ་བ། རྒྱུན་དུ་རྔུལ་ནག་འབྱུང་བ། ཁོང་པ་སྦོ་ཞིང་ལུས་སེམས་གཉིས་ཀ་སྟོབས་སྔར་ལས་ཆུང་བ། ནད་ལྡང་བའི་
དུས་ལུ་ ཁ་ཆུ་དང་སྣ་ཆུ་མང་བ་དང་སོ་འཆའ་བ་འམ་སོ་ཀྲིག་བྱེད་པ། རྐང་ལག་གཡབ་གཡོབ་བྱེད་པ། ཁ་ནས་ལྦུ་བ་སྐྱུག་ཅིང་མུན་ནག་ནང་
དུ་ཞུགས་པར་སྙམ་པ། འདི་བཟུམ་མའི་ནད་རྟགས་བྱུང་ཡི་ཟེར་ཨིན་མས། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ནད་གཞི་འདི་ག་དེ་སྦེ་སྨན་བཅོས་འབད་
ནི?
(སྐུགས་ ༥)
ཀ༽ རྡོ་རྗེ་གི་ནད་འདི་ག་ཅི་ཨིན་མས? ནད་གཞི་མིང་དང་གསང་ཨང་བྲིས། (སྐུགས་ ༠.༥྾༢=༡)
ཁ༽ ནད་འདི་ལུ་ཕན་པའི་དཔྱད་ག་ཅི་ར་ཨིན་མས? (སྐུགས་ ༢)
ག༽ ནད་འདི་དྲག་ནིའི་དོན་ལུ་ དཔྱད་ཀྱི་གསང་དམིགས་ངོས་འཛིན་འབད་དེ་བྲིས། (སྐུགས་ ༡)
ང༽ ནད་འདི་ལུ་དཔྱད་ག་འདི་མི་རུང་བ་ཨིན་ན? (སྐུགས་ ༡)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'short_answer', 'སྐྱེས་ལོ་ ༨༥ ལངས་མི་རྒས་ཤོས་དཔལ་འབྱོར་འདི་ ཕྱི་རུ་གཉིད་ལོག་མ་བཏུབ། གཉིད་ལམ་ཟ་བཟྱི་མང་བ། རྣ་བར་འུར་འཁྲོག་བྱེད་ཅིང་
མགོ་བོ་འཁོར་བ། བཞེས་སྒོ་མ་ཟ་བར་ལྟོག་སྡོད་པ་ཅིན་ ཧེང་བཀལ་ན་དོ་བཟུམ་ཚོར་བ། ལ་སོགས་པའི་མངོན་རྟགས་ལུ་བལྟ་ཅིན་ནད་གཞི་
ག་ཅི་གི་ན་དོ་བཟུམ་འདུག།ཁྱོད་ཀྱིས་སྨན་བཅོས་ག་དེ་སྦེ་འབད་ནི? (སྐུགས་ ༥)
ཀ༽ ཨ་རྒས་ལུ་ཕན་པའི་ཟས་བྲིས། (སྐུགས་ ༡)
ཁ༽ ཨ་རྒས་ལུ་ཕན་པའི་སྤྱོད་ལམ་བྲིས། (སྐུགས་ ༡)
ག༽ ཨ་རྒས་ལུ་ཕན་པའི་སྨན་བྲིས། (སྐུགས་ ༡)
ང༽ ཨ་རྒས་ལུ་ཕན་པའི་དཔྱད་བྲིས། (སྐུགས་ ༡)
ཅ༽ ཨ་རྒས་ཀྱི་ནད་ཀྱི་གསང་རྟགས་བྲིས། (སྐུགས་ ༡)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༡༽ གོང་གི་ནད་གཞི་གི་གསང་རྟགས་བྲིས། (སྐུགས་ ༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༢༽ རིམས་མ་སྨིན་པའི་ཟས་དང་སྤྱོད་ལམ་ གཞུང་ལྟར་བྲིས། (སྐུགས་ ༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༣༽ དྲུང་འཚོ་གིས་ཚ་བ་སྨིན་པར་བྱེ་པའི་ཐང་སྨན་ ཉིན་ ༧ གྱི་དོན་ལུ་བྱིན་ནུག། ཐང་སྨན་འདི་ག་ཅི་ཨིན་ན? བཏང་ཐངས་ཀྱི་ལམ་ལུགས་ཚུ་
སྨན་བཅོས་བཀོད་འཛིན་ནང་ ག་དེ་སྦེ་བཀོད་ནི? (སྐུགས་ ༨)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8, 864,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༤༽ སྲོད་ཀྱི་དུས་ཟེར་མི་འདི་ དུས་ཚོད་ནམ་ཨིན་ན? (སྐུགས་ ༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༥༽ བར་དུ་ རིམས་རྒྱས་པའི་དུས་ལུ་ མན་རྒྱུད་ལས་གསུངས་པའི་ཞི་སྦྱོང་གཉིས་ཀྱི་ཐང་བཏང་ནུག། ཞི་བྱེད་ཐང་ལུ་ དབྱེ་ཐང་དང་བསད་ཐང་ཟེར་
གཉིས་བཏང་ནུག། དབྱེ་ཐང་དང་བསད་ཐང་གཉིས་ག་ཅི་དང་ག་ཅི་ར་སྨོ་? མིང་བྲིས། (སྐུགས་ ༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༦༽ སྨན་བཏང་པའི་ཤུལ་ལས་ དྲུང་འཚོ་གིས་ གཉེན་པོ་དཔྱད་མཆོག་གཏར་གྱི་ཐོག་ལས་སྨན་བཅོས་འབད་ནུག། ཚ་བ་རྒྱས་པའི་ནད་འདི་ལུ་
དོན་སྣོད་གང་བབ་ཀྱི་རྩ་གཏར་ནུག། སྟོད་ཀྱི་ནད། བར་གྱི་ནད། རྒྱབ་ཀྱི་ནད། མདུན་གྱི་ནད། སྨད་ཀྱི་ནད་ཀྱི་གཏར་དམིགས་ཚུ་བྲིས?
(སྐུགས་ ༡༠)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10, 1080,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 6.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༧༽ ཕྲུམ་སེར་ཁྱེར་བ། མྱོག་པ། གཏང་ཞན་པ། ཟེར་མི་ མིང་ཚིག་ཚུ་ རྫོང་ཁའི་ནང་འགྲེལ་བཤད་རྐྱབ། (སྐུགས་ ༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༨༽ ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་འབད་བའི་སྐབས་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བལྟ་ནུག། རྩའི་འཕར་ཚུལ་དང་ཆུ་བརྟག་ཚུ་ག་
དེ་སྦེ་འོང་ནི་མས? (སྐུགས་ ༨)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8, 864,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 8, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༩ ག་ར་གི་ལན་བྲིས།
 ཨཔ་རྡོརྗེ་ལ་ འགོ་དང་པ་སྨན་ཁང་ནང་འོང་པའི་སྐབས་ལུ་ཡུན་རིང་གི་རིང་ལུ་ ཕྲུམ་སེར་ཁྱེར་བ། མགུ་ཏོ་དང་རྐངམ་ལགཔ་གི་ཚིགས་གཞི་ན་
བ། གཟུགས་ཆ་མཉམ་ལྗིད་བཏགས་ཏེ་སྒྱིད་ཐག་བསྐྱུར་ནི། ལཱ་ག་ནི་ཡང་འབད་དགོ་མི་མནོ་ནི། རྨི་ལམ་ཟ་བཟྱི་དང་འཚབས་འཚུབས་ལེ་ཤ་མཐོང་
ནི། ཧ་ཡེ་འཕྱར་ནི་ རྣམ་ཅོ་འཐྱིབས་ཏེ་མགོ་བོ་ན་ནི། སེམས་སྨྱོ་འཆོལ་ལུ་འགྱུར་ཏེ་ ག་ཅི་ཡང་ཧ་མི་གོ་བ། ཉིམ་བསྲོ་དགོ་མནོ་ནི་དང་། ཁྱད་པར་དུ་
སྲོད་ཀྱི་དུས་ལུ་ན་ནི་དང་ཁ་ལུ་བྲོ་ཁག་ཏིག་འབྱུང་ནི། ཟས་ཟ་དགོ་མི་མནོ་ནི་ཚུ་བྱུང་ནུག། དེ་བསྒང་དྲུང་འཚོ་གིས་ནད་རྟགས་དང་འཁྲིལ་ རིམས་ཚད་
མ་སྨིན་པའི་སྨན་བཅོས་འབད་དེ་བཏང་ནུག། ཨིན་རུང་ བདུན་ཕྲག་གཅིག་གི་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ལོག་དྲུང་འཚོ་འབད་སར་འོང་པའི་
སྐབས་ ནད་རྟགས་ནང་ལུ་ གཟུགས་ལྗིད་བཏགས་ནི་དང་རྔུལ་ནག་གི་དྲིམ་མནམ་ནི། མིག་ཏོ་གི་མདངས་དམར་སེར་འགྱོ་ནི། ལྕྨེ་དང་མཆུ་ལུ་དྲེག་
པ་ཆགས་ནི། མགུ་ཏོ་ན་ནི། ཁ་ཤུགས་སྦེ་སྐོམ་ནི། ཤེས་པ་མྱོག་པ། གཏང་ཞན་པ་ སྦེ་ཡོད་པའི་གུ་ དྲུང་འཚོ་གིས་རྩ་དང་ཆུ་བརྟག་དཔྱད་འབད་དེ་
ཚ་བ་རྒྱས་པའི་ནད་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་ནུག། དེ་ལས་ བདུན་ཕྲག་གཅིག་ཤུལ་ལས་ ནདཔ་འདི་མ་དྲག་པར་ཐེངས་གསུམ་པ་དྲུང་འཚོ་
འབད་སར་འོང་པའི་སྐབས་ ནད་རྟགས་ནང་ལུ་ དཔྱི་ཚིག་དང་མགུ་ཏོག་ རྐེད་པ། རུས་རྐང་ཚུ་ལྷག་པར་ན་སྟེ་ གཟུགས་ཁར་ལས་རྔུལ་ནག་འཐོན་
ནི། གཉིད་ལོག་མི་ཚུགས་ནི། མགུ་འཐོམ་ནི། རྣམ་ཅོ་འུར་སྐད་རྐྱབ་ནི། ལྕྨེ་གི་མདོག་དམར་པོར་ཆགས་ནི། རེག་བྱ་རྩུབ་དྲག་དང་སྐམ་དྲག་སྦེ་འོང་ནི།
སྟོང་སྐྱུག་ལངས་ནི། བློ་ལེ་ཤ་སླབ་ནི། གཟུགས་འདར་ནི་དང་ཕྱིའི་དྲོད་མཐོ་སུ་སྦེ་འོང་པའི་རྟགས་ཚུ་ལུ་བརྟེན་ རིམས་སྟོང་པའི་སྨན་བཅོས་ཚུ་རིམ་པ་
བཞིན་དུ་འབད་ནུག།

༩༽ མ་སྨིན་པའི་ཚ་བ་བྱུང་དགོ་པའི་ཁུངས་དང་དགོས་པ་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case1', 9, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༡༽ འགྲུལ་འཕྲིན་ཐོག་ལུ་ གྲྲོས་བསྟུན་འབད་བའི་ གོང་གི་ནད་རྟགས་ཚུ་ལུ་གཞི་བཞག་སྟེ་ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ནདཔ་ལུ་ཕན་ཐོགས་ཆེ་བའི་
སྨན་རིགས་ག་ཅི་ར་ཨིན་མས? (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 1, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༢༽ གོང་གི་ནད་གཞི་འདི་ ག་ཅི་ཨིན་ན? ནད་གཞི་མིང་དང་ ནད་རྟགས་བྲིས། (སྐུགས་ ༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༣༽ གོང་གི་ནད་འདི་ རྒྱུ་རྐྱེན་ག་ཅི་ལས་བརྟེན་བྱུང་བྱུངམ་ཨིན་ན? (སྐུགས་ ༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༤༽ ནད་འདི་ལུ་ཐད་ཀར་དུ་ཕན་ཐོགས་པའི་དཔྱད་ག་ཅི་སྨོ་? (སྐུགས་ ༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༥༽ ནད་འདི་ལུ་ཕན་པའི་ཟས་སྤྱོད་བསླབ་བྱ་གི་སྐོར་ལས་ སྨན་པ་ལུ་བསླབ་བྱ་བྱིན། (སྐུགས་ ༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༦༽ ནདཔ་འདི་ལུ་ དྲོ་པ་བསྐོལ་ཏེ་འཐུང་ནིའི་སྨན་དང་ ཕྱི་རུ་བཟྱི་སྨན་གཅིག་དང་སོ་སོ་བཟྱི་སྨན་མིན་པའི་སྨན་ གཉིས་སྡེབ་སྦེ་ ཉིནམ་བདུན་གྱི་
རིང་ལུ་བྱིན་པ་ཅིན་ སྨན་ཡིག་ནང་ལུ་ ག་དེ་སྦེ་འབྲི་ནི? (སྐུགས་ ༦)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༧༽ འོག་ལུ་ཡོད་པའི་གནད་དོན་ཚུ་ ཨིན་ (√) མིན་ (×) གྱི་རྟགས་བཀལ། (སྐུགས ༦)
ཀ ནད་འདི་ལུ་ བའི་ཞོ་གིས་ཕན། ( )
ཁ ནད་རྟགས་ལུ་བལྟ་བ་ཅིན་ ནད་འདི་གྲང་བའི་ཁོངས་སུ་གཏོགས། ( )
ག ནད་འདི་ལུ་ནང་གསེས་ཀྱི་དབྱེ་བ་ ༧ ཡོད། ( )
ང བསྐོལ་གྲང་གི་ཆུ་འཐུང་པ་ཅིན་ ཧེང་བཀལ་གནོད་འོང་། ( )
ཅ ལུས་སྦྱོང་རན་ཏོང་ཏོ་འབད་བ་ཅིན་ ཕན་ཐོགས། ( )
ཆ གོང་གི་ནད་གཞི་འདི་རུས་ཚིག་གི་ནད་ཨིན། ( )', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6, 648,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 7, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༨༽ གོང་གི་ནད་གཞི་འདི་ ནད་རིགས་ ༤༠༤ ལུ་དབྱེ་བའི་སྐབས་ ནད་ག་ཅི་གི་ཁོངས་སུ་གཏོགསཔ་ཨིན་ན? འདི་གི་ཁོངས་སུ་གཏོགས་དགོ་
པའི་ཁུངས་ རང་གི་བསམ་འཆར་མིན་པར་ གཞུང་ལྟར་དུ་བྲིས། (སྐུགས་ ༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 8, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༩༽ སྨན་པ་གིས་ ནད་པའི་རྩ་གི་སྐོར་ལས་ ཁྱོད་ལུ་ག་ནི་ཡང་མ་སླབ་པས། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ རྩའི་འཕར་ཚུལ་ཚུ་ག་དེ་སྦེ་འོང་ནི་མས་?
དེ་སྦེ་འཕར་དགོ་པའི་ཁུངས་བྲིས། (སྐུགས་ ༤)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4, 432,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 9, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 2.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༡༠༽ གོང་གི་ནད་གཞི་འདི་ལུ་ གཉེན་པོ་སྨན་བཅོས་ཀྱི་འགོ་རིམ་ཚུ་ རང་བཅོས་མིན་པར་ གཞུང་ལྟར་དུ་བྲིས། (སྐུགས་ ༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 10, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་གཉིས་པ། (Case II - choose Case I or Case II)

བཀོད་རྒྱ། འོག་གི་གནད་དོན་ཞིབ་འཇུག་ལུ་གཞི་བཞག་སྟེ་ འོག་ལས་ཡོད་པའི་དྲི་བ་ ༡༡ ག་ར་གི་ལན་བྲིས།
 ས་གནས་མཐའ་ཟུར་གཅིག་ལས་ ནང་པའི་སྨན་པ་གཅིག་གིས་ དྲུང་འཚོ་ཁྱོད་ལུ་ནད་པའི་ན་ལུགས་ཀྱི་སྐོར་ལས་ གྲྲོས་བསྟུན་འབད་བའི་
སྐབས་ ནད་པའི་ན་ལུགས་ནང་ལུ་ གྲང་ཤུམ་ཡུན་རིངམོ་རྐྱབ་ནི་དང་ ཤ་ལྤགས་བརྩེ་བ། གདོང་མདོག་སྣུམ་པ། མགུ་ཏོ་དང་རྐེད་པ། དཔྱི་མིག་ན་བ།
གཟུགས་ཀྱི་སྟོབས་ཆུང་བ། སྒྱིད་ཐག་སྐྱུར་ནི། གཟུགས་ཀྱི་ཤ་སྐམ་ནི། རྔུལ་ནག་འཐོན་ནི་དང་རུས་ཚིགས་ཚུ་ཁོལ་ཞིང་ན་བ། ཆུ་རྒྱུས་སྲ་ཀྲག་ཀྲ་
གྱུར་ཏེ་འགུལ་བསྐྱོད་འབད་བའི་སྐབས་ལུ་ལྷག་པར་ན་ཟུག་རྐྱབ་ནི། གཟུགས་དགྱེ་དགུ་དཀའ་བ། མཚན་མོའི་དུས་ལུ་ལྷག་པར་ན་བ། ཉིན་མར་
གཉིད་ཆེ་ཞིང་མཚན་མོར་གཉིད་མེད་པར་ ཡུན་རིང་སོང་ནུག་ཟེར་ འགྲུལ་འཕྲིན་གྱི་ཐོག་ལས་ ནད་རྟགས་ཚུ་ཁྱོད་ལུ་སླབ་ནུག།

༡༡༽ གོང་གི་སྨན་བཅོས་ཚུ་གིས་དྲག་བསྐྱེད་ཆུང་སྟེ་ དཔྱད་མཆོག་གཏར་རྐྱབ་དགོ་པ་ཅིན་ ཐད་ཀར་དུ་ནད་དབྱུང་ཚུགས་པའི་གཏར་དམིགས་ག་
ལུ་རྐྱབ་ནི་སྨོ? གཏར་གྱི་སྔོན་འགྲྲོ་དང་བཅས་བྲིས། (སྐུགས་ ༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2020 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Traditional Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2020-case2', 11, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2020 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
commit;

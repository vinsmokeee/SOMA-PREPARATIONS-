-- ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers
begin;
delete from public.questions where specialisation_id = (select id from public.specialisations where code = 'drungtsho') and paper_id = (select id from public.exam_papers where code = 'me-technical-3') and status = 'draft' and ai_review ->> 'batch' = 'ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers';
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྤྱི་ལོ་ ༢༠༡༩ ཟླ་ ༡༠ པའི་ཚེས་ ༡༢ ལུ་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ལུ་ ལོ་ ༥༠ ང་གྲངས་ནང་འབད་མི་ཨཔ་དཔལ་འབྱོར་ཟེར་མི་
གཅིག་ ཉིནམ་དག་པ་གཅིག་གི་ཧེ་མ་ལས་ ཆབ་གསང་བཤལ་ ཕོཝ་ན་ གང་ཤུགས་དང་བཅས་མགུ་ཏོག་ན་སྟེ་སྨན་བཅོས་འབད་བར་འོང་
ནུག། དྲུང་འཚོ་གཅིག་གིས་ ཨཔ་དཔལ་འབྱོར་གྱི་ནད་འདི་༼ཅཆ-༠༠༽ཨིནམ་སྦེ་ངོས་འཛིན་བྱུང་ནུག། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ནད་
འདི་ག་ཅི་གི་ཁོངས་སུ་གཏོགས་དོ་བཟུམ་མཐོངམ་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཡོངས་གྲུབ་ཚེའི་ནད་ཨིན།', false, 1), ('B', 'ལྟར་སྣང་འཕྲལ་གྱི་ནད་ཨིན།', false, 2), ('C', 'ཀུན་རྟགས་གདོན་གྱི་ནད་ཨིན།', false, 3), ('D', 'གཞན་དབང་སྔོན་ལས་ཀྱི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ནདཔ་གཅིག་ གླིང་གཞིའི་གཞི་རྟེན་སྨན་ཁང་གི་ ནང་པའི་སྨན་ཁང་སྡེ་ཚན་ནང་ལུ་
འོང་སྟེ་ དྲུང་འཚོ་གིས་ཞིབ་དཔྱད་འབད་བའི་སྐབས་ ནདཔ་གི་ལག་པའི་མཐིལ་དང་སོར་མོ་འབྲེལ་བའི་ཆུ་བ་ཚུ་འཁུམས་
ནི་དེ་གིས་ ལགཔ་འགུལ་བསྐྱོད་འབད་མ་ཚུགས་པར་ ཤིང་བཟུམ་སྦེ་རེངས་པ་སྦེ་མཐོང་ནུག། ཁྱོད་འབད་བ་ཅིན་ ནད་
གཞི་འདི་ག་ཅི་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རྩ་དཀར་གྱི་ནད།', false, 1), ('B', 'རླུང་ནད་བི་ཤ་ཙི།', false, 2), ('C', 'རླུང་ནད་བརླ་རེངས།', false, 3), ('D', 'རླུང་ནད་གཟུགས་འཁུམས།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་བརྒྱ། སྐྱེས་ལོ་ ༧༠ ལང་མི་ ཨཔ་བསྐལ་བཟང་གིས་སླབ་མི་འདི་ ཉན་ཞིནམ་ལས་ ནད་འདི་ངོས་འཛིན་འབད།
ཁོ་གིས་སླབ་མིའི་ནང་ལུ་ ལུས་ཤ་སྐམས་ཏེ་ཚོར་བ་མེད་པ་དང་། འགུལ་བསྐྱོད་ཀྱི་བྱ་བ་ཉམས་པ། ཤ་དང་ལྤགས་པ་
གཉིས་ཀྱི་ཕན་ཚུན་འབྱར་བ། ཁོ་གིས་ན་ལུགས་དེ་སྦེ་སླབ་ནུག། ཁྱོད་ཀྱིས་ནད་འདི་ངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་གི་ནད།', false, 1), ('B', 'བད་རླུང་ལྡན་པ།', false, 2), ('C', 'རྩ་དཀར་གྱི་ནད།', false, 3), ('D', 'རླུང་མཁྲིས་ལྡན་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ ལྟོ་བཀྱེས་པའི་དུས་ལུ་གཡལ་མང་བྱུང་བ། མཆིན་པ་དཔྱང་བཞག་བཞགཔ་བཟུམ་ན་བ། མིག་རབ་རིབ་
མང་དུ་བྱེད་པ། མིག་ཏོ་དམར་པོར་གྱུར་པ། ནད་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'མཆེར་པའི་ནད།', false, 1), ('B', 'མཆིན་པའི་ནད།', false, 2), ('C', 'མཆིན་པར་རླུང་ཞུགས་པ།', false, 3), ('D', 'མཆིན་པར་མཁྲིས་པ་ཞུགས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྐྱེས་ལོ་ ༥༠ ལང་མི་ཨཔ་ཆོས་འཕེལ་གྱི་ན་ལུགས་འདི་ ལུས་འདར་ཞིང་རོ་སྟོད་རྒྱངས་ལ་ཤེས་པ་འཁྲུལ་སྣང་སྐྱེ་བ། སྨྲ་
བ་འཆོལ་ཏེ་འབྲེལ་མེད་ཀྱི་གཏམ་མང་དུ་སྨྲ་བ། མགོ་ཡུ་འཁོར་བ། མཚན་མོ་གཉིད་ཆུང་བ། དུས་རྒྱུན་དུ་ཤུ་ཡིས་འདེབས་
ཏེ་ ཤུ་མང་དུ་འདོན་པ་སྦེ་འདུག། ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ ནད་འདི་ག་ཅི་ཨིན་མས?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་གི་ནད།', false, 1), ('B', 'སྙིང་གི་ནད།', false, 2), ('C', 'སྙིང་རླུང་གི་ནད།', false, 3), ('D', 'སེམས་ཁམས་ཀྱི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཞུང་ལས་ སྤྱི་གཙུག་ཨན་སྟོང་ཚིགས་པ་དང་པོ་དང་།། དྲུག་བདུན་བཅུ་དྲུག་དཀར་ནག་མཚམས་རྣམས་བསྲེག། ཟེར་
གསུངས་མི་འདི་ ནད་ག་གི་དཔྱད་བཅོས་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'རླུང་གི་ནད་ཨིན།', false, 1), ('B', 'སྙིང་གི་ནད་ཨིན།', false, 2), ('C', 'ལོང་གི་ནད་ཨིན།', false, 3), ('D', 'སྲོག་རྩའི་ནད་ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནད་རྟགས་ནང་ལུ་ཕོ་བ་མི་བདེ་བ་ལྗིད་ཆེ་བ་སྙམ་པ། བྲང་ཚ་ནས་ ཁ་ནས་ཆུ་ཚན་བྱུང་བ། ཁ་ཟས་མི་འཇུ་བ། སོགས་བྱུང་
མི་ནདཔ་གཅིག་ཁྱོད་འབད་སར་འོང་པ་ཅིན་ ཁྱོད་ཀྱིས་ནད་ག་ཅི་ཨིནམ་སྦེ་ངོས་འཛིན་འབད་དེ་སྨན་བཅོས་འབད་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'བད་ཀན་གྱི་ནད།', false, 1), ('B', 'ཕོ་བར་རླུང་ལྷུང་བ།', false, 2), ('C', 'ཕོ་བར་བད་ཀན་ལྷུང་བ།', false, 3), ('D', 'ཕོ་བར་མཁྲིས་པ་ལྷུང་བ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
མེ་བཙའི་ལེའུ་ནང་ལས་ རྒྱལ་པོ་ཡིན་པས་བསྲེག་ཏུ་འཕངས།། ཕན་ནི་ནད་རྣམས་ཀུན་ལ་ཕན།། ཞེས་གསུངས་མི་འདི་
གོང་གི་དཔེ་རིས་ནང་ལས་ གསལ་བྱེད་དང་ཨང་གྲངས་ག་འདི་ཨིན་ན་? གདམ་ཁ་རྐྱབ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁ ཨིན།', false, 1), ('B', 'ག ཨིན།', false, 2), ('C', '༡ ཨིན།', false, 3), ('D', '༢ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
ཁྱོད་འབད་སར་ ནདཔ་གཅིག་འོང་སྟེ་ ཁྱོད་ཀྱིས་བརྟག་དཔྱད་འབད་བའི་སྐབས་ ན་ལུགས་ནང་ལུ་ གྲེ་བ་འགགས་པ།
སྐྱིགས་བུ་ཆད་ནི་མེད་པར་འོང་བ། སྙིང་ལ་ཆུ་སེར་བསགས་པའི་ངོས་འཛིན་འབྱུང་པ་ཅིན་ གོང་གི་གསང་དམིགས་ག་ལུ་
མེ་བཙའ་རྐྱབ་ནི?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༦ ཨིན།', false, 1), ('B', '༧ ཨིན།', false, 2), ('C', 'ཀ ཨིན།', false, 3), ('D', 'ཁ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
ནདཔ་གཅིག་ དུས་རྒྱུན་དུ་སེམས་དགའ་ཏོག་ཏོ་སྦེ་སྡོད་མ་ཚུགས་པར་ ཕྱི་པའི་སྨན་ཁང་ནང་སོང་ཞིནམ་ལས་ སྨན་དང་
ཁབ་ཀྱི་ཐོག་ལས་སྨན་བཅོས་ག་དེ་ཅིག་འབད་དེ་འབད་རུང་དྲག་བསྐྱེད་ཆུངམ་ལས་ དྲུང་འཚོ་གཙོ་འཛིན་འབད་སར་སོང་
ནུག། དྲུང་འཚོ་གཙོ་འཛིན་འདི་གིས་ སྨན་ཡིག་ལུ་ གློ་རྩ་སྙིང་དང་འདོམས་པའི་གསང་ལུ་མེ་བཙའ་རྐྱབ་པ་ཅིན་ ནདཔ་
འདི་དྲག་ནི་ཨིན་པའི་ཁེ་ལེན་འབད་ནུག། དེ་ལུ་ ཁྱོད་ཀྱི་གློ་རྩ་སྙིང་དང་འདོམས་པའི་གསང་དམིགས་འདི་མ་འཛོལ་བར་
ངོས་འཛིན་འབད་ཞིནམ་ལས་མེ་བཙའ་རྐྱབ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཁ ཨིན།', false, 1), ('B', 'ག ཨིན།', false, 2), ('C', '༦ ཨིན', false, 3), ('D', '༧ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
ཚིགས་པ་ ༡༦ འདི་ག་ཅི་གི་གསང་དམིགས་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལོང་གསང་།', false, 1), ('B', 'རྒྱུ་མའི་གསང་།', false, 2), ('C', 'ལྒང་པའི་གསང་།', false, 3), ('D', 'ཁུ་བའི་གསང་།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
དཔེ་རིས་ནང་བཀོད་པའི་ གསལ་བྱེད་ “ ང ” འདི་ག་ཅི་གི་གསང་དམིགས་ཨིན་ན་ གདམ་ཁ་རྐྱབ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལོང་གསང་།', false, 1), ('B', 'སྐྲན་གསང་།', false, 2), ('C', 'ལྷེན་གསང་།', false, 3), ('D', 'མེ་མཉམ་གསང་།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
ན་ལུགས་ནང་ལུ་ ཆུའི་ཁ་སྲ་སྙི་བྱེད་པ་ རྟག་ཏུ་ཟླ་མཚན་འཛག་འགྱོ་བ། བུ་ཤོར་འགྱོ་བ། མངལ་མི་ཆགས་པའི་ནདཔ་ལུ་
མེ་བཙའ་རྐྱབ་དགོ་པ་ཅིན་ གོང་གི་དཔེ་རིས་ནང་ལས་ གསང་དམིགས་གདམ་ཁ་རྐྱབ་སྟེ་བྲིས།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཇ ཨིན།', false, 1), ('B', 'ཉ ཨིན།', false, 2), ('C', 'ཏ ཨིན།', false, 3), ('D', 'ཐ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
མཁྲིས་པའི་སྐྲན་དང་ རྟག་ཏུ་མགོ་བོ་ན་བ། ཡི་ག་འཆུས་པ། མ་ཞུ་བ་མིག་སེར་བ་ལ་ གསང་དམིགས་ག་ལུ་མེ་བཙའ་
རྐྱབ་ནི་ཨིན་ན་?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༨ ཨིན།', false, 1), ('B', '༩ ཨིན།', false, 2), ('C', '༡༠ ཨིན།', false, 3), ('D', '༡༡ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་ལུ་བཀོད་དེ་ཡོད་པའི་ དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༡༢ ལས་ ༡༩ ཚུན་གྱི་ལན་བྲིས།
སྙིང་ གློ་བ་ མཆིན་པ་ མཆེར་པ་ མཁལ་མ་ རྒྱུ་མ་ ལོང་ག་ ཕོ་བ་ ལྒང་པ་ བསམ་སེའུ་བཅས་ཀྱི་ སྤྱིའི་གསང་གདམ་ཁ་
རྐྱབ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-points.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', '༡༢ ཨིན།', false, 1), ('B', '༡༣ ཨིན།', false, 2), ('C', '༡༤ ཨིན།', false, 3), ('D', '༡༥ ཨིན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༢༡ ལས་ ༢༣ ཚུན་གྱི་ལན་བྲིས།
རྒྱུད་ལས་ མང་འཕར་ཚ་བ་ཉུང་འཕར་གྲང་བ་ཡིན།། ཞེས་གསུངས་པའི་སྐབས་ ཐ་མལ་ནད་མེད་ཀྱི་རྩ་འདི་ངོས་འཛིན་
འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-pulse.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨང་གྲངས་ ༣ །', false, 1), ('B', 'ཨང་གྲངས་ ༤ །', false, 2), ('C', 'ཨང་གྲངས་ ༥།', false, 3), ('D', 'ཨང་གྲངས་ ༦ །', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༢༡ ལས་ ༢༣ ཚུན་གྱི་ལན་བྲིས།
རྩ་འཕར་བའི་གྲངས་ཁ་འདི་་་་་་་་་་་་་་་་་གཅིག་ལུ་བལྟ་དགོ།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-pulse.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ནད་པའི་དབུགས་གཏོང་ལེན།', false, 1), ('B', 'དྲུང་འཚོའི་དབུགས་གཏོང་ལེན།', false, 2), ('C', 'ནད་པའི་ནང་མི་གཙོ་བོ་ཅན་གྱི་དབུགས་གཏོང་ལེན།', false, 3), ('D', 'ཐ་མལ་ནད་མེད་ཀྱི་ནད་གཡོག་གི་དབུགས་གཏོང་ལེན།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཀོད་རྒྱ། འོག་གི་དཔེ་རིས་འདི་ལེགས་ཤོམ་སྦེ་བལྟ་ཞིནམ་ལས་ དྲི་བ་ ༢༡ ལས་ ༢༣ ཚུན་གྱི་ལན་བྲིས།
ཚ་བ་མི་ཟད་པའི་རྩ་འདི་དངོས་འཛིན་འབད།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2019-pulse.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཨང་གྲངས་ ༧ །', false, 1), ('B', 'ཨང་གྲངས་ ༨ །', false, 2), ('C', 'ཨང་གྲངས་ ༩ །', false, 3), ('D', 'ཨང་གྲངས་ ༡༠ །', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ནདཔ་གཅིག་སྨན་ཡིག་རྙིངམ་གཅིག་འབག་སྟེ་ཁྱོད་འབད་སར་འོང་ནུག སྨན་ཡིག་དེ་ནང་ལུ་ ཧེ་མའི་དྲུང་འཚོ་གཅིག་
གིས་ དྲོ་པ་བསམ་འཕེལ་ནོར་བུ་ཐུན་གཅིག་དང་ ཉིན་མར་ད་ལི་ ༡༨ ཐུན་གཅིག་ ཕྱི་རུ་ཨ་གར་ ༢༠ ཐུན་གཅིག་བཏང་
ནུག ཨིན་རུང་དྲུང་འཚོ་འདི་གིས་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན་སྨན་ཡིག་ནང་བཀོད་དེ་མེདཔ་ལས་ ཁྱོད་ཀྱིས་ནད་གཞིའི་
ཨང་རྟགས་བཀོད་།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ཇཙ ༠༠།', false, 1), ('B', 'ཇཚ ༠༠།', false, 2), ('C', 'ཇཅ ༠༠།', false, 3), ('D', 'ཇམ ༠༠།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱོད་ཀྱིས་ངག་གི་དྲི་བའི་ཐོག་ལས་ བརྟག་དཔྱད་འབད་བའི་སྐབས་ ནདཔ་གི་སླབ་མིའི་ནང་ལུ་ ཉིནམ་དག་པ་གཅིག་གི་
ཧེ་མ་ ཁོ་གིས་ཁྲག་ཁྲུག་བྱེད་པའི་ཟས་སྤྱོད་བསྟེན་པ། དུས་མ་ཡིན་པར་ཉིན་མར་གཉིད་ལོག་པ་འམ་སྐྱིད་པར་འདུག་པ།
སྐབས་སུ་དྲག་ཤུལ་གྱི་ལཱ་ལེ་ཤ་འབད་ཡི་ཟེར་སླབ་པ་ཅིན་ ནད་གཞི་འདི་ག་ཅི་ཨིན་ན?', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'དྲེག་ནད།', false, 1), ('B', 'གྲུམ་བུའི་ནད།', false, 2), ('C', 'འབྲུམ་བུའི་ནད།', false, 3), ('D', 'བད་མཁྲིས་ཀྱི་ནད།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'mcq', 'གློ་དང་དོན་ཧིང་ཁོད་སྟོད་ཚུ་ན་ནི་དང་ ལྕེ་མདོག་སེརཔོ་ཆགས་ནི། ནུབ་མོ་གཉིད་ཆུང་ནི་དང་། བཟའ་འཐུང་ཁོདམ་གྱི་
རིགས་ཚུ་ཟ་དགོ་མནོ་བ་ཅིན་ མཁྲིས་པ་་་་་་་་་་་་་་་་ལ་ཞུགས་པའི་རྟགས་ཨིན།', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1, 60,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.question_options (question_id, label, body, is_correct, position) select nq.id, v.label, v.body, v.ok, v.pos from nq, (values ('A', 'ལྕེ་ལུ་ཞུགས་པ།', false, 1), ('B', 'གློ་ལ་ཞུགས་པ།', false, 2), ('C', 'སྙིང་ལ་ཞུགས་པ།', false, 3), ('D', 'མཆིན་པར་ཞུགས་པ།', false, 4)) as v(label, body, ok, pos);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༡༽ བཀོད་རྒྱ། སྨན་བཅོས་བཀོད་འཛིན་ལག་ལེན་འཐབ་ནི། གོང་གི་གནད་དོན་ལུ་གཞི་བཞག་སྟེ་ དྲི་ཤོག་འདིའི་ཟུར་སྦྲགས་སྦེ་
ཡོད་པའི་སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ཚུལ་ནང་མཐུན་ཏོག་ཏོ་སྦེ་བཀང་སྟེ་ ནདཔ་འདི་སྨན་ལེན་པར་གཏང་ད། སྨན་ཡིག་
འདི་སྨན་སྤྲོད་ཁང་ནང་ལྷོདཔ་ད་ སྨན་སྤྲོད་མི་ཚུ་མགུ་ཐོམ་མ་དགོ་པར་སྨན་སྤྲོད་ཚུགསཔ་སྦེ་དགོཔ་ཨིན། བཀོད་འཛིན་ནང་
ལུ་གནད་དོན་ཚང་དགོཔ་གཤམ་འཁོད་ ཨང་གྲངས་ ༡.༡ ལས་ ༡.༦ ཚུན་ཨིན། ༼སྐུགས་གུག་ཤད་ནང་བཀོད་དེ་
ཡོད།༽
(༡.༡) ནད་འདི་ངོས་འཛིན་འབད་ཞིནམ་ལས་ གསང་རྟགས་ཚུལ་མཐུནམ་སྦེ་བཀོད། (༦)
(༡.༢) ནད་དང་འཁྲིལ་ཉིནམ་གཅིག་ལུ་སྨན་ཐུན་གསུམ་ དྲོ་པ་ ཉི་མ་ ཕྱི་རུ་སྦེ་བཏང་། (༦)
(༡.༣) དཔེར་ན་ དྲོ་པ་གི་སྨན་འདི་བསྐོལ་ཏེ་འཐུང་ནིའི་ཨིན་པ་ཅིན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ག་དེ་སྦེ་འབྲི་ནི་?
མ་འཛོལ་བར་ཁ་གསལ་སྦེ་བྲིས། (༦)
(༡.༤) ཕྱི་རུའི་སྨན་འདི་ བཟི་སྨན་གཅིག་ཨིན་པ་ཅིན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་ལུ་ ཚུལ་མཐུནམ་སྦེ་བཀོད་ཞིནམ་
ལས་སྨན་ལེན་པ་བཏང་། (༦)
(༡.༥) ཨཔ་ཚུལ་ཁྲིམས་གློ་འབརཝ་མས་ གློ་སྨན་འཐུང་ནི་གཅིག་ཡང་སྤྲོད་ད། (༣)
(༡.༦) བྱུག་སྨན་ སྨན་བཅོས་བཀོད་འཛིན་ནང་བཀོད་ཐངས་ག་དེ་སྦེ་སྨོ? (༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30, 3240,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 1, (select id from public.specialisations where code = 'drungtsho'), '/papers/me/tech3-drungtsho-2022-form.png')
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 18.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 7.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 4.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༢༽ ཨཔ་ཚུལ་ཁྲིམས་ཀྱི་ན་ཚོད་ གསོ་བ་རིག་པའི་གཞུང་ལྟར་དུ་བྲིས། (༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 2, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༣༽ ཁ་མངལ་ཟེར་མིའི་དོན་དག་བྲིས། (༢)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2, 216,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 3, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 0.5, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༤༽ ཨཔ་ཚུལ་ཁྲིམས་ཀྱི་ ཕོ་བའི་མེ་དྲོད་བསྲུང་ནིའི་དོན་ལུ་ ཟས་སྤྱོད་ག་ཅི་ར་འབད་དགོཔ་སྨོ? ཁོ་ལུ་ཕན་ཐོགས་ནིའི་དོན་ལུ་ ཟས་སྤྱོད་ཀྱི་བསླབ་བྱ་བྱིན། (༥)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5, 540,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 4, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 3.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༥༽ ཨཔ་ཚུལ་ཁྲིམས་ སྨན་ཁང་ནང་ལྷོདཔ་ཅིག་ བརྟག་དཔྱད་འབད་ཐངས་ལམ་ལུགས་ཚུ་ གསོ་བ་རིག་པའི་གཞུང་ལྟར་དུ་མ་འཛོལ་བར་བྲིས། (༨)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8, 864,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 5, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 5.0, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 2.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 1.0, 3)) as v(l, d, m, p);
with nq as (
  insert into public.questions (stage, question_type, stem, key_points, subject_id, paper_id, difficulty, marks, estimated_seconds, origin, status, ai_review, passage_group, passage_position, specialisation_id, image_url)
  values ('ME', 'passage', 'ཞིབ་འཇུག་དང་པ། (Case I - choose Case I or Case II)

སྐྱེས་ལོ་ ༦༠ རེ་གྲངས་ནང་འབད་མི་ ཨཔ་ཚུལ་ཁྲིམས་འདི་ འཕྲལ་འཕྲལ་ར་ ཆམ་དང་རིམས་གྱིས་ཡང་ཡང་འདེབས་
པ། དུས་རྒྱུན་དུ་སྦྲིད་པ་མང་པོ་བྱུང་བ། ཁ་མངལ་ཏེ་ཟས་ཟ་མ་ཚུགས་པ། ཟས་ཀྱི་བཅུད་མེདཔ་ལས་ལུས་ཀྱི་སྟོབས་ཤོར་བ། ཕོ་
བའི་མེ་དྲོད་ཆུང་བས་ ཟས་མང་དུ་ཟོས་ཀྱང་ལུས་ཀྱི་སྟོབས་སྐྱེ་ནི་མེད་པ་སྐམ་པ། ཟས་ཟོས་མ་ཐག་ཏུ་ཟས་བཅུད་དྲི་མར་གྱུར་བས་
བཅུད་ཞན་པས་སྙིང་འཕར་བ་དང་ག་ཞན་པ་ སྐྱུག་འདོད་པ། རྐང་པའི་བོལ་གོང་དང་གདོང་སྐྲངས་པ། མིག་སྤྲིན་གྱི་དམར་
མདངས་ཡལ་ནས་དཀར་པོར་གྱུར་བ། བཅུད་མེད་ཀྱང་བུད་མེད་ལུ་ཤིནྟུ་འདོད་པ། ཤ་ཆང་ལ་ཤིནྟུ་ཆགས་ཤིང་ཟ་འདོད་པ། ཟས་
ཟོས་པའི་ཚེ་ན་ལུས་རྔུལ་ཆེ་བ། སྐྲ་དང་སེན་མོ་རིང་པོར་སྐྱེ་བ། རྨི་ལམ་ནང་ལུ་སྡིག་སྲིན་དང་སྦྲུལ་ གཅན་གཟན་དང་སྤྲེའུ་ ཕྱེ་མ་
ལེབ་སོགས་དང་ཆུ་ཀླུང་དང་གྲོང་ཁྱེར་འཚིག་པ་ མེ་འབར་བ་ རི་ཉལ་བ་ལ་སོགས་པའི་རྨི་ལམ་སྣ་ཚོགས་མཐོང་བའི་མངོན་
རྟགས་དང་བཅས་ རྒྱལ་ཡོངས་ནང་པའི་སྨན་ཁང་ནང་ལུ་ དྲུང་འཚོ་དཔལ་འབྱོར་འབད་སར་འོང་ནུག། ནདཔ་འདི་ ཧེ་མ་ལས་ ཕྱི་
པའི་སྨན་ཡུན་རིང་བསྟེན་ཏེ་འབད་རུང་ དྲག་བསྐྱེད་མ་བྱུང་ཟེར་སླབ་དོ་ཨིན་མས།

༦༽ ཨཔ་ཚུལ་ཁྲིམས་ཀྱི་མིག་སྤྲིན་གྱི་དམར་མདངས་ཡལ་ཏེ་ དཀར་པོར་གྱུར་མིའི་གནད་དོན་བྲིས། (༣)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3, 324,
    'historical_official', 'draft', '{"verdict": "needs_expert", "issues": ["Answers not written by Soma: a Drungtsho must add the correct option / model answer and key points before publishing."], "batch": "ME Paper III (Technical, Traditional Medicine): BCSE 2019 - questions only, Drungtsho to add answers", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Traditional Medicine", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-tradmed2019-case1', 6, (select id from public.specialisations where code = 'drungtsho'), null)
  returning id
), yr as (insert into public.question_appearances (question_id, year) select id, 2019 from nq)
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select nq.id, v.l, v.d, v.m, v.p from nq, (values ('Content', 'Correct facts, terms and reasoning from Sowa Rigpa; answers exactly what is asked.', 1.5, 1), ('Application', 'Applies the idea to the case or question with examples or steps.', 1.0, 2), ('Expression', 'Clear, organised answer in good Dzongkha.', 0.5, 3)) as v(l, d, m, p);
commit;

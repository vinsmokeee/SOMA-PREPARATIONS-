-- ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension): ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'dzongkha-comprehension', 'Dzongkha comprehension' on conflict (subject_id, slug) do nothing;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'language-general-knowledge'), 'general-knowledge', 'General knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', '༉ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ དུས་ཡུན་ལོ་ངོ་ ༡༠ རྐྱངམ་གཅིག་གི་དོན་ལུ་མེན་པར་ མ་འོངས་ལོ་ངོ་ ༨༠ དེ་ཅིག་ཁྱབ་ཚུགསཔ་བཟོ་དགོཔ་ ཁག་ཆེ་ཟེར་ཨིན་པས། དེ་ཡང་སྤྱི་ཟླ་ ༧ པའི་ཚེས་ ༡༦ གི་ཉིན་མར་ རྒྱལ་ཡོངས་ཚོགས་ཁང་གི་ ཞལ་འཛོམས་ཁང་ནང་སྦེ་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་ དངུལ་རྩིས་དང་དཔལ་འབྱོར་ཚོགས་ཆུང་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ལྷན་ཚོགས་ དེ་ལས་དཔལ་འབྱོར་ལས་བྱེད་ཚོགས་ཆུང་ཚུ་གི་བར་ན་ དུས་རབས་༢༡ པའི་དཔལ་འབྱོར་མདུན་ལམ་ ཟུང་ཕྱོགས་གྲོས་སྟོན་ཞལ་འཛོམས་ཅིག་ འགོ་འདྲེན་འཐབ་པའི་སྐབས་ གྲོས་བསྡུར་བྱུང་ནུག གྲོས་སྟོན་ཞལ་འཛོམས་གནང་པའི་སྐབས་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་ དངུལ་རྩིས་དང་དཔལ་འབྱོར་ཚོགས་ཆུང་གི་འཐུས་མི་ ར་ལྡི་སག་སྟེང་གི་འཐུས་མི་ མཁས་དབང་པ་སངས་རྡོ་རྗེ་གིས་སླབ་མིའི་ནང་ འཆར་གཞིའི་གནས་ཡུན་དེ་ཡང་ ཉུང་མཐའ་ལོ་ངོ་ ༨༠ དེ་ཅིག་གི་དོན་ལུ་སྦེ་ བཞག་དགོ་པའི་ཁར་ དམིགས་དོན་དེ་ཡང་ འོང་འབབ་ཡར་སེང་གཏང་ནི་དང་ ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་ རྐྱངམ་གཅིག་ལུ་ གཞི་བཞག་པ་ཅིན་ རྒྱ་ཆུང་སུ་ཅིག་སྦེ་ མཐོངམ་མས་ཟེར་སླབ་ཅི།

དེ་དང་འཁྲིལ་འཆར་གཞི་དེ་ལུ་བརྟེན་ འབྲུག་རྒྱལ་ཁབ་འདི་ དཔལ་འབྱོར་ཆེ་བའི་རྒྱལ་ཁབ་ ༢ ཀྱི་བར་ན་ ས་ཁོངས་ཀྱི་ཟམ་ཅིག་སྦེ་ བཟོ་ཚུགས་པ་ཅིན་ཟེར་བའི་ རེ་བ་ཡང་བསྐྱེདཔ་མས་ཟེར་ མཁས་དབང་པ་སངས་རྡོ་རྗེ་གིས་སླབ་ཅི། སྐྱེངས་མཁར་ཝེ་རིང་ལའི་འཐུས་མི་ རིག་འཛིན་རྒྱ་མཚོ་གིས་འབད་བ་ཅིན་ ད་ལྟོ་ཚུད་དེ་ཡོད་མིའི་འཆར་གཞིའི་དམིགས་དོན་ འོང་འབབ་དང་ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་གཉིསཔོ་འདི་ ལེགས་ཤོམ་ཡོད་རུང་ དམིགས་དོན་དང་པ་དེ་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཚུད་དགོཔ་ད་ རྒྱལ་ཁབ་སྲུང་སྐྱོབ་དང་ལྡན་པའི་བསྒང་ལས་ གཞན་མི་ཆ་ཤས་ཚུ་ རང་བཞིན་གྱིས་འབྱུང་ནི་ཨིན་མི་ལུ་བརྟེན་ཏེ་ཨིན་ཟེར་སླབ་ཅི།

ཁོ་གིས་འབད་བ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་བའི་སྐབས་ སྤྱིར་བཏང་མི་གི་ཧ་གོ་ཐངས་བཟུམ་སྦེ་ རྒྱལ་ཁབ་མཐའ་འཁོར་སྲུང་སྐྱོབ་ཀྱི་སྐོར་ལས་སླབ་མེན་པར་ དཔལ་འབྱོར་དང་མི་སྡེ་ དེ་ལས་དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ཚུ་གི་སྐོར་ལས་ སླབ་ཨིན་ཟེར་ཨིན་པས། དཔེ་འབད་བ་ཅིན་ ད་ལྟོ་ཀོ་ཝིཌ་-༡༩ གི་གནས་སྟངས་ནང་ ཕྱི་རྒྱལ་ལུ་ག་དེམ་ཅིག་རེ་དགོཔ་ཨིན་ན་ ང་བཅས་ཀྱི་ལེགས་ཤོམ་སྦེ་ཧ་གོ་ཚུགས་པས་ཟེར་ཨིན་མས།

དེ་གི་སྐབས་ལུ་ བཅའ་མར་གཏོགས་མི་དག་པ་ཅིག་གིས་ འཆར་གཞི་དེ་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་གཉིས་ག་དེ་སྦེ་ བདེ་སྒྲིག་འགྱོ་དོ་ཡོད་ག་གི་སྐོར་ལས་ དྲི་བཀོད་འབད་ཡོདཔ་བཞིན་དུ་ ལས་བྱེད་ཚོགས་ཆུང་ཅིག་གི་འཐུས་མི་ཨིན་མི་ ཀུན་དགའ་ཚེ་རིང་གིས་ ད་ལྟོའི་དཔལ་འབྱོར་འཆར་གཞི་དེ་གིས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་པ་རྩ་ལས་ར་མི་འབྱུང་ཟེར་བའི་དོགས་སེལ་འབད་ཡི། ལས་བྱེད་ཚོགས་ཆུང་གཞན་ཅིག་གི་འཐུས་མི་ཨིན་མི་ ཌོག་ཊར་ཀརྨ་ཕུན་ཚོགས་ཀྱིས་འབད་བ་ཅིན་ དཔལ་འབྱོར་དེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་ཆེན་གཅིག་ཡང་ཨིན་པའི་ཁར་ སྤྱིར་བཏང་མི་སྡེ་ནང་ དཔལ་འབྱོར་མེད་པ་ཅིན་ དགའ་སྐྱིད་འབྱུང་ཚུགས་པའི་ཐབས་གཞན་མེདཔ་ལས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་དགོཔ་རྩ་ལས་ར་མེད་ཟེར་སླབ་ཅི། དུས་རབས་ ༢༡ པའི་དཔལ་འབྱོར་ལམ་སྟོན་འདི་ དུས་ཅི་ར་མཇུག་བསྡུཝ་སྦེ་བཟོ་ནི་དང་ འདི་གིས་ མ་འོངས་ལོ་ངོ་ ༡༠ གྱི་རིང་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་གྱི་ལས་སྣ་ཚུ་ལུ་ལམ་སྟོན་འབད་ནི་ཨིན་པས།།

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིན་ན་ དྲི་བ་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་བྲིས།

ཀ༽ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༩)
༡ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ བཟོ་དགོ་པའི་དམིགས་ཡུལ་ག་ཅི་སྨོ? གནད་དོན་ ༢ བཀོད། (༢)
༢ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་མེད་པ་ཅིན་ གདོང་ལེན་ག་དེ་སྦེ་ར་འབྱུང་ནི་མས? (༢)
༣ དཔལ་འབྱོར་མདུན་ལམ་གྱི་འཆར་གཞི་དེ་གིས་ གཞན་ག་ཅི་ལུ་གནོད་པ་མི་འབྱུང་ཟེར་ གསུང་གྲོས་བྱུང་ནུག་གོ? (༡)
༤ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ནང་ ག་ཅི་ར་ཚུད་དགོཔ་འདུག? གནད་དོན་ ༢ བཀོད། (༢)
༥ ཡིག་རྒྱུགས་དེ་ནང་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་བའི་སྐབས་ ག་ཅིའི་སྲུང་སྐྱོབ་ལུ་ཧ་གོ་དགོཔ་ཨིན་པས? (༢)

(Marks: 12 - set to the latest RCSC layout; the 2020 paper gave 9.)', '༡ དཔལ་འབྱོར་མདུན་ལམ་དེ་ བཟོ་དགོ་པའི་དམིགས་ཡུལ་ཚུ་ འོང་འབབ་ཡར་སེང་གཏང་ནི་དང་ ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་ཨིན། དེ་མ་ཚད་ མ་འོངས་ལོ་ངོ་ ༡༠ གི་རིང་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་གྱི་ལས་སྣ་ཚུ་ལུ་ ལམ་སྟོན་འབད་ནི་ཨིན།
༢ མདུན་ལམ་དེ་མེད་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་གོང་འཕེལ་འདི་ ཡུན་རིང་གི་དམིགས་ཡུལ་མེད་པར་ ཕྱོགས་མེད་འགྱོ་ནི་དང་ འོང་འབབ་དང་ལཱ་གཡོག་ ཡར་སེང་མི་འགྱོ་ནི། ཀོ་ཝིཌ་-༡༩ བཟུམ་གྱི་ཉེན་ཁ་བྱུང་པའི་སྐབས་ ཕྱི་རྒྱལ་ལུ་ ག་དེམ་ཅིག་རེ་དགོཔ་ཨིན་ན་ མ་ཤེས་པར་ དཔལ་འབྱོར་དང་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ ཉམས་ནིའི་ཉེན་ཁ་ཡོད།
༣ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་པ་མི་འབྱུང་ཟེར་ གསུང་གྲོས་བྱུང་ནུག
༤ ང་གིས་འབད་བ་ཅིན་ བཟའ་འཐུང་དང་ མཁོ་ཆས་ནང་ རང་བཞེས་ཚུགས་ནི་ (ཕྱི་རྒྱལ་ལུ་རེ་བ་ཉུང་སུ་བཟོ་ནི) དང་ ན་གཞོན་ཚུ་ལུ་ ལག་ཤེས་དང་ལཱ་གཡོག་གི་གོ་སྐབས་ ཚུད་དགོ། དེ་མ་ཚད་ མཐའ་འཁོར་ཉམས་སྲུང་ཡང་ ཚུད་དགོ།
༥ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་མི་འདི་ རྒྱལ་ཁབ་མཐའ་འཁོར་ (ས་མཚམས་) སྲུང་སྐྱོབ་ཀྱི་སྐོར་ལས་མེན་པར་ དཔལ་འབྱོར་དང་ མི་སྡེ་ དེ་ལས་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ལུ་ ཧ་གོ་དགོཔ་ཨིན།', null, '[{"point": "༡ དམིགས་ཡུལ་ ༢ - འོང་འབབ་ཡར་སེང་གཏང་ནི། ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི། (ཡང་ན་ མ་འོངས་ལོ་ངོ་ ༡༠ གྱི་དཔལ་འབྱོར་གོང་འཕེལ་ལུ་ལམ་སྟོན་འབད་ནི། ལོ་ངོ་ ༨༠ གི་ཡུན་རིང་མཐོང་སྣང་། འབྲུག་འདི་ རྒྱལ་ཁབ་ཆེན་པོ་ ༢ གི་བར་ན་ ས་ཁོངས་ཀྱི་ཟམ་བཟོ་ནི།) (༡ རེ།)", "marks": 3.0}, {"point": "༢ གདོང་ལེན་ ༢ - ཡུན་རིང་གི་ལམ་སྟོན་མེད་པར་ གོང་འཕེལ་ ཕྱོགས་མེད་འགྱོ་ནི། འོང་འབབ་དང་ལཱ་གཡོག་ཉུང་སུ། ཀོ་ཝིཌ་བཟུམ་གྱི་ཉེན་ཁ་ནང་ ཕྱི་རྒྱལ་ལུ་རེ་བའི་ཚད་མ་ཤེས་ནི། དཔལ་འབྱོར་ མི་སྡེ་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ ཉམས་ནི། (༡ རེ།)", "marks": 2.5}, {"point": "༣ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ།", "marks": 1.5}, {"point": "༤ རང་གི་བསམ་འཆར་ ༢ རྒྱུ་མཚན་དང་བཅས་ (དཔེར་ན་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ། བཟའ་འཐུང་རང་བཞེས། ན་གཞོན་ལུ་ལཱ་གཡོག། མཐའ་འཁོར་སྲུང་སྐྱོབ། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས།) (༡ རེ།)", "marks": 2.5}, {"point": "༥ རྒྱལ་ཁབ་མཐའ་འཁོར་ (ས་མཚམས་) གྱི་སྲུང་སྐྱོབ་མེན་པར་ དཔལ་འབྱོར་དང་ མི་སྡེ་ དེ་ལས་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ།", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text: the PDF font lost the stacked letters; recovered from the embedded font''s glyph names and checked against the page images - compare with the RCSC PDF.", "Items ༢ and ༤ are inferential/opinion items: accept any two sound points linked to the passage."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "source": {"title": "BCSE 2020 Main Examination, Technical category, Paper I (Language and GK)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2020dz-dz', 1, null, null, null, null)
  returning id
)
insert into me_q select 'D1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'D1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 4.5, 1 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 3.0, 2 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 2.5, 3 from me_q where key = 'D1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 2.0, 4 from me_q where key = 'D1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག) (སྐུགས་ ༦x༠.༥=༣)
༡) མདུན་ལམ།  ༢) གྲོས་སྟོན།  ༣) གནས་ཡུན།  ༤) ལྟ་བ།  ༥) བདེ་སྒྲིག  ༦) ཟུང་ཕྱོགས།

(Marks: 4 - set to the latest RCSC layout; the 2020 paper gave 3.)', '༡ ཨ་ལོ་ཚུ་གི་ མདུན་ལམ་ ལེགས་ཤོམ་ཡོང་ནིའི་དོན་ལུ་ ཤེས་ཡོན་ ལེགས་ཤོམ་སྦེ་ སྦྱང་དགོ།
༢ ལཱ་འགོ་མ་བཙུགས་པའི་ཧེ་མ་ རྒན་ཤོས་ཚུ་ལས་ གྲོས་སྟོན་ ཞུ་དགོ།
༣ རྒྱལ་ཡོངས་ཚོགས་འདུའི་འཐུས་མི་ཚུ་གི་ གནས་ཡུན་འདི་ ལོ་ངོ་ ༥ ཨིན།
༤ ནང་པའི་ལྟ་བ་ལུ་ ཡིད་ཆེས་ཡོད་མི་ཚུ་གིས་ སྲོག་ཆགས་ལུ་ གནོད་པ་མི་འབད།
༥ ཁྱིམ་ཚང་གཉིས་ཀྱི་བར་ན་ཡོད་པའི་ རྩོད་རྙོག་འདི་ བདེ་སྒྲིག་འབད་དེ་ མཇུག་བསྡུ་ཡི།
༦ འབྲུག་དང་ རྒྱ་གར་གཉིས་ཀྱི་བར་ན་ ཟུང་ཕྱོགས་མཐུན་འབྲེལ་ ལེགས་ཤོམ་ཡོད།', null, '[{"point": "ཚིག་ ༦ ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ གོ་དོན་ངོ་མ་ཐོག་ ཡིག་རྒྱུགས་ནང་ལས་ མ་བཤུས་པར་ (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text: the PDF font lost the stacked letters; recovered from the embedded font''s glyph names and checked against the page images - compare with the RCSC PDF.", "Word meanings checked in the DDC Dzongkha-English Dictionary (2013): མདུན་ལམ p.445; གྲོས་སྟོན p.126; གནས་ཡུན p.506; ལྟ་བ p.333; བདེ་སྒྲིག p.438; ཟུང་ཕྱོགས p.839 (ཟུང་ཕྱོགས་མཐུན་འབྲེལ = bilateral relation)."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "source": {"title": "BCSE 2020 Main Examination, Technical category, Paper I (Language and GK)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2020dz-dz', 2, null, null, null, null)
  returning id
)
insert into me_q select 'D2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'D2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡) རེ་དོན།  ༢) གོ་བསྡུར།  ༣) འབབ་ཁུངས།  ༤) ཉུང་ཤོས།  ༥) གལ་ཆེ།  ༦) ཡར་རྒྱས།

(Marks: 4 - set to the latest RCSC layout; the 2020 paper gave 3.)', 'རེ་དོན = རེ་བ། གོ་བསྡུར = གྲོས་བསྡུར། འབབ་ཁུངས = འོང་འབབ། ཉུང་ཤོས = ཉུང་མཐའ། གལ་ཆེ = ཁག་ཆེ། ཡར་རྒྱས = གོང་འཕེལ (ཡང་ན་ ཡར་སེང)', null, '[{"point": "རེ་དོན → རེ་བ། གོ་བསྡུར → གྲོས་བསྡུར། འབབ་ཁུངས → འོང་འབབ། ཉུང་ཤོས → ཉུང་མཐའ། གལ་ཆེ → ཁག་ཆེ། ཡར་རྒྱས → གོང་འཕེལ / ཡར་སེང (ཚིག་རེ་ལུ་ ༠.༥)", "marks": 4.0}]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'dzongkha-comprehension'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dzongkha: please have a fluent Dzongkha reader check it before publishing.", "Real RCSC Dzongkha text: the PDF font lost the stacked letters; recovered from the embedded font''s glyph names and checked against the page images - compare with the RCSC PDF.", "Synonyms checked in the DDC Dzongkha-English Dictionary (2013): རེ་དོན p.927 (hope, expectation; = རེ་བ); གོ་བསྡུར p.111 and གྲོས་བསྡུར p.127 (discussion); འབབ་ཁུངས p.638 and འོང་འབབ p.862 (income); ཉུང་ཤོས and ཉུང་མཐའ p.291 (minimum); ཁག་ཆེ p.65 (important); ཡར་རྒྱས p.873 (development, progress; accept གོང་འཕེལ or ཡར་སེང p.876). A Dzongkha teacher should confirm the expected words."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "source": {"title": "BCSE 2020 Main Examination, Technical category, Paper I (Language and GK)", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-1/"}}'::jsonb, 'me-technical-1-2020dz-dz', 3, null, null, null, null)
  returning id
)
insert into me_q select 'D3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'D3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content and relevance', 'Answers exactly what is asked with correct, relevant points (and evidence from the passage where asked).', 1.5, 1 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Analysis and examples', 'Explains reasons and effects, gives Bhutanese examples and practical suggestions.', 1.0, 2 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Language', 'Correct grammar, spelling and vocabulary (Dzongkha items: spelling and honorifics).', 1.0, 3 from me_q where key = 'D3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Organisation', 'Logical order, paragraphs or points.', 0.5, 4 from me_q where key = 'D3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Assembly (Tshogdu) of Bhutan was established by His Majesty The Third King, Jigme Dorji Wangchuck, in the year', null, 'The Third King set up the National Assembly (Tshogdu) in 1953; its first session is dated 1953 by the Parliament of Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces 2020 GK 7, left out as uncertain). Source: Parliament of Bhutan, History - https://parliament.bt/history ; Britannica, Tshogdu - https://www.britannica.com/topic/Tshogdu"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1968', false, 1), ('B', '1959', false, 2), ('C', '1953', true, 3), ('D', '1949', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following countries is NOT a member of the G7 (Group of Seven)?', null, 'The G7 members are Canada, France, Germany, Italy, Japan, the United Kingdom and the United States (the EU also takes part). China is not a member.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces 2020 GK 8, left out as uncertain). Source: deutschland.de, Which countries make up the G7? - https://deutschland.de/en/g7-members-facts-and-figures ; FRED, Group of Seven - https://fred.stlouisfed.org/categories/32959"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'China', true, 1), ('B', 'Italy', false, 2), ('C', 'Canada', false, 3), ('D', 'Japan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many members does the National Council of Bhutan have under the Constitution?', null, 'The National Council has 25 members: one elected from each of the 20 dzongkhags and 5 eminent members nominated by the Druk Gyalpo (Constitution of Bhutan, Article 11). 47 is the number of National Assembly seats; 55 is the Assembly''s maximum.', '[]'::jsonb, (select id from public.subjects where slug = 'language-general-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'language-general-knowledge') and t.slug = 'general-knowledge'), (select id from public.exam_papers where code = 'me-technical-1'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question (replaces 2020 GK 10, left out as uncertain). Source: Constitution of the Kingdom of Bhutan 2008, Article 11 - https://www.constituteproject.org/constitution/Bhutan_2008.html ; National Council of Bhutan, Composition and functions - https://nationalcouncil.bt/page/composition-and-functions"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, null, null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20', false, 1), ('B', '25', true, 2), ('C', '55', false, 3), ('D', '47', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
commit;

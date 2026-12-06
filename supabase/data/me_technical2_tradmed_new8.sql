-- ME Paper II (Technical, Traditional Medicine): new questions, batch 8: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'general-subject-knowledge'), 'traditional-medicine-general-subject-knowledge', 'Traditional Medicine: general subject knowledge' on conflict (subject_id, slug) do nothing;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ལྔ་ལས་ ཐང་དང་ཕྱེ་མ་ རིལ་བུ་ ལྡེ་གུ་གི་རྗེས་སུ་ལྔ་པ་འདི་ག་འདི་ཨིན་ན།', null, 'The five basic pacifying groups are decoction, powder, pill, medicinal paste and medicated butter; ash, candy and medicinal wine are added later. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐལ་སྨན།', false, 1), ('B', 'སྨན་མར།', true, 2), ('C', 'སྨན་ཆང་།', false, 3), ('D', 'ཁཎྜ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ཆ་ཚང་ (རིན་ཆེན་དང་སྔོ་སྦྱོར་བཅས་) ག་ཚད་ཡོད་ག།', null, 'Five basic groups + ash, candy, wine = 8; + precious compounds = 9; + blue compounds = 10. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢', false, 1), ('B', '༥', false, 2), ('C', '༨', false, 3), ('D', '༡༠', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྱོང་བྱེད་ཀྱི་ལས་ལྔ་པོ་གི་སྔོན་འགྲོར་ བྱེད་དགོ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Oiling (snum-chos) is the preliminary before the purgative therapies. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དུགས།', false, 1), ('B', 'སྣུམ་འཆོས།', true, 2), ('C', 'གཏར་ག', false, 3), ('D', 'མེ་བཙས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་ནད་སོགས་ ཐུར་དུ་སྦྱོང་བའི་ལས་འདི་ག་འདི་ཨིན་ན།', null, 'Purgation (bshal) clears mkhris-type disease downward; emesis (skyugs) draws bad-kan upward. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུགས།', false, 1), ('B', 'བཤལ།', true, 2), ('C', 'འཇམ་རྩི།', false, 3), ('D', 'སྣ་སྨན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་བའི་ནད་ཀྱི་སྟོབས་གཞོམ་པའི་ཕྱི་དཔྱད་འདི་ག་འདི་ཨིན་ན།', null, 'Moxibustion (me-btsas) breaks the strength of cold disease; bloodletting is for hot disease. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་བཙས།', true, 1), ('B', 'གཏར་ག', false, 2), ('C', 'འཇམ་རྩི།', false, 3), ('D', 'ཐུར་མ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཁྲིས་པ་ཤས་ཆེ་བའི་ལྡན་འདུས་ནད་ཀྱི་གཉེན་པོར་ བཀོད་མི་ཕྱི་དཔྱད་འདི་ག་འདི་ཨིན་ན།', null, 'Bath (lums) is the antidote for combined disease with much mkhris; compress (dugs) for bad-kan, ointment (byug-pa) for rlung. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྱུག་པ།', false, 1), ('B', 'དུགས།', false, 2), ('C', 'གཏར་ག', false, 3), ('D', 'ལུམས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱས་བཤད་ལུ་ ཞི་བྱེད་དང་སྦྱོང་བྱེད་ དཔྱད་རྣམས་བསྡོམས་པའི་ལག་ལེན་གྱི་སྦྱོར་བ་ག་ཚད་ཨིན་ན།', null, 'Extended: 10 pacifying + 7 purgative + 6 external = 23; condensed it is 18. Source: Zhejed_mengi_dho PDF p.3 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༣', true, 1), ('B', '༡༨', false, 2), ('C', '༢༥', false, 3), ('D', '༢༡', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་གྱི་ཐང་གི་སྡེ་ཚན་ (གནས་ རིགས་ ཁ་འཐོར་ ཆིག་ཐང་) བསྡོམས་པ་ག་ཚད་ཨིན་ན།', null, 'Cooling decoctions: 18 by site + 8 by type + 11 scattered + 17 single-herb = 54. Source: Zhejed_mengi_dho PDF p.4-8 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦༡', false, 1), ('B', '༥༤', true, 2), ('C', '༧༧', false, 3), ('D', '༤༥', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་དང་གྲང་སེལ་གྱི་ཐང་ཆ་ཚང་བསྡོམས་པ་ག་ཚད་ཨིན་ན།', null, '54 cooling + 23 warming decoctions = 77. Source: Zhejed_mengi_dho PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦༦', false, 1), ('B', '༧༧', true, 2), ('C', '༥༤', false, 3), ('D', '༨༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མགོའི་ནད་མཐའ་དག་སེལ་བའི་ཚ་སེལ་ཐང་འདི་ག་འདི་ཨིན་ན།', null, 'The three-tigta decoction (old skull, dragon bone/tigta, etc.) relieves all head diseases. Source: Zhejed_mengi_dho PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྕགས་ཕྱེ་ལྔ་ཐང་།', false, 1), ('B', 'སྲོ་ལོ་བཞི་ཐང་།', false, 2), ('C', 'ཏིག་ཏ་གསུམ་ཐང་།', true, 3), ('D', 'ཙན་དན་གསུམ་ཐང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མིག་གི་ནད་མཐའ་དག་སེལ་བའི་ཐང་འདི་ག་འདི་ཨིན་ན།', null, 'Iron-powder five decoction (iron powder, skyer-pa bark, three fruits) clears eye disease. Source: Zhejed_mengi_dho PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་པེད་དྲུག་ཐང་།', false, 1), ('B', 'བ་སྤྲུ་གསུམ་ཐང་།', false, 2), ('C', 'ཏིག་ཏ་གསུམ་ཐང་།', false, 3), ('D', 'ལྕགས་ཕྱེ་ལྔ་ཐང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྙིང་གི་ཚ་བ་འཇོམས་པའི་ཐང་འདི་ག་འདི་ཨིན་ན།', null, 'White sandal, dza-ti and snying-zho-sha make the three-sandal decoction for heart heat. Source: Zhejed_mengi_dho PDF p.5 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་གསུམ་ཐང་།', true, 1), ('B', 'ཨ་རུ་བཞི་ཐང་།', false, 2), ('C', 'བྲག་ཞུན་ལྔ་ཐང་།', false, 3), ('D', 'སྲོ་ལོ་བཞི་ཐང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱ་སྣག་གཉིས་ཐང་ལུ་ ཕོ་བའི་ཚད་པ་སེལ་ཐབས་སུ་ ག་འདི་གི་དྲི་ཆུ་བཏབ་ག།', null, 'Urine of an eight-year-old boy is added to rgya-snag for stomach heat. Source: Zhejed_mengi_dho PDF p.6 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལོ་བརྒྱད་ལོན་པའི་བུ་ཕོ།', true, 1), ('B', 'ལོ་ཉི་ཤུ་ལོན་པའི་སྐྱེས་པ།', false, 2), ('C', 'ལོ་བཅུ་གཉིས་ལོན་པའི་བུ་ཕོ།', false, 3), ('D', 'ལོ་ལྔ་ལོན་པའི་བུ་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐང་གི་སྦྱོར་བ་བསྐོལ་པའི་སྐབས་ ཁུ་བ་ཆ་གསུམ་ལས་ ག་ཚད་ལུས་པའི་བར་བསྐོལ་དགོ་པ་ཨིན་ན།', null, 'Boil the liquid until two parts are gone and one third remains. Source: Zhejed_mengi_dho PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕྱེད།', false, 1), ('B', 'བཞི་ཆ་གཅིག', false, 2), ('C', 'སུམ་གཉིས།', false, 3), ('D', 'སུམ་གཅིག', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་གྲང་འདྲེས་པའི་ནད་ལུ་ ཐང་ག་དེ་སྦེ་བཏང་དགོ་པ་ཨིན་ན།', null, 'Mixed hot-cold disease takes the decoction lukewarm; hot-disease decoctions cold, cold-disease ones warm. Source: Zhejed_mengi_dho PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གྲང་མོ།', false, 1), ('B', 'ཁ་བ་སྦོར།', false, 2), ('C', 'དྲོ་འཇམ་ཙམ།', true, 3), ('D', 'ཚ་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་གྱི་ཐང་ནི་ ག་དེ་སྦེ་ཡོད་པའི་སྐབས་བཏང་དགོ་པ་ཨིན་ན།', null, 'Cooling decoctions are taken cold, warming decoctions hot. Source: Zhejed_mengi_dho PDF p.12 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲོ་འཇམ།', false, 1), ('B', 'ཚ་མོ།', false, 2), ('C', 'ཁ་བ་སྦོར།', false, 3), ('D', 'གྲང་མོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་སྐམ་པོའི་གཞལ་ཚད་ལུ་ ཞོ་ག་ཚད་ལུ་ སྲང་གཅིག་འགྱུར་ག།', null, 'Eight zho make one srang (Brang-tis verse quoted in the text). Source: Zhejed_mengi_dho PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༠', false, 1), ('B', '༡༦', false, 2), ('C', '༨', true, 3), ('D', '༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་རློན་པོའི་གཞལ་ཚད་འདི་ སྨན་སྐམ་པོ་གི་ག་ཚད་འགྱུར་ཨིན་ན།', null, 'Moist medicine is measured at double the dry quantity. Source: Zhejed_mengi_dho PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུམ་འགྱུར།', false, 1), ('B', 'བཞི་འགྱུར།', false, 2), ('C', 'ཉིས་འགྱུར།', true, 3), ('D', 'ཕྱེད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆུ་དང་འོ་མ་གཤོར་བའི་ཚད་ལུ་ སྲང་བཞི་འདི་ ག་འདི་ཨིན་ན།', null, 'Two srang = one khyor; four srang = one snyim (handful). Source: Zhejed_mengi_dho PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_19', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲེ་གང་།', false, 1), ('B', 'ཞོ་གང་།', false, 2), ('C', 'ཁྱོར་བ་གང་།', false, 3), ('D', 'སྙིམ་པ་གང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྒོག་སྐྱ་གཉིས་ཐང་ལུ་ སྒོག་སྐྱ་སྲང་བཞི་ལུ་ ཆུ་ག་ཚད་འགྱུར་བཏབ་ག།', null, 'Garlic 4 srang is boiled in eight times water, then cooked again in milk, for rlung diseases. Source: Zhejed_mengi_dho PDF p.10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_20', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བཅུ་འགྱུར།', false, 1), ('B', 'བརྒྱད་འགྱུར།', true, 2), ('C', 'བཞི་འགྱུར།', false, 3), ('D', 'དྲུག་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིང་ཀུན་གསུམ་ཐང་ལུ་ ཁ་རུ་ཚྭ་བཏབ་པ་འདི་ ནད་ག་འདི་སེལ་ཐབས་ཨིན་ན།', null, 'Shing-kun three-decoction with khar-tsa relieves heart-rlung. Source: Zhejed_mengi_dho PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_21', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆིན་ཚད།', false, 1), ('B', 'མིག་སེར།', false, 2), ('C', 'གློ་ཚད།', false, 3), ('D', 'སྙིང་རླུང་།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྒྲོན་ཤིང་བཞི་ཐང་གིས་ ནད་ག་འདི་སེལ་ག།', null, 'Four-sgron-shing decoction treats rlung-rims, cold rlung and facial palsy. Source: Zhejed_mengi_dho PDF p.9 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_22', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁྲག་ཚད་སྐྱུགས་པ།', false, 1), ('B', 'མིག་སེར།', false, 2), ('C', 'རླུང་རིམས་དང་ཁ་གདོང་གཡོ་བ།', true, 3), ('D', 'ཆུ་འགགས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྙིང་འདར་ཞིང་མ་ཞུ་བ་དང་ཤེད་ཆུང་བའི་ངལ་ནད་སེལ་མི་ཐང་འདི་ག་འདི་ཨིན་ན།', null, 'Three-da-lis decoction (da-lis, sug-smel, sga-smug) treats heart palpitation, indigestion and fatigue. Source: Zhejed_mengi_dho PDF p.9-10 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_23', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སེ་འབྲུ་ལྔ་ཐང་།', false, 1), ('B', 'སུག་སྨེལ་གསུམ་ཐང་།', false, 2), ('C', 'ད་ལིས་གསུམ་ཐང་།', true, 3), ('D', 'ཤིང་ཚ་ལྔ་ཐང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སོག་ཚིགས་ཀྱི་ཆིག་ཐང་གིས་ ག་འདི་འཇུ་བར་བྱེད་ག།', null, 'Sog-tsig single decoction digests alcohol; sog-yu decoction digests meat. Source: Zhejed_mengi_dho PDF p.11 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_24', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་ཟས་མ་ཞུ་བ།', false, 1), ('B', 'ཤ་མ་ཞུ་བ།', false, 2), ('C', 'འབྲས་མ་ཞུ་བ།', false, 3), ('D', 'ཆང་མ་ཞུ་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྒྱལ་པོ་ལྟ་བུའི་ཚ་སེལ་ཕྱེ་མའི་སྦྱོར་སྡེ་ནང་ རྒྱལ་པོའི་གོ་གནས་ལུ་ག་འདི་བཀོད་ག།', null, 'Camphor is the king of cooling powders; gur-kum the minister; the eight-chief formulas the lord; scattered ones the commoners. Source: Zhejed_mengi_dho PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_25', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་དཀར་པོ།', false, 1), ('B', 'ཅུ་གང་།', false, 2), ('C', 'གུར་ཀུམ།', false, 3), ('D', 'ག་བུར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་ཕྱེ་མའི་སྡེ་ཚན་རྣམ་པ་བཞི་ནང་ གུར་ཀུམ་བདུན་པ་སོགས་ ག་འདི་དང་འདྲ་བ་ཨིན་ན།', null, 'Gur-kum seven etc. are the ''minister'' group. Source: Zhejed_mengi_dho PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_26', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བློན་པོ།', true, 1), ('B', 'དམངས།', false, 2), ('C', 'རྗེའུ།', false, 3), ('D', 'རྒྱལ་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤེལ་ག་བུར་ཕལ་ཆེར་ ཡུལ་ག་ཕྱོགས་ལས་འབྱུང་ག།', null, 'Shel-gabur (white, ice-like, very cooling) mostly comes from India; mang-gabur mostly from China. Source: Zhejed_mengi_dho PDF p.13-14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_27', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནེ་པཱལ།', false, 1), ('B', 'རྒྱ་ནག', false, 2), ('C', 'རྒྱ་གར།', true, 3), ('D', 'བོད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་གྱི་རིགས་གསུམ་ནང་ ཁ་དོག་དཀར་ལ་ཆུ་འཁྱགས་པ་འདྲ་ཞིང་ཤིན་ཏུ་བསིལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Three camphors: mang (yellow), stag-zil (yellowish, coarser), shel (white, translucent, coolest). Source: Zhejed_mengi_dho PDF p.13-14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_28', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཅུ་གང་།', false, 1), ('B', 'སྟག་ཟིལ་ག་བུར།', false, 2), ('C', 'ཤེལ་ག་བུར།', true, 3), ('D', 'མང་ག་བུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་སྦྱར་བའི་ཐབས་ལུ་ མདོར་བསྡུ་ན་རྣམ་པ་ག་ཚད་འདུ་ག།', null, 'Camphor is compounded in 13 ways, condensed into six (giant, hero, queen, escort, general, king). Source: Zhejed_mengi_dho PDF p.14 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_29', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༦', true, 1), ('B', '༣', false, 2), ('C', '༡༣', false, 3), ('D', '༤', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་ལུ་ ཅུ་གང་གི་འབྲེལ་བ་མ་བསྒྱུར་ན་ ག་བུར་གྱི་ནུས་པ་ག་དེ་སྦེ་འགྱུར་ག།', null, 'Without chu-gang, camphor''s rough potency reverses into heat (quoted verse). Source: Zhejed_mengi_dho PDF p.13 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_30', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣུམ་པར་འགྱུར།', false, 1), ('B', 'བསིལ་བ་དང་མཉམ་འཕེལ།', false, 2), ('C', 'རྩུབ་པས་ཚ་བར་ལྡོག', true, 3), ('D', 'ནུས་པ་མེད་པར་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་རྒྱལ་བློན་ལྔ་པ་འབྱུང་བའི་ཆེད་ ག་བུར་རྒྱལ་བློན་གསུམ་པ་ལུ་ ག་འདི་བསྣན་ག།', null, 'Adding gur-kum and gi-wam gives the five; adding la-tsi and dom-khris gives the seven. Source: Zhejed_mengi_dho PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_31', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གླ་རྩི་དང་དོམ་མཁྲིས།', false, 1), ('B', 'ཧོང་ལེན་དང་ཏིག་ཏ།', false, 2), ('C', 'ཀ་ར་དང་གངས་ཆུ།', false, 3), ('D', 'གུར་ཀུམ་དང་གི་ཝཾ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་རྒྱལ་བློན་གསུམ་པ་ནང་ ཚུད་མི་རྫས་ག་འདི་ཨིན་ན།', null, 'Camphor, white sandal (for khrugs) and white bong-nga (for rims) with sugar and snow-water. Source: Zhejed_mengi_dho PDF p.15 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_32', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གླ་རྩི།', false, 1), ('B', 'ཧོང་ལེན།', false, 2), ('C', 'གུར་ཀུམ།', false, 3), ('D', 'བོང་ང་དཀར་པོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་བཅུ་བཞི་པ་ (རིན་ཆེན་ཞགས་པ) ལས་ ནད་ག་འདི་སེལ་ག།', null, 'Camphor-14 (precious noose) treats advanced rims with heaviness, memory loss, drowsiness and mutism. Source: Zhejed_mengi_dho PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_33', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྙིང་རླུང་།', false, 1), ('B', 'རིམས་རྒྱས་པའི་ལུས་ལྕི་དྲན་ཉམས་འབོག་ལྐུགས།', true, 2), ('C', 'ཆུ་སེར།', false, 3), ('D', 'ཁ་དང་མིག་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་བདུན་པ་ནང་ ཀ་ར་དཀར་པོ་ག་ཚད་འགྱུར་སྦྱར་ག།', null, 'Seven-camphor takes white sugar four-fold; the 25-camphor takes six-fold. Source: Zhejed_mengi_dho PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_34', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲུག་འགྱུར།', false, 1), ('B', 'བརྒྱད་འགྱུར།', false, 2), ('C', 'བཞི་འགྱུར།', true, 3), ('D', 'གཉིས་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་ཉི་ཤུ་རྩ་ལྔ་པའི་སྦྱོར་བ་ནང་ ཚ་བ་རྐྱང་པའི་ནད་ལུ་ ག་འདི་གིས་ཁ་བསྒྱུར་ག།', null, 'Pure heat: the three fruits adjust the taste; for heat mixed with cold, the three hots (sga, pippali, pho-ba-ris) are used. Source: Zhejed_mengi_dho PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_35', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འབྲས་བུ་གསུམ།', true, 1), ('B', 'བསིལ་གསུམ།', false, 2), ('C', 'ཚ་བ་གསུམ།', false, 3), ('D', 'རྒྱ་ཚོས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_35';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ག་བུར་ཉི་ཤུ་རྩ་ལྔ་པ་འདི་ ཚད་པའི་ཁྱད་པར་ག་འདི་གི་གཏིང་ནས་འདོན་མི་ལུ་མཆོག་ཨིན་ན།', null, 'It is compared to a mighty king and drives out old, deep-seated heat. Source: Zhejed_mengi_dho PDF p.16 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_36', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚད་རྙིང་བྱེར་བ།', true, 1), ('B', 'མིག་གི་ནད་ཆུང་ཆུང་།', false, 2), ('C', 'རྒྱུ་ལོང་གི་ཚད་པ་གསར་པ།', false, 3), ('D', 'རླུང་ཚད་གསར་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_36';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བློན་པོ་གུར་ཀུམ་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།', null, 'Fourteen gur-kum-sevens + fourteen sandal-eights + fourteen camphor-nines = 42. Source: Zhejed_mengi_dho PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_37', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༨', false, 1), ('B', '༥༦', false, 2), ('C', '༣༥', false, 3), ('D', '༤༢', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_37';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གུར་ཀུམ་བདུན་པའི་སྦྱོར་བ་ཚུ་ནང་ མི་འགྱུར་བའི་གཙོ་བོ་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Kashmir gur-kum, chu-gang and gi-wam are the fixed three in every gur-kum-seven; other herbs vary by organ. Source: Zhejed_mengi_dho PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_38', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གུར་ཀུམ། ཅུ་གང་། གི་ཝཾ།', true, 1), ('B', 'ཨ་རུ་ར། ལི་ཤི། གསེར་མེ་ཏོག', false, 2), ('C', 'ཏིག་ཏ། བ་ཤ་ཀ། ཧོང་ལེན།', false, 3), ('D', 'ག་བུར། ཙན་དན། ཅུ་གང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_38';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་བའི་ནད་ཚབས་ཆེན་པོ་ཤིན་ཏུ་སྟོབས་ཆེ་བ་ (རབ་) སེལ་མི་སྦྱོར་བ་འདི་ག་འདི་ཨིན་ན།', null, 'Gur-kum-7 handles mild heat, sandal-8 medium, camphor-9 severe heat. Source: Zhejed_mengi_dho PDF p.19 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_39', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་བརྒྱད་པ།', false, 1), ('B', 'ག་བུར་དགུ་པ།', true, 2), ('C', 'ཨ་རུ་བདུན།', false, 3), ('D', 'གུར་ཀུམ་བདུན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_39';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གུར་ཀུམ་བདུན་པ་ལུ་ ཏིག་ཏ་ གསེར་གྱི་མེ་ཏོག་ དུག་མོ་ཉུང་ བོང་ང་དཀར་པོ་བསྣན་པའི་ཚེ་ ག་འདི་སེལ་ག།', null, 'That variant is for mkhris heat; the book lists a different add-on set for each organ or tissue. Source: Zhejed_mengi_dho PDF p.18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_40', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་གི་ཚད་པ།', false, 1), ('B', 'མཁྲིས་པའི་ཚད་པ།', true, 2), ('C', 'རུས་པའི་ཚད་པ།', false, 3), ('D', 'གློ་བའི་ཚད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_40';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གུར་ཀུམ་བདུན་པ་ལུ་ ཨུཏྤལ་ བ་ཤ་ཀ་ པྲི་ཡང་ཀུ་ བྲག་ཞུན་བསྣན་པའི་སྦྱོར་བ་འདི་ ནད་ག་འདི་སེལ་ག།', null, 'Utpal, bashaka, priyangu and brag-zhun added: liver heat. Source: Zhejed_mengi_dho PDF p.17 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_41', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆེར་པའི་ཚད་པ།', false, 1), ('B', 'སྙིང་གི་ཚད་པ།', false, 2), ('C', 'མཆིན་པའི་ཚད་པ།', true, 3), ('D', 'མཁལ་མའི་ཚད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_41';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གུར་ཀུམ་བདུན་པ་ལུ་ སྤྱི་ཞུར་ འདམ་བུ་ སྦལ་རྒྱབ་ གངས་ཐིགས་བསྣན་པའི་སྦྱོར་བ་འདི་ ག་འདི་ལུ་ཕན་ག།', null, 'Spyi-zhur, ''dam-bu, sbal-rgyab and gangs-thigs added: bone heat. Source: Zhejed_mengi_dho PDF p.17-18 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_42', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྩའི་ཚད་པ།', false, 1), ('B', 'ཕོ་བའི་ཚད་པ།', false, 2), ('C', 'མཁལ་མའི་ཚད་པ།', false, 3), ('D', 'རུས་པའི་ཚད་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_42';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་གར་བརྒྱད་པའི་སྦྱོར་བ་ལུ་ ཀ་ར་དཀར་པོ་ག་ཚད་འགྱུར་སྦྱར་ག།', null, 'A-gar eight (black agaru, dza-ti, snying-zho-sha, chu-gang, spos-dkar, ru-rta, a-ru-ra, naga-gesar) takes sugar three-fold; used for heart injured by a weapon. Source: Zhejed_mengi_dho PDF p.20 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_43', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུམ་འགྱུར།', true, 1), ('B', 'བཞི་འགྱུར།', false, 2), ('C', 'ལྔ་འགྱུར།', false, 3), ('D', 'ཉིས་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_43';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་རུ་བཅུ་པའི་སྦྱོར་བ་འདི་ ཆུ་སྲི་རྐེད་འཁོར་བའི་ནད་ལུ་ ཨེབ་འཛིན་ལུ་ ག་འདི་གི་ཚད་པ་སེལ་ག།', null, 'A-ru ten treats kidney heat (low-back pain, urine disorder, weak legs); a-ru seven treats spleen. Source: Zhejed_mengi_dho PDF p.20-22 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_44', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཆེར་པ།', false, 1), ('B', 'གློ་བ།', false, 2), ('C', 'མཆིན་པ།', false, 3), ('D', 'མཁལ་མ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_44';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཅོང་ཞི་དང་ སེ་འབྲུ་ སུག་སྨེལ་ པི་པི་ལིང་ མ་ནུ་ གུར་ཀུམ་ ཀ་ར་བཅས་ཀྱི་ཅོང་ཞི་དྲུག་པ་ལུ་ ཅོང་ཞི་ག་དེ་སྦེ་སྦྱར་ག།', null, 'Calcite (cong-zhi) is kneaded in dzo-mo milk and dried in the shade; the six treats bad-kan chest heat and water vomiting. Source: Zhejed_mengi_dho PDF p.21-22 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_45', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛོ་མོའི་འོ་མའི་འདམ་བཏགས་པའི་གྲིབ་སྐམ།', true, 1), ('B', 'ཆང་ལུ་བཅུག་ཏེ་ཉི་མའི་སྐམ།', false, 2), ('C', 'ཆུ་ལུ་བཙོས་ཏེ་ཉི་མའི་སྐམ།', false, 3), ('D', 'མར་ལུ་བཤལ་ཏེ་མེའི་སྐམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_45';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྗེའུ་གཙོ་བོ་བརྒྱད་པ་ནང་ བསིལ་གྱི་གཙོ་བོ་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'Chiefs: cooling gi-wam + white sandal; juice chu-gang + gur-kum; decoction tigta + bashaka; blue hong-len + white bong-nga. Source: Zhejed_mengi_dho PDF p.19-20 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_46', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཅུ་གང་དང་གུར་ཀུམ།', false, 1), ('B', 'ཧོང་ལེན་དང་བོང་ང་དཀར་པོ།', false, 2), ('C', 'ཏིག་ཏ་དང་བ་ཤ་ཀ།', false, 3), ('D', 'གི་ཝཾ་དང་ཙན་དན་དཀར་པོ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_46';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྗེའུ་གཙོ་བོ་བརྒྱད་པ་འདི་ལུ་ ལུད་པ་དམར་པོ་ཡོད་པའི་གློ་ནད་ལུ་ ག་འདི་བསྣན་ག།', null, 'Red sputum: add tsal and dom-khris; abundant sputum: liquorice and a-krong; hard-to-expel: star-bu and ru-rta. Source: Zhejed_mengi_dho PDF p.19-20 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_47', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟར་བུ་དང་རུ་རྟ།', false, 1), ('B', 'མཚལ་དང་དོམ་མཁྲིས།', true, 2), ('C', 'ལི་ག་དུར་དང་གླ་རྩི།', false, 3), ('D', 'ཤིང་མངར་དང་ཨ་ཀྲོང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_47';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་ཕྱེ་མའི་སྦྱོར་བ་ཆ་ཚང་ (རྒྱལ་པོ་ བློན་པོ་ རྗེའུ་ དམངས་བཅས་) ག་ཚད་ཨིན་ན།', null, '13 (king) + 42 (minister) + 10 (lord) + 31 (commoner) = 96 cooling powder formulas. Source: Zhejed_mengi_dho PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_48', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧༧', false, 1), ('B', '༨༨', false, 2), ('C', '༩༦', true, 3), ('D', '༡༠༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_48';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་སེལ་ཕྱེ་མའི་སྡེ་ཚན་བཞི་ནང་ རྒྱལ་པོའི་གོ་གནས་ལུ་ཡོད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Warming powders: king = se-bru (long pepper-ginger group), minister = da-lis, lord = rgod-ma-kha, commoner = scattered. Source: Zhejed_mengi_dho PDF p.27 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_49', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྒོད་མ་ཁའི་སྦྱོར་བ།', false, 1), ('B', 'ཁ་རུ་ཚྭའི་སྦྱོར་བ།', false, 2), ('C', 'ད་ལིསའི་སྦྱོར་བ།', false, 3), ('D', 'སེ་འབྲུའི་སྦྱོར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_49';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚངས་པའི་སྨན་སྦྱོར་བཤད་པའི་ཚིག་ལས་ ཚ་སེལ་དང་གྲང་སེལ་གྱི་གཙོ་བོར་བཤད་མི་ཐོག་མ་གཉིས་འདི་ག་འདི་ཨིན་ན།', null, 'Quoted: ''Brahma''s formulas rely on gur-kum and se-bru''; gur-kum-7 and se-bru-8 are the great formulas. Source: Zhejed_mengi_dho PDF p.26 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_50', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་དང་པི་པི་ལིང་།', false, 1), ('B', 'གུར་ཀུམ་དང་སེ་འབྲུ།', true, 2), ('C', 'ག་བུར་དང་སེ་འབྲུ།', false, 3), ('D', 'གུར་ཀུམ་དང་སྒ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_50';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་ནད་ཕལ་ཆེར་ ག་འདི་ཉམས་པ་ལས་འབྱུང་བའི་ཕྱིར་ སེ་འབྲུ་གྲང་སེལ་གྱི་གཙོ་བོར་བཤད་ག།', null, 'Most cold disease comes from weak stomach fire, and nothing restores it better than se-bru. Source: Zhejed_mengi_dho PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_51', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕོ་བའི་མེ་དྲོད།', true, 1), ('B', 'སྙིང་གི་རླུང་།', false, 2), ('C', 'གློ་བའི་བད་ཀན།', false, 3), ('D', 'མཆིན་པའི་མཁྲིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_51';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེ་འབྲུའི་སྦྱོར་བ་གྲངས་ག་ཚད་ལས་ གྲང་སེལ་ཕྱེ་མ་ཀུན་གྱི་རྒྱལ་པོ་བཤད་ག།', null, 'The thirty se-bru formulas are called the king of all warming powders. Source: Zhejed_mengi_dho PDF p.28-30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_52', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཉི་ཤུ།', false, 1), ('B', 'བཞི་བཅུ།', false, 2), ('C', 'སུམ་ཅུ།', true, 3), ('D', 'བཅུ་གཉིས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_52';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ལིས་ཀྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།', null, 'Da-lis, the ''minister'', has fourteen formulas. Source: Zhejed_mengi_dho PDF p.32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_53', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༢', false, 1), ('B', '༡༤', true, 2), ('C', '༡༠', false, 3), ('D', '༣༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_53';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེ་འབྲུ་གསུམ་པ་དང་ སེ་འབྲུ་བཞི་པའི་སྦྱོར་བ་ནང་ སེ་འབྲུ་གསུམ་པ་ལུ་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'Se-bru three = se-bru, shing-tsa, pho-ba-ris in equal parts; sug-smel and pippali join in the four. Source: Zhejed_mengi_dho PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_54', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སུག་སྨེལ།', true, 1), ('B', 'ཤིང་ཚ།', false, 2), ('C', 'སེ་འབྲུ།', false, 3), ('D', 'ཕོ་བ་རིས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_54';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེ་འབྲུ་གསུམ་པ་ལུ་ ཁ་རུ་ཚྭ་བསྣན་པའི་སེ་འབྲུ་བཞི་པའི་ཕན་ཡོན་འདི་ག་འདི་ཨིན་ན།', null, 'Adding khar-tsa relieves bloating, tumour and vomiting from indigestion. Source: Zhejed_mengi_dho PDF p.28 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_55', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་སེར་དང་མ་ཞུ་བ།', false, 1), ('B', 'སྦོ་འཁྲོག་ སྐྲན་ མ་ཞུ་བའི་སྐྱུག་པ་སེལ།', true, 2), ('C', 'སྙིང་རླུང་དང་མཁལ་རྐེད་ཀྱི་ནད།', false, 3), ('D', 'རུས་པ་གས་པ་སྦྱོར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_55';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚད་ལྡན་སེ་འབྲུ་ལྔ་པ་ནང་ སེ་འབྲུ་ཞོ་བརྒྱད་ལུ་ སྒ་ཞོ་ག་ཚད་སྦྱར་ག།', null, 'Standard se-bru five: se-bru 8 zho, sga 4 zho, pippali 1 handful, shing-tsa and sug-smel half each. Source: Zhejed_mengi_dho PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_56', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞོ་བརྒྱད།', false, 1), ('B', 'ཞོ་བཅུ་དྲུག', false, 2), ('C', 'ཞོ་གཉིས།', false, 3), ('D', 'ཞོ་བཞི།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_56';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'འུ་སུ་ མ་ནུ་ བསེ་ཡབ་ སླེ་ཏྲེས་ཞོ་རེ་རེ་བསྣན་པའི་སེ་འབྲུ་བརྒྱད་པས་ ག་འདི་སེལ་ག།', null, 'That se-bru-eight clears hidden smug-po and bad-kan smug-po. Source: Zhejed_mengi_dho PDF p.29 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_57', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨུག་པོ་གབ་པ།', true, 1), ('B', 'དམུ་རྫིངས།', false, 2), ('C', 'ཆུ་འགགས་པ།', false, 3), ('D', 'ལྷེན་སྐྲན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_57';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེ་འབྲུའི་ཅུར་ནིས་ཟེར་མི་ཕྱེ་མ་འདི་ སྨན་སྣ་ག་ཚད་ལས་སྦྱར་ག།', null, 'Se-bru''i cur-nis is an eleven-ingredient powder for indigestion, iron-like growths and cold disease. Source: Zhejed_mengi_dho PDF p.30 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_58', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༡', true, 1), ('B', '༡༢', false, 2), ('C', '༡༠', false, 3), ('D', '༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_58';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ལིས་དྲུག་པ་ལུ་ ཟི་ར་དཀར་པོ་བསྣན་པའི་ད་ལིས་བདུན་པས་ ནད་ག་འདི་སེལ་ག།', null, 'Adding white zi-ra to da-lis six treats upper-hot, lower-cold disorders. Source: Zhejed_mengi_dho PDF p.30-31 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_59', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་འགགས་པ།', false, 1), ('B', 'སྟོད་ཚ་སྨད་གྲང་གི་རིགས།', true, 2), ('C', 'སྙིང་རླུང་།', false, 3), ('D', 'ཁ་རུ་ཚྭ་ཆེ་བའི་གྲང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_59';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རྗེའུ་ལྟ་བུའི་རྒོད་མ་ཁའི་སྦྱོར་བ་འདི་ ག་འདི་གི་མེ་དང་མཚུངས་པའི་མིང་བཏགས་ག།', null, 'Named after the horse-faced fire at the rim of the ocean, which no water can quench, as cold disease cannot escape this formula. Source: Zhejed_mengi_dho PDF p.31-32 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_60', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རྟ་གདོང་གི་མེ།', true, 1), ('B', 'རི་རབ་ཀྱི་མེ།', false, 2), ('C', 'རྒྱ་མཚོ་ཆེན་པོའི་ཆུ།', false, 3), ('D', 'དུས་མཐའི་མེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_60';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཤིང་ཀུན་གྱི་ཅུར་ནིས་ཕྱེ་མ་ལུ་ བུར་དཀར་ (བུ་རམ) སྲང་ག་ཚད་སྦྱར་ག།', null, 'Shing-kun cur-nis uses brown sugar 8 srang with the spice-powder ingredients. Source: Zhejed_mengi_dho PDF p.34 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_61', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲང་བཅུ་གཉིས།', false, 1), ('B', 'སྲང་བརྒྱད།', true, 2), ('C', 'སྲང་བཞི།', false, 3), ('D', 'སྲང་དྲུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_61';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱི་ཏང་བདུན་པ་ལུ་ སྲིན་སྨན་ཚུ་ མགོ་སྲིན་ (མགོའི་སྲིན་བུ) ལུ་ ག་དེ་སྦེ་བཏང་ག།', null, 'Gut worms: eaten; head worms: fumigated through the nose; rectal worms: enema; skin worms: smeared outside. Source: Zhejed_mengi_dho PDF p.35 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_62', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྟོར་བཏང་ནི།', false, 1), ('B', 'སྣ་ནས་བདུག་ནི།', true, 2), ('C', 'ཕྱི་ནས་བྱུག་ནི།', false, 3), ('D', 'མས་ནས་འཇམ་རྩིར་བཏང་ནི།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_62';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ད་ཏྲིག་བདུན་པ་འདི་ ནད་ག་འདི་གཉིས་ཀ་ལུ་བསྔགས་པ་ཨིན་ན།', null, 'Da-trig seven is praised for both hot and cold diarrhoea (sugar if hot, jaggery if cold). Source: Zhejed_mengi_dho PDF p.35 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_63', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་ནད་དང་རྣ་བའི་ནད།', false, 1), ('B', 'མཆིན་པ་དང་མཆེར་པའི་ནད།', false, 2), ('C', 'ཚ་བའི་འཁྲུ་བ་དང་གྲང་བའི་འཁྲུ་བ།', true, 3), ('D', 'རླུང་སྐྲན་དང་རྒྱུ་ལོང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_63';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་གྱི་ཕྱེ་མ་ཐམས་ཅད་ལུ་ སྨན་རྟ་ཀ་ར་ སྤྱིར་ག་ཚད་འགྱུར་སྦྱར་ག།', null, 'General rule: cooling powders take white sugar six-fold; warming powders take jaggery four-fold. Source: Zhejed_mengi_dho PDF p.36-37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_64', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དྲུག་འགྱུར།', true, 1), ('B', 'གཉིས་འགྱུར།', false, 2), ('C', 'བཞི་འགྱུར།', false, 3), ('D', 'བརྒྱད་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_64';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་སེལ་གྱི་ཕྱེ་མ་ཐམས་ཅད་ལུ་ སྨན་རྟ་ག་འདི་ག་ཚད་འགྱུར་སྦྱར་ག།', null, 'Warming powders: jaggery (bu-ram) four-fold. Source: Zhejed_mengi_dho PDF p.36-37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_65', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ར་ཉིས་འགྱུར།', false, 1), ('B', 'བུ་རམ་བཞི་འགྱུར།', true, 2), ('C', 'བུ་རམ་དྲུག་འགྱུར།', false, 3), ('D', 'ཀ་ར་བཞི་འགྱུར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_65';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་ཚད་ངེས་པར་མ་བཤད་པའི་ཕྱེ་མའི་སྦྱོར་བ་ནང་ རྫས་ཚུ་ག་དེ་སྦེ་སྦྱར་ག།', null, 'Where no quantity is given, ingredients are taken in equal parts; the first-named chief may be increased. Source: Zhejed_mengi_dho PDF p.36 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_66', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀ་ར་རྐྱང་པ།', false, 1), ('B', 'ཐམས་ཅད་ཉིས་འགྱུར།', false, 2), ('C', 'གཙོ་བོ་ཕྱེད་ཀ།', false, 3), ('D', 'ཆ་མཉམ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_66';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚ་སེལ་གྱི་ཕྱེ་མ་ཚུ་ ག་འདི་དང་དབུལ་དགོ་པ་ཨིན་ན།', null, 'Cooling powders are taken with cold water (or boiled-then-cooled water); warming ones with hot boiled water. Source: Zhejed_mengi_dho PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_67', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆང་།', false, 1), ('B', 'ཆུ་བསིལ་ ཡང་ན་བསྐོལ་གྲང་།', true, 2), ('C', 'ཆུ་སྐོལ་ཚ་མོ།', false, 3), ('D', 'འོ་མ་ཚ་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_67';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་སེལ་གྱི་ཕྱེ་མ་ཚུ་ ག་འདི་དང་དབུལ་དགོ་པ་ཨིན་ན།', null, 'See previous: warming powders go with hot boiled water. Source: Zhejed_mengi_dho PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_68', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གངས་ཆུ།', false, 1), ('B', 'ཆུ་བསིལ།', false, 2), ('C', 'ཆུ་སྐོལ་ཚ་མོ།', true, 3), ('D', 'འོ་མ་གྲང་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_68';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐང་ རིལ་བུ་ ཕྱེ་མ་གསུམ་ལས་ ལུས་ནང་ལུ་ཞུ་བ་མྱུར་ཤོས་འདི་ག་འདི་ཨིན་ན།', null, 'Decoction is quickest, powder intermediate, pill slowest. Source: Zhejed_mengi_dho PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_69', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕྱེ་མ།', false, 1), ('B', 'ཐང་།', true, 2), ('C', 'ཐལ་སྨན།', false, 3), ('D', 'རིལ་བུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_69';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་གཏོང་བའི་དུས་སུ་ ཟས་ག་འདི་སྤང་དགོ་པ་ཨིན་ན།', null, 'Avoid rotten, sour and raw-smelling food (hard to digest) when taking medicine. Source: Zhejed_mengi_dho PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_70', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཇམ་པོ་དང་དྲོ་བ།', false, 1), ('B', 'རུལ་པོ་དང་སྐྱུར་པོ་ སྔོ་ངད་ཅན།', true, 2), ('C', 'ཆུ་དང་འོ་མ།', false, 3), ('D', 'སྣུམ་པོ་དང་ཚ་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_70';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཞི་བྱེད་སྨན་གྱི་སྡེ་ཚན་ནང་ རིལ་བུའི་སྡེ་ཚན་འདི་ རིམ་པ་ག་ཚད་པ་ཨིན་ན།', null, 'Pacifying groups run: decoction, powder, pill, paste, medicated butter; the pill draws out what decoction and powder left. Source: Zhejed_mengi_dho PDF p.37 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_71', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསུམ་པ།', true, 1), ('B', 'དང་པོ།', false, 2), ('C', 'བཞི་པ།', false, 3), ('D', 'གཉིས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_71';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བྱ་ཁྱུང་ལྔའི་རིལ་བུ་ནང་ རུས་པ་དང་འདྲ་བའི་སྨན་འདི་ག་འདི་ཨིན་ན།', null, 'Five-garuda pill: bi-sha = heart, la-tsi = blood, ru-rta = bone, shu-dag = sinew, a-ru-ra = flesh. Source: Zhejed_mengi_dho PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_72', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གླ་རྩི།', false, 1), ('B', 'ཨ་རུ་ར།', false, 2), ('C', 'རུ་རྟ།', true, 3), ('D', 'ཤུ་དག་ནག་པོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_72';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱུང་ལྔའི་རིལ་བུ་འདི་ ནད་ཁྱད་པར་ག་འདི་གཉིས་འཇོམས་པའི་མཆོག་ཨིན་ན།', null, 'Besides spirit-borne pains, it is best for chu-ser and leprosy. Source: Zhejed_mengi_dho PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_73', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རླུང་ཚད་དང་འཁྲུ་བ།', false, 1), ('B', 'མིག་སེར་དང་སྐྲན།', false, 2), ('C', 'ཁྲག་སྐྱུགས་དང་སྣ་ཁྲག', false, 3), ('D', 'ཆུ་སེར་དང་མཛེ་ནད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_73';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱུང་ལྔ་ལུ་ གུ་གུལ་བསྣན་པའི་ཕན་ཡོན་འདི་ག་འདི་ཨིན་ན།', null, 'Guggul added: relieves gag-lhog, gnyan-gzer and earth-spirit illness; da-lis for ''skya-rbab'', shing-kun for cold rlung. Source: Zhejed_mengi_dho PDF p.39-40 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_74', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གག་ལྷོག་ གཉན་གཟེར་ ས་གདོན།', true, 1), ('B', 'སྐྲན་ཚུ།', false, 2), ('C', 'དམུ་རྫིངས།', false, 3), ('D', 'སྙིང་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_74';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁྱུང་ལྔ་ཁ་སྒྱུར་དང་བཅས་པའི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།', null, 'The five-garuda pill and its taste-adjusting variants make nine formulas; scattered pills add thirteen. Source: Zhejed_mengi_dho PDF p.38 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_75', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༣', false, 1), ('B', '༩', true, 2), ('C', '༥', false, 3), ('D', '༧', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_75';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཚྭ་རིགས་དང་ཚ་བ་གསུམ་ འབྲས་བུ་གསུམ་ བུ་རམ་གྱིས་དྲིལ་བའི་རིལ་བུ་འདི་ ནད་ག་འདི་ཐལ་བར་རློག་ག།', null, 'The salt pills (rgya-tsa, rgyam-tsa, etc., with three hots and three fruits, jaggery) dissolve spleen, uterine and blood tumours. Source: Zhejed_mengi_dho PDF p.41 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_76', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྷེན་སྐྲན་ མངལ་སྐྲན་ ཁྲག་སྐྲན།', true, 1), ('B', 'སྙིང་རླུང་ གློ་ནད།', false, 2), ('C', 'མིག་སེར་ ཤ་མདངས་སེར་པོ།', false, 3), ('D', 'སྐད་འགགས་ གྲེ་བ་སྐམ་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_76';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིལ་བུའི་སྦྱོར་བ་ཆ་ཚང་ (ཁྱུང་ལྔ་ཁ་སྒྱུར་དགུ་དང་ ཁ་འཐོར་བཅུ་གསུམ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།', null, 'Nine five-garuda variants + thirteen scattered pills = 22 pill formulas. Source: Zhejed_mengi_dho PDF p.44 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_77', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༣', false, 1), ('B', '༡༨', false, 2), ('C', '༢༢', true, 3), ('D', '༢༥', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_77';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྡེ་གུའི་སྦྱོར་བ་ཆ་ཚང་ (ཚ་སེལ་དང་གྲང་སེལ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།', null, 'Fifteen cooling + five warming medicinal pastes = 20. Source: Zhejed_mengi_dho PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_78', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༥', false, 1), ('B', '༢༥', false, 2), ('C', '༢༠', true, 3), ('D', '༡༨', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_78';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་སེལ་གྱི་ལྡེ་གུའི་སྦྱོར་བ་ག་ཚད་ཡོད་ག།', null, 'Warming pastes: iron-powder-eight, mthing-shun, shing-tsa-four, manu-eight and se-bru-ten. Source: Zhejed_mengi_dho PDF p.47-48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_79', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༥', true, 1), ('B', '༡༥', false, 2), ('C', '༡༠', false, 3), ('D', '༣', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_79';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྡེ་གུ་བཟོ་བའི་སྐབས་ བུ་རམ་ལུ་ ག་དེ་སྦེ་བརྩམས་ནི་ཨིན་ན།', null, 'Honey has its water removed; jaggery is dissolved in water and the froth and dregs of the butter are removed before mixing. Source: Zhejed_mengi_dho PDF p.47 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_80', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འོ་མ་ཆེ་བའི་ནང་སྦྱར།', false, 1), ('B', 'ཆང་གི་ནང་བཙོས་ཏེ་སྦྲང་བསྣན།', false, 2), ('C', 'ཆུར་གདུས་ཏེ་མར་གྱི་ལྦུ་བ་དང་སྙིགས་མ་ཕྱུང་།', true, 3), ('D', 'ཆུ་མེད་པར་སྐམ་པོ་བཏགས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_80';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ལྡེ་གུ་འདི་ ག་དུས་ལུ་བསྟེན་དགོ་པ་ཨིན་ན།', null, 'Take it at dawn, before food, when stomach bad-kan has cleared and the medicine is strongest. Source: Zhejed_mengi_dho PDF p.48 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_81', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟས་དང་མཉམ་དུ།', false, 1), ('B', 'ཉིན་གུང་ཟས་ཟོས་རྗེས་ལུ།', false, 2), ('C', 'ནུབ་མོ་ཉལ་བའི་སྔོན་ལུ།', false, 3), ('D', 'ཐོ་རངས་ཟས་མ་ཟོས་པའི་སྐབས་ཕོ་བའི་བད་ཀན་བྱང་བའི་དུས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_81';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསལ་བྱེད་བདུན་པ་ (འབྲས་བུ་གསུམ་ ཨ་བ་ ལྕགས་ཕྱེ་ གོ་སྙོད་ ཤིང་མངར) ཀྱི་ལྡེ་གུས་ནད་ག་འདི་འཇོམས་ག།', null, 'The gsal-byed seven paste treats eye diseases (red inflammation, blurred vision). Source: Zhejed_mengi_dho PDF p.45 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_82', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུག་པ་དང་མགོའི་ནད།', false, 1), ('B', 'གློ་བའི་རྣག་དང་ལུད་པ།', false, 2), ('C', 'ཟླ་མཚན་འཛག་པ།', false, 3), ('D', 'མིག་གི་དམར་ཚག་དང་རབ་རིབ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_82';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཚལ་ རྒྱ་སྐྱེགས་ དོམ་མཁྲིས་ཀྱི་ལྡེ་གུས་ ཅི་གཅོད་ག།', null, 'This paste stops continual excessive menstrual bleeding. Source: Zhejed_mengi_dho PDF p.45-46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_83', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་པགས་ནད།', false, 1), ('B', 'མིག་ཚག་དང་རབ་རིབ།', false, 2), ('C', 'ཟླ་མཚན་འབྱམས་ནས་འཛག་པ།', true, 3), ('D', 'གློ་ནད་དང་འཁྲུ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_83';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཆ་བསྐྱེད་ལྕགས་ཕྱེ་སྤོས་དཀར་བརྒྱད་པའི་ལྡེ་གུས་ནད་ག་འདི་འཇོམས་ག།', null, 'Iron-powder/spos-dkar eight paste: eye jaundice, skya-rbab and gzhang-''brum. Source: Zhejed_mengi_dho PDF p.46 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_84', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དབུགས་མི་བདེ་བ།', false, 1), ('B', 'ཆུ་སྲི་དང་མཁལ་ནད།', false, 2), ('C', 'ལུད་པ་དང་རྣག་ཁྲག།', false, 3), ('D', 'མིག་སེར་ སྐྱ་རྦབ་ གཞང་འབྲུམ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_84';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཏིག་ཏའི་སྨན་མར་ནང་ རབ་ཀྱི་སྦྱོར་བ་འདི་ ཏིག་ཏ་ག་ཚད་པ་ཨིན་ན།', null, 'Tigta medicated butter: nine-ingredient base; best = tigta seven, middle = thirteen, lowest = fifteen. Source: Zhejed_mengi_dho PDF p.49 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_85', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'དགུ་པ།', false, 1), ('B', 'བཅུ་གསུམ་པ།', false, 2), ('C', 'བཅོ་ལྔ་པ།', false, 3), ('D', 'བདུན་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_85';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཏིག་ཏ་བཅུ་གསུམ་པའི་སྨན་མར་གྱིས་ནད་ག་འདི་སེལ་ག།', null, 'Tigta thirteen butter treats leprosy, vitiligo, skin sores, abscess, rash, dizziness and thirst. Source: Zhejed_mengi_dho PDF p.48-49 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_86', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མཛེ་ནད་ ཤ་བཀྲ་ མེ་དབལ།', true, 1), ('B', 'མིག་འགྲིབ་ རབ་རིབ།', false, 2), ('C', 'མཆིན་པ་ མཁྲིས་པ་ སྙིང་ཚ་རྙིང་པ།', false, 3), ('D', 'གློ་ནད་ རུས་རླུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_86';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སེང་ལྡེང་དགུ་པའི་སྨན་མར་ནང་ ཆུ་སེར་སྨན་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'Seng-ldeng nine: spos-dkar, thal-ka rdo-rje and so-ma-ra-dza are the three ''chu-ser medicines''; used for leprosy, boils and chu-ser. Source: Zhejed_mengi_dho PDF p.52 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_87', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཏིག་ཏ། ཧོང་ལེན། བ་ཤ་ཀ', false, 1), ('B', 'སྤོས་དཀར། ཐལ་ཀ་རྡོ་རྗེ། སོ་མ་ར་ཛ།', true, 2), ('C', 'ཙན་དན། གུར་ཀུམ། ག་བུར།', false, 3), ('D', 'སྒ། པི་པི་ལིང་། ཕོ་བ་རིས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_87';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་མར་གྱི་སྦྱོར་བ་ཆ་ཚང་ (ཚ་སེལ་བཅུ་བཞི་དང་གྲང་སེལ་དགུ་བསྡོམས་པ) ག་ཚད་ཨིན་ན།', null, '14 cooling + 9 warming medicated butters = 23. Source: Zhejed_mengi_dho PDF p.54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_88', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༢༣', true, 1), ('B', '༡༨', false, 2), ('C', '༡༤', false, 3), ('D', '༢༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_88';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་མར་གྱི་ཁུ་བ་དྭངས་མ་ཆུ་བྲེ་གསུམ་དུ་བསྡུས་ཏེ་ བཞོས་ཐོག་འོ་མ་ག་ཚད་བླུགས་ག།', null, 'Concentrate the decoction to three bre of water, add four bre of fresh milk, stir and cook until the water is absorbed into the milk. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_89', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲེ་བཞི།', true, 1), ('B', 'བྲེ་གཅིག།', false, 2), ('C', 'བྲེ་གསུམ།', false, 3), ('D', 'བྲེ་དྲུག', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_89';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གྲང་སེལ་གྱི་སྨན་མར་ལུ་ ག་འདི་གི་མར་རྙིང་པ་སྦྱར་ག།', null, 'Cooling butters use fresh cow/dzo-mo butter; warming butters use old female-yak or sheep butter. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_90', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བ་ཡི་མར་ཁུ་ཚ་མོ།', false, 1), ('B', 'བ་དང་མཛོ་མོའི་མར་གསར་པ།', false, 2), ('C', 'ཞོ་དང་སྦྲང་རྩི།', false, 3), ('D', 'འབྲི་དང་ལུག་གི་མར་རྙིང་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_90';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་མར་ཆུ་མ་ཆོད་པའི་སྐབས་ གནོད་པ་ག་འདི་འབྱུང་ག།', null, 'Under-cooked butter is not tolerated by the stomach and is weak; over-cooked butter burns its potency. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_91', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཕོ་བས་མི་ཆུན་ཞིང་ནུས་པ་ཆུང་།', true, 1), ('B', 'མར་འཁྱགས་མི་ཐུབ།', false, 2), ('C', 'ནུས་པ་ཚིག་འགྲོ།', false, 3), ('D', 'སྨན་རྫས་ཆད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_91';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་མར་ཆུ་ཆོད་པའི་ཚད་ཀྱི་རྟགས་འདི་ག་འདི་ཨིན་ན།', null, 'Done when it makes no crackling on the fire and the residue can be rolled into a ball. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_92', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་བྲེ་བཅུ་ཚུན་ཚད་འཐོན་པ།', false, 1), ('B', 'མར་ཁ་དོག་ནག་པོར་འགྱུར་བ།', false, 2), ('C', 'མེ་ལ་བཅུག་པའི་ཚེ་ཚེག་སྒྲ་མེད་ཅིང་ཚིགས་མ་རིལ་བུར་དྲིལ་དུ་བཏུབ་པ།', true, 3), ('D', 'ཚེག་སྒྲ་ཆེ་ཞིང་ཚིགས་མ་ཚིག་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_92';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་མར་མ་ཞུ་བའི་སྐབས་ཐང་ག་འདི་བཏང་ག།', null, 'If butter is not digested, give the four-rgyam-tsa decoction (rgyam-tsa, a-ru, sga, pippali). Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_93', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཙན་དན་གསུམ་ཐང་།', false, 1), ('B', 'ཏིག་ཏ་གསུམ་ཐང་།', false, 2), ('C', 'རྒྱམ་ཚྭ་བཞི་ཐང་།', true, 3), ('D', 'ཨ་རུ་བཞི་ཐང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_93';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཨ་བར་སྐྱུར་གསུམ་དང་རྩ་བ་ལྔ་བསྲེས་པའི་སྨན་མར་ལུ་ མིང་ག་འདི་བཏགས་ག།', null, 'Three fruits + five roots in butter is ''ba''-sam'', praised for diseases of the upper and lower body. Source: Zhejed_mengi_dho PDF p.53-54 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_94', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཀྲི་ཀ་ཧན།', false, 1), ('B', 'འབའ་སམ།', true, 2), ('C', 'བཟང་པོ་ལྔ།', false, 3), ('D', 'རིན་ཆེན་ཞགས་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_94';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྒོག་སྐྱའི་སྨན་མར་ (སྒོག་སྐྱ་སྲང་བརྒྱད་དང་འབྲི་མར་ཆ་མཉམ) འདི་ ཞག་བཅུ་གཉིས་ཀྱི་རིང་ ག་འདི་གི་གསེབ་ལུ་བཞག་ག།', null, 'Garlic butter is kept twelve days in a heap of barley to build potency; it clears rlung diseases and serves as a life-extending essence. Source: Zhejed_mengi_dho PDF p.53 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_95', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་བའི་ནང་།', false, 1), ('B', 'ཆུའི་ནང་།', false, 2), ('C', 'ནས་ཀྱི་གསེབ།', true, 3), ('D', 'སའི་འོག།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_95';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བ་སྤྲུའི་སྨན་མར་ (བ་སྤྲུ་ པི་པི་ལིང་གི་རྩ་བ་ འབྲི་མར་) ནད་ག་འདི་ལུ་ཕན་ག།', null, 'Ba-spru butter helps women who cannot conceive and treats hiccup. Source: Zhejed_mengi_dho PDF p.53 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_96', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མིག་སེར་དང་རབ་རིབ།', false, 1), ('B', 'མཛེ་ནད་དང་ཤ་བཀྲ།', false, 2), ('C', 'བུད་མེད་བུ་མི་འབྱུང་བ་དང་སྐྱིགས་བུའི་ནད།', true, 3), ('D', 'གློ་རྣག་དང་ལུད་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_96';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐལ་སྨན་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།', null, 'Ash medicine: three general (sharp, mild, medium) plus specific cong-zhi and scattered formulas = 13. Source: Zhejed_mengi_dho PDF p.56 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_97', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༧', false, 1), ('B', '༡༠', false, 2), ('C', '༡༥', false, 3), ('D', '༡༣', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_97';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐལ་སྨན་ ཁཎྜ་ སྨན་ཆང་གསུམ་ནང་ གྲང་བའི་ནད་ལུ་མཆོག་འདི་ག་འདི་ཨིན་ན།', null, 'Ash medicine is best for cold disease, khanda (candy) for hot disease, wine for rlung with bad-kan or mkhris. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_98', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྨན་ཆང་།', false, 1), ('B', 'ཐལ་སྨན།', true, 2), ('C', 'སྨན་མར།', false, 3), ('D', 'ཁཎྜ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_98';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐལ་སྨན་ ཁཎྜ་ སྨན་ཆང་གསུམ་ནང་ རླུང་ནད་དང་བད་ཀན་མཁྲིས་པ་དང་ལྡན་པ་སེལ་མི་འདི་ག་འདི་ཨིན་ན།', null, 'See previous. These three were set apart and kept secret. Source: Zhejed_mengi_dho PDF p.55 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_99', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁཎྜ།', false, 1), ('B', 'སྨན་ཆང་།', true, 2), ('C', 'ཐལ་སྨན།', false, 3), ('D', 'ལྡེ་གུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_99';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཐལ་སྨན་བསྲེག་པའི་སྐབས་ རྫ་མ་ལུ་སྨན་བླུགས་ཞིནམ་ལས་ ཁ་ག་དེ་སྦེ་བཅད་དགོ་པ་ཨིན་ན།', null, 'The unused clay pot is sealed so no smoke escapes, then burned completely; the ash is cooled and ground. Source: Zhejed_mengi_dho PDF p.57 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_100', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཁ་ཆུ་རྐྱང་པས་བཅད།', false, 1), ('B', 'ཁ་སྒོ་ཕྱེ་ཏེ་བཞག།', false, 2), ('C', 'དུ་བ་འཆོར་བའི་ཁ་གདོད།', false, 3), ('D', 'དུ་བ་མི་འཆོར་བར་ཁ་བཅད།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_100';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཅོང་ཞི་འཕྲུལ་གྱི་ཐལ་སྨན་ཆུང་ངུ་བསྲེག་པའི་སྐབས་ ཚོས་པའི་ཚད་འདི་ག་འདི་ཨིན་ན།', null, 'Cong-zhi ''phrul small ash is done when the smell of the yellow mu-zi is gone. Source: Zhejed_mengi_dho PDF p.58 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_101', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'འཐལ་སྒྲ་ཆེ་བ།', false, 1), ('B', 'ཐལ་བ་དཀར་པོར་གྱུར་པ།', false, 2), ('C', 'མུ་ཟི་སེར་པོའི་དྲི་མ་སངས་པ།', true, 3), ('D', 'མེ་མདངས་སེར་པོར་འགྱུར་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_101';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གསེར་ཐལ་བཟོ་བའི་སྐབས་ དང་པོ་གསེར་ག་དེ་སྦེ་བརྡུང་དགོ་པ་ཨིན་ན།', null, 'Gold is first beaten as thin as a bee''s wing, then ground fine and mixed with tsa-la, black mu-zi and zar-ma before roasting. Source: Zhejed_mengi_dho PDF p.60 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_102', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྦྲང་མའི་གཤོག་པ་ཙམ་སྲབ་པར་བརྡུང་།', true, 1), ('B', 'ཆུ་ནང་ཚ་པོར་ཞུན་གཏོང་།', false, 2), ('C', 'རྡོ་ཕྱེ་ཙམ་ཞིབ་པར་བརྡར།', false, 3), ('D', 'སྲན་མའི་ཚད་མཐུག་པོར་བརྡུང་།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_102';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཚལ་ཐལ་བསྲེག་པའི་སྐབས་ རླངས་པ་ཤོར་དུ་མི་རུང་བ་འདི་ ཅིའི་ཕྱིར་ཨིན་ན།', null, 'The vapour of cinnabar can cause leprosy-like illness in the worker, so the joints are sealed with ash and sand. Source: Zhejed_mengi_dho PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_103', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣོད་འགམ་འཁྱག་པའི་ཕྱིར།', false, 1), ('B', 'ཆུ་ཚང་མ་སྐམ་འགྲོ་བའི་ཕྱིར།', false, 2), ('C', 'ཐལ་སྨན་གྱི་ཁ་དོག་འགྱུར་བའི་ཕྱིར།', false, 3), ('D', 'བྱེད་མཁན་ལུ་མཛེ་སོགས་འབྱུང་སྲིད་པའི་ཕྱིར།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_103';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མཚལ་ཐལ་བསྲེག་པའི་ཚོས་ཚད་འདི་ག་འདི་ཨིན་ན།', null, 'Fire is stopped when the powder in the lower vessel turns bluish grey; it is then bound with mercury. Source: Zhejed_mengi_dho PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_104', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་ཚང་མ་སྐམ་ནས་ཁྱེབས་འཐོན་པ།', false, 1), ('B', 'འོག་མའི་མཚལ་གྱི་གཤམ་མདོག་སྐྱ་བོར་འགྲོ་བ།', true, 2), ('C', 'མཚལ་ཐམས་ཅད་ནག་པོར་འགྱུར་བ།', false, 3), ('D', 'རླངས་པ་དམར་པོར་འཐོན་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_104';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རུས་ཐལ་ (ཤ་རུ་ དུང་ འགྲོན་བུ་ ཐོད་པ་) ཚུ་ སོལ་མེས་ག་ཚད་ཀྱི་བར་དུ་བསྲེག་དགོ་པ་ཨིན་ན།', null, 'Bone, conch and skull ash are roasted in a charcoal fire until they have turned white. Source: Zhejed_mengi_dho PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_105', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནག་པོར་མ་སོང་གི་བར།', false, 1), ('B', 'སྐྱ་བོར་མ་སོང་གི་བར།', false, 2), ('C', 'དཀར་པོར་མ་སོང་གི་བར།', true, 3), ('D', 'དམར་པོར་མ་སོང་གི་བར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_105';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཅོང་ཞི་རྒོད་བཏུལ་ཐལ་བ་བཟོ་བའི་ཚེ་ ཅོང་ཞི་དཀར་པོར་སོང་ཞིནམ་ལས་ ག་འདི་ནང་བསྐྱུར་ག།', null, 'Calcite is roasted white and dropped in wine until the crackling stops and the smell is gone; it then turns to powder. Source: Zhejed_mengi_dho PDF p.61 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_106', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆང་ ཡང་ན་དར་བ།', true, 1), ('B', 'སྦྲང་རྩི།', false, 2), ('C', 'ཆུ་གཙང་མ།', false, 3), ('D', 'འོ་མ་ཚ་མོ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_106';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁཎྜའི་སྡེ་ཚན་གྱི་སྦྱོར་བ་ཆ་ཚང་ག་ཚད་ཨིན་ན།', null, 'Khanda: 7 formulas with allies, 9 scattered, and 1 multi-ingredient worm remedy = 17. Source: Zhejed_mengi_dho PDF p.62-65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_107', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༡༧', true, 1), ('B', '༡༥', false, 2), ('C', '༡༢', false, 3), ('D', '༡༠', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_107';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཧོང་ལེན་དང་ཆུ་རུག་པའི་ཁཎྜ་ (བདུད་རྩི་ཟབ་བུ) འདི་ གཅེས་སྤྲས་ག་འདི་ལུ་མཆོག་ཨིན་ན།', null, 'A gentle purgative khanda that does not cause vomiting, nausea or heavy diarrhoea, usable in any season and at any age. Source: Zhejed_mengi_dho PDF p.63-64 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_108', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྐྱུགས་སྨན།', false, 1), ('B', 'བཤལ་སྨན།', true, 2), ('C', 'སྣ་སྨན།', false, 3), ('D', 'ཐལ་སྨན།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_108';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'མི་དོམ་ ཕག་མཁྲིས་ གླང་མཁྲིས་ གཡག་མཁྲིས་ལ་སོགས་པའི་མཁྲིས་སྣའི་ཁཎྜ་ལུ་ གུར་ཀུམ་ཁ་ཚར་བཏབ་པ་འདིས་ ག་འདི་གཅོད་ག།', null, 'Mixed galls khanda with gur-kum stops nose, lung and uterine bleeding and blood vomiting/diarrhoea. Source: Zhejed_mengi_dho PDF p.63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_109', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྣ་ཁྲག་ གློ་ཁྲག་ མངལ་ཁྲག་དང་ཁྲག་ཏུ་འཁྲུ་སྐྱུག།', true, 1), ('B', 'མིག་ནད་དང་རབ་རིབ།', false, 2), ('C', 'གཟེར་བ་དང་རླུང་ཚད།', false, 3), ('D', 'མཛེ་ནད་དང་ཤ་བཀྲ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_109';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'བཅད་འབྱོར་ཆེན་མོའི་ཁཎྜ་ནང་ཚུད་མི་བཅད་འབྱོར་གསུམ་འདི་ག་འདི་ཨིན་ན།', null, 'The three ''cut-find'' herbs in the great khanda are yu-gu-shing, stag-sha and rgu-drus, with re-skon, etc.; it heals wounds of flesh, bone and head. Source: Zhejed_mengi_dho PDF p.62-63 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_110', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡུ་གུ་ཤིང་། སྟག་ཤ། རྒུ་དྲུས།', true, 1), ('B', 'བྲག་ཞུན། ཨ་རུ་ར། བ་ཤ་ཀ', false, 2), ('C', 'གླ་རྩི། ག་དུར། ཏིག་ཏ', false, 3), ('D', 'ཧོང་ལེན། ཆུ་རུག། སྤང་རྒྱན', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_110';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཁཎྜ་ཚོས་པའི་ཚད་འདི་ག་འདི་ཨིན་ན།', null, 'A drop on a stone that can be rolled into a ball when cool means the khanda is cooked; the burnt edge is not used. Source: Zhejed_mengi_dho PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_111', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'མེ་མདངས་སེར་པོར་འགྱུར་བ།', false, 1), ('B', 'ཚེག་སྒྲ་ཆེ་ཞིང་ཁུ་བ་ཆུ་ལྟར་འཕྲིན་པ།', false, 2), ('C', 'ཆུ་ཚང་མ་སྐམ་ནས་ཐལ་བར་འགྱུར་བ།', false, 3), ('D', 'ཁུ་བ་ཐིགས་པ་གཅིག་རྡོ་སྟེང་བླུགས་ཏེ་གྲང་བའི་ཚེ་དྲིལ་དུ་བཏུབ་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_111';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་ཆང་གི་སྡེ་ཚན་གྱི་སྦྱར་ཐབས་ནང་གསེས་ག་ཚད་ཡོད་ག།', null, 'Wine: for rlung-bad-kan cold, for hot rlung-mkhris mixtures, and for cold rlung. Source: Zhejed_mengi_dho PDF p.65 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_112', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '༤', false, 1), ('B', '༥', false, 2), ('C', '༢', false, 3), ('D', '༣', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_112';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྲང་ཆང་ནང་ཆུ་སེར་རླུང་དང་ལྡན་པ་ལུ་ བུ་རམ་བསྣན་པའི་སྦྲང་ཆང་འདི་ག་འདི་ཨིན་ན།', null, 'Plain honey wine; khug-pa adds jaggery for chu-ser with rlung; yongs-rdzogs adds seng-ldeng for hot chu-ser; flower wine uses flowers. Source: Zhejed_mengi_dho PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_113', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཡོངས་རྫོགས།', false, 1), ('B', 'པུཥྤ་སྦྲང་ཆང་།', false, 2), ('C', 'ཁུག་པ།', true, 3), ('D', 'རྐྱང་པ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_113';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྦྲང་ཆང་རྐྱང་པ་བཟོ་བའི་སྐབས་ སྦྲང་རྩི་བྲེ་གང་ལུ་ ཆུ་ག་ཚད་བསྲེས་ནས་བསྐོལ་ག།', null, 'Plain honey wine: one bre honey in six bre water, boiled, skimmed, reduced and re-diluted. Source: Zhejed_mengi_dho PDF p.66 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_114', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བྲེ་བཅུ', false, 1), ('B', 'བྲེ་གཅིག', false, 2), ('C', 'བྲེ་དྲུག', true, 3), ('D', 'བྲེ་གསུམ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_114';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྨན་ཆང་མནན་ཏེ་ ཞག་ག་ཚད་དྲོ་སར་བཞག་ཞིནམ་ལས་ལངས་པ་འདི་ བསྟེན་ག།', null, 'The wine is covered and kept warm for three days until the sour smell and froth rise. Source: Zhejed_mengi_dho PDF p.66-67 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_115', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཞག་བཅུ་གཉིས།', false, 1), ('B', 'ཞག་གསུམ།', true, 2), ('C', 'ཞག་གཅིག', false, 3), ('D', 'ཞག་བདུན', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_115';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'གཟེ་ཆང་ (གཟེ་མ་ནས་དང་བསྲེས་པའི་ཆང་) གིས་ ནད་ག་འདི་ལུ་ཕན་ག།', null, 'Gze-chang (gze-ma with barley, sweetened with gze-ma water) treats bone-joint and kidney rlung and chu-ser. Source: Zhejed_mengi_dho PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_116', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'རུས་ཚིགས་དང་མཁལ་མའི་རླུང་དང་ཆུ་སེར།', true, 1), ('B', 'མཆིན་པའི་ཁྲག་ནད།', false, 2), ('C', 'སྙིང་དང་གློ་བའི་ཚ་བ།', false, 3), ('D', 'མིག་དང་རྣ་བའི་ནད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_116';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ཟན་ཆང་གི་སྦྱོར་བ་ཡོངས་སུ་ གང་ལ་མཐོང་ཕན་ཆེ་ཤོས་ཨིན་ན།', null, 'Zan-chang (with ra-mnye, lca-ba, gze-ma lcam-pa, jaggery, spices and butter) removes cold rlung, especially kidney and waist pain. Source: Zhejed_mengi_dho PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_117', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཚ་བའི་མིག་ནད།', false, 1), ('B', 'མཁྲིས་པའི་ཁྲག་འཛག་པ།', false, 2), ('C', 'སྙིང་གི་ཚ་བ།', false, 3), ('D', 'གྲང་རླུང་དང་མཁལ་རྐེད་གཟེར་བ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_117';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'སྲོ་ལོའི་ཆང་སྦྱོར་འདི་ ནད་ག་འདི་སེལ་ག།', null, 'Barley (sro-lo) soaked in water and added to barley wine removes lung heat disorders mixed with rlung. Source: Zhejed_mengi_dho PDF p.68 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_118', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆུ་སེར་དང་དམུ་ཆུ།', false, 1), ('B', 'མཆིན་ནད་དང་གཅོང་།', false, 2), ('C', 'གློ་ཚད་དང་རླུང་ལྡན།', true, 3), ('D', 'རྒྱུ་གཟེར་དང་མཛེ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_118';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་པོ་ཆེའི་སྡེ་ཚན་ནི་ཞི་བྱེད་ཀྱི་སྡེ་ཚན་གྱི་གྲངས་ལྟར་ ག་ཚད་པ་ཨིན་ན།', null, 'The precious-medicine group is the ninth pacifying group (chapter 11), called the king of all pacifying medicines. Source: Zhejed_mengi_dho PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_119', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'བརྒྱད་པ།', false, 1), ('B', 'བདུན་པ།', false, 2), ('C', 'བཅུ་པ།', false, 3), ('D', 'དགུ་པ།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_119';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་པོ་ཆེའི་སྦྱོར་བ་འདི་ཞི་བྱེད་གཞན་ཀུན་གྱི་ ག་འདི་ཨིན་ན།', null, 'It is the ''reverse-suppressor'' for cases where decoctions, powders, pills, pastes and butters, taken again and again, fail to clear the disease. Source: Zhejed_mengi_dho PDF p.70 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_120', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཐོག་མའི་གཞི།', false, 1), ('B', 'ལོག་གནོན།', true, 2), ('C', 'ཚ་སེལ།', false, 3), ('D', 'བརྟན་སྦྱོར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_120';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་པོ་ཆེའི་སྦྱོར་བ་ཚ་སྦྱོར་གྱི་ཁྲོད་ དངོས་ཟད་བཞི་པོ་འདི་ག་འདི་ཨིན་ན།', null, 'The warm precious preparation uses gold, silver, copper and iron beaten thin, mixed with mercury and muzi. Source: Zhejed_mengi_dho PDF p.71 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_121', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'གསེར། མཚལ། ཅོང་ཞི། མུ་ཟི།', false, 1), ('B', 'དངུལ། ཟངས། སྦྲང་རྩི། ཤ་རུ།', false, 2), ('C', 'ལྕགས། རྒྱ་ཚྭ། ཨ་རུ། བ་བླ།', false, 3), ('D', 'གསེར། དངུལ། ཟངས། ལྕགས།', true, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_121';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་ཆེན་ཚ་སྦྱོར་རིལ་བུ་འདི་ སྲན་མ་ག་ཚད་ཙམ་དུ་དྲིལ་དགོས་ཀྱི་ཡོད་ག།', null, 'The pill is rolled about the size of a swollen (sprouted) pea after about five days of fine grinding. Source: Zhejed_mengi_dho PDF p.72 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_122', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྲན་མ་འཕོས་པ་ཙམ།', true, 1), ('B', 'སྲན་མ་ཆེན་པོ་ཙམ།', false, 2), ('C', 'ནས་རྡོག་ཙམ།', false, 3), ('D', 'བྲེ་ལོ་ཙམ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_122';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་ཆེན་རིལ་བུ་ཐོ་རངས་ལུ་ ལྔ་བདུན་དགུ་ཅེས་ཟེར་མི་འདི་གིས་ག་འདི་སྟོན་ག།', null, 'The pill count is raised stepwise as five, seven, nine, pushed with wine on an early morning. Source: Zhejed_mengi_dho PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_123', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཆང་གི་སྐྱེད་ཚད།', false, 1), ('B', 'སྨན་ཆུའི་བྲེ་གྲངས།', false, 2), ('C', 'རིལ་བུའི་གྲངས་རིམ་པས་ཆ་བསྐྱེད་པ།', true, 3), ('D', 'ཞག་གི་གྲངས།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_123';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'རིན་ཆེན་གྲང་སྦྱོར་གྱི་བསྟེན་ཐབས་ཀྱི་རྣམ་པ་ག་ཚད་ཡོད་ག།', null, 'Nine steps of use: remove the smear, remove poison, smooth-seeking, nose-leading, dissolve, open the vein mouth, vessel-opening, external guarding, strengthening. Source: Zhejed_mengi_dho PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_124', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལྔ།', false, 1), ('B', 'བདུན།', false, 2), ('C', 'དགུ།', true, 3), ('D', 'བཅུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_124';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དངུལ་ཆུའི་བསྟེན་ཐབས་ནང་ ཚ་བ་གསུམ་དང་དངུལ་ཆུ་གཉིས་ཀྱི་གཡའ་འདོན་ཐབས་ལུ་ ག་འདི་ནང་བླུག་ནས་མཉེ་སྲུབ་བྱེད་ག།', null, 'Mercury and the three hot spices are rubbed in a sealed hide or fleece bag until the dross appears. Source: Zhejed_mengi_dho PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_125', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཟངས་ཀྱི་ཀོང་བུ།', false, 1), ('B', 'བྱ་བའི་ཁུག་མ་ཡང་ན་ཁ་ཤའི་ཁུག་མ།', true, 2), ('C', 'རྡོ་ཡི་སྣོད།', false, 3), ('D', 'ཤིང་གི་ཡོ་བྱད།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_125';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དངུལ་ཆུའི་གཡའ་ཕྱི་བའི་ཚེ་ ཀྵ་ར་རྣམ་པ་ལྔའི་ནང་ མི་ཚུད་མི་འདི་ག་འདི་ཨིན་ན།', null, 'The five alkaline washes are human urine, salt-ash water, sour-fruit water and similar; honey is not among them. Source: Zhejed_mengi_dho PDF p.73 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_126', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ཤིང་ཏོག་སྐྱུར་པོའི་ཆུ།', false, 1), ('B', 'མིའི་དྲི་ཆུ།', false, 2), ('C', 'སྦྲང་རྩི།', true, 3), ('D', 'ཚ་ལའི་ཆུ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_126';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དངུལ་ཆུའི་སྣོད་བཏང་བའི་ཚེ་ ཟངས་ཀྱི་ཐལ་བ་བསྡེབ་པའི་ཕྱིར་དོན་ག་འདི་ཨིན་ན།', null, 'Without copper ash the mercury does not settle in the body and leaks through the hair pores. Source: Zhejed_mengi_dho PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_127', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ལུས་ཀྱི་བ་སྤུའི་ཁུང་བུ་ནས་དངུལ་ཆུ་མི་འཛག་པའི་ཕྱིར།', true, 1), ('B', 'རྒྱུ་མཁྲིས་གཅོད་པའི་ཕྱིར།', false, 2), ('C', 'རྩ་བའི་ཚ་བ་ཐུང་བའི་ཕྱིར།', false, 3), ('D', 'མིག་གི་མཐོང་བ་གསལ་བའི་ཕྱིར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_127';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དངུལ་ཆུའི་ཕྱི་སྲུང་ལུ་ ཚ་བ་ཅན་ལུ་ག་འདི་གི་མར་བྱུག་ག།', null, 'External guarding: cold-natured patients are rubbed with sesame oil, hot-natured with butter, to close the hair pores. Source: Zhejed_mengi_dho PDF p.74 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_128', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ནུ་མར།', false, 1), ('B', 'རྩི་མར།', true, 2), ('C', 'ཏིལ་མར།', false, 3), ('D', 'ཁྱི་མར།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_128';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'དངུལ་ཆུའི་སྦྱོར་བ་ཆིག་ཐུབ་ཀྱི་རྩ་བའི་ཁྲོད་ ཕྲུ་གུ་སྐྱེ་རྒྱུན་གཅོད་པའི་ཞར་བྱུང་སྦྱོར་བ་ལུ་ ག་འདི་མི་ཚུད་ག།', null, 'The birth-cut recipe uses gold, rgya-ru, rgya-skyegs, Chinese salt, snake poison, tiger flesh, bultog and mule dung; arura is not part of it. Source: Zhejed_mengi_dho PDF p.76 (Claude''s answer: a Drungtsho must check it.)', '[]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TM8_129', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'སྟག་གི་ཤ།', false, 1), ('B', 'ཨ་རུ་ར།', true, 2), ('C', 'རྒྱ་རུ།', false, 3), ('D', 'གསེར་མ་བཏུལ་བ།', false, 4)) as v(label, body, ok, pos) where me_q.key = 'TM8_129';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཞི་བྱེད་ཀྱི་སྡེ་ཚན་བཅུ་པོ་ག་འདི་ག་འདི་ཨིན་ན། མཚན་ཁོ་ན་བརྩི་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): The commentary treats the pacifying medicines in groups: decoctions, powders, pills, pastes (lde-gu), medicated butter, ash, khanda, medicinal wine, precious medicines (ninth) and a final group; a candidate should name the groups in order and say in one line what each is (a Drungtsho to confirm the exact tenth group).', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་ཐང་བཙོ་བའི་ཚུལ་ དང་ཐང་བཙོ་བའི་ཚད་ བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Describe decoction making: the herbs are coarsely ground, soaked, boiled in water and reduced to a stated fraction (the book gives the reduction and temperature rules); cooling decoctions are 54 and warming 23, a total of 77. Give the rule for taking it warm or cool by disease type.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཕྱེ་མའི་སྦྱོར་བ་ཚུའི་རྣམ་པ་དང་ཕྱེ་མ་བཟོ་བའི་ཚུལ་ ཚུ་བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Powders: 96 cooling powders (13+42+10+31) with the main ingredient sets; grind fine, mix with a vehicle such as sugar or honey in the given ratio, and give in the stated dose with warm or cool water.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'རིལ་བུ་དང་ལྡེ་གུ་གི་སྦྱོར་ཚུལ་ ཁྱད་པར་བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Pills (22) are rolled to size from fine powder bound with a binding liquid; pastes (lde-gu, 20 = 15+5) are cooked with jaggery or honey into a thick paste. Compare their making, use and the disease types they suit.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་མར་གྱི་སྦྱོར་བ་དང་བཟོ་ཐབས་ བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Medicated butter (23 = 14+9): butter is cooked with the herb decoction and the herb powder until the water is gone and the signs of readiness appear; describe the signs, the dose and the cases for which it is used.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཐལ་སྨན་བཟོ་བའི་སྐབས་ ཐལ་བ་ཚུ་ ག་དེ་སྦེ་བསྲེག་དགོ་པའི་ཚུལ་ བཤད་དགོ། (གསེར་ མཚལ་ རུས་པ་ ཅོང་ཞི་) (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Ash (13): gold is beaten thin and roasted with tsa-la and mu-zi; cinnabar is roasted in a sealed vessel until the lower powder turns bluish grey (the vapour is harmful); bone, conch and skull ash are roasted white; calcite is roasted white and quenched in wine.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'ཁཎྜའི་སྦྱོར་བ་དང་ཁཎྜ་བཟོ་ཚུལ་ ཚོས་པའི་ཚད་ བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Khanda (17 formulas): the decoction is cooked down with sugar or jaggery; ready when a drop on a stone sets and can be rolled when cool; the burnt edge is not used. Give examples of uses.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'descriptive', 'སྨན་ཆང་གི་རྣམ་པ་དང་ བཟོ་ཐབས་ བཤད་དགོ། (སྐུགས་ ༣)', 'Outline (Claude, to be confirmed by a Drungtsho): Medicinal wine: honey wine (1 bre honey to 6 bre water, kept covered and warm for 3 days), bur-chang, ma-chang, gze-chang and bone wine, with the diseases each treats; barley/zan wine for cold rlung.', null, '[{"point": "Answer marked by a Drungtsho against the Gyud-zhi / textbook (Claude''s outline is only a guide)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'general-subject-knowledge'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'general-subject-knowledge') and t.slug = 'traditional-medicine-general-subject-knowledge'), (select id from public.exam_papers where code = 'me-technical-2'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Traditional Medicine: written by Claude from the Faculty of Traditional Medicine textbook Zhejed_mengi_dho (founder''s reference, in Dzongkha) - a Drungtsho MUST check before publishing.", "Source: Faculty of Traditional Medicine, Khesar Gyalpo University of Medical Sciences of Bhutan, textbook Zhejed_mengi_dho (ftm.edu.bt)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper II (Technical, Traditional Medicine): new questions, batch 8", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, (select id from public.subject_groups where code = 'traditional-medicine'), null, null)
  returning id
)
insert into me_q select 'TD8_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'TD8_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Explanation', 'Explains clearly with examples, steps or a diagram description where useful.', 1.0, 2 from me_q where key = 'TD8_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, concise and well-organised answer.', 0.5, 3 from me_q where key = 'TD8_8';
commit;

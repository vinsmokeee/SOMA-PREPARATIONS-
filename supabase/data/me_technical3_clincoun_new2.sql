-- ME Paper III (Technical, Clinical Counselling): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'clinical-counselling', 'Clinical Counselling' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'clinical-counselling') is null then raise exception 'unknown specialisation clinical-counselling'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 1(i). List four warning signs that a young person may be thinking of suicide. (2 marks)', 'Talking about death or being a burden; giving away belongings; sudden withdrawal or mood change; searching for means; farewell messages; increased alcohol or drug use; reckless behaviour; hopelessness.', null, '[{"point": "Talking about death or being a burden; giving away belongings; sudden withdrawal or mood change; searching for means; farewell messages; increased alcohol or drug use; reckless behaviour; hopelessness.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 1(ii). Name the steps of a safety plan agreed with a person at risk of suicide. (3 marks)', 'Own warning signs; internal coping strategies; people and places for distraction; people to ask for help; professionals and helplines to contact; making the environment safe (removing means); a reason for living.', null, '[{"point": "Own warning signs; internal coping strategies; people and places for distraction; people to ask for help; professionals and helplines to contact; making the environment safe (removing means); a reason for living.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP1S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 2. Differentiate reflection of feeling from paraphrasing, with one example each. (4 marks)', 'Paraphrase restates the content in the counsellor''s words ("You are saying your manager gave you extra work"); reflection of feeling names the emotion behind it ("You feel overwhelmed and unappreciated"). Both show understanding and check accuracy.', null, '[{"point": "Paraphrase restates the content in the counsellor''s words (\"You are saying your manager gave you extra work\"); reflection of feeling names the emotion behind it (\"You feel overwhelmed and unappreciated\"). Both show understanding and check accuracy.", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP1S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 3. Describe the stages of change of the transtheoretical model. (5 marks)', 'Precontemplation (not thinking of change); contemplation (ambivalent, weighing); preparation (planning, small steps); action (making changes); maintenance (sustaining, preventing relapse); relapse may occur and is part of the cycle; match the approach to the stage.', null, '[{"point": "Precontemplation (not thinking of change); contemplation (ambivalent, weighing); preparation (planning, small steps); action (making changes); maintenance (sustaining, preventing relapse); relapse may occur and is part of the cycle; match the approach to the stage.", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NP1S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NP1S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 4. Explain the term ''confidentiality'' and state three situations in which it may have to be broken. (3 marks)', 'Confidentiality: not sharing what a client says without consent. Exceptions: serious risk of harm to self or others; child or vulnerable-adult abuse (mandatory reporting); court order or legal requirement; client''s written consent; with supervision (anonymised). Explain limits at the start.', null, '[{"point": "Confidentiality: not sharing what a client says without consent. Exceptions: serious risk of harm to self or others; child or vulnerable-adult abuse (mandatory reporting); court order or legal requirement; client''s written consent; with supervision (anonymised). Explain limits at the start.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 5, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP1S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 5. Write the full meaning of CBT and give a simple example of a thought record. (3 marks)', 'Cognitive behavioural therapy. Thought record: situation (friend did not reply); automatic thought ("he dislikes me"); feeling and intensity (sad 70%); evidence for and against; balanced thought ("he may be busy"); new feeling (sad 30%).', null, '[{"point": "Cognitive behavioural therapy. Thought record: situation (friend did not reply); automatic thought (\"he dislikes me\"); feeling and intensity (sad 70%); evidence for and against; balanced thought (\"he may be busy\"); new feeling (sad 30%).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set1', 6, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP1S6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP1S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1S6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 1. State four goals of the first counselling session. (4 marks)', 'Build rapport and trust; explain role, confidentiality and its limits; understand the presenting problem; assess risk; agree goals and the number and length of sessions; obtain informed consent.', null, '[{"point": "Build rapport and trust; explain role, confidentiality and its limits; understand the presenting problem; assess risk; agree goals and the number and length of sessions; obtain informed consent.", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP2S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP2S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 2(i). Explain what is meant by the "therapeutic alliance". (2 marks)', 'The working partnership between client and counsellor: trust, agreement on goals and tasks, and an emotional bond; it is one of the strongest predictors of good outcome in any therapy.', null, '[{"point": "The working partnership between client and counsellor: trust, agreement on goals and tasks, and an emotional bond; it is one of the strongest predictors of good outcome in any therapy.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 2(ii). Mention two ways a counsellor can manage burnout. (2 marks)', 'Regular supervision and peer support; limits on caseload; breaks and leave; exercise, sleep, hobbies; own therapy or counselling when needed; boundaries between work and home.', null, '[{"point": "Regular supervision and peer support; limits on caseload; breaks and leave; exercise, sleep, hobbies; own therapy or counselling when needed; boundaries between work and home.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 3. List the components of a mental state examination. (4 marks)', 'Appearance and behaviour; speech; mood and affect; thought form and content; perception (hallucinations); cognition (orientation, attention, memory); insight; judgement.', null, '[{"point": "Appearance and behaviour; speech; mood and affect; thought form and content; perception (hallucinations); cognition (orientation, attention, memory); insight; judgement.", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP2S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP2S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 4. Explain the ABC model of Albert Ellis with an example. (4 marks)', 'A = activating event; B = beliefs (rational or irrational); C = emotional and behavioural consequence. Example: A - failing an exam; B - "I am a total failure"; C - despair and avoiding study. Therapy disputes B (D) to reach a new effect (E).', null, '[{"point": "A = activating event; B = beliefs (rational or irrational); C = emotional and behavioural consequence. Example: A - failing an exam; B - \"I am a total failure\"; C - despair and avoiding study. Therapy disputes B (D) to reach a new effect (E).", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 5, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP2S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP2S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 5. Name four non-verbal skills of an effective counsellor. (4 marks)', 'Appropriate eye contact; open posture; leaning forward slightly; nodding and facial expression matching the content; comfortable distance; calm tone; silence used well.', null, '[{"point": "Appropriate eye contact; open posture; leaning forward slightly; nodding and facial expression matching the content; comfortable distance; calm tone; silence used well.", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set2', 6, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP2S6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP2S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP2S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2S6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 1. State the four stages of the process of grief described by Worden (tasks of mourning). (4 marks)', 'Accept the reality of the loss; process the pain of grief; adjust to a world without the deceased; find an enduring connection with the deceased while embarking on a new life.', null, '[{"point": "Accept the reality of the loss; process the pain of grief; adjust to a world without the deceased; find an enduring connection with the deceased while embarking on a new life.", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NP3S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 2. Describe the principles of solution-focused brief therapy. (5 marks)', 'Focus on solutions and strengths rather than problems; client is the expert; small change leads to bigger change; exceptions to the problem are explored; the miracle question; scaling questions; goals are specific and positive; therapy is short.', null, '[{"point": "Focus on solutions and strengths rather than problems; client is the expert; small change leads to bigger change; exceptions to the problem are explored; the miracle question; scaling questions; goals are specific and positive; therapy is short.", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NP3S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NP3S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 3(i). What is the purpose of a genogram in family counselling? (2 marks)', 'A diagram of family members and relationships across generations that shows patterns, illnesses, losses and conflicts to help understanding and planning.', null, '[{"point": "A diagram of family members and relationships across generations that shows patterns, illnesses, losses and conflicts to help understanding and planning.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 3(ii). List three rules for running a counselling group. (3 marks)', 'Confidentiality within the group; respect and no judgement; one person speaks at a time; attend regularly and on time; voluntary sharing; no violence or threats.', null, '[{"point": "Confidentiality within the group; respect and no judgement; one person speaks at a time; attend regularly and on time; voluntary sharing; no violence or threats.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP3S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 4. Differentiate anxiety disorder from a normal fear response, with two points. (3 marks)', 'Normal fear: proportionate to a real threat, short-lived, does not impair life. Disorder: excessive or out of proportion, persists for weeks or months, causes distress and avoidance, and impairs work, study or relationships.', null, '[{"point": "Normal fear: proportionate to a real threat, short-lived, does not impair life. Disorder: excessive or out of proportion, persists for weeks or months, causes distress and avoidance, and impairs work, study or relationships.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 5, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP3S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II 5. Outline three techniques taught in relaxation training. (3 marks)', 'Diaphragmatic (slow) breathing; progressive muscle relaxation (tense and release groups of muscles); guided imagery or mindfulness; grounding (5-4-3-2-1 senses).', null, '[{"point": "Diaphragmatic (slow) breathing; progressive muscle relaxation (tense and release groups of muscles); guided imagery or mindfulness; grounding (5-4-3-2-1 senses).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-part2-set3', 6, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NP3S6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP3S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3S6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3S6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 16-year-old girl is brought by her teacher to your clinic after a classmate found a note in which she wrote that she is "tired of everything". Her marks have fallen, she has stopped eating with friends and her parents are separated.

a) List four risk factors for adolescent suicide that are present or should be asked about. (2 marks)', 'a) Likely risk factors: separated parents and family conflict; low mood or hopelessness ("tired of everything"); fall in marks and withdrawal from friends; other factors to ask about are a previous attempt or self-harm, bullying, abuse, alcohol or drug use and access to medicines, pesticides or other means.', null, '[{"point": "Family breakdown, depression/hopelessness, school decline and social withdrawal, previous attempts, access to means, substance use, bullying, abuse", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb1', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 16-year-old girl is brought by her teacher to your clinic after a classmate found a note in which she wrote that she is "tired of everything". Her marks have fallen, she has stopped eating with friends and her parents are separated.

b) Describe how you would assess her suicide risk during the interview. (3 marks)', 'b) Interview her privately in a calm, non-judgemental way and ask directly and kindly about suicidal thoughts. Asking does not plant the idea. Find out whether she has a plan, the means, an intent to act and a time, whether she has tried before, and what keeps her going (family, friends, hopes). Screen for depression, substance use, trauma and psychotic symptoms, and rate the risk as low, moderate or high.', null, '[{"point": "Calm, private, non-judgemental; ask directly about thoughts, plan, means, intent, timing, previous attempts, protective factors; assess depression, substance use and psychosis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb1', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 16-year-old girl is brought by her teacher to your clinic after a classmate found a note in which she wrote that she is "tired of everything". Her marks have fallen, she has stopped eating with friends and her parents are separated.

c) Outline the immediate management and safety plan. (3 marks)', 'c) If the risk is high (plan, means, intent) she must not be left alone, the means are removed, and she is referred urgently to the psychiatrist or hospital. At any level of risk write a safety plan with her: warning signs, coping steps, people to contact, helpline numbers and a safe environment. Offer counselling for depression and problem-solving, and arrange close follow-up (within days).', null, '[{"point": "Do not leave her alone if high risk; remove means; safety plan; refer to psychiatrist/hospital if plan or intent; schedule frequent follow-up", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb1', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 16-year-old girl is brought by her teacher to your clinic after a classmate found a note in which she wrote that she is "tired of everything". Her marks have fallen, she has stopped eating with friends and her parents are separated.

d) How would you involve the school and the family? (2 marks)', 'd) Explain the limits of confidentiality: when her life is at risk the parents and school must be told. Educate the parents on warning signs, supervision and removing means, and encourage warm communication despite the separation. Ask the teacher for support, to reduce academic pressure, to watch for bullying and to inform the counsellor of changes.', null, '[{"point": "Obtain consent or inform parents when risk is high; psychoeducation for parents; teacher support, reduce stressors, monitor at school; confidentiality limits explained", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb1', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 42-year-old driver has been drinking about half a bottle of spirits a day for 10 years. His wife brings him to the clinic: he has lost two jobs, has morning tremors and says "I can stop whenever I want".

a) What are the features of alcohol dependence syndrome that you will look for? (3 marks)', 'a) I would look for: strong craving or compulsion to drink; difficulty controlling the amount or time of drinking; tolerance (needing more for the same effect); withdrawal symptoms such as morning tremor, sweating or anxiety, relieved by drinking; neglect of work, family and other interests; and persistence despite clear harm. Three or more of these together, in the past year, indicate dependence.', null, '[{"point": "Craving, loss of control, tolerance, withdrawal symptoms (tremor), neglect of other interests, continued use despite harm, narrowing of drinking pattern (any 3-4)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb2', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 42-year-old driver has been drinking about half a bottle of spirits a day for 10 years. His wife brings him to the clinic: he has lost two jobs, has morning tremors and says "I can stop whenever I want".

b) Explain how you would use motivational interviewing with him. (4 marks)', 'b) Motivational interviewing is a collaborative, non-confrontational style. I would express empathy and listen using open questions, affirmations, reflections and summaries (OARS), rather than arguing about the label. Because he says he can stop whenever he wants, I would roll with the resistance and explore his own view of drinking: the good things it gives him and the costs (two lost jobs, his wife''s worry). I would help him see the gap between his values (his job, family) and his behaviour, notice and reinforce change talk, build his confidence by recalling earlier successes, and finish by agreeing on a small, self-chosen step such as a medical check-up or a drinking diary. Medical review for safe detoxification is needed because of withdrawal risk.', null, '[{"point": "Express empathy, develop discrepancy, roll with resistance, support self-efficacy; OARS; explore ambivalence; elicit change talk; agree a small step", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb2', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NB2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 42-year-old driver has been drinking about half a bottle of spirits a day for 10 years. His wife brings him to the clinic: he has lost two jobs, has morning tremors and says "I can stop whenever I want".

c) State the complications of alcohol misuse that you will explain to him and his wife. (3 marks)', 'c) Liver damage (fatty liver, hepatitis, cirrhosis), gastritis and ulcers, pancreatitis, heart muscle disease and high blood pressure, nerve and brain damage (Wernicke-Korsakoff), depression and suicide, road accidents, domestic violence, loss of work and money problems.', null, '[{"point": "Liver disease, gastritis, pancreatitis, cardiomyopathy, accidents, depression/suicide, Wernicke-Korsakoff, family violence and job loss", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb2', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. Three weeks after a landslide destroyed her home, a 30-year-old woman has nightmares, jumps at loud sounds, avoids the place and feels numb. She cannot concentrate at work and says "I should have saved my neighbour".

a) What is the most probable diagnosis and which facts support it? (2 marks)', 'a) Acute stress disorder, because the symptoms began after a major traumatic event and are three weeks old; if they last beyond one month the diagnosis becomes post-traumatic stress disorder (PTSD). Supporting facts: nightmares, startle response, avoidance of the place, numbness, poor concentration and survivor guilt.', null, '[{"point": "Acute stress disorder if under one month (PTSD if it persists beyond one month); nightmares, hyperarousal, avoidance, numbness, guilt", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb3', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. Three weeks after a landslide destroyed her home, a 30-year-old woman has nightmares, jumps at loud sounds, avoids the place and feels numb. She cannot concentrate at work and says "I should have saved my neighbour".

b) List the symptom clusters of this disorder. (3 marks)', 'b) Intrusion (nightmares, flashbacks, distressing memories); avoidance of reminders; negative changes in mood and thinking (numbness, guilt, detachment); and increased arousal and reactivity (startle, poor sleep, poor concentration, irritability).', null, '[{"point": "Intrusion, avoidance, negative changes in mood and thinking, arousal and reactivity", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb3', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. Three weeks after a landslide destroyed her home, a 30-year-old woman has nightmares, jumps at loud sounds, avoids the place and feels numb. She cannot concentrate at work and says "I should have saved my neighbour".

c) Describe the stages of trauma-focused counselling you would use. (3 marks)', 'c) First, safety and stabilisation: basic needs, shelter, sleep, and linking with family and community. Second, psychoeducation that her reactions are normal responses to an abnormal event, and grounding and breathing skills. Third, once stable, trauma-focused therapy such as trauma-focused CBT, prolonged exposure or EMDR, working on memories and on guilt thoughts ("I should have saved my neighbour"). Finally, reconnection with daily life and a relapse-prevention plan, with follow-up and referral if she develops depression or is at risk.', null, '[{"point": "Safety and stabilisation; psychoeducation and grounding; processing the trauma (trauma-focused CBT/ exposure/ EMDR); reconnection and relapse prevention", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb3', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. Three weeks after a landslide destroyed her home, a 30-year-old woman has nightmares, jumps at loud sounds, avoids the place and feels numb. She cannot concentrate at work and says "I should have saved my neighbour".

d) Name two things you would avoid doing in the first days after a disaster. (2 marks)', 'd) Avoid forcing her to retell the event, such as compulsory single-session psychological debriefing, and avoid false reassurance ("don''t worry, it will pass") or blaming her. Also avoid separating her from her family and labelling her as ill too early.', null, '[{"point": "Forcing her to talk (single-session debriefing); false reassurance; blaming; separating from family; diagnosing too early", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb3', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB3d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 25-year-old man with schizophrenia has relapsed twice in the last year after stopping his medicine because "it makes me sleepy and I feel fine". His mother is the main caregiver and is exhausted.

a) List the factors that commonly lead to relapse in schizophrenia. (2 marks)', 'a) Stopping medicine is the commonest cause; others are stress or major life events, alcohol and drug use, a critical or over-involved family atmosphere (high expressed emotion), missed follow-up and poor insight.', null, '[{"point": "Stopping medicine, stress, substance use, high expressed emotion, poor follow-up, lack of insight", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb4', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 25-year-old man with schizophrenia has relapsed twice in the last year after stopping his medicine because "it makes me sleepy and I feel fine". His mother is the main caregiver and is exhausted.

b) Describe the content of family psychoeducation for this family. (4 marks)', 'b) The sessions explain in simple words what schizophrenia is, that it is a brain illness and nobody''s fault, and its usual course with relapses; the main symptoms; why medicines are needed even when he feels well, how long to take them, and common side effects and what to do; the early warning signs (poor sleep, withdrawal, suspiciousness) and a written relapse plan with whom to call; how to communicate in a calm, low-criticism way and set routines; avoiding alcohol and drugs; a crisis plan for emergencies; and where help is available.', null, '[{"point": "Nature and course of illness, symptoms, medicines and side effects, early warning signs and relapse plan, communication/low expressed emotion, crisis plan, where to get help", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb4', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NB4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 25-year-old man with schizophrenia has relapsed twice in the last year after stopping his medicine because "it makes me sleepy and I feel fine". His mother is the main caregiver and is exhausted.

c) How would you improve his adherence to medication? (2 marks)', 'c) Listen to his reasons, link the medicine to his own goals (work, staying out of hospital), tell the doctor about the sleepiness so that the dose, timing or drug can be changed, consider a simpler regimen or long-acting injection, use reminders and daily routines, and involve his mother in supervising without nagging.', null, '[{"point": "Explore beliefs; discuss side effects with doctor, simplify regimen/long-acting injection, reminders, link with daily routine, involve family, motivational approach", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb4', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A 25-year-old man with schizophrenia has relapsed twice in the last year after stopping his medicine because "it makes me sleepy and I feel fine". His mother is the main caregiver and is exhausted.

d) How would you support the caregiver? (2 marks)', 'd) Acknowledge her burden, share tasks with other relatives, link her to a caregiver support group, encourage respite breaks, offer her own counselling and teach her coping skills.', null, '[{"point": "Respite, caregiver support groups, share tasks, recognise burden, counselling, link to services", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb4', 4, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB4d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A counsellor in a district hospital is asked by a colleague to share the file of a client, a married woman who told her that her husband beats her. The husband, a local official, also telephones to ask what his wife has said in counselling.

a) State the ethical principles involved. (3 marks)', 'a) The main principles are confidentiality (what the client says belongs to her), autonomy and informed consent (she decides who may see her file), non-maleficence (sharing could put her in danger) and professional boundaries. Confidentiality has limits, such as a serious risk of harm or a legal duty, which should be explained to her at the start.', null, '[{"point": "Confidentiality, client autonomy and consent, non-maleficence/safety, professional boundaries and limits of confidentiality", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb5', 1, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A counsellor in a district hospital is asked by a colleague to share the file of a client, a married woman who told her that her husband beats her. The husband, a local official, also telephones to ask what his wife has said in counselling.

b) How should the counsellor respond to the colleague and to the husband? (3 marks)', 'b) With the colleague, the counsellor shares only what is necessary for the client''s care within the treating team and with her consent, and does not hand over the file for other reasons. With the husband, the counsellor politely says that information about any client cannot be shared and does not even confirm that she is a client, then records the call and tells her supervisor. If the client is at risk of serious harm, the counsellor follows the hospital''s protocol and the law.', null, '[{"point": "Politely refuse to share without the client''s consent; share only what is needed within the team; do not give any information to the husband; document", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb5', 2, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Section B. A counsellor in a district hospital is asked by a colleague to share the file of a client, a married woman who told her that her husband beats her. The husband, a local official, also telephones to ask what his wife has said in counselling.

c) Explain how the counsellor would help the client with safety planning. (4 marks)', 'c) Assess the current danger (frequency and severity of violence, threats, weapons, injuries to children). Help her think of a safe place to go and people she can trust, keep money, documents, medicines and a phone ready, plan how to leave quickly and how to protect the children, and give helpline and shelter details. Link her to medical care, police and legal and social services, and respect her decisions about her own pace, while offering ongoing counselling and follow-up.', null, '[{"point": "Assess danger, safe place and contacts, important documents/money, children, helplines, legal/medical/social service referral, respect her decisions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'clinical-counselling'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Clinical Counselling): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-clincounew2-nb5', 3, null, null, (select id from public.specialisations where code = 'clinical-counselling'), null)
  returning id
)
insert into me_q select 'NB5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'NB5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5c';
commit;

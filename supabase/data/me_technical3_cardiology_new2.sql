-- ME Paper III (Technical, Cardiology): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'cardiology', 'Cardiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'cardiology') is null then raise exception 'unknown specialisation cardiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old diabetic man comes to the emergency department with 40 minutes of central chest pressure that has settled with rest. His ECG shows 1 mm ST depression in V4-V6 and no ST elevation. High-sensitivity troponin is raised and rising on repeat testing. He is haemodynamically stable and pain-free.

a) State the working diagnosis and one feature that separates it from unstable angina. (2 marks)', 'a) The diagnosis is non-ST-elevation myocardial infarction (NSTEMI), a type of acute coronary syndrome. It differs from unstable angina because cardiac troponin is raised and shows a rise and/or fall, proving myocardial necrosis; in unstable angina troponin stays normal.', null, '[{"point": "NSTEMI (non-ST-elevation myocardial infarction)", "marks": 1}, {"point": "Troponin rise with ischaemic symptoms/ECG; in unstable angina troponin is normal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb1', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old diabetic man comes to the emergency department with 40 minutes of central chest pressure that has settled with rest. His ECG shows 1 mm ST depression in V4-V6 and no ST elevation. High-sensitivity troponin is raised and rising on repeat testing. He is haemodynamically stable and pain-free.

b) List the immediate medical treatment in the emergency department. (3 marks)', 'b) Give aspirin loading (150-300 mg), then add a P2Y12 inhibitor (ticagrelor is preferred; clopidogrel if others are unsuitable) according to local protocol. Start a parenteral anticoagulant such as fondaparinux, enoxaparin or unfractionated heparin. Give sublingual or IV nitrate for ongoing pain, opioid only if needed, and oxygen only if SpO2 is below 90%. Continuous ECG monitoring.', null, '[{"point": "Aspirin loading dose", "marks": 1}, {"point": "P2Y12 inhibitor (ticagrelor or prasugrel/clopidogrel)", "marks": 1}, {"point": "Parenteral anticoagulant (fondaparinux, enoxaparin or UFH); nitrates for pain, oxygen only if SpO2 <90%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb1', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old diabetic man comes to the emergency department with 40 minutes of central chest pressure that has settled with rest. His ECG shows 1 mm ST depression in V4-V6 and no ST elevation. High-sensitivity troponin is raised and rising on repeat testing. He is haemodynamically stable and pain-free.

c) Explain how the timing of coronary angiography is decided in NSTE-ACS. (2 marks)', 'c) Very high risk (haemodynamic instability, refractory pain, life-threatening arrhythmia, acute heart failure, mechanical complication) needs an immediate invasive strategy (under 2 hours). High-risk patients (confirmed NSTEMI, dynamic ST-T changes, high GRACE score above 140) get an early invasive strategy within 24 hours. Others may have selective, ischaemia-guided angiography.', null, '[{"point": "Immediate (<2 h) for very high risk features", "marks": 1}, {"point": "Early (<24 h) for high risk e.g. GRACE >140 or dynamic changes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb1', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old diabetic man comes to the emergency department with 40 minutes of central chest pressure that has settled with rest. His ECG shows 1 mm ST depression in V4-V6 and no ST elevation. High-sensitivity troponin is raised and rising on repeat testing. He is haemodynamically stable and pain-free.

d) Name one risk score used here and state two things it includes. (1 mark)', 'd) The GRACE score is used; it includes any two of age, heart rate, systolic blood pressure, creatinine, Killip class, cardiac arrest at admission, ST deviation and raised cardiac enzymes.', null, '[{"point": "GRACE score: age, heart rate, systolic BP, creatinine, Killip class, cardiac arrest, ST deviation, troponin", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb1', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old diabetic man comes to the emergency department with 40 minutes of central chest pressure that has settled with rest. His ECG shows 1 mm ST depression in V4-V6 and no ST elevation. High-sensitivity troponin is raised and rising on repeat testing. He is haemodynamically stable and pain-free.

e) State the usual duration of DAPT after ACS and two items of discharge secondary prevention. (2 marks)', 'e) Dual antiplatelet therapy is usually continued for 12 months (shorter if bleeding risk is high). Discharge medicines include a high-intensity statin, a beta-blocker and an ACE inhibitor (especially with reduced LVEF or diabetes), plus cardiac rehabilitation, smoking cessation and control of diabetes and blood pressure.', null, '[{"point": "DAPT 12 months", "marks": 1}, {"point": "High-intensity statin, ACE inhibitor/beta-blocker, cardiac rehabilitation, stop smoking (any one extra)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb1', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB1e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old man arrives 3 hours after the onset of crushing chest pain. ECG shows ST elevation of 4 mm in V1-V5. BP is 82/50 mmHg, heart rate 112/min, with cold clammy skin, crackles to the mid-zones and a raised JVP. Troponin is elevated.

a) Identify the diagnosis and the infarct-related artery. (2 marks)', 'a) Acute extensive anterior STEMI with cardiogenic shock (hypotension, hypoperfusion and pulmonary congestion). The culprit is usually the proximal left anterior descending artery.', null, '[{"point": "Acute anterior STEMI complicated by cardiogenic shock", "marks": 1}, {"point": "Left anterior descending (proximal LAD)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb2', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old man arrives 3 hours after the onset of crushing chest pain. ECG shows ST elevation of 4 mm in V1-V5. BP is 82/50 mmHg, heart rate 112/min, with cold clammy skin, crackles to the mid-zones and a raised JVP. Troponin is elevated.

b) Define cardiogenic shock and give two bedside signs of hypoperfusion in this man. (2 marks)', 'b) Cardiogenic shock is a state of low cardiac output due to cardiac dysfunction with sustained hypotension (SBP below 90 mmHg) and signs of end-organ hypoperfusion despite adequate filling. Signs here: cold clammy skin, tachycardia, and possibly oliguria, confusion and raised lactate.', null, '[{"point": "Low cardiac output from pump failure despite adequate filling with SBP <90 mmHg and end-organ hypoperfusion", "marks": 1}, {"point": "Cold clammy skin, oliguria, confusion, raised lactate (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb2', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old man arrives 3 hours after the onset of crushing chest pain. ECG shows ST elevation of 4 mm in V1-V5. BP is 82/50 mmHg, heart rate 112/min, with cold clammy skin, crackles to the mid-zones and a raised JVP. Troponin is elevated.

c) Describe the immediate management. (3 marks)', 'c) Call the cath lab for emergency angiography and primary PCI of the culprit artery regardless of time delay. Give aspirin, a P2Y12 inhibitor and heparin. Oxygen if SpO2 is below 90%; ventilatory support if needed. Avoid beta-blockers, nitrates and large fluid loads. Use noradrenaline (and dobutamine if low output) with invasive monitoring in the ICU/CCU.', null, '[{"point": "Emergency primary PCI (culprit lesion) regardless of delay", "marks": 1}, {"point": "Antiplatelets and heparin; oxygen if hypoxic; avoid beta-blockers/ nitrates", "marks": 1}, {"point": "Vasopressor/inotrope (noradrenaline or dobutamine), monitoring, ICU", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb2', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old man arrives 3 hours after the onset of crushing chest pain. ECG shows ST elevation of 4 mm in V1-V5. BP is 82/50 mmHg, heart rate 112/min, with cold clammy skin, crackles to the mid-zones and a raised JVP. Troponin is elevated.

d) What mechanical support may be considered, and what is the limitation of the intra-aortic balloon pump in this setting? (2 marks)', 'd) Short-term mechanical circulatory support (such as a microaxial pump or VA-ECMO) can be considered in selected patients as a bridge to recovery. The intra-aortic balloon pump does not improve mortality in MI-related cardiogenic shock in trials and is not routinely recommended.', null, '[{"point": "Mechanical circulatory support e.g. Impella/ VA-ECMO", "marks": 1}, {"point": "IABP has not shown mortality benefit in cardiogenic shock (routine use not recommended)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb2', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB2d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old man arrives 3 hours after the onset of crushing chest pain. ECG shows ST elevation of 4 mm in V1-V5. BP is 82/50 mmHg, heart rate 112/min, with cold clammy skin, crackles to the mid-zones and a raised JVP. Troponin is elevated.

e) List one early and one late complication of anterior MI. (1 mark)', 'e) Early: ventricular arrhythmias, acute heart failure, free-wall or septal rupture. Late: LV aneurysm, mural thrombus with embolism, chronic heart failure.', null, '[{"point": "Early: VF/VT, heart failure, rupture; late: LV aneurysm, thrombus, heart failure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb2', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB2e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 70-year-old woman with long-standing hypertension is brought to the emergency department at night with severe breathlessness, orthopnoea and pink frothy sputum. Pulse 120/min, BP 190/110 mmHg, respiratory rate 34/min, SpO2 82% on room air. There are bilateral crackles to the apices.

a) Name the condition and give its mechanism. (2 marks)', 'a) This is acute cardiogenic pulmonary oedema (acute heart failure). The left ventricle fails to handle the load (here hypertension), left atrial and pulmonary capillary pressures rise and fluid transudes into the interstitium and alveoli, impairing gas exchange.', null, '[{"point": "Acute pulmonary oedema (acute decompensated heart failure)", "marks": 1}, {"point": "Raised left atrial and pulmonary capillary pressure forces fluid into alveoli", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb3', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 70-year-old woman with long-standing hypertension is brought to the emergency department at night with severe breathlessness, orthopnoea and pink frothy sputum. Pulse 120/min, BP 190/110 mmHg, respiratory rate 34/min, SpO2 82% on room air. There are bilateral crackles to the apices.

b) Outline the initial resuscitation steps in the first 15 minutes. (3 marks)', 'b) Sit the patient upright, give oxygen to keep SpO2 above 90% and use CPAP/non-invasive ventilation if distressed. Give IV furosemide (loop diuretic). With a high BP give IV nitrate (vasodilator). Attach monitor, obtain ECG, bloods (troponin, natriuretic peptide, creatinine, electrolytes) and chest X-ray.', null, '[{"point": "Sit upright, oxygen/non-invasive ventilation (CPAP)", "marks": 1}, {"point": "IV loop diuretic (furosemide)", "marks": 1}, {"point": "IV nitrate for vasodilation if BP high; monitoring, ECG, IV access", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb3', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 70-year-old woman with long-standing hypertension is brought to the emergency department at night with severe breathlessness, orthopnoea and pink frothy sputum. Pulse 120/min, BP 190/110 mmHg, respiratory rate 34/min, SpO2 82% on room air. There are bilateral crackles to the apices.

c) List four precipitating factors of acute heart failure that should be looked for. (2 marks)', 'c) Acute coronary syndrome, arrhythmia such as new AF, uncontrolled hypertension, infection, drug or diet non-adherence, acute valve problem, renal failure, anaemia or NSAIDs.', null, '[{"point": "ACS, arrhythmia (AF), uncontrolled hypertension, infection, non-adherence to drugs, valve disease/ renal failure, NSAIDs, anaemia (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb3', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 70-year-old woman with long-standing hypertension is brought to the emergency department at night with severe breathlessness, orthopnoea and pink frothy sputum. Pulse 120/min, BP 190/110 mmHg, respiratory rate 34/min, SpO2 82% on room air. There are bilateral crackles to the apices.

d) Name two investigations to confirm the diagnosis and the phenotype. (2 marks)', 'd) Natriuretic peptide (BNP/NT-proBNP) and chest X-ray support the diagnosis; echocardiography shows LVEF (reduced or preserved), valve disease and wall motion abnormalities.', null, '[{"point": "BNP/NT-proBNP and chest X-ray", "marks": 1}, {"point": "Echocardiography for LVEF and valves", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb3', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB3d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 70-year-old woman with long-standing hypertension is brought to the emergency department at night with severe breathlessness, orthopnoea and pink frothy sputum. Pulse 120/min, BP 190/110 mmHg, respiratory rate 34/min, SpO2 82% on room air. There are bilateral crackles to the apices.

e) What drugs are started before discharge if LVEF is 30%? (1 mark)', 'e) The four foundational drugs: ACE inhibitor/ARNI, evidence-based beta-blocker, mineralocorticoid receptor antagonist and an SGLT2 inhibitor (dapagliflozin or empagliflozin), with loop diuretic for congestion.', null, '[{"point": "ARNI/ACEi, beta-blocker, MRA and SGLT2 inhibitor", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb3', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB3e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man with ischaemic cardiomyopathy and LVEF 28% remains NYHA class III despite taking furosemide, ramipril 10 mg and bisoprolol 5 mg for six months. ECG shows sinus rhythm 72/min with LBBB, QRS 160 ms. His BP is 112/70 mmHg and serum potassium 4.6 mmol/L.

a) Which drug classes are missing from his therapy? (2 marks)', 'a) A mineralocorticoid receptor antagonist (spironolactone or eplerenone) and an SGLT2 inhibitor are missing. The ACE inhibitor may also be switched to sacubitril/valsartan (ARNI) if still symptomatic.', null, '[{"point": "Mineralocorticoid receptor antagonist (spironolactone/eplerenone)", "marks": 1}, {"point": "SGLT2 inhibitor (dapagliflozin/empagliflozin)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb4', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man with ischaemic cardiomyopathy and LVEF 28% remains NYHA class III despite taking furosemide, ramipril 10 mg and bisoprolol 5 mg for six months. ECG shows sinus rhythm 72/min with LBBB, QRS 160 ms. His BP is 112/70 mmHg and serum potassium 4.6 mmol/L.

b) State what monitoring is needed when an MRA is started. (2 marks)', 'b) Check potassium and creatinine within 1 week, again at about 4 weeks, then periodically. Avoid if potassium is above 5.0 mmol/L or eGFR is very low, and avoid NSAIDs and potassium supplements.', null, '[{"point": "Serum potassium and creatinine at 1 and 4 weeks, then periodically", "marks": 1}, {"point": "Avoid if K >5.0 or eGFR <30; avoid NSAIDs/K supplements", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb4', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man with ischaemic cardiomyopathy and LVEF 28% remains NYHA class III despite taking furosemide, ramipril 10 mg and bisoprolol 5 mg for six months. ECG shows sinus rhythm 72/min with LBBB, QRS 160 ms. His BP is 112/70 mmHg and serum potassium 4.6 mmol/L.

c) What device therapy would you consider and why? (3 marks)', 'c) Cardiac resynchronisation therapy is indicated because of LBBB with QRS 150 ms or more and LVEF 35% or less despite optimal therapy. Primary-prevention ICD is recommended for ischaemic cardiomyopathy with LVEF 35% or less after at least 3 months of optimal drugs and expected survival over 1 year. A CRT-D device gives both.', null, '[{"point": "CRT (biventricular pacing): LBBB with QRS ≥150 ms, LVEF ≤35%, symptomatic on optimal medical therapy", "marks": 1}, {"point": "ICD for primary prevention: LVEF ≤35% after ≥3 months OMT, NYHA II-III, expected survival >1 year", "marks": 1}, {"point": "CRT-D combined", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb4', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man with ischaemic cardiomyopathy and LVEF 28% remains NYHA class III despite taking furosemide, ramipril 10 mg and bisoprolol 5 mg for six months. ECG shows sinus rhythm 72/min with LBBB, QRS 160 ms. His BP is 112/70 mmHg and serum potassium 4.6 mmol/L.

d) Give two non-pharmacological measures for chronic heart failure. (2 marks)', 'd) Education on daily weights, avoiding excess salt and fluid, regular supervised exercise or cardiac rehabilitation, influenza/pneumococcal vaccination and adherence to medicines.', null, '[{"point": "Salt/fluid advice, daily weights", "marks": 1}, {"point": "Exercise-based rehabilitation, vaccination, self-care education (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb4', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB4d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man with ischaemic cardiomyopathy and LVEF 28% remains NYHA class III despite taking furosemide, ramipril 10 mg and bisoprolol 5 mg for six months. ECG shows sinus rhythm 72/min with LBBB, QRS 160 ms. His BP is 112/70 mmHg and serum potassium 4.6 mmol/L.

e) When should IV iron be given? (1 mark)', 'e) In symptomatic HFrEF with iron deficiency (ferritin below 100 ng/mL, or 100-299 with transferrin saturation below 20%), IV iron improves symptoms and quality of life.', null, '[{"point": "Iron deficiency (ferritin <100 ng/mL or 100-299 with TSAT <20%) with symptomatic HFrEF", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb4', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB4e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 74-year-old obese woman with hypertension and type 2 diabetes has exertional breathlessness and ankle swelling. Echocardiography shows LVEF 60%, left ventricular hypertrophy, left atrial enlargement and E/e'' of 16. NT-proBNP is raised.

a) Name this form of heart failure and the criteria for diagnosis. (2 marks)', 'a) Heart failure with preserved ejection fraction (HFpEF). Diagnosis needs symptoms and signs of heart failure, LVEF of 50% or more, raised natriuretic peptides and objective evidence of structural or functional cardiac abnormality or raised filling pressure (large left atrium, LVH, high E/e'').', null, '[{"point": "Heart failure with preserved ejection fraction (HFpEF)", "marks": 1}, {"point": "Symptoms/signs with LVEF ≥50% plus raised natriuretic peptides and structural/functional evidence of raised filling pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb5', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 74-year-old obese woman with hypertension and type 2 diabetes has exertional breathlessness and ankle swelling. Echocardiography shows LVEF 60%, left ventricular hypertrophy, left atrial enlargement and E/e'' of 16. NT-proBNP is raised.

b) Give four risk factors or comorbidities typical of HFpEF. (2 marks)', 'b) Older age, female sex, hypertension, obesity, type 2 diabetes, atrial fibrillation, chronic kidney disease and coronary disease.', null, '[{"point": "Hypertension, obesity, diabetes, atrial fibrillation, older age, CKD (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb5', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 74-year-old obese woman with hypertension and type 2 diabetes has exertional breathlessness and ankle swelling. Echocardiography shows LVEF 60%, left ventricular hypertrophy, left atrial enlargement and E/e'' of 16. NT-proBNP is raised.

c) State the evidence-based drug treatment that improves outcomes. (3 marks)', 'c) An SGLT2 inhibitor (empagliflozin or dapagliflozin) is recommended to reduce HF hospitalisation and cardiovascular death. Diuretics relieve congestion. Treat hypertension, AF, obesity, diabetes and ischaemia.', null, '[{"point": "SGLT2 inhibitor (dapagliflozin or empagliflozin) reduces HF hospitalisation and CV death", "marks": 1}, {"point": "Diuretics for congestion", "marks": 1}, {"point": "Treat hypertension, AF, diabetes and comorbidities", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb5', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 74-year-old obese woman with hypertension and type 2 diabetes has exertional breathlessness and ankle swelling. Echocardiography shows LVEF 60%, left ventricular hypertrophy, left atrial enlargement and E/e'' of 16. NT-proBNP is raised.

d) Which echocardiographic measurements indicate raised left ventricular filling pressure? Give two. (2 marks)', 'd) Average E/e'' above 14, left atrial volume index above 34 mL/m2, and tricuspid regurgitation velocity above 2.8 m/s are typical indicators.', null, '[{"point": "E/e'' ratio >14 (average)", "marks": 1}, {"point": "Left atrial volume index >34 mL/m², TR velocity >2.8 m/s (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb5', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB5d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB5d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB5d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB5d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 74-year-old obese woman with hypertension and type 2 diabetes has exertional breathlessness and ankle swelling. Echocardiography shows LVEF 60%, left ventricular hypertrophy, left atrial enlargement and E/e'' of 16. NT-proBNP is raised.

e) What medicines should be avoided and why? (1 mark)', 'e) NSAIDs and thiazolidinediones (pioglitazone) cause sodium and water retention and worsen heart failure.', null, '[{"point": "NSAIDs (and thiazolidinediones) cause fluid retention and worsen failure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb5', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB5e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB5e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old woman with hypertension and diabetes presents with palpitations for two days. Pulse is irregularly irregular at 128/min, BP 130/80 mmHg, and an ECG shows no P waves with irregular narrow QRS complexes. Echo shows normal LV function and a left atrial diameter of 46 mm.

a) State the diagnosis and list four ECG features. (2 marks)', 'a) Atrial fibrillation. ECG: absence of distinct P waves, a fibrillatory baseline, irregularly irregular R-R intervals and usually a narrow QRS.', null, '[{"point": "Atrial fibrillation", "marks": 1}, {"point": "No P waves, fibrillatory baseline, irregularly irregular RR, narrow QRS", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb6', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old woman with hypertension and diabetes presents with palpitations for two days. Pulse is irregularly irregular at 128/min, BP 130/80 mmHg, and an ECG shows no P waves with irregular narrow QRS complexes. Echo shows normal LV function and a left atrial diameter of 46 mm.

b) Calculate her CHA2DS2-VASc score and state the decision on stroke prevention. (3 marks)', 'b) Age 65-74 gives 1, female sex 1, hypertension 1, diabetes 1: total 4. Oral anticoagulation is clearly indicated. A direct oral anticoagulant (apixaban, rivaroxaban, edoxaban or dabigatran) is preferred over warfarin, since she has no mechanical valve or moderate-severe mitral stenosis.', null, '[{"point": "Age 65-74 (1), female (1), hypertension (1), diabetes (1) = 4", "marks": 1}, {"point": "Oral anticoagulation recommended", "marks": 1}, {"point": "DOAC preferred over warfarin", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb6', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old woman with hypertension and diabetes presents with palpitations for two days. Pulse is irregularly irregular at 128/min, BP 130/80 mmHg, and an ECG shows no P waves with irregular narrow QRS complexes. Echo shows normal LV function and a left atrial diameter of 46 mm.

c) Name the drugs and a target for rate control. (2 marks)', 'c) Use a beta-blocker or a non-dihydropyridine calcium channel blocker (diltiazem or verapamil, not if LVEF is reduced); digoxin can be added. A lenient resting heart rate target below 110 beats/min is acceptable initially.', null, '[{"point": "Beta-blocker or diltiazem/verapamil (or digoxin)", "marks": 1}, {"point": "Lenient target: resting heart rate <110/min", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb6', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old woman with hypertension and diabetes presents with palpitations for two days. Pulse is irregularly irregular at 128/min, BP 130/80 mmHg, and an ECG shows no P waves with irregular narrow QRS complexes. Echo shows normal LV function and a left atrial diameter of 46 mm.

d) What are the precautions before elective cardioversion in AF of more than 48 hours? (2 marks)', 'd) Give effective anticoagulation for at least 3 weeks before cardioversion, or perform transoesophageal echo to exclude left atrial appendage thrombus; continue anticoagulation for at least 4 weeks afterwards (long-term depending on stroke risk).', null, '[{"point": "Anticoagulate ≥3 weeks before (or TOE to exclude LA thrombus)", "marks": 1}, {"point": "Continue anticoagulation ≥4 weeks after", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb6', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB6d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB6d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB6d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB6d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old woman with hypertension and diabetes presents with palpitations for two days. Pulse is irregularly irregular at 128/min, BP 130/80 mmHg, and an ECG shows no P waves with irregular narrow QRS complexes. Echo shows normal LV function and a left atrial diameter of 46 mm.

e) What does the ESC AF-CARE pathway stand for? (1 mark)', 'e) C - comorbidity and risk factor management; A - avoid stroke and thromboembolism; R - reduce symptoms by rate and rhythm control; E - evaluation and dynamic reassessment.', null, '[{"point": "Comorbidity and risk-factor management; Avoid stroke; Reduce symptoms; Evaluation and dynamic reassessment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb6', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB6e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB6e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 66-year-old man with known mitral stenosis presents with fast AF, pulse 150/min, BP 84/50 mmHg, chest pain and a respiratory rate of 30/min.

a) Why is rapid AF poorly tolerated in mitral stenosis? (2 marks)', 'a) Fast heart rate shortens diastole, so there is less time for blood to cross the stenotic mitral valve; left atrial pressure and pulmonary venous pressure rise, causing pulmonary oedema. Loss of the atrial contribution lowers cardiac output further.', null, '[{"point": "Tachycardia shortens diastole so left atrial pressure rises", "marks": 1}, {"point": "Loss of atrial kick reduces filling, causing pulmonary oedema and low output", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb7', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 66-year-old man with known mitral stenosis presents with fast AF, pulse 150/min, BP 84/50 mmHg, chest pain and a respiratory rate of 30/min.

b) What is the immediate treatment of this unstable patient? (2 marks)', 'b) Urgent synchronised direct-current cardioversion under sedation (biphasic, usually 120-200 J), with IV heparin given at the time.', null, '[{"point": "Synchronised DC cardioversion", "marks": 1}, {"point": "Sedation/anaesthesia and IV heparin", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb7', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 66-year-old man with known mitral stenosis presents with fast AF, pulse 150/min, BP 84/50 mmHg, chest pain and a respiratory rate of 30/min.

c) Which anticoagulant is indicated long term and why not a DOAC? (2 marks)', 'c) Warfarin (target INR 2-3). In AF with rheumatic moderate-to-severe mitral stenosis or mechanical valves, vitamin K antagonists are recommended and DOACs are not, as they were inferior in trials.', null, '[{"point": "Vitamin K antagonist (warfarin)", "marks": 1}, {"point": "AF with moderate-severe MS or mechanical valve: DOACs inferior/contraindicated (INVICTUS)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb7', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 66-year-old man with known mitral stenosis presents with fast AF, pulse 150/min, BP 84/50 mmHg, chest pain and a respiratory rate of 30/min.

d) Give two options for rate control once stable. (2 marks)', 'd) Beta-blocker, diltiazem/verapamil or digoxin; beta-blockers are particularly useful because they lengthen diastole.', null, '[{"point": "Beta-blocker", "marks": 1}, {"point": "Digoxin or rate-limiting calcium channel blocker (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb7', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB7d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB7d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB7d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB7d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 66-year-old man with known mitral stenosis presents with fast AF, pulse 150/min, BP 84/50 mmHg, chest pain and a respiratory rate of 30/min.

e) Name the definitive intervention for severe symptomatic MS with suitable valve. (2 marks)', 'e) Percutaneous balloon mitral commissurotomy (valvotomy) when anatomy is favourable; otherwise surgical mitral valve replacement or repair.', null, '[{"point": "Percutaneous balloon mitral valvotomy", "marks": 1}, {"point": "Surgical commissurotomy or valve replacement if unsuitable", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb7', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB7e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB7e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB7e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB7e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man presents with sudden palpitations while playing football. He is alert; pulse regular at 190/min, BP 118/74 mmHg. ECG shows regular narrow-complex tachycardia, no visible P waves.

a) What is the most likely diagnosis and mechanism? (2 marks)', 'a) Paroxysmal supraventricular tachycardia, most commonly AV nodal re-entrant tachycardia (AVNRT), caused by a re-entry circuit using slow and fast pathways in the AV node.', null, '[{"point": "AV nodal re-entrant tachycardia (supraventricular tachycardia)", "marks": 1}, {"point": "Re-entry circuit within/around the AV node with dual pathways", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb8', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man presents with sudden palpitations while playing football. He is alert; pulse regular at 190/min, BP 118/74 mmHg. ECG shows regular narrow-complex tachycardia, no visible P waves.

b) Describe the first-line non-drug measure. (2 marks)', 'b) Vagal manoeuvres, preferably the modified Valsalva: strain in a semi-recumbent position for about 15 seconds then lie flat with legs raised for 15-30 seconds. Carotid sinus massage is possible when no bruit or carotid disease.', null, '[{"point": "Vagal manoeuvres: modified Valsalva (strain 15 s then lie flat and legs raised)", "marks": 1}, {"point": "Carotid sinus massage if no bruit/ in selected cases", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb8', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man presents with sudden palpitations while playing football. He is alert; pulse regular at 190/min, BP 118/74 mmHg. ECG shows regular narrow-complex tachycardia, no visible P waves.

c) State the drug of choice, dose and key precautions. (3 marks)', 'c) Adenosine 6 mg as a rapid IV bolus followed by a saline flush through a large proximal vein, then 12 mg if there is no response. Record the ECG during the injection, warn the patient about brief chest tightness and flushing, and use cautiously in asthma.', null, '[{"point": "Adenosine 6 mg rapid IV push, followed by 12 mg if no response", "marks": 1}, {"point": "Large vein with saline flush, ECG recording", "marks": 1}, {"point": "Warn of transient chest tightness; caution in asthma", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb8', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man presents with sudden palpitations while playing football. He is alert; pulse regular at 190/min, BP 118/74 mmHg. ECG shows regular narrow-complex tachycardia, no visible P waves.

d) What would you do if he became hypotensive and drowsy? (1 mark)', 'd) Perform synchronised DC cardioversion immediately (adenosine is not delayed if it is ready, but instability needs shock).', null, '[{"point": "Synchronised DC cardioversion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb8', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB8d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB8d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man presents with sudden palpitations while playing football. He is alert; pulse regular at 190/min, BP 118/74 mmHg. ECG shows regular narrow-complex tachycardia, no visible P waves.

e) Name the definitive treatment to prevent recurrence. (2 marks)', 'e) Catheter ablation of the slow pathway is curative in most patients; alternatives are long-term beta-blocker or verapamil, or a pill-in-the-pocket approach.', null, '[{"point": "Catheter (radiofrequency) ablation", "marks": 1}, {"point": "Alternatively beta-blocker/verapamil", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Atrial Fibrillation Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467 ; AHA 2025 ALS adenosine 6 mg then 12 mg"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb8', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB8e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB8e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB8e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB8e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old man with intermittent palpitations has a resting ECG showing a short PR interval and slurred upstroke of the QRS (delta wave). He now presents with an irregular, very fast wide-complex tachycardia at 220/min, BP 100/60 mmHg.

a) State the diagnosis and the likely rhythm. (2 marks)', 'a) Wolff-Parkinson-White syndrome with pre-excited atrial fibrillation: an irregular wide-complex tachycardia conducted down the accessory pathway.', null, '[{"point": "Wolff-Parkinson-White syndrome (pre-excitation)", "marks": 1}, {"point": "Pre-excited atrial fibrillation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb9', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old man with intermittent palpitations has a resting ECG showing a short PR interval and slurred upstroke of the QRS (delta wave). He now presents with an irregular, very fast wide-complex tachycardia at 220/min, BP 100/60 mmHg.

b) Explain the ECG basis of the short PR and delta wave. (2 marks)', 'b) The accessory pathway conducts without the AV nodal delay, so part of the ventricle is activated early, shortening the PR; the early activation spreads slowly through muscle, producing the slurred delta wave.', null, '[{"point": "Accessory pathway bypasses AV node delay so ventricle activated early", "marks": 1}, {"point": "Early slow depolarisation through muscle gives delta wave", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb9', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old man with intermittent palpitations has a resting ECG showing a short PR interval and slurred upstroke of the QRS (delta wave). He now presents with an irregular, very fast wide-complex tachycardia at 220/min, BP 100/60 mmHg.

c) Which drugs must be avoided and why? (3 marks)', 'c) Avoid AV nodal blocking drugs (adenosine, verapamil, diltiazem, beta-blockers, digoxin). They slow the AV node but not the accessory pathway, so more impulses go down the pathway at very fast rates and VF may result.', null, '[{"point": "AV nodal blockers: adenosine, verapamil/diltiazem, beta-blockers, digoxin", "marks": 1}, {"point": "They block the AV node and favour conduction down the accessory pathway", "marks": 1}, {"point": "Risk of ventricular fibrillation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb9', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB9c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB9c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old man with intermittent palpitations has a resting ECG showing a short PR interval and slurred upstroke of the QRS (delta wave). He now presents with an irregular, very fast wide-complex tachycardia at 220/min, BP 100/60 mmHg.

d) State the treatment of choice here. (1 mark)', 'd) Synchronised DC cardioversion (if stable, IV procainamide or ibutilide may be used).', null, '[{"point": "Synchronised DC cardioversion (or IV procainamide/ibutilide in a stable patient)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb9', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB9d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB9d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old man with intermittent palpitations has a resting ECG showing a short PR interval and slurred upstroke of the QRS (delta wave). He now presents with an irregular, very fast wide-complex tachycardia at 220/min, BP 100/60 mmHg.

e) What is the definitive treatment? (2 marks)', 'e) Radiofrequency catheter ablation of the accessory pathway, which is curative in most patients.', null, '[{"point": "Catheter ablation of the accessory pathway", "marks": 1}, {"point": "Success rate high", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb9', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB9e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB9e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB9e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB9e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 65-year-old man, six months after an anterior MI (LVEF 30%), develops palpitations and presents with a regular wide-complex tachycardia at 170/min. He is conscious, BP 90/60 mmHg, with dizziness.

a) Give two ECG criteria that favour VT over supraventricular tachycardia with aberrancy. (2 marks)', 'a) AV dissociation, capture or fusion beats, QRS wider than about 140 ms, positive or negative concordance across the chest leads, and extreme (north-west) axis favour VT. A history of structural heart disease also favours VT.', null, '[{"point": "AV dissociation", "marks": 1}, {"point": "Fusion/capture beats, very broad QRS >140 ms, concordance in V1-V6, northwest axis (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb10', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 65-year-old man, six months after an anterior MI (LVEF 30%), develops palpitations and presents with a regular wide-complex tachycardia at 170/min. He is conscious, BP 90/60 mmHg, with dizziness.

b) What is the immediate management if he becomes pulseless or unconscious? (2 marks)', 'b) Start CPR and defibrillate with an unsynchronised shock (pulseless VT is a shockable rhythm), then follow the ALS algorithm with adrenaline and amiodarone.', null, '[{"point": "Unsynchronised defibrillation and CPR per ALS algorithm", "marks": 1}, {"point": "Adrenaline, amiodarone for refractory", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb10', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 65-year-old man, six months after an anterior MI (LVEF 30%), develops palpitations and presents with a regular wide-complex tachycardia at 170/min. He is conscious, BP 90/60 mmHg, with dizziness.

c) What is the treatment for this man with a pulse and low blood pressure? (2 marks)', 'c) Hypotension with symptoms means he is haemodynamically compromised: synchronised DC cardioversion under brief sedation. In a stable patient, IV amiodarone (e.g. 150 mg over 10 minutes) or procainamide can be used.', null, '[{"point": "Synchronised DC cardioversion under sedation", "marks": 1}, {"point": "Amiodarone IV if stable", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb10', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB10c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB10c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 65-year-old man, six months after an anterior MI (LVEF 30%), develops palpitations and presents with a regular wide-complex tachycardia at 170/min. He is conscious, BP 90/60 mmHg, with dizziness.

d) What long-term therapy reduces sudden death risk in him? (2 marks)', 'd) An implantable cardioverter-defibrillator (secondary prevention after sustained VT with LV dysfunction), together with optimal HF drugs, beta-blocker and catheter ablation for recurrent VT.', null, '[{"point": "Implantable cardioverter-defibrillator (ICD)", "marks": 1}, {"point": "Optimal heart-failure therapy and beta-blocker; catheter ablation for recurrent VT", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb10', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB10d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB10d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB10d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB10d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 65-year-old man, six months after an anterior MI (LVEF 30%), develops palpitations and presents with a regular wide-complex tachycardia at 170/min. He is conscious, BP 90/60 mmHg, with dizziness.

e) Name two reversible factors to check. (2 marks)', 'e) Hypokalaemia and hypomagnesaemia, acute ischaemia and proarrhythmic drugs.', null, '[{"point": "Electrolytes (K, Mg)", "marks": 1}, {"point": "Ongoing ischaemia, QT-prolonging drugs (any)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb10', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB10e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB10e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB10e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB10e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 78-year-old woman has had two episodes of collapse in a week. Her pulse is 32/min and regular, BP 100/60 mmHg, with cannon a waves in the JVP. ECG shows P waves at 90/min, unrelated to a wide-QRS escape rhythm at 32/min.

a) State the diagnosis and the cause of the cannon waves. (2 marks)', 'a) Third-degree (complete) AV block with AV dissociation. Cannon a waves arise when the atria contract against a closed tricuspid valve.', null, '[{"point": "Complete (third-degree) AV block", "marks": 1}, {"point": "Atrial contraction against a closed tricuspid valve during AV dissociation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb11', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 78-year-old woman has had two episodes of collapse in a week. Her pulse is 32/min and regular, BP 100/60 mmHg, with cannon a waves in the JVP. ECG shows P waves at 90/min, unrelated to a wide-QRS escape rhythm at 32/min.

b) List four causes of complete heart block in an elderly patient. (2 marks)', 'b) Idiopathic fibrosis of the conduction system, acute inferior MI, drugs (beta-blockers, verapamil, digoxin), hyperkalaemia, infiltrative or inflammatory disease, and valve surgery.', null, '[{"point": "Idiopathic degeneration of the conducting system, inferior MI, drugs (beta-blockers, digoxin, calcium blockers), Lyme/ infective endocarditis, hyperkalaemia, post-surgery (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb11', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 78-year-old woman has had two episodes of collapse in a week. Her pulse is 32/min and regular, BP 100/60 mmHg, with cannon a waves in the JVP. ECG shows P waves at 90/min, unrelated to a wide-QRS escape rhythm at 32/min.

c) Describe the emergency treatment of symptomatic bradycardia. (3 marks)', 'c) Atropine 1 mg IV (repeat up to 3 mg total) may be tried but is often ineffective in infranodal block. Then use an infusion of adrenaline or dopamine and start transcutaneous pacing as a bridge to temporary transvenous pacing.', null, '[{"point": "Atropine 1 mg IV (repeat to 3 mg) may be tried", "marks": 1}, {"point": "Dopamine or adrenaline infusion", "marks": 1}, {"point": "Transcutaneous or transvenous pacing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb11', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB11c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB11c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 78-year-old woman has had two episodes of collapse in a week. Her pulse is 32/min and regular, BP 100/60 mmHg, with cannon a waves in the JVP. ECG shows P waves at 90/min, unrelated to a wide-QRS escape rhythm at 32/min.

d) State the definitive treatment. (1 mark)', 'd) Permanent dual-chamber pacemaker implantation.', null, '[{"point": "Permanent pacemaker implantation (dual chamber)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb11', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB11d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB11d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 78-year-old woman has had two episodes of collapse in a week. Her pulse is 32/min and regular, BP 100/60 mmHg, with cannon a waves in the JVP. ECG shows P waves at 90/min, unrelated to a wide-QRS escape rhythm at 32/min.

e) Name two pacemaker complications. (2 marks)', 'e) Pneumothorax, lead dislodgement, pocket haematoma, device infection, cardiac perforation.', null, '[{"point": "Pneumothorax, lead dislodgement, infection, pericardial effusion/perforation, pocket haematoma (any two)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb11', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB11e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB11e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB11e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB11e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man complains of dizziness and recurrent presyncope. A 24-hour Holter shows sinus pauses of up to 4.5 seconds during the day alternating with episodes of fast atrial fibrillation.

a) State the diagnosis. (1 mark)', 'a) Sick sinus syndrome of the tachycardia-bradycardia type.', null, '[{"point": "Sick sinus syndrome (tachy-brady syndrome)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb12', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man complains of dizziness and recurrent presyncope. A 24-hour Holter shows sinus pauses of up to 4.5 seconds during the day alternating with episodes of fast atrial fibrillation.

b) Give four causes of sinus node dysfunction. (2 marks)', 'b) Age-related fibrosis, ischaemic heart disease, drugs (beta-blockers, calcium antagonists, digoxin, amiodarone), cardiomyopathy or myocarditis, hypothyroidism, raised intracranial pressure and sleep apnoea.', null, '[{"point": "Idiopathic fibrosis of ageing, ischaemia, drugs (beta-blockers, digoxin, calcium blockers), cardiomyopathy, hypothyroidism, raised ICP, sleep apnoea (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb12', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man complains of dizziness and recurrent presyncope. A 24-hour Holter shows sinus pauses of up to 4.5 seconds during the day alternating with episodes of fast atrial fibrillation.

c) What investigations help to link symptoms to the rhythm? (2 marks)', 'c) Prolonged ECG monitoring (Holter, patch or event recorder, implantable loop recorder when episodes are rare), an exercise test to check chronotropic response, and thyroid function tests.', null, '[{"point": "Ambulatory ECG monitoring (Holter, event recorder, implantable loop recorder)", "marks": 1}, {"point": "Exercise test for chronotropic incompetence, thyroid function", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb12', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB12c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB12c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB12c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB12c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man complains of dizziness and recurrent presyncope. A 24-hour Holter shows sinus pauses of up to 4.5 seconds during the day alternating with episodes of fast atrial fibrillation.

d) Why is treating the AF with a beta-blocker alone a problem? (2 marks)', 'd) Rate-controlling drugs worsen the bradycardia and pauses, so a pacemaker is usually needed first to allow safe drug treatment.', null, '[{"point": "Beta-blocker will worsen bradycardia and pauses", "marks": 1}, {"point": "Pacemaker first is needed before rate-control drugs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb12', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB12d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB12d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB12d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB12d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man complains of dizziness and recurrent presyncope. A 24-hour Holter shows sinus pauses of up to 4.5 seconds during the day alternating with episodes of fast atrial fibrillation.

e) State the indication and pacing mode usually chosen. (3 marks)', 'e) Permanent pacing is indicated for symptomatic sinus node dysfunction with documented pauses or bradycardia. An atrial-based mode (DDD/AAI-type, to maintain AV synchrony) is preferred; also anticoagulation as per CHA2DS2-VASc.', null, '[{"point": "Symptomatic bradycardia/pauses documented", "marks": 1}, {"point": "Dual-chamber (DDD) or atrial-based pacing preferred", "marks": 1}, {"point": "Anticoagulation for AF per stroke risk score", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2022 Ventricular Arrhythmias and Prevention of Sudden Cardiac Death Guidelines https://doi.org/10.1093/eurheartj/ehac262 ; ESC 2021 Pacing/CRT Guidelines https://doi.org/10.1093/eurheartj/ehab364 ; ESC 2019 SVT Guidelines https://doi.org/10.1093/eurheartj/ehz467"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb12', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB12e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB12e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB12e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB12e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old man presents with effort-related chest pain and an episode of syncope while climbing stairs. There is a slow-rising pulse, a harsh ejection systolic murmur at the right second intercostal space radiating to the carotids, and a soft single S2. Echo shows a calcified aortic valve with a mean gradient of 52 mmHg, peak velocity 4.6 m/s and aortic valve area 0.7 cm2.

a) State the diagnosis and the classic symptom triad. (2 marks)', 'a) Severe calcific aortic stenosis. The classic triad is angina, syncope and exertional dyspnoea (heart failure).', null, '[{"point": "Severe calcific aortic stenosis", "marks": 1}, {"point": "Angina, syncope, dyspnoea (heart failure)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb13', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old man presents with effort-related chest pain and an episode of syncope while climbing stairs. There is a slow-rising pulse, a harsh ejection systolic murmur at the right second intercostal space radiating to the carotids, and a soft single S2. Echo shows a calcified aortic valve with a mean gradient of 52 mmHg, peak velocity 4.6 m/s and aortic valve area 0.7 cm2.

b) Give the echo criteria for severe AS. (2 marks)', 'b) Peak aortic jet velocity of 4 m/s or more, mean gradient of 40 mmHg or more, and aortic valve area of 1.0 cm2 or less (indexed 0.6 cm2/m2 or less).', null, '[{"point": "Peak velocity ≥4 m/s", "marks": 1}, {"point": "Mean gradient ≥40 mmHg and AVA ≤1.0 cm2", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb13', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old man presents with effort-related chest pain and an episode of syncope while climbing stairs. There is a slow-rising pulse, a harsh ejection systolic murmur at the right second intercostal space radiating to the carotids, and a soft single S2. Echo shows a calcified aortic valve with a mean gradient of 52 mmHg, peak velocity 4.6 m/s and aortic valve area 0.7 cm2.

c) Explain why chest pain occurs without coronary disease. (2 marks)', 'c) Left ventricular hypertrophy and high systolic pressure raise oxygen demand, while the high left ventricular end-diastolic pressure and reduced perfusion time lower supply, giving ischaemia even with normal arteries.', null, '[{"point": "Raised oxygen demand from LV hypertrophy and high wall stress", "marks": 1}, {"point": "Reduced coronary perfusion (short diastole, high LVEDP)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb13', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB13c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB13c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old man presents with effort-related chest pain and an episode of syncope while climbing stairs. There is a slow-rising pulse, a harsh ejection systolic murmur at the right second intercostal space radiating to the carotids, and a soft single S2. Echo shows a calcified aortic valve with a mean gradient of 52 mmHg, peak velocity 4.6 m/s and aortic valve area 0.7 cm2.

d) State the treatment and the choice between surgery and TAVI. (3 marks)', 'd) Valve replacement is indicated in symptomatic severe AS. The Heart Team chooses: transcatheter aortic valve implantation is favoured for age 75 or over or for those at high surgical risk, and surgical replacement for younger, low-risk patients.', null, '[{"point": "Aortic valve replacement as he is symptomatic (class I)", "marks": 1}, {"point": "TAVI favoured at ≥75 years or high surgical risk; surgery if younger/low risk", "marks": 1}, {"point": "Heart Team decision", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb13', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB13d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB13d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB13d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB13d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 72-year-old man presents with effort-related chest pain and an episode of syncope while climbing stairs. There is a slow-rising pulse, a harsh ejection systolic murmur at the right second intercostal space radiating to the carotids, and a soft single S2. Echo shows a calcified aortic valve with a mean gradient of 52 mmHg, peak velocity 4.6 m/s and aortic valve area 0.7 cm2.

e) Name one drug class to be used with caution in severe AS. (1 mark)', 'e) Vasodilators such as nitrates and strong afterload reducers, which may cause hypotension.', null, '[{"point": "Vasodilators (nitrates, ACE inhibitors in hypotension) - may cause hypotension/syncope", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb13', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB13e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB13e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 35-year-old man with Marfan syndrome has a collapsing pulse, wide pulse pressure (BP 160/45 mmHg) and a high-pitched early diastolic murmur at the left sternal edge. Echo shows aortic root dilatation of 52 mm and severe aortic regurgitation.

a) List four peripheral signs of severe aortic regurgitation. (2 marks)', 'a) Collapsing (water-hammer) pulse, Corrigan''s sign (visible carotid pulsation), de Musset''s sign (head nodding), Quincke''s sign (capillary pulsation in the nail bed), Duroziez''s sign and Traube''s pistol-shot sounds.', null, '[{"point": "Collapsing (water-hammer) pulse, Corrigan sign, De Musset sign, Quincke sign, Duroziez, Traube (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb14', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 35-year-old man with Marfan syndrome has a collapsing pulse, wide pulse pressure (BP 160/45 mmHg) and a high-pitched early diastolic murmur at the left sternal edge. Echo shows aortic root dilatation of 52 mm and severe aortic regurgitation.

b) Explain the pathophysiology of the wide pulse pressure. (2 marks)', 'b) Regurgitation causes a large stroke volume and high systolic pressure, while the rapid run-off of blood back into the left ventricle in diastole lowers diastolic pressure.', null, '[{"point": "Large stroke volume raises systolic pressure", "marks": 1}, {"point": "Diastolic run-off back into LV lowers diastolic pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb14', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 35-year-old man with Marfan syndrome has a collapsing pulse, wide pulse pressure (BP 160/45 mmHg) and a high-pitched early diastolic murmur at the left sternal edge. Echo shows aortic root dilatation of 52 mm and severe aortic regurgitation.

c) State the echocardiographic parameters of severe AR (any three). (3 marks)', 'c) Vena contracta wider than 6 mm, pressure half-time under 200 ms, regurgitant fraction of 50% or more, regurgitant volume 60 mL or more, and holodiastolic flow reversal in the descending aorta.', null, '[{"point": "Vena contracta >6 mm", "marks": 1}, {"point": "Pressure half-time <200 ms; regurgitant fraction ≥50%", "marks": 1}, {"point": "Holodiastolic flow reversal in descending aorta", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb14', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB14c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB14c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB14c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB14c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 35-year-old man with Marfan syndrome has a collapsing pulse, wide pulse pressure (BP 160/45 mmHg) and a high-pitched early diastolic murmur at the left sternal edge. Echo shows aortic root dilatation of 52 mm and severe aortic regurgitation.

d) Give two indications for surgery in chronic severe AR. (2 marks)', 'd) Symptoms; asymptomatic patients with LVEF of 55% or less or LV end-systolic diameter above 50 mm; and, in Marfan syndrome, aortic root diameter at or above the surgical threshold (about 45-50 mm) which here also needs repair.', null, '[{"point": "Symptoms", "marks": 1}, {"point": "Asymptomatic with LVEF ≤55% or LVESD >50 mm; aortic root ≥ threshold (Marfan ≥45-50 mm)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb14', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB14d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB14d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB14d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB14d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 35-year-old man with Marfan syndrome has a collapsing pulse, wide pulse pressure (BP 160/45 mmHg) and a high-pitched early diastolic murmur at the left sternal edge. Echo shows aortic root dilatation of 52 mm and severe aortic regurgitation.

e) What medical therapy is used in Marfan syndrome to slow root growth? (1 mark)', 'e) A beta-blocker (and/or an ARB such as losartan) to lower aortic wall stress.', null, '[{"point": "Beta-blocker (or ARB such as losartan)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb14', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB14e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB14e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old woman has progressive breathlessness. Examination shows an apical pansystolic murmur radiating to the axilla, displaced apex beat and a third heart sound. Echo shows a dilated left atrium, LVEF 62%, LV end-systolic diameter 42 mm and severe mitral regurgitation from a flail posterior leaflet.

a) Name two causes of primary mitral regurgitation. (2 marks)', 'a) Degenerative mitral valve disease (prolapse, flail leaflet), rheumatic heart disease, infective endocarditis and ruptured chordae.', null, '[{"point": "Mitral valve prolapse/degenerative (flail leaflet), rheumatic disease, infective endocarditis, ruptured chordae (any two)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb15', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old woman has progressive breathlessness. Examination shows an apical pansystolic murmur radiating to the axilla, displaced apex beat and a third heart sound. Echo shows a dilated left atrium, LVEF 62%, LV end-systolic diameter 42 mm and severe mitral regurgitation from a flail posterior leaflet.

b) Explain why an LVEF of 62% is not reassuring in severe MR. (2 marks)', 'b) The regurgitation into the low-pressure left atrium makes the EF supranormal; an EF below about 60% already suggests LV dysfunction in severe MR.', null, '[{"point": "Unloading into low-pressure left atrium raises EF so true contractile function is overestimated", "marks": 1}, {"point": "Threshold for concern is EF ≤60%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb15', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old woman has progressive breathlessness. Examination shows an apical pansystolic murmur radiating to the axilla, displaced apex beat and a third heart sound. Echo shows a dilated left atrium, LVEF 62%, LV end-systolic diameter 42 mm and severe mitral regurgitation from a flail posterior leaflet.

c) Which findings on echo are indications for surgery here? (2 marks)', 'c) Symptoms and, if asymptomatic, LV end-systolic diameter of 40 mm or more or LVEF of 60% or less, which this patient meets.', null, '[{"point": "Symptoms", "marks": 1}, {"point": "LVESD ≥40 mm or LVEF ≤60%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb15', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old woman has progressive breathlessness. Examination shows an apical pansystolic murmur radiating to the axilla, displaced apex beat and a third heart sound. Echo shows a dilated left atrium, LVEF 62%, LV end-systolic diameter 42 mm and severe mitral regurgitation from a flail posterior leaflet.

d) State the preferred intervention and why. (2 marks)', 'd) Surgical valve repair, preferred to replacement when feasible, because it preserves LV function and avoids lifelong anticoagulation and prosthetic complications.', null, '[{"point": "Mitral valve repair preferred over replacement", "marks": 1}, {"point": "Better LV function, avoids prosthesis/anticoagulation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb15', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB15d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB15d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB15d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB15d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old woman has progressive breathlessness. Examination shows an apical pansystolic murmur radiating to the axilla, displaced apex beat and a third heart sound. Echo shows a dilated left atrium, LVEF 62%, LV end-systolic diameter 42 mm and severe mitral regurgitation from a flail posterior leaflet.

e) Name a transcatheter option for patients at high surgical risk. (2 marks)', 'e) Transcatheter edge-to-edge mitral valve repair (clip), in selected high-risk patients with suitable anatomy.', null, '[{"point": "Transcatheter edge-to-edge repair (MitraClip)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb15', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB15e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB15e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB15e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB15e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 28-year-old man with a known bicuspid aortic valve has had fever for three weeks, night sweats and weight loss. Examination shows a new regurgitant murmur, splinter haemorrhages, Janeway lesions and splenomegaly. Four of four blood culture bottles grow Streptococcus viridans. TTE shows a 12 mm vegetation on the aortic valve.

a) State the diagnosis and name four peripheral signs of infective endocarditis. (2 marks)', 'a) Infective endocarditis. Peripheral signs include splinter haemorrhages, Janeway lesions, Osler''s nodes, Roth spots and clubbing.', null, '[{"point": "Infective endocarditis", "marks": 1}, {"point": "Splinter haemorrhages, Janeway lesions, Osler nodes, Roth spots, clubbing (any four)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Endocarditis Guidelines https://doi.org/10.1093/eurheartj/ehad193"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb16', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 28-year-old man with a known bicuspid aortic valve has had fever for three weeks, night sweats and weight loss. Examination shows a new regurgitant murmur, splinter haemorrhages, Janeway lesions and splenomegaly. Four of four blood culture bottles grow Streptococcus viridans. TTE shows a 12 mm vegetation on the aortic valve.

b) Outline how blood cultures should be taken. (2 marks)', 'b) Take three sets (aerobic and anaerobic) from separate venepunctures with strict asepsis, ideally before antibiotics; do not delay treatment in a very sick patient.', null, '[{"point": "At least three sets from separate sites", "marks": 1}, {"point": "Before antibiotics, ideally 30 min apart", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Endocarditis Guidelines https://doi.org/10.1093/eurheartj/ehad193"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb16', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 28-year-old man with a known bicuspid aortic valve has had fever for three weeks, night sweats and weight loss. Examination shows a new regurgitant murmur, splinter haemorrhages, Janeway lesions and splenomegaly. Four of four blood culture bottles grow Streptococcus viridans. TTE shows a 12 mm vegetation on the aortic valve.

c) List the modified Duke major criteria. (2 marks)', 'c) Positive blood cultures with typical organisms (or persistently positive), and imaging evidence of endocardial involvement (vegetation, abscess, new valve regurgitation or dehiscence of a prosthesis).', null, '[{"point": "Positive blood cultures with typical organism", "marks": 1}, {"point": "Imaging evidence of endocardial involvement (vegetation, abscess, new regurgitation)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Endocarditis Guidelines https://doi.org/10.1093/eurheartj/ehad193"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb16', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB16c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB16c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 28-year-old man with a known bicuspid aortic valve has had fever for three weeks, night sweats and weight loss. Examination shows a new regurgitant murmur, splinter haemorrhages, Janeway lesions and splenomegaly. Four of four blood culture bottles grow Streptococcus viridans. TTE shows a 12 mm vegetation on the aortic valve.

d) Give the treatment principles including duration. (2 marks)', 'd) Prolonged intravenous bactericidal therapy guided by sensitivities (for example penicillin or ceftriaxone for viridans streptococci), usually 2-4 weeks for native valves, with removal of the infective source (dental review).', null, '[{"point": "Prolonged IV bactericidal antibiotics (penicillin/ceftriaxone for viridans streptococci) for about 4 weeks (native valve 2-4 weeks, according to sensitivity)", "marks": 1}, {"point": "Dental/ source control", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Endocarditis Guidelines https://doi.org/10.1093/eurheartj/ehad193"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb16', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB16d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB16d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB16d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB16d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 28-year-old man with a known bicuspid aortic valve has had fever for three weeks, night sweats and weight loss. Examination shows a new regurgitant murmur, splinter haemorrhages, Janeway lesions and splenomegaly. Four of four blood culture bottles grow Streptococcus viridans. TTE shows a 12 mm vegetation on the aortic valve.

e) List two indications for early surgery. (2 marks)', 'e) Heart failure due to severe valve dysfunction, uncontrolled infection (abscess, persistent positive cultures) or recurrent emboli with a vegetation over 10 mm.', null, '[{"point": "Heart failure from valve dysfunction", "marks": 1}, {"point": "Uncontrolled infection (abscess, persistent fever) or large vegetation >10 mm with embolism", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Endocarditis Guidelines https://doi.org/10.1093/eurheartj/ehad193"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb16', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB16e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB16e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB16e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB16e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 10-year-old girl in a rural district presents with fever, painful swelling of the knees and ankles that moves from joint to joint, and a pansystolic murmur. Two weeks ago she had a sore throat. ESR is 70 mm/hr and the ASO titre is raised. ECG shows a prolonged PR interval.

a) State the diagnosis and the causative organism. (2 marks)', 'a) Acute rheumatic fever following Group A beta-haemolytic streptococcal pharyngitis.', null, '[{"point": "Acute rheumatic fever", "marks": 1}, {"point": "Group A beta-haemolytic Streptococcus (S. pyogenes) pharyngitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb17', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 10-year-old girl in a rural district presents with fever, painful swelling of the knees and ankles that moves from joint to joint, and a pansystolic murmur. Two weeks ago she had a sore throat. ESR is 70 mm/hr and the ASO titre is raised. ECG shows a prolonged PR interval.

b) List the major and minor Jones criteria (2015 revision). (3 marks)', 'b) Major: carditis, polyarthritis, Sydenham chorea, erythema marginatum, subcutaneous nodules. Minor: polyarthralgia/monoarthralgia, fever, raised ESR/CRP, prolonged PR interval. Diagnosis needs evidence of preceding streptococcal infection plus 2 major or 1 major and 2 minor criteria.', null, '[{"point": "Major: carditis, arthritis, chorea, erythema marginatum, subcutaneous nodules", "marks": 1}, {"point": "Minor: fever, arthralgia, raised ESR/CRP, prolonged PR", "marks": 1}, {"point": "Plus evidence of preceding GAS infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb17', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 10-year-old girl in a rural district presents with fever, painful swelling of the knees and ankles that moves from joint to joint, and a pansystolic murmur. Two weeks ago she had a sore throat. ESR is 70 mm/hr and the ASO titre is raised. ECG shows a prolonged PR interval.

c) State the treatment of this attack. (2 marks)', 'c) Eradicate the streptococcus with benzathine penicillin G intramuscularly (single dose) or oral penicillin V for 10 days; give aspirin or naproxen for arthritis; bed rest if carditis; corticosteroids for severe carditis with heart failure; diuretics for failure.', null, '[{"point": "Benzathine penicillin G single IM dose or oral penicillin V 10 days", "marks": 1}, {"point": "Aspirin/naproxen for arthritis; bed rest; steroids for severe carditis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb17', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB17c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB17c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 10-year-old girl in a rural district presents with fever, painful swelling of the knees and ankles that moves from joint to joint, and a pansystolic murmur. Two weeks ago she had a sore throat. ESR is 70 mm/hr and the ASO titre is raised. ECG shows a prolonged PR interval.

d) Describe secondary prophylaxis, including duration. (2 marks)', 'd) Benzathine penicillin G, 1.2 million units (600,000 units if the child weighs under about 27 kg) by deep IM injection every 3-4 weeks. Duration depends on carditis: at least 5 years or until age 21 without carditis; 10 years or until 21 with carditis and no residual disease; longer, up to 40 years or lifelong, with persisting valve disease.', null, '[{"point": "Benzathine penicillin G 1.2 million units IM every 3-4 weeks (600,000 if under 27 kg)", "marks": 1}, {"point": "Duration at least 10 years/until 21 or longer with carditis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb17', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB17d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB17d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB17d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB17d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 10-year-old girl in a rural district presents with fever, painful swelling of the knees and ankles that moves from joint to joint, and a pansystolic murmur. Two weeks ago she had a sore throat. ESR is 70 mm/hr and the ASO titre is raised. ECG shows a prolonged PR interval.

e) Name one late valvular consequence. (1 mark)', 'e) Chronic rheumatic mitral stenosis (also mitral regurgitation or aortic valve disease).', null, '[{"point": "Mitral stenosis (also mitral regurgitation, aortic valve disease)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb17', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB17e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB17e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A rural district hospital wants to reduce deaths from rheumatic heart disease. A 22-year-old woman with moderate mitral stenosis misses her monthly penicillin injections and is 10 weeks pregnant.

a) Explain primary and secondary prevention of RHD. (3 marks)', 'a) Primary prevention is prompt diagnosis and penicillin treatment of streptococcal pharyngitis and improving living conditions and overcrowding. Secondary prevention is regular long-term penicillin prophylaxis after an attack of rheumatic fever to stop recurrences; tertiary care manages established valve disease and heart failure.', null, '[{"point": "Primary: treat streptococcal sore throat promptly with penicillin; improve housing/overcrowding", "marks": 1}, {"point": "Secondary: regular penicillin prophylaxis to prevent recurrent ARF", "marks": 1}, {"point": "Tertiary: manage established valve disease", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb18', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A rural district hospital wants to reduce deaths from rheumatic heart disease. A 22-year-old woman with moderate mitral stenosis misses her monthly penicillin injections and is 10 weeks pregnant.

b) Suggest three measures to improve adherence to injections. (2 marks)', 'b) A disease register with recall, education of patient and family, injections at the nearest health centre by trained nurses, ensuring a reliable penicillin supply and managing fear of injection pain.', null, '[{"point": "Patient education/reminders", "marks": 1}, {"point": "Register and recall by nurses/community health workers; Injections available at nearest health centre, supply of penicillin (any three)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb18', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A rural district hospital wants to reduce deaths from rheumatic heart disease. A 22-year-old woman with moderate mitral stenosis misses her monthly penicillin injections and is 10 weeks pregnant.

c) What are the risks of MS in pregnancy? (2 marks)', 'c) Increased blood volume and heart rate in pregnancy raise left atrial pressure and risk pulmonary oedema, atrial fibrillation and heart failure (peak risk in the 2nd and 3rd trimester and at delivery).', null, '[{"point": "Increased heart rate and blood volume raise left atrial pressure", "marks": 1}, {"point": "Pulmonary oedema, AF, maternal and fetal complications", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb18', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB18c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB18c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A rural district hospital wants to reduce deaths from rheumatic heart disease. A 22-year-old woman with moderate mitral stenosis misses her monthly penicillin injections and is 10 weeks pregnant.

d) What treatment is used in a symptomatic pregnant woman? (2 marks)', 'd) Bed rest, beta-blocker for heart rate control, careful diuretics and, if severe symptoms persist, percutaneous mitral balloon valvotomy; anticoagulate if AF.', null, '[{"point": "Beta-blocker, diuretics, restrict activity", "marks": 1}, {"point": "Balloon mitral valvotomy if severe symptoms persist", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb18', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB18d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB18d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB18d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB18d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A rural district hospital wants to reduce deaths from rheumatic heart disease. A 22-year-old woman with moderate mitral stenosis misses her monthly penicillin injections and is 10 weeks pregnant.

e) State the ideal timing and place of delivery. (1 mark)', 'e) Delivery planned in a hospital with obstetric, cardiology and anaesthetic care; vaginal delivery is usually preferred.', null, '[{"point": "Planned delivery in a tertiary hospital with a multidisciplinary team (Pregnancy Heart Team)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2015 Revised Jones Criteria https://doi.org/10.1161/CIR.0000000000000205 ; AHA statement on rheumatic fever prevention (benzathine penicillin 1.2 million units every 3-4 weeks; 600,000 units under about 27 kg) https://professional.heart.org/ ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb18', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB18e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB18e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman has had a mechanical mitral valve replacement for rheumatic mitral stenosis. She wishes to know about long-term care and plans to have a baby in the future.

a) Which anticoagulant is required and why are DOACs not used? (2 marks)', 'a) Lifelong warfarin; DOACs are contraindicated because they led to more thromboembolic events and bleeding in mechanical valve trials.', null, '[{"point": "Warfarin (vitamin K antagonist)", "marks": 1}, {"point": "DOACs cause more thromboembolic events/ are not licensed for mechanical valves", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb19', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman has had a mechanical mitral valve replacement for rheumatic mitral stenosis. She wishes to know about long-term care and plans to have a baby in the future.

b) State the INR target for a mechanical mitral valve. (1 mark)', 'b) A target INR of about 3.0 (2.5-3.5) for a mechanical mitral valve.', null, '[{"point": "INR about 3.0 (range 2.5-3.5)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb19', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman has had a mechanical mitral valve replacement for rheumatic mitral stenosis. She wishes to know about long-term care and plans to have a baby in the future.

c) List four causes of thrombotic valve obstruction or valve complication. (2 marks)', 'c) Inadequate anticoagulation, thrombus, pannus ingrowth, prosthetic valve endocarditis and paravalvular leak.', null, '[{"point": "Subtherapeutic INR, pannus, thrombus, endocarditis, paravalvular leak (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb19', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman has had a mechanical mitral valve replacement for rheumatic mitral stenosis. She wishes to know about long-term care and plans to have a baby in the future.

d) Discuss the risks of pregnancy with a mechanical valve. (3 marks)', 'd) Warfarin crosses the placenta and can cause embryopathy (especially at 6-12 weeks and at high doses) and fetal bleeding; heparin does not cross but protects the valve less well, so valve thrombosis risk is high. Pregnancy needs pre-conception counselling and care by a multidisciplinary team with anti-Xa or INR monitoring.', null, '[{"point": "Warfarin crosses placenta: embryopathy, fetal loss/ bleeding", "marks": 1}, {"point": "Heparin less protective: valve thrombosis", "marks": 1}, {"point": "Needs pre-pregnancy counselling and shared specialist plan", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb19', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB19d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB19d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB19d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB19d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman has had a mechanical mitral valve replacement for rheumatic mitral stenosis. She wishes to know about long-term care and plans to have a baby in the future.

e) What antibiotic prophylaxis is advised before dental procedures? (2 marks)', 'e) Prosthetic valve patients are high risk: a single dose of amoxicillin 2 g orally 30-60 minutes before procedures involving gingival manipulation, with good oral hygiene (clindamycin or azithromycin if allergic).', null, '[{"point": "Prosthetic valve = high risk: amoxicillin 2 g orally 30-60 min before dental procedure", "marks": 1}, {"point": "Oral hygiene", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EACTS 2021 Valvular Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb19', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB19e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB19e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB19e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB19e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 19-year-old footballer collapses during a match and is resuscitated. His father died suddenly at age 42. Examination shows a jerky pulse and an ejection systolic murmur at the left sternal edge that increases on standing. Echo shows asymmetrical septal hypertrophy of 22 mm and systolic anterior motion of the mitral valve.

a) State the diagnosis and the genetic basis. (2 marks)', 'a) Hypertrophic cardiomyopathy, usually autosomal dominant with sarcomeric protein gene mutations (for example beta-myosin heavy chain and myosin-binding protein C).', null, '[{"point": "Hypertrophic cardiomyopathy", "marks": 1}, {"point": "Autosomal dominant sarcomere gene mutations (e.g. MYH7, MYBPC3)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb20', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 19-year-old footballer collapses during a match and is resuscitated. His father died suddenly at age 42. Examination shows a jerky pulse and an ejection systolic murmur at the left sternal edge that increases on standing. Echo shows asymmetrical septal hypertrophy of 22 mm and systolic anterior motion of the mitral valve.

b) Explain why the murmur increases on standing or Valsalva. (2 marks)', 'b) Standing or Valsalva reduce venous return and LV cavity size, increasing outflow tract obstruction and mitral systolic anterior motion, so the murmur gets louder.', null, '[{"point": "Less LV filling reduces cavity size", "marks": 1}, {"point": "Greater outflow obstruction and mitral SAM", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb20', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 19-year-old footballer collapses during a match and is resuscitated. His father died suddenly at age 42. Examination shows a jerky pulse and an ejection systolic murmur at the left sternal edge that increases on standing. Echo shows asymmetrical septal hypertrophy of 22 mm and systolic anterior motion of the mitral valve.

c) List four risk markers for sudden cardiac death. (2 marks)', 'c) Prior cardiac arrest or sustained VT, family history of sudden death, unexplained syncope, maximal wall thickness of 30 mm or more, non-sustained VT and extensive late gadolinium enhancement.', null, '[{"point": "Previous cardiac arrest/VT, family history of sudden death, unexplained syncope, massive LVH ≥30 mm, non-sustained VT, LV aneurysm (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb20', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 19-year-old footballer collapses during a match and is resuscitated. His father died suddenly at age 42. Examination shows a jerky pulse and an ejection systolic murmur at the left sternal edge that increases on standing. Echo shows asymmetrical septal hypertrophy of 22 mm and systolic anterior motion of the mitral valve.

d) What treatment is given for symptomatic obstruction? (2 marks)', 'd) Beta-blockers (or verapamil), disopyramide as add-on, avoiding dehydration, vasodilators and digoxin. Refractory cases need septal reduction (myectomy or alcohol ablation); a cardiac myosin inhibitor such as mavacamten is also now available.', null, '[{"point": "Beta-blocker or verapamil; disopyramide", "marks": 1}, {"point": "Avoid vasodilators, dehydration, digoxin; Septal myectomy/alcohol septal ablation or myosin inhibitor (mavacamten)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb20', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB20d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB20d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB20d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB20d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 19-year-old footballer collapses during a match and is resuscitated. His father died suddenly at age 42. Examination shows a jerky pulse and an ejection systolic murmur at the left sternal edge that increases on standing. Echo shows asymmetrical septal hypertrophy of 22 mm and systolic anterior motion of the mitral valve.

e) What advice is given to him and his family? (2 marks)', 'e) An ICD is indicated after cardiac arrest from VF (secondary prevention), exercise advice is individualised and strenuous competition is discouraged, and first-degree relatives are screened (ECG, echo and genetic testing).', null, '[{"point": "ICD for secondary prevention (he has been resuscitated)", "marks": 1}, {"point": "Avoid strenuous competitive exercise (individual advice); Screen first-degree relatives", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb20', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB20e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB20e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB20e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB20e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 40-year-old man who drinks heavily has had progressive dyspnoea and leg swelling for four months. Examination shows a raised JVP, displaced apex beat, a third heart sound and a pansystolic murmur. Echo shows a dilated left ventricle with global hypokinesia and LVEF 25%. Coronary angiography is normal.

a) State the diagnosis and the likely cause here. (2 marks)', 'a) Dilated cardiomyopathy, probably alcohol-related toxic cardiomyopathy in this case.', null, '[{"point": "Dilated cardiomyopathy", "marks": 1}, {"point": "Alcohol toxic cardiomyopathy (other causes: viral, genetic, peripartum, thyroid)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb21', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 40-year-old man who drinks heavily has had progressive dyspnoea and leg swelling for four months. Examination shows a raised JVP, displaced apex beat, a third heart sound and a pansystolic murmur. Echo shows a dilated left ventricle with global hypokinesia and LVEF 25%. Coronary angiography is normal.

b) List four other causes of dilated cardiomyopathy. (2 marks)', 'b) Genetic or familial forms, post-viral myocarditis, peripartum cardiomyopathy, tachycardia-induced, anthracycline chemotherapy, thyroid disease, iron overload and Chagas disease.', null, '[{"point": "Genetic/familial, viral myocarditis, peripartum, tachycardia-induced, chemotherapy (anthracyclines), thyroid disease, haemochromatosis, Chagas (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb21', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 40-year-old man who drinks heavily has had progressive dyspnoea and leg swelling for four months. Examination shows a raised JVP, displaced apex beat, a third heart sound and a pansystolic murmur. Echo shows a dilated left ventricle with global hypokinesia and LVEF 25%. Coronary angiography is normal.

c) Which investigations would you request to find the cause? (3 marks)', 'c) ECG, chest X-ray, echo and NT-proBNP; cardiac magnetic resonance to assess scar and inflammation; thyroid function, iron studies, HIV and other blood tests; family screening and genetic testing.', null, '[{"point": "Echo, ECG, chest X-ray, NT-proBNP", "marks": 1}, {"point": "Cardiac MRI for fibrosis and myocarditis", "marks": 1}, {"point": "Thyroid function, ferritin, family screening/genetic test", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb21', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB21c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB21c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB21c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB21c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 40-year-old man who drinks heavily has had progressive dyspnoea and leg swelling for four months. Examination shows a raised JVP, displaced apex beat, a third heart sound and a pansystolic murmur. Echo shows a dilated left ventricle with global hypokinesia and LVEF 25%. Coronary angiography is normal.

d) Outline management. (2 marks)', 'd) Stop alcohol completely (LV function may recover), start standard HFrEF therapy, thiamine supplement if malnourished, and reassess LVEF after 3 months for ICD or CRT.', null, '[{"point": "Complete alcohol abstinence", "marks": 1}, {"point": "Standard HFrEF therapy (ARNI/ACEi, beta-blocker, MRA, SGLT2i, diuretics); ICD/CRT if LVEF remains ≤35%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb21', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB21d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB21d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB21d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB21d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 40-year-old man who drinks heavily has had progressive dyspnoea and leg swelling for four months. Examination shows a raised JVP, displaced apex beat, a third heart sound and a pansystolic murmur. Echo shows a dilated left ventricle with global hypokinesia and LVEF 25%. Coronary angiography is normal.

e) Name one complication requiring anticoagulation. (1 mark)', 'e) Atrial fibrillation or left ventricular thrombus.', null, '[{"point": "Atrial fibrillation or LV thrombus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb21', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB21e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB21e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man develops chest pain and breathlessness a week after a flu-like illness. ECG shows widespread ST-T changes. Troponin is 20 times normal; echo shows mildly reduced LV function. Coronary angiography is normal.

a) State the diagnosis and the commonest cause. (2 marks)', 'a) Acute myocarditis, most often viral (coxsackie B, adenovirus, parvovirus B19, SARS-CoV-2).', null, '[{"point": "Acute myocarditis", "marks": 1}, {"point": "Viral infection (e.g. coxsackievirus, adenovirus, parvovirus B19; SARS-CoV-2)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb22', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man develops chest pain and breathlessness a week after a flu-like illness. ECG shows widespread ST-T changes. Troponin is 20 times normal; echo shows mildly reduced LV function. Coronary angiography is normal.

b) What imaging confirms the diagnosis non-invasively? (2 marks)', 'b) Cardiac magnetic resonance showing myocardial oedema and sub-epicardial late gadolinium enhancement; echo assesses LV function and excludes other causes.', null, '[{"point": "Cardiac MRI with oedema and late gadolinium enhancement (Lake Louise criteria)", "marks": 1}, {"point": "Echo for LV function", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb22', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man develops chest pain and breathlessness a week after a flu-like illness. ECG shows widespread ST-T changes. Troponin is 20 times normal; echo shows mildly reduced LV function. Coronary angiography is normal.

c) State the management. (3 marks)', 'c) Admit with ECG monitoring, restrict strenuous exercise for 3-6 months, treat heart failure and arrhythmias in the usual way, and use immunosuppressive treatment only for specific types (giant cell, eosinophilic or autoimmune myocarditis). Avoid NSAIDs in the acute phase.', null, '[{"point": "Bed rest and avoid strenuous exercise for 3-6 months", "marks": 1}, {"point": "Standard heart-failure treatment; antiarrhythmic monitoring", "marks": 1}, {"point": "Specific immunosuppression only in giant-cell/ autoimmune or eosinophilic types", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb22', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB22c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB22c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man develops chest pain and breathlessness a week after a flu-like illness. ECG shows widespread ST-T changes. Troponin is 20 times normal; echo shows mildly reduced LV function. Coronary angiography is normal.

d) List two complications. (2 marks)', 'd) Heart failure with progression to dilated cardiomyopathy, ventricular arrhythmias and sudden death, and fulminant myocarditis with cardiogenic shock.', null, '[{"point": "Dilated cardiomyopathy, heart failure, arrhythmia/sudden death, cardiogenic shock", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb22', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB22d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB22d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB22d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB22d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 24-year-old man develops chest pain and breathlessness a week after a flu-like illness. ECG shows widespread ST-T changes. Troponin is 20 times normal; echo shows mildly reduced LV function. Coronary angiography is normal.

e) When is endomyocardial biopsy indicated? (1 mark)', 'e) In haemodynamic instability or when a treatable specific type such as giant-cell myocarditis is suspected.', null, '[{"point": "Unstable patient or suspected specific treatable cause (giant cell myocarditis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Cardiomyopathy Guidelines https://doi.org/10.1093/eurheartj/ehad194"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb22', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB22e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB22e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old woman presents with sharp central chest pain that is worse on lying flat and inspiration, and eased by sitting forward. She had a recent respiratory infection. BP 120/76 mmHg, a scratchy sound is heard at the left sternal edge, and ECG shows widespread concave ST elevation with PR depression.

a) State the diagnosis and the diagnostic criteria. (2 marks)', 'a) Acute pericarditis. Diagnosis needs at least two of four: pericarditic chest pain, pericardial friction rub, widespread ST elevation or PR depression on ECG, and new or worsening pericardial effusion.', null, '[{"point": "Acute pericarditis", "marks": 1}, {"point": "Two of: typical chest pain, pericardial rub, ECG changes, new/worsening pericardial effusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb23', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old woman presents with sharp central chest pain that is worse on lying flat and inspiration, and eased by sitting forward. She had a recent respiratory infection. BP 120/76 mmHg, a scratchy sound is heard at the left sternal edge, and ECG shows widespread concave ST elevation with PR depression.

b) How can you differentiate the ECG from STEMI? (2 marks)', 'b) In pericarditis ST elevation is diffuse and concave-upward across several territories with PR depression and no reciprocal changes (except in aVR); in STEMI changes are regional, convex with reciprocal depression.', null, '[{"point": "Diffuse concave ST elevation in many territories", "marks": 1}, {"point": "PR depression, no reciprocal ST depression (except aVR) or Q waves", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb23', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old woman presents with sharp central chest pain that is worse on lying flat and inspiration, and eased by sitting forward. She had a recent respiratory infection. BP 120/76 mmHg, a scratchy sound is heard at the left sternal edge, and ECG shows widespread concave ST elevation with PR depression.

c) Name the first-line drug treatment and doses. (3 marks)', 'c) An NSAID: aspirin 750-1000 mg every 8 hours or ibuprofen 600 mg every 8 hours, with gastric protection and gradual tapering; plus colchicine 0.5 mg twice daily (once daily if under 70 kg) for 3 months to reduce recurrence.', null, '[{"point": "Aspirin 750-1000 mg every 8 h or ibuprofen 600 mg every 8 h with gastric protection", "marks": 1}, {"point": "Colchicine 0.5 mg twice daily (once daily if <70 kg) for 3 months", "marks": 1}, {"point": "Taper NSAID doses gradually", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb23', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB23c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB23c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB23c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB23c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old woman presents with sharp central chest pain that is worse on lying flat and inspiration, and eased by sitting forward. She had a recent respiratory infection. BP 120/76 mmHg, a scratchy sound is heard at the left sternal edge, and ECG shows widespread concave ST elevation with PR depression.

d) Give two markers of high-risk pericarditis. (2 marks)', 'd) Fever above 38 °C, subacute course, large effusion or tamponade, failure to respond to NSAIDs within a week, immunosuppression, trauma or oral anticoagulation.', null, '[{"point": "Fever >38 °C, subacute onset", "marks": 1}, {"point": "Large effusion/tamponade, immunosuppressed, trauma, anticoagulation, failure to respond to NSAIDs in 1 week (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb23', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB23d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB23d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB23d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB23d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 30-year-old woman presents with sharp central chest pain that is worse on lying flat and inspiration, and eased by sitting forward. She had a recent respiratory infection. BP 120/76 mmHg, a scratchy sound is heard at the left sternal edge, and ECG shows widespread concave ST elevation with PR depression.

e) What advice about activity is given? (1 mark)', 'e) Restrict strenuous activity until symptoms have resolved and inflammatory markers are normal.', null, '[{"point": "Restrict physical activity until symptoms resolve and CRP normalises", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb23', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB23e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB23e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old man with lung cancer develops increasing dyspnoea and light-headedness. BP is 80/50 mmHg, pulse 120/min, JVP raised with a prominent x descent and absent y descent, heart sounds muffled. The systolic BP falls by 18 mmHg during inspiration.

a) What is the diagnosis and what is Beck''s triad? (2 marks)', 'a) Cardiac tamponade (malignant pericardial effusion). Beck''s triad: hypotension, raised jugular venous pressure and muffled heart sounds.', null, '[{"point": "Cardiac tamponade", "marks": 1}, {"point": "Hypotension, raised JVP, muffled heart sounds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb24', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old man with lung cancer develops increasing dyspnoea and light-headedness. BP is 80/50 mmHg, pulse 120/min, JVP raised with a prominent x descent and absent y descent, heart sounds muffled. The systolic BP falls by 18 mmHg during inspiration.

b) Define pulsus paradoxus and explain its mechanism. (2 marks)', 'b) A fall in systolic pressure of more than 10 mmHg on inspiration. Increased venous return expands the right ventricle which, in a tight pericardial sac, pushes the septum toward the left ventricle, reducing its filling and stroke volume.', null, '[{"point": "Inspiratory fall in systolic BP >10 mmHg", "marks": 1}, {"point": "Inspiration enlarges RV, bulging septum into LV in a fixed-volume pericardium, lowering stroke volume", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb24', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old man with lung cancer develops increasing dyspnoea and light-headedness. BP is 80/50 mmHg, pulse 120/min, JVP raised with a prominent x descent and absent y descent, heart sounds muffled. The systolic BP falls by 18 mmHg during inspiration.

c) Describe the echocardiographic findings. (2 marks)', 'c) Pericardial effusion with diastolic collapse of the right atrium or ventricle, a dilated plethoric inferior vena cava and marked respiratory variation of mitral and tricuspid inflow.', null, '[{"point": "Pericardial effusion", "marks": 1}, {"point": "Right atrial/right ventricular diastolic collapse, plethoric IVC, exaggerated respiratory variation in flows", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb24', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB24c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB24c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB24c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB24c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old man with lung cancer develops increasing dyspnoea and light-headedness. BP is 80/50 mmHg, pulse 120/min, JVP raised with a prominent x descent and absent y descent, heart sounds muffled. The systolic BP falls by 18 mmHg during inspiration.

d) State the emergency treatment. (3 marks)', 'd) Urgent echocardiography-guided pericardiocentesis (or surgical drainage), supporting preload with IV fluids while preparing; avoid diuretics, vasodilators and positive-pressure ventilation. Send fluid for cytology and culture.', null, '[{"point": "Urgent echo-guided pericardiocentesis (or surgical drainage)", "marks": 1}, {"point": "IV fluids to maintain preload; avoid diuretics and vasodilators", "marks": 1}, {"point": "Send fluid for cytology, culture", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb24', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB24d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB24d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB24d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB24d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 50-year-old man with lung cancer develops increasing dyspnoea and light-headedness. BP is 80/50 mmHg, pulse 120/min, JVP raised with a prominent x descent and absent y descent, heart sounds muffled. The systolic BP falls by 18 mmHg during inspiration.

e) Name one other cause of tamponade. (1 mark)', 'e) Any one: tuberculosis, uraemia, trauma, aortic dissection, post-MI free wall rupture, post-cardiac surgery.', null, '[{"point": "Trauma, aortic dissection, post-MI rupture, TB, uraemia, post-cardiac surgery (any one)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb24', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB24e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB24e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 38-year-old man treated for tuberculosis two years ago has progressive ankle swelling and ascites. JVP is raised and rises on inspiration. A pericardial knock is heard early in diastole. Chest X-ray shows pericardial calcification.

a) Name the diagnosis and the sign that rises on inspiration. (2 marks)', 'a) Constrictive pericarditis; the paradoxical rise in JVP on inspiration is Kussmaul''s sign.', null, '[{"point": "Constrictive pericarditis", "marks": 1}, {"point": "Kussmaul sign (paradoxical rise in JVP on inspiration)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb25', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 38-year-old man treated for tuberculosis two years ago has progressive ankle swelling and ascites. JVP is raised and rises on inspiration. A pericardial knock is heard early in diastole. Chest X-ray shows pericardial calcification.

b) Describe the haemodynamic basis. (2 marks)', 'b) A thickened rigid pericardium stops ventricular filling after the initial rapid phase (the knock), causing equal diastolic pressures in all chambers and ventricular interdependence, hence systemic venous congestion.', null, '[{"point": "Rigid pericardium limits diastolic filling after early rapid filling", "marks": 1}, {"point": "Equalisation of diastolic pressures, ventricular interdependence", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb25', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 38-year-old man treated for tuberculosis two years ago has progressive ankle swelling and ascites. JVP is raised and rises on inspiration. A pericardial knock is heard early in diastole. Chest X-ray shows pericardial calcification.

c) Mention two causes in countries with high TB burden or elsewhere. (2 marks)', 'c) Tuberculosis (important in high-burden countries), previous cardiac surgery, mediastinal radiotherapy, viral/idiopathic pericarditis, connective tissue disease.', null, '[{"point": "Tuberculosis", "marks": 1}, {"point": "Post-cardiac surgery, radiotherapy, idiopathic/viral (any)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb25', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB25c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB25c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB25c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB25c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 38-year-old man treated for tuberculosis two years ago has progressive ankle swelling and ascites. JVP is raised and rises on inspiration. A pericardial knock is heard early in diastole. Chest X-ray shows pericardial calcification.

d) How can constriction be distinguished from restrictive cardiomyopathy? (2 marks)', 'd) Constriction shows pericardial thickening or calcification, septal bounce and marked respiratory variation in mitral and tricuspid flows; restriction has biatrial enlargement, thickened myocardium and little respiratory variation. CMR or catheterisation help in difficult cases.', null, '[{"point": "Constriction: septal bounce, pericardial thickening/calcification, respiratory variation of flows", "marks": 1}, {"point": "Restriction: biatrial enlargement, thick walls, no respiratory variation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb25', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB25d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB25d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB25d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB25d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 38-year-old man treated for tuberculosis two years ago has progressive ankle swelling and ascites. JVP is raised and rises on inspiration. A pericardial knock is heard early in diastole. Chest X-ray shows pericardial calcification.

e) State the definitive treatment. (2 marks)', 'e) Surgical pericardiectomy; diuretics for congestion and anti-tuberculous treatment if the cause is active TB.', null, '[{"point": "Pericardiectomy", "marks": 1}, {"point": "Diuretics for symptoms; anti-TB therapy if active TB", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2015 Pericardial Diseases Guidelines https://doi.org/10.1093/eurheartj/ehv318"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb25', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB25e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB25e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB25e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB25e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 3-month-old baby is brought with poor feeding, sweating on feeding and fast breathing. Weight gain is poor. There is a harsh pansystolic murmur at the left lower sternal edge with a thrill, and the chest X-ray shows cardiomegaly and plethoric lungs. Echo confirms a large perimembranous ventricular septal defect.

a) Explain the pathophysiology of the symptoms. (2 marks)', 'a) After birth the pulmonary vascular resistance falls, so blood shunts from left to right through the defect, increasing pulmonary flow and volume load on the left atrium and ventricle, causing heart failure.', null, '[{"point": "Left-to-right shunt increases pulmonary blood flow as pulmonary resistance falls after birth", "marks": 1}, {"point": "Volume overload of left heart and pulmonary congestion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb26', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 3-month-old baby is brought with poor feeding, sweating on feeding and fast breathing. Weight gain is poor. There is a harsh pansystolic murmur at the left lower sternal edge with a thrill, and the chest X-ray shows cardiomegaly and plethoric lungs. Echo confirms a large perimembranous ventricular septal defect.

b) List four clinical features of heart failure in an infant. (2 marks)', 'b) Fast breathing, difficulty and sweating on feeding, poor weight gain, tachycardia and hepatomegaly.', null, '[{"point": "Tachypnoea, poor feeding, sweating, failure to thrive, hepatomegaly, tachycardia (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb26', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 3-month-old baby is brought with poor feeding, sweating on feeding and fast breathing. Weight gain is poor. There is a harsh pansystolic murmur at the left lower sternal edge with a thrill, and the chest X-ray shows cardiomegaly and plethoric lungs. Echo confirms a large perimembranous ventricular septal defect.

c) State the initial medical management. (2 marks)', 'c) Diuretics such as furosemide (with spironolactone), an ACE inhibitor if needed, high-calorie feeds (nasogastric if required), and treating chest infections.', null, '[{"point": "Diuretics (furosemide), ACE inhibitor, high-calorie feeding", "marks": 1}, {"point": "Treat infections, monitoring", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb26', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB26c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB26c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 3-month-old baby is brought with poor feeding, sweating on feeding and fast breathing. Weight gain is poor. There is a harsh pansystolic murmur at the left lower sternal edge with a thrill, and the chest X-ray shows cardiomegaly and plethoric lungs. Echo confirms a large perimembranous ventricular septal defect.

d) Give the indications for surgical closure. (2 marks)', 'd) Heart failure or failure to thrive not controlled by medication, rising pulmonary artery pressures and a significant shunt (Qp:Qs above 1.5:1).', null, '[{"point": "Uncontrolled heart failure/failure to thrive despite therapy", "marks": 1}, {"point": "Rising pulmonary pressure; Qp:Qs >1.5", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb26', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB26d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB26d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB26d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB26d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 3-month-old baby is brought with poor feeding, sweating on feeding and fast breathing. Weight gain is poor. There is a harsh pansystolic murmur at the left lower sternal edge with a thrill, and the chest X-ray shows cardiomegaly and plethoric lungs. Echo confirms a large perimembranous ventricular septal defect.

e) Name the complication that follows if a large VSD is left untreated. (2 marks)', 'e) Eisenmenger syndrome: irreversible pulmonary vascular disease with reversal of the shunt to right-to-left and cyanosis.', null, '[{"point": "Eisenmenger syndrome (pulmonary vascular disease with reversal of shunt)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb26', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB26e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB26e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB26e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB26e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 6-year-old girl has a continuous machinery murmur below the left clavicle, bounding pulses and a wide pulse pressure. Echo shows a patent ductus arteriosus (PDA) 5 mm in diameter with left-to-right flow.

a) What is the ductus arteriosus and when does it normally close? (2 marks)', 'a) The ductus arteriosus is a fetal vessel connecting the pulmonary artery to the descending aorta; it normally closes functionally in the first days of life as oxygenation and falling prostaglandins constrict it.', null, '[{"point": "Fetal vessel connecting pulmonary artery to aorta", "marks": 1}, {"point": "Functional closure within hours to days after birth", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb27', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 6-year-old girl has a continuous machinery murmur below the left clavicle, bounding pulses and a wide pulse pressure. Echo shows a patent ductus arteriosus (PDA) 5 mm in diameter with left-to-right flow.

b) Explain why the murmur is continuous. (2 marks)', 'b) Aortic pressure is higher than pulmonary artery pressure in both systole and diastole, so blood flows through the duct throughout the cycle.', null, '[{"point": "Aortic pressure exceeds pulmonary in both systole and diastole so flow continues throughout cardiac cycle", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb27', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 6-year-old girl has a continuous machinery murmur below the left clavicle, bounding pulses and a wide pulse pressure. Echo shows a patent ductus arteriosus (PDA) 5 mm in diameter with left-to-right flow.

c) Name two complications of an untreated large PDA. (2 marks)', 'c) Heart failure, pulmonary hypertension with Eisenmenger syndrome (differential cyanosis) and infective endarteritis.', null, '[{"point": "Heart failure, pulmonary hypertension/Eisenmenger syndrome, infective endarteritis (any two)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb27', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB27c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB27c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB27c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB27c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 6-year-old girl has a continuous machinery murmur below the left clavicle, bounding pulses and a wide pulse pressure. Echo shows a patent ductus arteriosus (PDA) 5 mm in diameter with left-to-right flow.

d) Describe treatment options in a child and in a premature infant. (3 marks)', 'd) In a child, transcatheter closure with a coil or occluder (or surgical ligation) is curative. In premature infants, a prostaglandin synthesis inhibitor (indomethacin or ibuprofen) or paracetamol can close it. Conversely, prostaglandin E1 is used to keep the duct open in duct-dependent congenital lesions.', null, '[{"point": "Child: transcatheter device (coil/occluder) closure, or surgical ligation", "marks": 1}, {"point": "Premature baby: ibuprofen or indomethacin/paracetamol to close", "marks": 1}, {"point": "Prostaglandin E1 to keep it open in duct-dependent lesions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb27', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB27d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB27d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB27d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB27d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 6-year-old girl has a continuous machinery murmur below the left clavicle, bounding pulses and a wide pulse pressure. Echo shows a patent ductus arteriosus (PDA) 5 mm in diameter with left-to-right flow.

e) Name the type of cyanosis seen in Eisenmenger PDA. (1 mark)', 'e) Differential cyanosis: toes cyanosed and clubbed but fingers spared.', null, '[{"point": "Differential cyanosis: lower limbs cyanosed, upper limbs pink", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb27', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB27e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB27e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 2-year-old boy becomes deeply cyanosed and irritable after crying, then squats after walking. Examination shows central cyanosis, finger clubbing, a harsh ejection systolic murmur at the left upper sternal edge and a single loud S2. Chest X-ray shows a boot-shaped heart with oligaemic lungs.

a) State the diagnosis and its four components. (2 marks)', 'a) Tetralogy of Fallot: ventricular septal defect, right ventricular outflow obstruction (pulmonary stenosis), overriding aorta and right ventricular hypertrophy.', null, '[{"point": "Tetralogy of Fallot", "marks": 1}, {"point": "VSD, pulmonary stenosis (RVOT obstruction), overriding aorta, right ventricular hypertrophy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb28', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 2-year-old boy becomes deeply cyanosed and irritable after crying, then squats after walking. Examination shows central cyanosis, finger clubbing, a harsh ejection systolic murmur at the left upper sternal edge and a single loud S2. Chest X-ray shows a boot-shaped heart with oligaemic lungs.

b) Explain why squatting relieves symptoms. (2 marks)', 'b) Squatting increases systemic vascular resistance and venous return changes, reducing the right-to-left shunt across the VSD and sending more blood to the lungs.', null, '[{"point": "Squatting raises systemic vascular resistance and reduces right-to-left shunt", "marks": 1}, {"point": "Increases pulmonary blood flow", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb28', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 2-year-old boy becomes deeply cyanosed and irritable after crying, then squats after walking. Examination shows central cyanosis, finger clubbing, a harsh ejection systolic murmur at the left upper sternal edge and a single loud S2. Chest X-ray shows a boot-shaped heart with oligaemic lungs.

c) Describe the management of a hypercyanotic (tet) spell. (3 marks)', 'c) Place in knee-chest position, give oxygen and calm the child; morphine for sedation, IV fluid bolus, IV propranolol or esmolol, a vasoconstrictor such as phenylephrine to raise systemic resistance, correct acidosis, and arrange urgent surgery if refractory.', null, '[{"point": "Knee-chest position, calm, oxygen", "marks": 1}, {"point": "IV fluids, morphine/sedation", "marks": 1}, {"point": "Beta-blocker (propranolol), phenylephrine to raise SVR; bicarbonate if acidotic", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb28', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB28c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB28c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB28c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB28c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 2-year-old boy becomes deeply cyanosed and irritable after crying, then squats after walking. Examination shows central cyanosis, finger clubbing, a harsh ejection systolic murmur at the left upper sternal edge and a single loud S2. Chest X-ray shows a boot-shaped heart with oligaemic lungs.

d) State the definitive treatment. (2 marks)', 'd) Complete intracardiac repair (closing the VSD and relieving the outflow obstruction) usually in the first year of life; a modified Blalock-Taussig shunt may be used as a bridge.', null, '[{"point": "Complete surgical repair (VSD patch closure and relief of RVOT) in infancy", "marks": 1}, {"point": "Palliative Blalock-Taussig shunt if unsuitable", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb28', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB28d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB28d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB28d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB28d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 2-year-old boy becomes deeply cyanosed and irritable after crying, then squats after walking. Examination shows central cyanosis, finger clubbing, a harsh ejection systolic murmur at the left upper sternal edge and a single loud S2. Chest X-ray shows a boot-shaped heart with oligaemic lungs.

e) Name one long-term complication after repair. (1 mark)', 'e) Pulmonary regurgitation with right ventricular dilatation, ventricular arrhythmias or the need for pulmonary valve replacement.', null, '[{"point": "Pulmonary regurgitation, arrhythmias, RV dilatation, need for pulmonary valve replacement", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb28', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB28e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB28e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 17-year-old boy found to have hypertension (BP 170/90 mmHg in the right arm) at a school check-up. Examination shows weak, delayed femoral pulses, blood pressure of 100/70 mmHg in the legs, and a systolic murmur heard over the back.

a) State the likely diagnosis and the site. (2 marks)', 'a) Coarctation of the aorta, typically at the aortic isthmus just beyond the origin of the left subclavian artery near the ductus.', null, '[{"point": "Coarctation of the aorta", "marks": 1}, {"point": "Juxta-ductal area of the descending aorta, distal to left subclavian artery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb29', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 17-year-old boy found to have hypertension (BP 170/90 mmHg in the right arm) at a school check-up. Examination shows weak, delayed femoral pulses, blood pressure of 100/70 mmHg in the legs, and a systolic murmur heard over the back.

b) Explain the clinical signs. (2 marks)', 'b) Upper limb hypertension with weak, delayed femoral pulses (radio-femoral delay) and lower leg BP lower than arm; collateral vessels produce murmurs over the back.', null, '[{"point": "Radio-femoral delay and weak femoral pulses", "marks": 1}, {"point": "Arm-leg BP difference >20 mmHg, collateral murmurs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb29', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 17-year-old boy found to have hypertension (BP 170/90 mmHg in the right arm) at a school check-up. Examination shows weak, delayed femoral pulses, blood pressure of 100/70 mmHg in the legs, and a systolic murmur heard over the back.

c) List two chest X-ray findings. (2 marks)', 'c) Rib notching of the inferior margins from collateral intercostal arteries, and the ''3'' sign at the aortic knuckle.', null, '[{"point": "Rib notching (inferior margins)", "marks": 1}, {"point": "''3'' sign of aorta, cardiomegaly", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb29', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB29c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB29c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB29c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB29c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 17-year-old boy found to have hypertension (BP 170/90 mmHg in the right arm) at a school check-up. Examination shows weak, delayed femoral pulses, blood pressure of 100/70 mmHg in the legs, and a systolic murmur heard over the back.

d) State two complications. (2 marks)', 'd) Left ventricular failure, aortic dissection, cerebral haemorrhage from berry aneurysm, infective endocarditis, early coronary artery disease.', null, '[{"point": "Aortic dissection/rupture, intracerebral (berry aneurysm) haemorrhage, endocarditis, heart failure, premature coronary disease (any two)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb29', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB29d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB29d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB29d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB29d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 17-year-old boy found to have hypertension (BP 170/90 mmHg in the right arm) at a school check-up. Examination shows weak, delayed femoral pulses, blood pressure of 100/70 mmHg in the legs, and a systolic murmur heard over the back.

e) State the treatment. (2 marks)', 'e) Percutaneous balloon angioplasty with stenting or surgical repair, with long-term blood pressure control and follow-up.', null, '[{"point": "Balloon angioplasty with stent or surgical repair", "marks": 1}, {"point": "Control BP", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 Adult Congenital Heart Disease Guidelines https://doi.org/10.1093/eurheartj/ehaa554"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb29', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB29e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB29e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB29e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB29e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 32-year-old woman with a known large atrial septal defect that was never repaired now reports blue lips and breathlessness. SpO2 is 82% on air, with finger clubbing, a loud P2 and a right ventricular heave. Echo shows a bidirectional shunt and estimated pulmonary artery systolic pressure of 95 mmHg.

a) Name the syndrome and explain the mechanism. (2 marks)', 'a) Eisenmenger syndrome: chronic left-to-right shunt exposes the lungs to high flow and pressure, causing irreversible vascular remodelling; pulmonary resistance rises above systemic and the shunt reverses to right-to-left.', null, '[{"point": "Eisenmenger syndrome", "marks": 1}, {"point": "Long-standing left-to-right shunt causes pulmonary vascular remodelling; pulmonary resistance exceeds systemic, shunt reverses", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/ERS 2022 Pulmonary Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehac237"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb30', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB30a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB30a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 32-year-old woman with a known large atrial septal defect that was never repaired now reports blue lips and breathlessness. SpO2 is 82% on air, with finger clubbing, a loud P2 and a right ventricular heave. Echo shows a bidirectional shunt and estimated pulmonary artery systolic pressure of 95 mmHg.

b) List three complications. (2 marks)', 'b) Secondary erythrocytosis, hyperviscosity, haemoptysis, paradoxical embolism or stroke, brain abscess, arrhythmias, gout and endocarditis.', null, '[{"point": "Cyanosis with erythrocytosis, hyperviscosity, haemoptysis, paradoxical emboli/stroke, brain abscess, arrhythmia, gout (any three)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/ERS 2022 Pulmonary Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehac237"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb30', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB30b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB30b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 32-year-old woman with a known large atrial septal defect that was never repaired now reports blue lips and breathlessness. SpO2 is 82% on air, with finger clubbing, a loud P2 and a right ventricular heave. Echo shows a bidirectional shunt and estimated pulmonary artery systolic pressure of 95 mmHg.

c) Why is closing the defect now contraindicated? (2 marks)', 'c) With fixed high pulmonary resistance the right-to-left shunt decompresses the right heart; closing it would precipitate right heart failure.', null, '[{"point": "Shunt acts as a pressure release for the failing right ventricle", "marks": 1}, {"point": "Closure would cause right heart failure and death", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/ERS 2022 Pulmonary Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehac237"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb30', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB30c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB30c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB30c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB30c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 32-year-old woman with a known large atrial septal defect that was never repaired now reports blue lips and breathlessness. SpO2 is 82% on air, with finger clubbing, a loud P2 and a right ventricular heave. Echo shows a bidirectional shunt and estimated pulmonary artery systolic pressure of 95 mmHg.

d) Explain the advice and therapy. (3 marks)', 'd) Pregnancy is contraindicated (very high maternal mortality); avoid dehydration, strenuous exertion and high altitude, treat iron deficiency, and avoid IV air bubbles with filters. Targeted pulmonary vasodilators (endothelin antagonists, sildenafil) help; heart-lung transplantation is a last option.', null, '[{"point": "Avoid pregnancy (maternal mortality high), dehydration, altitude, smoking; iron deficiency treated carefully", "marks": 1}, {"point": "Pulmonary vasodilators (bosentan, sildenafil) improve symptoms", "marks": 1}, {"point": "Heart-lung transplant in selected", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/ERS 2022 Pulmonary Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehac237"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb30', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB30d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB30d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB30d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB30d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 32-year-old woman with a known large atrial septal defect that was never repaired now reports blue lips and breathlessness. SpO2 is 82% on air, with finger clubbing, a loud P2 and a right ventricular heave. Echo shows a bidirectional shunt and estimated pulmonary artery systolic pressure of 95 mmHg.

e) Define pulmonary hypertension (2022 ESC/ERS). (1 mark)', 'e) Mean pulmonary artery pressure greater than 20 mmHg at rest on right heart catheterisation.', null, '[{"point": "Mean pulmonary artery pressure >20 mmHg at rest", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/ERS 2022 Pulmonary Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehac237"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb30', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB30e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB30e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman returns from a long-haul flight and develops sudden pleuritic chest pain and breathlessness. Pulse 116/min, BP 118/74 mmHg, SpO2 90% on air, with a swollen, tender left calf. ECG shows sinus tachycardia only.

a) List the risk factors for venous thromboembolism in her. (2 marks)', 'a) Prolonged immobility (travel), combined oral contraceptive or hormone therapy, pregnancy or postpartum, obesity, malignancy, major surgery or trauma, thrombophilia.', null, '[{"point": "Immobility/long travel", "marks": 1}, {"point": "Oestrogen use, pregnancy, obesity, malignancy, thrombophilia, surgery/trauma (any)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Acute Pulmonary Embolism Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb31', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB31a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB31a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman returns from a long-haul flight and develops sudden pleuritic chest pain and breathlessness. Pulse 116/min, BP 118/74 mmHg, SpO2 90% on air, with a swollen, tender left calf. ECG shows sinus tachycardia only.

b) Use the Wells score to estimate probability; state three items scoring points. (2 marks)', 'b) Wells items: clinical signs of DVT (3), PE as likely as or more likely than other diagnosis (3), heart rate above 100 (1.5), recent immobilisation or surgery (1.5), previous DVT/PE (1.5), haemoptysis (1), malignancy (1). With a high probability go directly to imaging.', null, '[{"point": "Clinical signs of DVT, PE most likely diagnosis, heart rate >100, immobilisation/surgery, previous VTE, haemoptysis, malignancy", "marks": 1}, {"point": "Dichotomised score decides D-dimer or CTPA", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Acute Pulmonary Embolism Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb31', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB31b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB31b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman returns from a long-haul flight and develops sudden pleuritic chest pain and breathlessness. Pulse 116/min, BP 118/74 mmHg, SpO2 90% on air, with a swollen, tender left calf. ECG shows sinus tachycardia only.

c) Which investigation confirms PE? (2 marks)', 'c) CT pulmonary angiography (V/Q scan if contrast is unsuitable); leg compression ultrasound can support the diagnosis.', null, '[{"point": "CT pulmonary angiography", "marks": 1}, {"point": "V/Q scan if contrast contraindicated; leg Doppler", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Acute Pulmonary Embolism Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb31', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB31c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB31c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB31c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB31c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman returns from a long-haul flight and develops sudden pleuritic chest pain and breathlessness. Pulse 116/min, BP 118/74 mmHg, SpO2 90% on air, with a swollen, tender left calf. ECG shows sinus tachycardia only.

d) Describe the treatment in a haemodynamically stable patient. (2 marks)', 'd) Immediate anticoagulation (low molecular weight heparin or fondaparinux, or start a DOAC directly), continuing oral anticoagulation (DOAC preferred) for at least 3 months, longer if unprovoked.', null, '[{"point": "Anticoagulation: LMWH/fondaparinux, then DOAC or warfarin", "marks": 1}, {"point": "Minimum 3 months", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Acute Pulmonary Embolism Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb31', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB31d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB31d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB31d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB31d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 45-year-old woman returns from a long-haul flight and develops sudden pleuritic chest pain and breathlessness. Pulse 116/min, BP 118/74 mmHg, SpO2 90% on air, with a swollen, tender left calf. ECG shows sinus tachycardia only.

e) What is the treatment for high-risk (massive) PE with shock? (2 marks)', 'e) Unfractionated heparin with systemic thrombolysis (e.g. alteplase 100 mg over 2 hours); if contraindicated or failed, surgical embolectomy or catheter-directed treatment.', null, '[{"point": "Systemic thrombolysis (alteplase 100 mg over 2 h) with UFH", "marks": 1}, {"point": "Surgical/catheter embolectomy if contraindicated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Acute Pulmonary Embolism Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb31', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB31e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB31e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB31e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB31e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old hypertensive man has sudden severe tearing chest pain radiating to the back. BP is 190/110 mmHg in the right arm and 150/90 mmHg in the left arm. A new diastolic murmur is heard. CT angiography shows a dissection flap involving the ascending aorta.

a) Classify the dissection and name the system used. (2 marks)', 'a) Stanford type A (involving the ascending aorta; DeBakey type I or II).', null, '[{"point": "Stanford type A (DeBakey type I/II) involving the ascending aorta", "marks": 1}, {"point": "Stanford A/B and DeBakey I-III", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb32', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB32a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB32a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old hypertensive man has sudden severe tearing chest pain radiating to the back. BP is 190/110 mmHg in the right arm and 150/90 mmHg in the left arm. A new diastolic murmur is heard. CT angiography shows a dissection flap involving the ascending aorta.

b) State two predisposing factors and two complications. (2 marks)', 'b) Predisposing: hypertension, Marfan syndrome and other connective tissue disease, bicuspid aortic valve. Complications: aortic regurgitation, tamponade, coronary or cerebral ischaemia, limb and mesenteric ischaemia.', null, '[{"point": "Hypertension, Marfan/Ehlers-Danlos, bicuspid valve, pregnancy", "marks": 1}, {"point": "Aortic regurgitation, tamponade, MI, stroke, limb/visceral ischaemia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb32', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB32b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB32b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old hypertensive man has sudden severe tearing chest pain radiating to the back. BP is 190/110 mmHg in the right arm and 150/90 mmHg in the left arm. A new diastolic murmur is heard. CT angiography shows a dissection flap involving the ascending aorta.

c) Describe immediate medical therapy. (2 marks)', 'c) Opioid analgesia and an IV beta-blocker (esmolol or labetalol) to heart rate below 60 and systolic BP 100-120 mmHg, adding a vasodilator if needed after beta-blockade; avoid pure vasodilators alone.', null, '[{"point": "Strong analgesia (opioid)", "marks": 1}, {"point": "IV beta-blocker (e.g. esmolol/labetalol) to heart rate <60 and SBP 100-120 mmHg", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb32', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB32c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB32c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB32c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB32c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old hypertensive man has sudden severe tearing chest pain radiating to the back. BP is 190/110 mmHg in the right arm and 150/90 mmHg in the left arm. A new diastolic murmur is heard. CT angiography shows a dissection flap involving the ascending aorta.

d) What is the definitive management? (2 marks)', 'd) Immediate open surgery for type A dissection; uncomplicated type B is managed medically, with endovascular stent-grafting if complicated.', null, '[{"point": "Emergency surgical repair of the ascending aorta (Type A)", "marks": 1}, {"point": "Type B uncomplicated: medical therapy; complicated: endovascular stent graft", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb32', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB32d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB32d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB32d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB32d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 55-year-old hypertensive man has sudden severe tearing chest pain radiating to the back. BP is 190/110 mmHg in the right arm and 150/90 mmHg in the left arm. A new diastolic murmur is heard. CT angiography shows a dissection flap involving the ascending aorta.

e) Name two investigations other than CT. (2 marks)', 'e) Transoesophageal echo, MR angiography; chest X-ray may show a widened mediastinum.', null, '[{"point": "Transoesophageal echocardiography", "marks": 1}, {"point": "MRI aortography; chest X-ray widening of mediastinum; D-dimer (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb32', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB32e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB32e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB32e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB32e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man who smokes undergoes an abdominal ultrasound for a different reason, which shows an infrarenal aortic aneurysm of 5.8 cm. He has no symptoms.

a) Define abdominal aortic aneurysm. (1 mark)', 'a) A permanent localised dilatation of the abdominal aorta to 3 cm or more (more than 50% above normal).', null, '[{"point": "Permanent localised dilatation of aorta ≥3 cm (or >50% of normal)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb33', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB33a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB33a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man who smokes undergoes an abdominal ultrasound for a different reason, which shows an infrarenal aortic aneurysm of 5.8 cm. He has no symptoms.

b) List four risk factors. (2 marks)', 'b) Increasing age, male sex, smoking, hypertension, atherosclerosis and family history.', null, '[{"point": "Age, male sex, smoking, hypertension, family history, atherosclerosis (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb33', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB33b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB33b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man who smokes undergoes an abdominal ultrasound for a different reason, which shows an infrarenal aortic aneurysm of 5.8 cm. He has no symptoms.

c) What are the indications for repair? (2 marks)', 'c) Diameter of 5.5 cm or more in men (5.0 cm or more in women), rapid expansion above 10 mm per year, or symptoms (pain, tenderness).', null, '[{"point": "Diameter ≥5.5 cm in men (≥5.0 cm in women)", "marks": 1}, {"point": "Rapid growth >10 mm/year or symptomatic", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb33', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB33c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB33c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB33c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB33c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man who smokes undergoes an abdominal ultrasound for a different reason, which shows an infrarenal aortic aneurysm of 5.8 cm. He has no symptoms.

d) Compare open repair and EVAR. (3 marks)', 'd) Endovascular repair has lower perioperative mortality and recovery time but needs suitable anatomy, lifelong imaging surveillance and carries endoleak and reintervention risk; open surgery is more durable but has a higher early risk.', null, '[{"point": "EVAR: lower early mortality, shorter stay, requires suitable anatomy and lifelong surveillance (endoleak, reintervention)", "marks": 2}, {"point": "Open: more durable, higher perioperative risk", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb33', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB33d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB33d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB33d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB33d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 68-year-old man who smokes undergoes an abdominal ultrasound for a different reason, which shows an infrarenal aortic aneurysm of 5.8 cm. He has no symptoms.

e) Describe the presentation and management of rupture. (2 marks)', 'e) Sudden severe abdominal or back pain, hypotension and a pulsatile mass; immediate resuscitation with permissive hypotension and emergency open or endovascular repair.', null, '[{"point": "Sudden severe abdominal/back pain, shock, pulsatile mass", "marks": 1}, {"point": "Immediate surgery/EVAR, permissive hypotension", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179 ; ESC 2014 Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehu281"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb33', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB33e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB33e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB33e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB33e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 63-year-old diabetic smoker has cramping pain in the right calf after walking 150 metres, relieved by rest within five minutes. The right foot pulses are absent and the ankle-brachial index (ABI) is 0.6.

a) What is the diagnosis and the meaning of an ABI of 0.6? (2 marks)', 'a) Intermittent claudication from peripheral arterial disease. An ABI below 0.9 confirms PAD; 0.6 indicates moderate disease.', null, '[{"point": "Peripheral artery disease with intermittent claudication", "marks": 1}, {"point": "ABI <0.9 abnormal; 0.4-0.9 moderate disease", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb34', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB34a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB34a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 63-year-old diabetic smoker has cramping pain in the right calf after walking 150 metres, relieved by rest within five minutes. The right foot pulses are absent and the ankle-brachial index (ABI) is 0.6.

b) Name the Fontaine stages. (2 marks)', 'b) Stage I asymptomatic; stage II intermittent claudication; stage III rest pain; stage IV tissue loss (ulcer or gangrene).', null, '[{"point": "I asymptomatic, II claudication, III rest pain, IV ulceration/gangrene", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb34', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB34b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB34b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 63-year-old diabetic smoker has cramping pain in the right calf after walking 150 metres, relieved by rest within five minutes. The right foot pulses are absent and the ankle-brachial index (ABI) is 0.6.

c) List the principles of medical management. (3 marks)', 'c) Stop smoking, supervised walking exercise, antiplatelet therapy, a statin to reach lipid goals, blood pressure and glycaemic control and daily foot care.', null, '[{"point": "Stop smoking, supervised exercise programme", "marks": 1}, {"point": "Antiplatelet (aspirin or clopidogrel) and high-intensity statin", "marks": 1}, {"point": "Control BP and diabetes; foot care", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb34', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB34c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB34c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB34c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB34c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 63-year-old diabetic smoker has cramping pain in the right calf after walking 150 metres, relieved by rest within five minutes. The right foot pulses are absent and the ankle-brachial index (ABI) is 0.6.

d) What are the signs of critical limb ischaemia? (2 marks)', 'd) Ischaemic rest pain for more than two weeks, non-healing ulcers or gangrene due to chronic arterial disease, with low ankle pressure.', null, '[{"point": "Rest pain >2 weeks, non-healing ulcer or gangrene", "marks": 1}, {"point": "Ankle pressure <50 mmHg", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb34', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB34d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB34d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB34d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB34d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 63-year-old diabetic smoker has cramping pain in the right calf after walking 150 metres, relieved by rest within five minutes. The right foot pulses are absent and the ankle-brachial index (ABI) is 0.6.

e) Name one revascularisation option. (1 mark)', 'e) Percutaneous angioplasty with or without stent, or surgical bypass grafting.', null, '[{"point": "Angioplasty/stenting or bypass graft", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Peripheral Arterial and Aortic Diseases Guidelines https://doi.org/10.1093/eurheartj/ehae179"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb34', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB34e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB34e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man presents with severe headache, blurred vision and confusion. BP is 230/130 mmHg. Fundoscopy shows flame haemorrhages and papilloedema. Urine shows protein and blood.

a) Define hypertensive emergency and distinguish it from urgency. (2 marks)', 'a) A hypertensive emergency is a severe rise in BP (usually above 180/120 mmHg) with acute target-organ damage; in urgency there is no acute organ injury.', null, '[{"point": "Severe BP elevation (usually >180/120) with acute target-organ damage", "marks": 1}, {"point": "Urgency has no acute organ damage", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb35', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB35a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB35a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man presents with severe headache, blurred vision and confusion. BP is 230/130 mmHg. Fundoscopy shows flame haemorrhages and papilloedema. Urine shows protein and blood.

b) Name four types of acute target organ damage. (2 marks)', 'b) Hypertensive encephalopathy, intracerebral haemorrhage or stroke, acute coronary syndrome, acute pulmonary oedema, aortic dissection, acute kidney injury and eclampsia.', null, '[{"point": "Hypertensive encephalopathy, stroke, acute pulmonary oedema, ACS, aortic dissection, acute kidney injury, eclampsia (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb35', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB35b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB35b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man presents with severe headache, blurred vision and confusion. BP is 230/130 mmHg. Fundoscopy shows flame haemorrhages and papilloedema. Urine shows protein and blood.

c) Describe the initial management and the BP target. (3 marks)', 'c) Admit to a monitored unit and give a titratable IV drug (labetalol, nicardipine, GTN or sodium nitroprusside depending on the organ affected). Lower the mean arterial pressure by no more than about 25% in the first hour, then towards 160/100 mmHg over 2-6 hours; exceptions are aortic dissection (rapid lowering) and acute ischaemic stroke.', null, '[{"point": "Admit to high-dependency unit, arterial BP monitoring", "marks": 1}, {"point": "IV agents (labetalol, nicardipine, nitroprusside, GTN)", "marks": 1}, {"point": "Reduce MAP by no more than 25% in first hour, then to 160/100 in 2-6 h", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb35', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB35c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB35c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB35c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB35c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man presents with severe headache, blurred vision and confusion. BP is 230/130 mmHg. Fundoscopy shows flame haemorrhages and papilloedema. Urine shows protein and blood.

d) Why should oral nifedipine capsules or excessive rapid reduction be avoided? (2 marks)', 'd) Autoregulation curves are shifted in chronic hypertension, so abrupt falls in BP can cause cerebral, renal or myocardial ischaemia.', null, '[{"point": "Abrupt fall causes cerebral/renal/coronary hypoperfusion because autoregulation shifted", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb35', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB35d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB35d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB35d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB35d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old man presents with severe headache, blurred vision and confusion. BP is 230/130 mmHg. Fundoscopy shows flame haemorrhages and papilloedema. Urine shows protein and blood.

e) Mention one investigation to identify the cause. (1 mark)', 'e) Any one of: urea and creatinine with urinalysis, renal ultrasound, aldosterone-renin ratio, plasma metanephrines, drug history.', null, '[{"point": "Renal function/ urine, plasma metanephrines, renin-aldosterone, renal artery imaging (any one)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb35', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB35e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB35e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 34-year-old woman is found to have BP 175/105 mmHg on three occasions despite three antihypertensive drugs at full doses including a diuretic. She has muscle weakness. Serum potassium is 2.9 mmol/L, sodium 145 mmol/L.

a) Define resistant hypertension. (2 marks)', 'a) Uncontrolled BP despite three drugs of different classes (including a diuretic) at optimal tolerated doses, after excluding non-adherence and white-coat effect.', null, '[{"point": "BP above target despite three drugs at optimal doses including a diuretic", "marks": 1}, {"point": "Adherence and white-coat effect excluded", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb36', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB36a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB36a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 34-year-old woman is found to have BP 175/105 mmHg on three occasions despite three antihypertensive drugs at full doses including a diuretic. She has muscle weakness. Serum potassium is 2.9 mmol/L, sodium 145 mmol/L.

b) Suggest the most likely secondary cause and the mechanism. (2 marks)', 'b) Primary aldosteronism (adrenal adenoma or hyperplasia): excess aldosterone causes sodium and water retention with potassium loss, hypertension and low potassium.', null, '[{"point": "Primary aldosteronism (Conn syndrome)", "marks": 1}, {"point": "Excess aldosterone causes sodium retention, hypertension and K loss", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb36', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB36b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB36b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 34-year-old woman is found to have BP 175/105 mmHg on three occasions despite three antihypertensive drugs at full doses including a diuretic. She has muscle weakness. Serum potassium is 2.9 mmol/L, sodium 145 mmol/L.

c) Which screening and confirmatory tests are used? (2 marks)', 'c) Plasma aldosterone-to-renin ratio screening (after correcting potassium), confirmatory saline suppression test, then adrenal CT and adrenal vein sampling to lateralise.', null, '[{"point": "Plasma aldosterone-renin ratio", "marks": 1}, {"point": "Confirmatory suppression test; adrenal CT and adrenal vein sampling", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb36', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB36c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB36c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB36c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB36c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 34-year-old woman is found to have BP 175/105 mmHg on three occasions despite three antihypertensive drugs at full doses including a diuretic. She has muscle weakness. Serum potassium is 2.9 mmol/L, sodium 145 mmol/L.

d) Give four other secondary causes of hypertension. (2 marks)', 'd) Chronic kidney disease, renal artery stenosis, phaeochromocytoma, Cushing syndrome, coarctation, thyroid disease, obstructive sleep apnoea and drugs (NSAIDs, oral contraceptives).', null, '[{"point": "Renal parenchymal disease, renal artery stenosis, phaeochromocytoma, Cushing, coarctation, thyroid, sleep apnoea, drugs (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb36', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB36d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB36d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB36d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB36d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 34-year-old woman is found to have BP 175/105 mmHg on three occasions despite three antihypertensive drugs at full doses including a diuretic. She has muscle weakness. Serum potassium is 2.9 mmol/L, sodium 145 mmol/L.

e) State the specific treatment. (2 marks)', 'e) Spironolactone or eplerenone, with laparoscopic adrenalectomy for a unilateral adenoma.', null, '[{"point": "Spironolactone/eplerenone", "marks": 1}, {"point": "Adrenalectomy for unilateral adenoma", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 Elevated Blood Pressure and Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178 (target 120-129 systolic; confirmed by search summaries)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb36', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB36e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB36e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB36e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB36e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 52-year-old non-smoking man has no previous heart disease. His BP is 142/88 mmHg, BMI 29, fasting LDL cholesterol 4.4 mmol/L, HbA1c 5.7%. His father had a heart attack at age 48. A community health worker asks how to estimate his risk and what to advise.

a) Name two cardiovascular risk scores and the main variables they use. (2 marks)', 'a) SCORE2, Framingham or WHO/ISH risk charts use age, sex, smoking status, systolic blood pressure, lipids and diabetes to estimate the 10-year risk.', null, '[{"point": "SCORE2, Framingham or WHO/ISH charts", "marks": 1}, {"point": "Age, sex, smoking, systolic BP, cholesterol, diabetes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EAS 2019 Dyslipidaemia Guidelines https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2021 CVD Prevention Guidelines https://doi.org/10.1093/eurheartj/ehab484"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb37', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB37a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB37a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB37a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB37a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 52-year-old non-smoking man has no previous heart disease. His BP is 142/88 mmHg, BMI 29, fasting LDL cholesterol 4.4 mmol/L, HbA1c 5.7%. His father had a heart attack at age 48. A community health worker asks how to estimate his risk and what to advise.

b) Classify cardiovascular risk categories (ESC) and give the LDL-C goals. (3 marks)', 'b) ESC/EAS 2019 goals: very high risk, LDL-C below 1.4 mmol/L (55 mg/dL) with at least 50% reduction; high risk below 1.8 mmol/L (70 mg/dL); moderate risk below 2.6 mmol/L (100 mg/dL); low risk below 3.0 mmol/L (116 mg/dL).', null, '[{"point": "Very high <1.4 mmol/L (55 mg/dL)", "marks": 1}, {"point": "High <1.8 mmol/L (70 mg/dL)", "marks": 1}, {"point": "Moderate <2.6 mmol/L (100 mg/dL); low <3.0 mmol/L (116 mg/dL)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EAS 2019 Dyslipidaemia Guidelines https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2021 CVD Prevention Guidelines https://doi.org/10.1093/eurheartj/ehab484"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb37', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB37b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB37b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB37b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB37b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 52-year-old non-smoking man has no previous heart disease. His BP is 142/88 mmHg, BMI 29, fasting LDL cholesterol 4.4 mmol/L, HbA1c 5.7%. His father had a heart attack at age 48. A community health worker asks how to estimate his risk and what to advise.

c) List four lifestyle recommendations. (2 marks)', 'c) Stop tobacco, limit salt to under 5 g/day, eat vegetables, fruit and wholegrain with less saturated fat, lose weight, take at least 150 minutes of moderate activity weekly, and limit alcohol.', null, '[{"point": "Stop tobacco/ avoid, reduce salt (<5 g/day), healthy diet, weight loss, 150 min/week moderate exercise, limit alcohol (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EAS 2019 Dyslipidaemia Guidelines https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2021 CVD Prevention Guidelines https://doi.org/10.1093/eurheartj/ehab484"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb37', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB37c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB37c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB37c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB37c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 52-year-old non-smoking man has no previous heart disease. His BP is 142/88 mmHg, BMI 29, fasting LDL cholesterol 4.4 mmol/L, HbA1c 5.7%. His father had a heart attack at age 48. A community health worker asks how to estimate his risk and what to advise.

d) When are statins indicated for primary prevention? (2 marks)', 'd) When 10-year risk is high or LDL-C is markedly raised, in diabetes with additional risk, and in familial hypercholesterolaemia, after lifestyle advice.', null, '[{"point": "High 10-year risk or LDL persistently high; diabetes with other risk factors", "marks": 1}, {"point": "Familial hypercholesterolaemia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EAS 2019 Dyslipidaemia Guidelines https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2021 CVD Prevention Guidelines https://doi.org/10.1093/eurheartj/ehab484"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb37', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB37d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB37d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB37d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB37d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 52-year-old non-smoking man has no previous heart disease. His BP is 142/88 mmHg, BMI 29, fasting LDL cholesterol 4.4 mmol/L, HbA1c 5.7%. His father had a heart attack at age 48. A community health worker asks how to estimate his risk and what to advise.

e) What does a family history of premature coronary disease mean? (1 mark)', 'e) A risk-enhancing factor: coronary disease in a first-degree male relative before age 55 or female relative before 65.', null, '[{"point": "Risk modifier: first-degree male <55 or female <65 years", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/EAS 2019 Dyslipidaemia Guidelines https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2021 CVD Prevention Guidelines https://doi.org/10.1093/eurheartj/ehab484"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb37', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB37e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB37e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old woman has chest tightness on climbing two flights of stairs for the last two months, relieved by rest. She has hypertension and dyslipidaemia. Resting ECG and echocardiogram are normal.

a) Describe the three features of typical angina. (2 marks)', 'a) Typical angina has a characteristic retrosternal discomfort, is provoked by exertion or emotional stress, and is relieved by rest or glyceryl trinitrate.', null, '[{"point": "Retrosternal discomfort of characteristic quality and duration", "marks": 1}, {"point": "Provoked by exertion or emotion; Relieved by rest or nitrates within minutes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb38', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB38a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB38a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB38a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB38a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old woman has chest tightness on climbing two flights of stairs for the last two months, relieved by rest. She has hypertension and dyslipidaemia. Resting ECG and echocardiogram are normal.

b) Classify it using the Canadian Cardiovascular Society grading. (2 marks)', 'b) Class I angina only with strenuous exertion; class II with ordinary activity (walking two blocks or climbing more than one flight); class III with less than ordinary activity (one flight); class IV with any activity or at rest. Her symptoms are CCS class III.', null, '[{"point": "Class I only strenuous exertion; II walking >2 blocks/climbing >1 flight; III 1-2 blocks/one flight; IV any activity or at rest", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb38', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB38b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB38b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB38b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB38b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old woman has chest tightness on climbing two flights of stairs for the last two months, relieved by rest. She has hypertension and dyslipidaemia. Resting ECG and echocardiogram are normal.

c) Name two non-invasive tests to diagnose obstructive coronary disease. (2 marks)', 'c) Stress testing with imaging (stress echocardiography, nuclear perfusion scan or cardiac MRI) or CT coronary angiography; exercise ECG if the others are not available.', null, '[{"point": "Exercise ECG/stress imaging (stress echo, myocardial perfusion SPECT, stress CMR)", "marks": 1}, {"point": "CT coronary angiography", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb38', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB38c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB38c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB38c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB38c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old woman has chest tightness on climbing two flights of stairs for the last two months, relieved by rest. She has hypertension and dyslipidaemia. Resting ECG and echocardiogram are normal.

d) List the drugs that relieve symptoms and those that improve prognosis. (3 marks)', 'd) Symptom relief: sublingual GTN for attacks, beta-blocker or calcium channel blocker as first line, with long-acting nitrate, ranolazine, ivabradine or nicorandil as add-on. Prognosis: low-dose aspirin, high-intensity statin and ACE inhibitor if diabetes, hypertension or reduced LVEF.', null, '[{"point": "Symptoms: GTN, beta-blocker, calcium blocker, long-acting nitrate, ranolazine, ivabradine", "marks": 2}, {"point": "Prognosis: aspirin, statin, ACE inhibitor if indicated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb38', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB38d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB38d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB38d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB38d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 58-year-old woman has chest tightness on climbing two flights of stairs for the last two months, relieved by rest. She has hypertension and dyslipidaemia. Resting ECG and echocardiogram are normal.

e) When is coronary revascularisation preferred? (1 mark)', 'e) Left main or multivessel disease with proximal LAD involvement (especially with diabetes or low LVEF), or refractory symptoms despite optimal therapy.', null, '[{"point": "Left main or three-vessel disease, or symptoms despite optimal medical therapy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb38', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB38e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB38e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 22-year-old college student faints while standing in a hot crowded hall, with preceding nausea, sweating and tunnel vision. She recovers fully within a minute. In contrast, her uncle (age 40) has repeatedly fainted during exercise and has an ECG QTc of 520 ms.

a) Define syncope and give its main categories. (2 marks)', 'a) Syncope is a transient loss of consciousness from cerebral hypoperfusion, with rapid onset, short duration and complete spontaneous recovery. Main categories: reflex (neurally mediated), orthostatic hypotension and cardiac.', null, '[{"point": "Transient loss of consciousness due to cerebral hypoperfusion with rapid onset, short duration and spontaneous recovery", "marks": 1}, {"point": "Reflex, orthostatic hypotension, cardiac", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2018 Guidelines for the diagnosis and management of syncope https://doi.org/10.1093/eurheartj/ehy037 ; ESC 2022 VA/SCD guidelines (long QT) https://doi.org/10.1093/eurheartj/ehac262"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb39', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB39a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB39a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB39a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB39a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 22-year-old college student faints while standing in a hot crowded hall, with preceding nausea, sweating and tunnel vision. She recovers fully within a minute. In contrast, her uncle (age 40) has repeatedly fainted during exercise and has an ECG QTc of 520 ms.

b) What features support vasovagal syncope in the student? (2 marks)', 'b) A clear trigger (prolonged standing, heat), prodromal sweating, nausea and visual dimming, and quick recovery in a young person with a normal ECG.', null, '[{"point": "Triggers (heat, standing, pain, emotion)", "marks": 1}, {"point": "Prodrome (nausea, sweating, warmth), rapid recovery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2018 Guidelines for the diagnosis and management of syncope https://doi.org/10.1093/eurheartj/ehy037 ; ESC 2022 VA/SCD guidelines (long QT) https://doi.org/10.1093/eurheartj/ehac262"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb39', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB39b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB39b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB39b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB39b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 22-year-old college student faints while standing in a hot crowded hall, with preceding nausea, sweating and tunnel vision. She recovers fully within a minute. In contrast, her uncle (age 40) has repeatedly fainted during exercise and has an ECG QTc of 520 ms.

c) List four red flags suggesting cardiac syncope. (2 marks)', 'c) Syncope during exercise or lying down, brief palpitations before, known structural heart disease or heart failure, abnormal ECG, family history of sudden death.', null, '[{"point": "Syncope during exertion or supine, sudden palpitations before, structural heart disease, abnormal ECG, family history of sudden death (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2018 Guidelines for the diagnosis and management of syncope https://doi.org/10.1093/eurheartj/ehy037 ; ESC 2022 VA/SCD guidelines (long QT) https://doi.org/10.1093/eurheartj/ehac262"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb39', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB39c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB39c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB39c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB39c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 22-year-old college student faints while standing in a hot crowded hall, with preceding nausea, sweating and tunnel vision. She recovers fully within a minute. In contrast, her uncle (age 40) has repeatedly fainted during exercise and has an ECG QTc of 520 ms.

d) Name the likely diagnosis in the uncle and the arrhythmia. (2 marks)', 'd) Long QT syndrome with torsades de pointes, a polymorphic ventricular tachycardia.', null, '[{"point": "Long QT syndrome", "marks": 1}, {"point": "Torsades de pointes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2018 Guidelines for the diagnosis and management of syncope https://doi.org/10.1093/eurheartj/ehy037 ; ESC 2022 VA/SCD guidelines (long QT) https://doi.org/10.1093/eurheartj/ehac262"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb39', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB39d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB39d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB39d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB39d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 22-year-old college student faints while standing in a hot crowded hall, with preceding nausea, sweating and tunnel vision. She recovers fully within a minute. In contrast, her uncle (age 40) has repeatedly fainted during exercise and has an ECG QTc of 520 ms.

e) Describe treatment of long QT syndrome. (2 marks)', 'e) Non-selective beta-blockers (nadolol or propranolol), avoiding QT-prolonging drugs and electrolyte disturbances, and an ICD for patients who have had cardiac arrest or recurrent syncope despite treatment.', null, '[{"point": "Beta-blocker (nadolol/propranolol)", "marks": 1}, {"point": "Avoid QT-prolonging drugs and hypokalaemia; ICD for survivors of arrest", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2018 Guidelines for the diagnosis and management of syncope https://doi.org/10.1093/eurheartj/ehy037 ; ESC 2022 VA/SCD guidelines (long QT) https://doi.org/10.1093/eurheartj/ehac262"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb39', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB39e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB39e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB39e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB39e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 57-year-old man is being discharged on day 4 after a successful primary PCI for anterior STEMI. LVEF is 40%. He is a smoker with type 2 diabetes.

a) List the drugs to be prescribed at discharge. (3 marks)', 'a) Aspirin plus a P2Y12 inhibitor for 12 months, high-intensity statin, a beta-blocker and an ACE inhibitor (or ARB); consider an SGLT2 inhibitor and MRA for diabetes and LVEF of 40% or less, and a proton-pump inhibitor for gastric protection.', null, '[{"point": "Aspirin plus P2Y12 inhibitor (DAPT)", "marks": 1}, {"point": "High-intensity statin", "marks": 1}, {"point": "Beta-blocker and ACE inhibitor/ARB; SGLT2i or MRA in HF/diabetes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb40', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB40a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB40a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB40a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB40a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 57-year-old man is being discharged on day 4 after a successful primary PCI for anterior STEMI. LVEF is 40%. He is a smoker with type 2 diabetes.

b) What lifestyle changes would you advise? (2 marks)', 'b) Smoking cessation, healthy diet, regular exercise through cardiac rehabilitation, weight control and limited alcohol.', null, '[{"point": "Stop smoking", "marks": 1}, {"point": "Diet, exercise, weight, alcohol; cardiac rehabilitation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb40', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB40b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB40b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB40b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB40b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 57-year-old man is being discharged on day 4 after a successful primary PCI for anterior STEMI. LVEF is 40%. He is a smoker with type 2 diabetes.

c) State the targets for LDL-C and BP. (2 marks)', 'c) LDL-C below 1.4 mmol/L (55 mg/dL) with at least 50% reduction; BP below 130/80 mmHg, aiming at 120-129 systolic if tolerated; HbA1c individualised.', null, '[{"point": "LDL <1.4 mmol/L (55 mg/dL) and ≥50% reduction", "marks": 1}, {"point": "BP <130/80 (ESC 120-129 systolic if tolerated)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb40', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB40c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB40c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB40c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB40c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 57-year-old man is being discharged on day 4 after a successful primary PCI for anterior STEMI. LVEF is 40%. He is a smoker with type 2 diabetes.

d) What is the role of cardiac rehabilitation? (2 marks)', 'd) A structured programme of supervised exercise, education, risk-factor control and psychological support, which reduces cardiovascular mortality and readmission.', null, '[{"point": "Supervised exercise, education, risk-factor control, psychosocial support", "marks": 1}, {"point": "Reduces mortality and readmission", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb40', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB40d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB40d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB40d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB40d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 57-year-old man is being discharged on day 4 after a successful primary PCI for anterior STEMI. LVEF is 40%. He is a smoker with type 2 diabetes.

e) When is an ICD considered after MI? (1 mark)', 'e) If LVEF remains 35% or less, NYHA class II-III, at least 40 days after MI and after 3 months of optimal therapy.', null, '[{"point": "LVEF ≤35% after ≥40 days (or 3 months of OMT)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb40', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB40e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB40e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 29-year-old woman, three weeks postpartum after an uneventful delivery, develops breathlessness, orthopnoea and leg swelling. Echo shows LVEF 30% with a dilated LV and no other cause.

a) Name the diagnosis and its definition. (2 marks)', 'a) Peripartum cardiomyopathy: heart failure with reduced LVEF (usually below 45%) presenting toward the end of pregnancy or in the months after delivery, with no other identifiable cause.', null, '[{"point": "Peripartum cardiomyopathy", "marks": 1}, {"point": "HF with LVEF <45% from late pregnancy up to ~5 months postpartum with no other cause", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb41', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB41a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB41a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB41a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB41a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 29-year-old woman, three weeks postpartum after an uneventful delivery, develops breathlessness, orthopnoea and leg swelling. Echo shows LVEF 30% with a dilated LV and no other cause.

b) List four risk factors. (2 marks)', 'b) Pre-eclampsia or hypertension, multiple pregnancy, older maternal age, multiparity, malnutrition and certain ethnic backgrounds.', null, '[{"point": "Multiparity, older age, multiple pregnancy, pre-eclampsia/ hypertension, Black African ethnicity, malnutrition (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb41', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB41b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB41b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB41b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB41b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 29-year-old woman, three weeks postpartum after an uneventful delivery, develops breathlessness, orthopnoea and leg swelling. Echo shows LVEF 30% with a dilated LV and no other cause.

c) Describe the medical treatment postpartum. (3 marks)', 'c) Standard HF therapy: loop diuretics, beta-blocker, ACE inhibitor (postpartum, compatible with breastfeeding drugs such as enalapril), MRA; prophylactic anticoagulation if LVEF is below about 35%; bromocriptine may be considered with anticoagulation.', null, '[{"point": "ACEi/ARNI, beta-blocker, MRA, diuretics (not in pregnancy: ACEi contraindicated)", "marks": 1}, {"point": "Anticoagulation if LVEF <35%", "marks": 1}, {"point": "Consider bromocriptine to suppress lactation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb41', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB41c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB41c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB41c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB41c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 29-year-old woman, three weeks postpartum after an uneventful delivery, develops breathlessness, orthopnoea and leg swelling. Echo shows LVEF 30% with a dilated LV and no other cause.

d) Which drugs are unsafe during pregnancy in such a woman? (2 marks)', 'd) ACE inhibitors, ARBs, ARNI and MRAs are teratogenic or harmful in pregnancy; alternatives are hydralazine with nitrate, and metoprolol with diuretics.', null, '[{"point": "ACE inhibitors, ARBs, ARNI, MRA (spironolactone), warfarin first trimester", "marks": 1}, {"point": "Safe alternatives: hydralazine, nitrates, metoprolol", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb41', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB41d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB41d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB41d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB41d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 29-year-old woman, three weeks postpartum after an uneventful delivery, develops breathlessness, orthopnoea and leg swelling. Echo shows LVEF 30% with a dilated LV and no other cause.

e) Counselling about future pregnancy. (1 mark)', 'e) If LVEF has not recovered above 50-55%, a further pregnancy is strongly discouraged because of the risk of relapse and death.', null, '[{"point": "Strongly discouraged if LVEF has not normalised; risk of relapse", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Heart Failure Guidelines (2023 focused update) https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2018 Pregnancy and CVD guidelines https://doi.org/10.1093/eurheartj/ehy340"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb41', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB41e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB41e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old man in the cardiac ward is found unresponsive. The monitor shows organised electrical activity at 40/min but no pulse is palpable. CPR is started. After two cycles the rhythm changes to a flat line.

a) Name both rhythms and classify them as shockable or non-shockable. (2 marks)', 'a) Pulseless electrical activity first, then asystole; both are non-shockable rhythms.', null, '[{"point": "Pulseless electrical activity (PEA), then asystole", "marks": 1}, {"point": "Both non-shockable", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2025 Adult Advanced Life Support / cardiac arrest algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb42', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB42a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB42a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB42a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB42a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old man in the cardiac ward is found unresponsive. The monitor shows organised electrical activity at 40/min but no pulse is palpable. CPR is started. After two cycles the rhythm changes to a flat line.

b) Describe immediate management. (3 marks)', 'b) Continue high-quality CPR (100-120 compressions per minute, at least 5 cm depth, full recoil, minimal pauses), give IV/IO adrenaline 1 mg as soon as possible and then every 3-5 minutes, secure the airway with oxygen and capnography, and check the rhythm every 2 minutes.', null, '[{"point": "High-quality CPR 100-120/min, depth ≥5 cm, minimise interruptions", "marks": 1}, {"point": "IV/IO access, adrenaline 1 mg as soon as possible and every 3-5 min", "marks": 1}, {"point": "Airway, oxygen, capnography, rhythm checks every 2 min", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2025 Adult Advanced Life Support / cardiac arrest algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb42', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB42b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB42b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB42b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB42b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old man in the cardiac ward is found unresponsive. The monitor shows organised electrical activity at 40/min but no pulse is palpable. CPR is started. After two cycles the rhythm changes to a flat line.

c) List the reversible causes (Hs and Ts). (2 marks)', 'c) Hypovolaemia, hypoxia, hydrogen ions (acidosis), hypo/hyperkalaemia, hypothermia; tension pneumothorax, cardiac tamponade, toxins and thrombosis (coronary or pulmonary).', null, '[{"point": "Hypovolaemia, hypoxia, hydrogen ion (acidosis), hypo/hyperkalaemia, hypothermia", "marks": 1}, {"point": "Tension pneumothorax, tamponade, toxins, thrombosis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2025 Adult Advanced Life Support / cardiac arrest algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb42', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB42c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB42c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB42c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB42c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old man in the cardiac ward is found unresponsive. The monitor shows organised electrical activity at 40/min but no pulse is palpable. CPR is started. After two cycles the rhythm changes to a flat line.

d) Why is defibrillation not used? (1 mark)', 'd) A shock only terminates VF/pulseless VT; it does not restart asystole or PEA.', null, '[{"point": "No organised ventricular fibrillation to terminate; shock does not help asystole/PEA", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2025 Adult Advanced Life Support / cardiac arrest algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb42', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB42d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB42d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 62-year-old man in the cardiac ward is found unresponsive. The monitor shows organised electrical activity at 40/min but no pulse is palpable. CPR is started. After two cycles the rhythm changes to a flat line.

e) State when resuscitation may be stopped. (2 marks)', 'e) A senior team decision after prolonged resuscitation with persistent asystole, no reversible cause, very low end-tidal CO2 and no ROSC, or a valid do-not-attempt-resuscitation decision.', null, '[{"point": "Team decision after prolonged ALS with no reversible cause, persistent asystole/ low ETCO2, valid DNAR order", "marks": 1}, {"point": "Consider patient factors", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: AHA 2025 Adult Advanced Life Support / cardiac arrest algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb42', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB42e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB42e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB42e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB42e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 60-year-old man with breathlessness is referred for echocardiography. The report states: end-diastolic volume 150 mL, end-systolic volume 90 mL, global hypokinesia, E/A ratio 1.9 with E/e'' 18, and TAPSE 14 mm.

a) Calculate the stroke volume and ejection fraction. (2 marks)', 'a) Stroke volume = 150 - 90 = 60 mL. Ejection fraction = 60/150 = 40%.', null, '[{"point": "SV = 150 - 90 = 60 mL", "marks": 1}, {"point": "EF = 60/150 = 40%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASE/EACVI 2015 Chamber Quantification Recommendations https://doi.org/10.1016/j.echo.2014.10.003 ; ASE/EACVI 2016 Diastolic Function Recommendations https://doi.org/10.1016/j.echo.2016.01.011"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb43', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB43a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB43a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB43a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB43a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 60-year-old man with breathlessness is referred for echocardiography. The report states: end-diastolic volume 150 mL, end-systolic volume 90 mL, global hypokinesia, E/A ratio 1.9 with E/e'' 18, and TAPSE 14 mm.

b) Interpret the LV systolic and diastolic findings. (2 marks)', 'b) LVEF of 40% indicates reduced systolic function (borderline HFrEF); E/A over 1.5 with E/e'' 18 indicates restrictive filling and raised left atrial pressure.', null, '[{"point": "Reduced EF 40% (HFmrEF/HFrEF range)", "marks": 1}, {"point": "E/A 1.9 with E/e'' 18 = raised filling pressure, restrictive pattern", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASE/EACVI 2015 Chamber Quantification Recommendations https://doi.org/10.1016/j.echo.2014.10.003 ; ASE/EACVI 2016 Diastolic Function Recommendations https://doi.org/10.1016/j.echo.2016.01.011"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb43', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB43b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB43b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB43b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB43b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 60-year-old man with breathlessness is referred for echocardiography. The report states: end-diastolic volume 150 mL, end-systolic volume 90 mL, global hypokinesia, E/A ratio 1.9 with E/e'' 18, and TAPSE 14 mm.

c) What does TAPSE measure and is 14 mm normal? (2 marks)', 'c) TAPSE measures longitudinal RV shortening towards the apex; normal is 17 mm or more, so 14 mm shows right ventricular systolic dysfunction.', null, '[{"point": "Tricuspid annular plane systolic excursion = longitudinal RV systolic function", "marks": 1}, {"point": "Normal ≥17 mm; 14 mm is reduced", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASE/EACVI 2015 Chamber Quantification Recommendations https://doi.org/10.1016/j.echo.2014.10.003 ; ASE/EACVI 2016 Diastolic Function Recommendations https://doi.org/10.1016/j.echo.2016.01.011"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb43', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB43c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB43c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB43c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB43c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 60-year-old man with breathlessness is referred for echocardiography. The report states: end-diastolic volume 150 mL, end-systolic volume 90 mL, global hypokinesia, E/A ratio 1.9 with E/e'' 18, and TAPSE 14 mm.

d) Name two other echocardiographic techniques that add information. (2 marks)', 'd) Tissue Doppler and speckle-tracking strain (global longitudinal strain), contrast echocardiography, 3D echo, stress echo and transoesophageal echo.', null, '[{"point": "Doppler (colour, spectral, tissue), strain imaging/ global longitudinal strain", "marks": 1}, {"point": "Contrast echo, 3D, transoesophageal, stress echo (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASE/EACVI 2015 Chamber Quantification Recommendations https://doi.org/10.1016/j.echo.2014.10.003 ; ASE/EACVI 2016 Diastolic Function Recommendations https://doi.org/10.1016/j.echo.2016.01.011"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb43', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB43d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB43d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB43d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB43d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 60-year-old man with breathlessness is referred for echocardiography. The report states: end-diastolic volume 150 mL, end-systolic volume 90 mL, global hypokinesia, E/A ratio 1.9 with E/e'' 18, and TAPSE 14 mm.

e) Give two causes of this combination. (2 marks)', 'e) Ischaemic or dilated cardiomyopathy; also hypertensive heart disease or severe valve disease with biventricular involvement.', null, '[{"point": "Ischaemic or dilated cardiomyopathy", "marks": 1}, {"point": "Myocarditis, valve disease, hypertensive heart disease (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ASE/EACVI 2015 Chamber Quantification Recommendations https://doi.org/10.1016/j.echo.2014.10.003 ; ASE/EACVI 2016 Diastolic Function Recommendations https://doi.org/10.1016/j.echo.2016.01.011"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb43', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB43e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB43e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB43e';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB43e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 76-year-old woman with AF and chronic kidney disease, taking digoxin 0.25 mg daily and furosemide, presents with nausea, vomiting, yellow-green visual disturbance and a heart rate of 44/min. Serum potassium is 5.9 mmol/L; creatinine is raised.

a) State the diagnosis and the mechanism of digoxin action. (2 marks)', 'a) Digoxin toxicity. Digoxin inhibits the sodium-potassium ATPase, raising intracellular sodium and calcium (positive inotropy) and enhancing vagal tone, slowing AV conduction.', null, '[{"point": "Digoxin toxicity", "marks": 1}, {"point": "Inhibition of Na+/K+-ATPase raises intracellular calcium and increases vagal tone", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard pharmacology text-level facts; ESC 2021 Heart Failure Guidelines https://doi.org/10.1093/eurheartj/ehab368 (editor to confirm digoxin range)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb44', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB44a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB44a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB44a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB44a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 76-year-old woman with AF and chronic kidney disease, taking digoxin 0.25 mg daily and furosemide, presents with nausea, vomiting, yellow-green visual disturbance and a heart rate of 44/min. Serum potassium is 5.9 mmol/L; creatinine is raised.

b) List four predisposing factors. (2 marks)', 'b) Renal impairment, hypokalaemia, hypomagnesaemia, hypercalcaemia, hypothyroidism, advanced age and interacting drugs (amiodarone, verapamil, clarithromycin).', null, '[{"point": "Renal failure, hypokalaemia, hypomagnesaemia, hypercalcaemia, hypothyroidism, amiodarone/verapamil interactions, elderly (any four)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard pharmacology text-level facts; ESC 2021 Heart Failure Guidelines https://doi.org/10.1093/eurheartj/ehab368 (editor to confirm digoxin range)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb44', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB44b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB44b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB44b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB44b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 76-year-old woman with AF and chronic kidney disease, taking digoxin 0.25 mg daily and furosemide, presents with nausea, vomiting, yellow-green visual disturbance and a heart rate of 44/min. Serum potassium is 5.9 mmol/L; creatinine is raised.

c) Describe ECG features of digoxin effect and toxicity. (2 marks)', 'c) Digoxin effect: down-sloping ''reverse tick'' ST depression and short QT. Toxicity: bradyarrhythmias and AV block, frequent ventricular ectopics, atrial tachycardia with block and bidirectional ventricular tachycardia.', null, '[{"point": "Effect: scooped ST depression, short QT", "marks": 1}, {"point": "Toxicity: AV block, bradycardia, ventricular ectopics, bidirectional VT, atrial tachycardia with block", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard pharmacology text-level facts; ESC 2021 Heart Failure Guidelines https://doi.org/10.1093/eurheartj/ehab368 (editor to confirm digoxin range)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb44', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB44c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB44c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB44c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB44c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 76-year-old woman with AF and chronic kidney disease, taking digoxin 0.25 mg daily and furosemide, presents with nausea, vomiting, yellow-green visual disturbance and a heart rate of 44/min. Serum potassium is 5.9 mmol/L; creatinine is raised.

d) Describe treatment. (3 marks)', 'd) Stop digoxin, monitor the ECG and electrolytes, correct magnesium and treat bradycardia with atropine. Give digoxin-specific Fab antibody fragments for life-threatening arrhythmia or severe hyperkalaemia (potassium above 5 mmol/L). Avoid calcium, which may worsen toxicity.', null, '[{"point": "Stop digoxin, monitor ECG", "marks": 1}, {"point": "Digoxin-specific antibody (Fab) fragments for life-threatening arrhythmia or K >5 mmol/L", "marks": 1}, {"point": "Treat hyperkalaemia; correct Mg; atropine/pacing for bradycardia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard pharmacology text-level facts; ESC 2021 Heart Failure Guidelines https://doi.org/10.1093/eurheartj/ehab368 (editor to confirm digoxin range)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb44', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB44d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB44d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB44d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB44d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'A 76-year-old woman with AF and chronic kidney disease, taking digoxin 0.25 mg daily and furosemide, presents with nausea, vomiting, yellow-green visual disturbance and a heart rate of 44/min. Serum potassium is 5.9 mmol/L; creatinine is raised.

e) Mention the therapeutic serum range. (1 mark)', 'e) Around 0.5-0.9 ng/mL (0.6-1.2 nmol/L) is aimed at; levels above 2 ng/mL commonly cause toxicity.', null, '[{"point": "About 0.5-0.9 ng/mL in heart failure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard pharmacology text-level facts; ESC 2021 Heart Failure Guidelines https://doi.org/10.1093/eurheartj/ehab368 (editor to confirm digoxin range)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb44', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB44e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB44e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On day 5 after an inferior MI, a 70-year-old woman suddenly develops breathlessness and shock. A new loud pansystolic murmur with a thrill is heard at the left sternal edge, and BP falls to 78/50 mmHg. Echo shows a defect in the inferior ventricular septum with left-to-right flow.

a) State the complication and its usual timing. (2 marks)', 'a) Post-infarction ventricular septal rupture, which usually occurs 3-7 days after the MI.', null, '[{"point": "Post-infarction ventricular septal rupture", "marks": 1}, {"point": "Typically 3-7 days after MI (up to 2 weeks)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb45', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB45a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB45a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB45a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB45a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On day 5 after an inferior MI, a 70-year-old woman suddenly develops breathlessness and shock. A new loud pansystolic murmur with a thrill is heard at the left sternal edge, and BP falls to 78/50 mmHg. Echo shows a defect in the inferior ventricular septum with left-to-right flow.

b) Name two features differentiating it from acute mitral regurgitation from papillary muscle rupture. (2 marks)', 'b) Septal rupture gives a loud murmur with thrill at the left sternal edge and an oxygen step-up in the right ventricle; papillary muscle rupture gives an apical murmur radiating to the axilla with pulmonary oedema and a large V wave in the wedge trace.', null, '[{"point": "VSR: thrill and step-up in oxygen saturation in RV", "marks": 1}, {"point": "MR: murmur apical, radiates to axilla, pulmonary oedema, no step-up (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb45', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB45b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB45b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB45b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB45b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On day 5 after an inferior MI, a 70-year-old woman suddenly develops breathlessness and shock. A new loud pansystolic murmur with a thrill is heard at the left sternal edge, and BP falls to 78/50 mmHg. Echo shows a defect in the inferior ventricular septum with left-to-right flow.

c) Describe the initial stabilisation. (3 marks)', 'c) Admit to intensive care, urgent echocardiography and invasive monitoring. Reduce afterload with IV nitroglycerin or nitroprusside if BP allows, inotropes if hypotensive, diuretics for congestion, and a mechanical circulatory support device such as an intra-aortic balloon pump as a bridge.', null, '[{"point": "Echo, ICU, invasive monitoring", "marks": 1}, {"point": "Vasodilators (nitroprusside/nitrates) if BP allows, inotropes if shock", "marks": 1}, {"point": "Intra-aortic balloon pump or mechanical support as a bridge; diuretics", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb45', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB45c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NB45c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NB45c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB45c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On day 5 after an inferior MI, a 70-year-old woman suddenly develops breathlessness and shock. A new loud pansystolic murmur with a thrill is heard at the left sternal edge, and BP falls to 78/50 mmHg. Echo shows a defect in the inferior ventricular septum with left-to-right flow.

d) State the definitive treatment. (2 marks)', 'd) Early surgical repair with patch closure (transcatheter closure in selected patients); mortality is high, especially with shock.', null, '[{"point": "Emergency surgical repair (patch closure) or percutaneous closure in selected", "marks": 1}, {"point": "Mortality high", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb45', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB45d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB45d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NB45d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NB45d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'On day 5 after an inferior MI, a 70-year-old woman suddenly develops breathlessness and shock. A new loud pansystolic murmur with a thrill is heard at the left sternal edge, and BP falls to 78/50 mmHg. Echo shows a defect in the inferior ventricular septum with left-to-right flow.

e) Name two other mechanical complications of MI. (1 mark)', 'e) Free wall rupture with tamponade and papillary muscle rupture (also LV aneurysm or pseudoaneurysm).', null, '[{"point": "Free wall rupture, papillary muscle rupture, LV aneurysm", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2023 Guidelines for the management of acute coronary syndromes https://doi.org/10.1093/eurheartj/ehad191 ; ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-nb45', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NB45e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NB45e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. What is the normal PR interval? (1 mark)', '0.12-0.20 seconds (3-5 small squares).', null, '[{"point": "0.12-0.20 seconds (3-5 small squares).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. State two ECG changes of hyperkalaemia. (2 marks)', 'Tall peaked T waves; flattened P wave, widened QRS and in severe cases a sine-wave pattern.', null, '[{"point": "Tall peaked T waves; flattened P wave, widened QRS and in severe cases a sine-wave pattern.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Name the leads that show an inferior MI. (2 marks)', 'Leads II, III and aVF (reciprocal changes in I and aVL).', null, '[{"point": "Leads II, III and aVF (reciprocal changes in I and aVL).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What is the Q-wave criterion for a pathological Q wave? (1 mark)', 'Width of at least 0.04 s (1 small square) or depth more than one-quarter of the R wave in that lead.', null, '[{"point": "Width of at least 0.04 s (1 small square) or depth more than one-quarter of the R wave in that lead.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is a delta wave and in which condition does it occur? (2 marks)', 'A slurred slow upstroke of the QRS caused by pre-excitation through an accessory pathway; seen in Wolff-Parkinson-White syndrome.', null, '[{"point": "A slurred slow upstroke of the QRS caused by pre-excitation through an accessory pathway; seen in Wolff-Parkinson-White syndrome.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. State the formula for heart rate from the ECG for a regular rhythm. (1 mark)', '300 divided by the number of large squares between two R waves (or 1500 divided by small squares).', null, '[{"point": "300 divided by the number of large squares between two R waves (or 1500 divided by small squares).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. In degrees, what range of frontal-plane QRS axis is normal? (1 mark)', '-30 to +90 degrees.', null, '[{"point": "-30 to +90 degrees.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. Name three ECG features of acute pericarditis. (3 marks)', 'Widespread concave ST elevation; PR depression (PR elevation in aVR); no reciprocal changes or Q waves.', null, '[{"point": "Widespread concave ST elevation; PR depression (PR elevation in aVR); no reciprocal changes or Q waves.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP1_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP1_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What ECG change is seen in hypocalcaemia? (1 mark)', 'Prolonged QT interval (long ST segment).', null, '[{"point": "Prolonged QT interval (long ST segment).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. State two ECG features of atrial flutter. (2 marks)', 'Regular saw-tooth flutter waves at about 300/min (best seen in II, III, aVF); a fixed AV block, commonly 2:1, giving a ventricular rate near 150/min.', null, '[{"point": "Regular saw-tooth flutter waves at about 300/min (best seen in II, III, aVF); a fixed AV block, commonly 2:1, giving a ventricular rate near 150/min.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1_10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. What does ST elevation in V4R suggest? (1 mark)', 'Right ventricular infarction (proximal RCA occlusion).', null, '[{"point": "Right ventricular infarction (proximal RCA occlusion).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. Define first-degree AV block. (2 marks)', 'A PR interval longer than 0.20 s with every P wave followed by a QRS; it is a delay, not a missed conduction.', null, '[{"point": "A PR interval longer than 0.20 s with every P wave followed by a QRS; it is a delay, not a missed conduction.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP1_12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP1_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. What is the J point? (1 mark)', 'The junction between the end of the QRS and the start of the ST segment; the reference point for measuring ST deviation.', null, '[{"point": "The junction between the end of the QRS and the start of the ST segment; the reference point for measuring ST deviation.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC/AHA standard ECG interpretation teaching (AHA/ACCF/HRS ECG standardisation statement https://doi.org/10.1161/CIRCULATIONAHA.108.191096); Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-1', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP1_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP1_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. What causes the first heart sound? (1 mark)', 'Closure of the mitral and tricuspid valves at the start of ventricular systole.', null, '[{"point": "Closure of the mitral and tricuspid valves at the start of ventricular systole.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. State two causes of a loud S1. (2 marks)', 'Mitral stenosis (leaflets still mobile); short PR interval, tachycardia or high-output states.', null, '[{"point": "Mitral stenosis (leaflets still mobile); short PR interval, tachycardia or high-output states.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What is a third heart sound and when is it normal? (2 marks)', 'A low-pitched early-diastolic sound from rapid ventricular filling; physiological in young people and pregnancy, pathological (volume overload, heart failure) in older adults.', null, '[{"point": "A low-pitched early-diastolic sound from rapid ventricular filling; physiological in young people and pregnancy, pathological (volume overload, heart failure) in older adults.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What is a fixed split second heart sound and in which lesion does it occur? (2 marks)', 'S2 split that does not vary with respiration; atrial septal defect.', null, '[{"point": "S2 split that does not vary with respiration; atrial septal defect.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. Name the murmur of aortic stenosis and where it radiates. (1 mark)', 'Harsh ejection systolic murmur radiating to the carotids.', null, '[{"point": "Harsh ejection systolic murmur radiating to the carotids.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. Which murmur is heard in mitral stenosis? (1 mark)', 'Low-pitched mid-diastolic rumbling murmur at the apex with an opening snap and loud S1 (best heard in left lateral position).', null, '[{"point": "Low-pitched mid-diastolic rumbling murmur at the apex with an opening snap and loud S1 (best heard in left lateral position).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. Explain the mechanism and timing of the Austin Flint murmur. (2 marks)', 'A mid-diastolic rumble at the apex in severe aortic regurgitation, caused by the regurgitant jet striking the anterior mitral leaflet.', null, '[{"point": "A mid-diastolic rumble at the apex in severe aortic regurgitation, caused by the regurgitant jet striking the anterior mitral leaflet.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. What is the Graham Steell murmur? (1 mark)', 'Early diastolic murmur of pulmonary regurgitation secondary to pulmonary hypertension.', null, '[{"point": "Early diastolic murmur of pulmonary regurgitation secondary to pulmonary hypertension.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. State two manoeuvres that increase the murmur of hypertrophic obstructive cardiomyopathy. (2 marks)', 'Valsalva strain phase and standing from squatting (both reduce preload and LV size).', null, '[{"point": "Valsalva strain phase and standing from squatting (both reduce preload and LV size).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. Which heart sound occurs in atrial systole and in which conditions? (2 marks)', 'S4, caused by atrial contraction into a stiff ventricle: hypertension, LVH, ischaemia.', null, '[{"point": "S4, caused by atrial contraction into a stiff ventricle: hypertension, LVH, ischaemia.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. What is a continuous machinery murmur and its commonest cause? (2 marks)', 'A murmur lasting through systole and diastole; patent ductus arteriosus.', null, '[{"point": "A murmur lasting through systole and diastole; patent ductus arteriosus.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP2_11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP2_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What does an opening snap indicate? (1 mark)', 'Mobile stenotic mitral valve opening abruptly in early diastole (mitral stenosis).', null, '[{"point": "Mobile stenotic mitral valve opening abruptly in early diastole (mitral stenosis).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. Name one cause of a pericardial friction rub. (1 mark)', 'Acute pericarditis (viral), post-MI or Dressler syndrome, uraemia or malignancy (any one).', null, '[{"point": "Acute pericarditis (viral), post-MI or Dressler syndrome, uraemia or malignancy (any one).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Checked: standard cardiology textbook facts (no guideline number involved); editor to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-2', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP2_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP2_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. State the mechanism of action of aspirin as an antiplatelet. (2 marks)', 'Irreversible inhibition of cyclo-oxygenase-1 in platelets, reducing thromboxane A2 production and aggregation.', null, '[{"point": "Irreversible inhibition of cyclo-oxygenase-1 in platelets, reducing thromboxane A2 production and aggregation.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Name two P2Y12 inhibitors. (1 mark)', 'Clopidogrel, prasugrel or ticagrelor (any two).', null, '[{"point": "Clopidogrel, prasugrel or ticagrelor (any two).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What is the mechanism of action of sacubitril/valsartan? (2 marks)', 'Sacubitril inhibits neprilysin (raising natriuretic peptides) while valsartan blocks the angiotensin II type 1 receptor.', null, '[{"point": "Sacubitril inhibits neprilysin (raising natriuretic peptides) while valsartan blocks the angiotensin II type 1 receptor.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Name two side effects of ACE inhibitors. (2 marks)', 'Dry cough, hyperkalaemia, first-dose hypotension, angioedema, renal impairment (any two).', null, '[{"point": "Dry cough, hyperkalaemia, first-dose hypotension, angioedema, renal impairment (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What are the contraindications to beta-blockers? Give three. (3 marks)', 'Asthma/severe bronchospasm; second- or third-degree AV block; severe bradycardia or decompensated shock (also severe peripheral vascular disease).', null, '[{"point": "Asthma/severe bronchospasm; second- or third-degree AV block; severe bradycardia or decompensated shock (also severe peripheral vascular disease).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP3_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP3_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. State the mechanism of action of amiodarone. (1 mark)', 'Class III antiarrhythmic: blocks potassium channels (prolongs repolarisation) with additional sodium, calcium and beta-blocking effects.', null, '[{"point": "Class III antiarrhythmic: blocks potassium channels (prolongs repolarisation) with additional sodium, calcium and beta-blocking effects.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. Name two long-term toxicities of amiodarone. (2 marks)', 'Thyroid dysfunction, pulmonary fibrosis, hepatitis, corneal deposits, photosensitivity (any two).', null, '[{"point": "Thyroid dysfunction, pulmonary fibrosis, hepatitis, corneal deposits, photosensitivity (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. What is the antidote for warfarin overdose with bleeding? (1 mark)', 'Vitamin K (with prothrombin complex concentrate in major bleeding).', null, '[{"point": "Vitamin K (with prothrombin complex concentrate in major bleeding).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. State the mechanism of the SGLT2 inhibitors in heart failure. (2 marks)', 'Block glucose and sodium reabsorption in the proximal tubule causing natriuresis, lowering preload and improving cardiac metabolism; reduce HF hospitalisation.', null, '[{"point": "Block glucose and sodium reabsorption in the proximal tubule causing natriuresis, lowering preload and improving cardiac metabolism; reduce HF hospitalisation.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP3_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP3_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. Name two loop diuretics. (1 mark)', 'Furosemide and bumetanide (or torsemide).', null, '[{"point": "Furosemide and bumetanide (or torsemide).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. Why is nitroglycerin given sublingually? (1 mark)', 'To avoid extensive first-pass hepatic metabolism so it acts within minutes.', null, '[{"point": "To avoid extensive first-pass hepatic metabolism so it acts within minutes.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What is the antidote of dabigatran? (1 mark)', 'Idarucizumab.', null, '[{"point": "Idarucizumab.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. Name two statin side effects. (1 mark)', 'Myalgia/myopathy and raised liver enzymes.', null, '[{"point": "Myalgia/myopathy and raised liver enzymes.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 and standard pharmacology text; editor to confirm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-3', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP3_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP3_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. State two indications for stress echocardiography. (2 marks)', 'Detection of inducible ischaemia in suspected coronary disease; assessment of valve disease severity or viability of myocardium.', null, '[{"point": "Detection of inducible ischaemia in suspected coronary disease; assessment of valve disease severity or viability of myocardium.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP4_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What is the normal range of left ventricular ejection fraction? (1 mark)', 'About 55-70%.', null, '[{"point": "About 55-70%.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Name two contraindications to an exercise stress test. (2 marks)', 'Acute MI or unstable angina; severe symptomatic aortic stenosis; uncontrolled arrhythmia or heart failure; acute PE or aortic dissection (any two).', null, '[{"point": "Acute MI or unstable angina; severe symptomatic aortic stenosis; uncontrolled arrhythmia or heart failure; acute PE or aortic dissection (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP4_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What does a coronary calcium score measure? (1 mark)', 'The burden of calcified coronary plaque on non-contrast CT (Agatston score), indicating atherosclerosis and risk.', null, '[{"point": "The burden of calcified coronary plaque on non-contrast CT (Agatston score), indicating atherosclerosis and risk.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is the role of a Holter monitor? (1 mark)', 'Continuous ambulatory ECG recording over 24-48 hours to detect arrhythmias linked to symptoms.', null, '[{"point": "Continuous ambulatory ECG recording over 24-48 hours to detect arrhythmias linked to symptoms.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. Name three views used in transthoracic echocardiography. (3 marks)', 'Parasternal long axis, parasternal short axis, apical four-chamber (also subcostal and suprasternal).', null, '[{"point": "Parasternal long axis, parasternal short axis, apical four-chamber (also subcostal and suprasternal).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP4_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP4_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. What is the Doppler equation used for the pressure gradient across a stenosis? (1 mark)', 'Simplified Bernoulli equation: pressure gradient = 4 x velocity squared.', null, '[{"point": "Simplified Bernoulli equation: pressure gradient = 4 x velocity squared.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. State two advantages of cardiac MRI. (2 marks)', 'Accurate ventricular volumes/mass without radiation; tissue characterisation (oedema, scar, fibrosis, infiltration) with late gadolinium enhancement.', null, '[{"point": "Accurate ventricular volumes/mass without radiation; tissue characterisation (oedema, scar, fibrosis, infiltration) with late gadolinium enhancement.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP4_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What is fractional flow reserve (FFR)? (2 marks)', 'The ratio of distal to proximal coronary pressure during maximal hyperaemia; a value of 0.80 or less indicates a haemodynamically significant stenosis.', null, '[{"point": "The ratio of distal to proximal coronary pressure during maximal hyperaemia; a value of 0.80 or less indicates a haemodynamically significant stenosis.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP4_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. What does a raised NT-proBNP indicate? (1 mark)', 'Raised ventricular wall stress, most commonly heart failure (also AF, renal failure, elderly).', null, '[{"point": "Raised ventricular wall stress, most commonly heart failure (also AF, renal failure, elderly).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. Name two limitations of chest X-ray in cardiac disease. (1 mark)', 'Poor sensitivity for early disease and for chamber size detail; cannot assess function or valves.', null, '[{"point": "Poor sensitivity for early disease and for chamber size detail; cannot assess function or valves.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What does a six-minute walk test assess? (2 marks)', 'Functional exercise capacity (distance walked in 6 minutes) used for severity and response to treatment in heart failure and pulmonary hypertension.', null, '[{"point": "Functional exercise capacity (distance walked in 6 minutes) used for severity and response to treatment in heart failure and pulmonary hypertension.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP4_12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP4_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. Name two risks of cardiac catheterisation. (1 mark)', 'Bleeding or haematoma at puncture site, contrast nephropathy, stroke, arrhythmia, dissection (any two).', null, '[{"point": "Bleeding or haematoma at puncture site, contrast nephropathy, stroke, arrhythmia, dissection (any two).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2019 Chronic Coronary Syndromes https://doi.org/10.1093/eurheartj/ehz425 ; ASE/EACVI chamber quantification https://doi.org/10.1016/j.echo.2014.10.003"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-4', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP4_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP4_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Define heart failure. (2 marks)', 'A clinical syndrome with typical symptoms (breathlessness, fatigue, ankle swelling) and signs due to a structural or functional cardiac abnormality causing reduced output or raised filling pressure.', null, '[{"point": "A clinical syndrome with typical symptoms (breathlessness, fatigue, ankle swelling) and signs due to a structural or functional cardiac abnormality causing reduced output or raised filling pressure.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP5_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. State two Framingham major criteria. (2 marks)', 'Paroxysmal nocturnal dyspnoea, neck vein distension, rales, cardiomegaly, acute pulmonary oedema, third heart sound, raised venous pressure (any two).', null, '[{"point": "Paroxysmal nocturnal dyspnoea, neck vein distension, rales, cardiomegaly, acute pulmonary oedema, third heart sound, raised venous pressure (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP5_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Classify NYHA functional classes I to IV briefly. (3 marks)', 'I no limitation; II slight limitation with ordinary activity; III marked limitation with less than ordinary activity; IV symptoms at rest.', null, '[{"point": "I no limitation; II slight limitation with ordinary activity; III marked limitation with less than ordinary activity; IV symptoms at rest.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP5_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP5_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Below which NT-proBNP value is acute heart failure unlikely? (1 mark)', 'Below 300 pg/mL (BNP below 100 pg/mL).', null, '[{"point": "Below 300 pg/mL (BNP below 100 pg/mL).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is the ESC definition of hypertension in the office? (1 mark)', 'Office BP of 140/90 mmHg or higher on repeated measurements.', null, '[{"point": "Office BP of 140/90 mmHg or higher on repeated measurements.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. State two lifestyle measures to reduce BP. (2 marks)', 'Salt restriction below 5 g/day, weight loss, regular exercise, reduced alcohol, DASH diet (any two).', null, '[{"point": "Salt restriction below 5 g/day, weight loss, regular exercise, reduced alcohol, DASH diet (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP5_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. What is white-coat hypertension? (1 mark)', 'Raised office BP with normal ambulatory or home BP.', null, '[{"point": "Raised office BP with normal ambulatory or home BP.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. Name two first-line drug classes for hypertension. (2 marks)', 'ACE inhibitors or ARBs, calcium channel blockers, thiazide-like diuretics (any two).', null, '[{"point": "ACE inhibitors or ARBs, calcium channel blockers, thiazide-like diuretics (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP5_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What is malignant (accelerated) hypertension? (1 mark)', 'Severe hypertension with retinal haemorrhages, exudates or papilloedema (and often renal injury), needing urgent treatment.', null, '[{"point": "Severe hypertension with retinal haemorrhages, exudates or papilloedema (and often renal injury), needing urgent treatment.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. State one cause of heart failure with high-output state. (1 mark)', 'Thyrotoxicosis, anaemia, beriberi, AV fistula or Paget disease (any one).', null, '[{"point": "Thyrotoxicosis, anaemia, beriberi, AV fistula or Paget disease (any one).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. Mention two signs of right heart failure. (1 mark)', 'Raised JVP, peripheral oedema, hepatomegaly or ascites.', null, '[{"point": "Raised JVP, peripheral oedema, hepatomegaly or ascites.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What is cardiac cachexia? (1 mark)', 'Unintentional weight loss (over 5%) with muscle wasting in advanced heart failure.', null, '[{"point": "Unintentional weight loss (over 5%) with muscle wasting in advanced heart failure.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. What is the role of ivabradine in heart failure? (2 marks)', 'It inhibits the If current in the SA node to reduce heart rate; used in sinus rhythm with HR 70/min or more and LVEF 35% or less despite beta-blocker.', null, '[{"point": "It inhibits the If current in the SA node to reduce heart rate; used in sinus rhythm with HR 70/min or more and LVEF 35% or less despite beta-blocker.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 HF Guidelines https://doi.org/10.1093/eurheartj/ehab368 ; ESC 2024 Hypertension Guidelines https://doi.org/10.1093/eurheartj/ehae178"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-5', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP5_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP5_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP5_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP5_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Define the Fourth Universal Definition type 2 MI. (2 marks)', 'Myocardial infarction due to an imbalance of oxygen supply and demand (such as anaemia, tachyarrhythmia or hypotension) without acute atherothrombosis.', null, '[{"point": "Myocardial infarction due to an imbalance of oxygen supply and demand (such as anaemia, tachyarrhythmia or hypotension) without acute atherothrombosis.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP6_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Name the blood test of choice for confirming myocardial necrosis. (1 mark)', 'High-sensitivity cardiac troponin (T or I); CK-MB is no longer preferred.', null, '[{"point": "High-sensitivity cardiac troponin (T or I); CK-MB is no longer preferred.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. State two ECG criteria for STEMI in the Universal Definition. (2 marks)', 'New ST elevation at the J point in two contiguous leads of 1 mm or more (2 mm in V2-V3 in men aged 40+, 2.5 mm under 40, 1.5 mm in women); 1 mm or more in other contiguous leads.', null, '[{"point": "New ST elevation at the J point in two contiguous leads of 1 mm or more (2 mm in V2-V3 in men aged 40+, 2.5 mm under 40, 1.5 mm in women); 1 mm or more in other contiguous leads.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP6_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Name the drug class that relieves ongoing ischaemic chest pain and the one that reduces mortality early. (2 marks)', 'Nitrates relieve pain; aspirin and beta-blockers reduce mortality.', null, '[{"point": "Nitrates relieve pain; aspirin and beta-blockers reduce mortality.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP6_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is the door-to-balloon time goal in STEMI? (1 mark)', 'Within 90 minutes (first medical contact to device within 120 minutes if PCI-capable centre not available).', null, '[{"point": "Within 90 minutes (first medical contact to device within 120 minutes if PCI-capable centre not available).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. List three contraindications to thrombolysis. (3 marks)', 'Previous intracranial haemorrhage or ischaemic stroke in 6 months; active bleeding; aortic dissection or recent major surgery/head injury (also severe uncontrolled BP).', null, '[{"point": "Previous intracranial haemorrhage or ischaemic stroke in 6 months; active bleeding; aortic dissection or recent major surgery/head injury (also severe uncontrolled BP).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP6_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP6_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. What drug is given before thrombolysis and what does tenecteplase do? (2 marks)', 'Aspirin plus anticoagulant; tenecteplase converts plasminogen to plasmin dissolving the fibrin clot.', null, '[{"point": "Aspirin plus anticoagulant; tenecteplase converts plasminogen to plasmin dissolving the fibrin clot.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP6_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. What is reperfusion arrhythmia? (1 mark)', 'Ventricular arrhythmia such as accelerated idioventricular rhythm after successful reperfusion of an infarct artery.', null, '[{"point": "Ventricular arrhythmia such as accelerated idioventricular rhythm after successful reperfusion of an infarct artery.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. Which artery is usually involved in anterior wall MI? (1 mark)', 'Left anterior descending artery.', null, '[{"point": "Left anterior descending artery.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. What is no-reflow phenomenon? (1 mark)', 'Inadequate myocardial perfusion despite opening of the epicardial artery because of microvascular obstruction; seen as TIMI flow below 3 after PCI.', null, '[{"point": "Inadequate myocardial perfusion despite opening of the epicardial artery because of microvascular obstruction; seen as TIMI flow below 3 after PCI.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. What is the role of radial access for coronary angiography? (1 mark)', 'Lower bleeding and vascular complications and earlier mobilisation than femoral access.', null, '[{"point": "Lower bleeding and vascular complications and earlier mobilisation than femoral access.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. State the Killip class for cardiogenic shock. (1 mark)', 'Class IV.', null, '[{"point": "Class IV.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. Name two complications of coronary stenting. (2 marks)', 'Stent thrombosis, in-stent restenosis, bleeding, vascular access injury or contrast nephropathy (any two).', null, '[{"point": "Stent thrombosis, in-stent restenosis, bleeding, vascular access injury or contrast nephropathy (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Fourth Universal Definition of MI https://doi.org/10.1093/eurheartj/ehy462 ; ESC 2023 ACS Guidelines https://doi.org/10.1093/eurheartj/ehad191"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-6', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP6_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP6_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP6_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP6_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Name the commonest congenital heart defect in children. (1 mark)', 'Ventricular septal defect.', null, '[{"point": "Ventricular septal defect.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. State two cyanotic congenital heart diseases. (2 marks)', 'Tetralogy of Fallot, transposition of the great arteries, tricuspid atresia, truncus arteriosus (any two).', null, '[{"point": "Tetralogy of Fallot, transposition of the great arteries, tricuspid atresia, truncus arteriosus (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP7_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Define the condition in which a long-standing shunt reverses because of pulmonary vascular disease. (2 marks)', 'Eisenmenger syndrome: a left-to-right shunt reverses to right-to-left because of fixed pulmonary vascular disease, causing cyanosis.', null, '[{"point": "Eisenmenger syndrome: a left-to-right shunt reverses to right-to-left because of fixed pulmonary vascular disease, causing cyanosis.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP7_3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Trace the flow of blood from the right atrium to the aorta, naming the valves passed. (3 marks)', 'Right atrium, tricuspid valve, right ventricle, pulmonary valve, lungs, left atrium, mitral valve, left ventricle, aortic valve.', null, '[{"point": "Right atrium, tricuspid valve, right ventricle, pulmonary valve, lungs, left atrium, mitral valve, left ventricle, aortic valve.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP7_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP7_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is the cause of rheumatic mitral stenosis? (1 mark)', 'Previous rheumatic fever causing commissural fusion and leaflet thickening.', null, '[{"point": "Previous rheumatic fever causing commissural fusion and leaflet thickening.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. State the normal mitral valve area. (1 mark)', 'About 4-6 cm2 (severe stenosis is 1.5 cm2 or less).', null, '[{"point": "About 4-6 cm2 (severe stenosis is 1.5 cm2 or less).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. Name one cause of aortic stenosis in young adults. (1 mark)', 'Bicuspid aortic valve (congenital).', null, '[{"point": "Bicuspid aortic valve (congenital).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. What is Ebstein anomaly? (2 marks)', 'Downward displacement of a malformed tricuspid valve into the right ventricle causing atrialisation of the RV and tricuspid regurgitation.', null, '[{"point": "Downward displacement of a malformed tricuspid valve into the right ventricle causing atrialisation of the RV and tricuspid regurgitation.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP7_8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What is the role of prostaglandin E1 in a newborn? (2 marks)', 'Keeps the ductus arteriosus open in duct-dependent lesions (such as pulmonary atresia or coarctation) until surgery.', null, '[{"point": "Keeps the ductus arteriosus open in duct-dependent lesions (such as pulmonary atresia or coarctation) until surgery.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP7_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. What are the Duke criteria used for? (1 mark)', 'To diagnose infective endocarditis.', null, '[{"point": "To diagnose infective endocarditis.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. Mention two predisposing factors for infective endocarditis. (1 mark)', 'Prosthetic valve, previous endocarditis, congenital heart disease, IV drug use, rheumatic valve disease (any two).', null, '[{"point": "Prosthetic valve, previous endocarditis, congenital heart disease, IV drug use, rheumatic valve disease (any two).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. Which cardiac lesion is commonest in Turner syndrome? (1 mark)', 'Coarctation of the aorta (and bicuspid aortic valve).', null, '[{"point": "Coarctation of the aorta (and bicuspid aortic valve).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. What is the usual treatment of a symptomatic secundum ASD? (2 marks)', 'Percutaneous device closure when anatomy allows, otherwise surgical patch closure.', null, '[{"point": "Percutaneous device closure when anatomy allows, otherwise surgical patch closure.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2020 ACHD Guidelines https://doi.org/10.1093/eurheartj/ehaa554 ; ESC/EACTS 2021 VHD Guidelines https://doi.org/10.1093/eurheartj/ehab395"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-7', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP7_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP7_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP7_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP7_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Define atrial fibrillation. (2 marks)', 'A supraventricular arrhythmia with uncoordinated atrial activation and irregularly irregular ventricular response, with no distinct P waves on ECG.', null, '[{"point": "A supraventricular arrhythmia with uncoordinated atrial activation and irregularly irregular ventricular response, with no distinct P waves on ECG.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP8_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. State the CHA2DS2-VASc score components. (3 marks)', 'Congestive heart failure, hypertension, age 75+ (2), diabetes, stroke/TIA (2), vascular disease, age 65-74, sex category (female).', null, '[{"point": "Congestive heart failure, hypertension, age 75+ (2), diabetes, stroke/TIA (2), vascular disease, age 65-74, sex category (female).", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP8_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP8_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. What is the shock energy for adult defibrillation with a biphasic device? (1 mark)', 'As recommended by the manufacturer, usually 120-200 J.', null, '[{"point": "As recommended by the manufacturer, usually 120-200 J.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Name two indications of permanent pacing. (2 marks)', 'Symptomatic sinus node disease with bradycardia; symptomatic second-degree (Mobitz II) or complete AV block.', null, '[{"point": "Symptomatic sinus node disease with bradycardia; symptomatic second-degree (Mobitz II) or complete AV block.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP8_4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What does CRT stand for and what is its use? (1 mark)', 'Cardiac resynchronisation therapy: biventricular pacing for heart failure with LBBB and wide QRS to coordinate ventricular contraction.', null, '[{"point": "Cardiac resynchronisation therapy: biventricular pacing for heart failure with LBBB and wide QRS to coordinate ventricular contraction.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. What is the dose of adrenaline in adult cardiac arrest? (1 mark)', '1 mg IV/IO every 3-5 minutes.', null, '[{"point": "1 mg IV/IO every 3-5 minutes.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. Which drugs are given in shockable cardiac arrest after the third shock? (2 marks)', 'Amiodarone 300 mg IV (then 150 mg) and adrenaline 1 mg (lidocaine is an alternative).', null, '[{"point": "Amiodarone 300 mg IV (then 150 mg) and adrenaline 1 mg (lidocaine is an alternative).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP8_7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. State the compression-to-ventilation ratio for adult CPR without an advanced airway. (1 mark)', '30 compressions to 2 breaths.', null, '[{"point": "30 compressions to 2 breaths.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What is torsades de pointes and the first-line treatment? (2 marks)', 'Polymorphic VT with twisting QRS axis in long QT; IV magnesium sulphate 2 g and correction of potassium, stop QT-prolonging drugs.', null, '[{"point": "Polymorphic VT with twisting QRS axis in long QT; IV magnesium sulphate 2 g and correction of potassium, stop QT-prolonging drugs.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP8_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. Describe the type 1 Brugada ECG pattern. (1 mark)', 'Coved ST elevation of 2 mm or more in V1-V3 with a negative T wave, resembling RBBB.', null, '[{"point": "Coved ST elevation of 2 mm or more in V1-V3 with a negative T wave, resembling RBBB.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. What is the commonest cause of sudden cardiac death in older adults? (1 mark)', 'Ventricular fibrillation due to coronary artery disease.', null, '[{"point": "Ventricular fibrillation due to coronary artery disease.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What is overdrive suppression? (1 mark)', 'Suppression of subsidiary pacemaker automaticity by a faster dominant pacemaker (explains pauses after tachycardia).', null, '[{"point": "Suppression of subsidiary pacemaker automaticity by a faster dominant pacemaker (explains pauses after tachycardia).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. State two ways to confirm a pacemaker is working. (2 marks)', 'ECG showing pacing spikes with capture; device interrogation/programmer check of threshold and battery.', null, '[{"point": "ECG showing pacing spikes with capture; device interrogation/programmer check of threshold and battery.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2024 AF Guidelines https://doi.org/10.1093/eurheartj/ehae176 ; AHA 2025 ALS algorithm https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines/adult-basic-and-advanced-life-support ; ESC 2021 Pacing/CRT https://doi.org/10.1093/eurheartj/ehab364"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-8', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP8_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP8_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP8_13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP8_13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Define Starling''s law of the heart. (2 marks)', 'Within physiological limits, the force of ventricular contraction increases with the end-diastolic fibre length (preload).', null, '[{"point": "Within physiological limits, the force of ventricular contraction increases with the end-diastolic fibre length (preload).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 1, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP9_1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. What are the determinants of stroke volume? (3 marks)', 'Preload, afterload and contractility.', null, '[{"point": "Preload, afterload and contractility.", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 2, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NP9_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NP9_2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Name the main coronary arteries. (1 mark)', 'Left main (LAD and circumflex) and right coronary artery.', null, '[{"point": "Left main (LAD and circumflex) and right coronary artery.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 3, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. What is the normal resting cardiac index? (1 mark)', 'About 2.5-4.0 L/min/m2.', null, '[{"point": "About 2.5-4.0 L/min/m2.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 4, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 5. What is pulsus paradoxus? (2 marks)', 'A fall in systolic BP of more than 10 mmHg on inspiration, seen in tamponade, severe asthma and constrictive pericarditis.', null, '[{"point": "A fall in systolic BP of more than 10 mmHg on inspiration, seen in tamponade, severe asthma and constrictive pericarditis.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 5, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP9_5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 6. State two features of atherosclerotic plaque vulnerability. (2 marks)', 'Thin fibrous cap, large lipid core, inflammation (macrophages), neovascularisation (any two).', null, '[{"point": "Thin fibrous cap, large lipid core, inflammation (macrophages), neovascularisation (any two).", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 6, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP9_6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 7. What is the Ankle-Brachial Index formula? (1 mark)', 'Ankle systolic pressure divided by brachial systolic pressure.', null, '[{"point": "Ankle systolic pressure divided by brachial systolic pressure.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 7, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 8. Name two modifiable cardiovascular risk factors. (1 mark)', 'Smoking, hypertension, dyslipidaemia, diabetes, obesity, physical inactivity, alcohol (any two).', null, '[{"point": "Smoking, hypertension, dyslipidaemia, diabetes, obesity, physical inactivity, alcohol (any two).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 8, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 9. What is metabolic syndrome? Give two components. (2 marks)', 'A cluster of risk factors for diabetes and CVD, e.g. central obesity, raised triglycerides, low HDL, hypertension and raised fasting glucose.', null, '[{"point": "A cluster of risk factors for diabetes and CVD, e.g. central obesity, raised triglycerides, low HDL, hypertension and raised fasting glucose.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 9, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP9_9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 10. Mention the LDL-C target for very high risk patients. (1 mark)', 'Below 1.4 mmol/L (55 mg/dL) with at least 50% reduction.', null, '[{"point": "Below 1.4 mmol/L (55 mg/dL) with at least 50% reduction.", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 10, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_10', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 11. What is Virchow''s triad? (2 marks)', 'Venous stasis, endothelial injury and hypercoagulability.', null, '[{"point": "Venous stasis, endothelial injury and hypercoagulability.", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 11, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NP9_11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NP9_11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 12. What is the Wells score used for? (1 mark)', 'Clinical probability of pulmonary embolism (or DVT).', null, '[{"point": "Clinical probability of pulmonary embolism (or DVT).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 12, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_12', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 13. State two causes of deep vein thrombosis. (1 mark)', 'Immobility, surgery, malignancy, pregnancy, oral contraceptives, thrombophilia (any two).', null, '[{"point": "Immobility, surgery, malignancy, pregnancy, oral contraceptives, thrombophilia (any two).", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'cardiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: standard physiology/medicine texts; ESC/EAS 2019 Dyslipidaemia https://doi.org/10.1093/eurheartj/ehz455 ; ESC 2019 PE Guidelines https://doi.org/10.1093/eurheartj/ehz405"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Cardiology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-cardnew2-part2-9', 13, null, null, (select id from public.specialisations where code = 'cardiology'), null)
  returning id
)
insert into me_q select 'NP9_13', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NP9_13';
commit;

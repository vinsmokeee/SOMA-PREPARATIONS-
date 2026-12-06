-- ME Paper III (Technical, Neurology): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'neurology', 'Neurology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'neurology') is null then raise exception 'unknown specialisation neurology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the determination of brain death in an adult.

a) State the three essential clinical findings (the triad) of brain death. (1 mark)', 'a) Deep coma with no response to stimuli, absence of all brainstem reflexes, and apnoea (no breathing effort) on testing.', null, '[{"point": "Coma (unresponsiveness), absent brainstem reflexes, apnoea", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns1', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the determination of brain death in an adult.

b) Name two prerequisites that must be met before testing. (1 mark)', 'b) A known cause of irreversible brain damage that is adequate to explain the state, and exclusion of confounders such as sedative or paralytic drugs, hypothermia, severe metabolic or endocrine disturbance and low blood pressure.', null, '[{"point": "Any two: known irreversible cause (structural/ catastrophic brain injury), exclusion of reversible confounders (sedatives, hypothermia, metabolic/ endocrine disorder, shock)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns1', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the determination of brain death in an adult.

c) Name four brainstem reflexes that must be absent. (1 mark)', 'c) Pupillary light reflex, corneal reflex, oculocephalic and oculovestibular (caloric) reflexes, and gag and cough reflexes.', null, '[{"point": "Any four: pupillary light, corneal, oculocephalic, oculovestibular (caloric), cough/ gag, motor response to pain in cranial nerve distribution", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns1', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the determination of brain death in an adult.

d) What is the principle of the apnoea test? (1 mark)', 'd) The patient is oxygenated while ventilation is stopped so that carbon dioxide rises above the level that normally strongly stimulates breathing; absence of any respiratory movement shows that the medullary respiratory centre is not working.', null, '[{"point": "Disconnect ventilator with oxygenation and see whether CO2 rises to a level (PaCO2 >60 mmHg or 20 above baseline) that should drive breathing without any respiratory effort", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns1', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the determination of brain death in an adult.

e) Name one ancillary test used when clinical testing cannot be completed. (1 mark)', 'e) Cerebral blood flow study (angiography, radionuclide scan or transcranial Doppler) showing no intracranial flow, or an EEG showing electrocerebral silence.', null, '[{"point": "Any one: cerebral angiography, radionuclide perfusion scan, transcranial Doppler, EEG (electrocerebral silence)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns1', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Parkinson''s disease.

a) List the cardinal motor features. (1 mark)', 'a) Bradykinesia together with rest tremor and rigidity; postural instability appears later.', null, '[{"point": "Bradykinesia (essential) with rest tremor and/ or rigidity; postural instability later", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns2', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Parkinson''s disease.

b) Which part of the brain degenerates and which neurotransmitter is lost? (1 mark)', 'b) Dopamine-producing neurons of the substantia nigra pars compacta, causing dopamine deficiency in the striatum.', null, '[{"point": "Dopaminergic neurons of the substantia nigra pars compacta; dopamine deficiency in the striatum", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns2', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Parkinson''s disease.

c) Name the pathological hallmark seen on microscopy. (1 mark)', 'c) Lewy bodies, intraneuronal inclusions made of alpha-synuclein.', null, '[{"point": "Lewy bodies (alpha-synuclein)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns2', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Parkinson''s disease.

d) Name the most effective drug for motor symptoms and a common long-term complication of its use. (1 mark)', 'd) Levodopa given with a peripheral decarboxylase inhibitor such as carbidopa; after some years it causes wearing-off fluctuations and dyskinesias.', null, '[{"point": "Levodopa (with carbidopa); motor fluctuations (wearing off) and dyskinesias", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns2', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS2d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Parkinson''s disease.

e) List two non-motor symptoms. (1 mark)', 'e) Loss of smell, constipation, REM sleep behaviour disorder, depression, orthostatic hypotension and later dementia.', null, '[{"point": "Any two: constipation, hyposmia, REM sleep behaviour disorder, depression, orthostatic hypotension, dementia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns2', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS2e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on migraine.

a) List the usual features of a migraine headache. (1 mark)', 'a) Typically one-sided, throbbing headache of moderate to severe intensity, worsened by activity, with nausea or vomiting and sensitivity to light and sound, lasting 4 to 72 hours.', null, '[{"point": "Unilateral, throbbing, moderate-severe, aggravated by activity, with nausea/ vomiting, photophobia and phonophobia; lasts 4-72 hours", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns3', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on migraine.

b) What is migraine aura? Give two examples. (1 mark)', 'b) Aura is a reversible focal neurological disturbance, spreading over minutes, usually visual (flickering zigzag lines or blind spot) or sensory (spreading tingling), occasionally speech disturbance.', null, '[{"point": "Reversible focal neurological symptoms preceding/ accompanying headache, developing over minutes; visual (scintillating scotoma/ zigzag), sensory tingling, speech disturbance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns3', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on migraine.

c) Name two common triggers. (1 mark)', 'c) Stress, irregular sleep, skipped meals, hormonal changes and alcohol.', null, '[{"point": "Any two: stress, sleep deprivation, missed meals, hormonal changes, certain foods, alcohol, bright light", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns3', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on migraine.

d) Name two classes of drugs for acute treatment. (1 mark)', 'd) Simple analgesics and NSAIDs, triptans, and antiemetics such as metoclopramide.', null, '[{"point": "Any two: simple analgesics/ NSAIDs, triptans, antiemetics (metoclopramide)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns3', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS3d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on migraine.

e) Name two drugs used for preventive treatment. (1 mark)', 'e) Propranolol, amitriptyline or topiramate (also valproate, flunarizine and CGRP antibodies).', null, '[{"point": "Any two: propranolol (beta-blocker), amitriptyline, topiramate, valproate, flunarizine, CGRP monoclonal antibodies", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns3', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS3e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on trigeminal neuralgia.

a) Describe the typical pain. (1 mark)', 'a) Brief, severe, electric-shock-like stabbing pain in the distribution of one or more divisions of the trigeminal nerve, usually on one side.', null, '[{"point": "Sudden, brief, electric-shock like, severe, unilateral, in one or more divisions of the trigeminal nerve", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns4', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on trigeminal neuralgia.

b) Name two common triggers. (1 mark)', 'b) Chewing, speaking, tooth-brushing, washing the face or a cold breeze.', null, '[{"point": "Light touch, chewing, speaking, brushing teeth, washing face, cold wind", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns4', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on trigeminal neuralgia.

c) What is the commonest cause of the classical form? (1 mark)', 'c) Compression of the trigeminal nerve root near the brainstem by a looping blood vessel, usually the superior cerebellar artery.', null, '[{"point": "Compression of the trigeminal root by a blood vessel (superior cerebellar artery) near the pons", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns4', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on trigeminal neuralgia.

d) Name the first-line drug. (1 mark)', 'd) Carbamazepine (oxcarbazepine is an alternative).', null, '[{"point": "Carbamazepine (or oxcarbazepine)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns4', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS4d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on trigeminal neuralgia.

e) When should MRI and further evaluation be done and what surgical option exists? (1 mark)', 'e) MRI is done to exclude tumour or multiple sclerosis, especially if the patient is young or has sensory loss; if drugs fail or are not tolerated, microvascular decompression (or percutaneous ablative procedures) can be offered.', null, '[{"point": "MRI to exclude secondary causes (tumour, multiple sclerosis) in young patients, sensory loss or abnormal examination; microvascular decompression or ablative procedures if drugs fail", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns4', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS4e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the classification of seizures.

a) What is the difference between a focal and a generalised seizure? (1 mark)', 'a) A focal seizure begins in a network in one hemisphere; a generalised seizure begins in bilaterally distributed networks.', null, '[{"point": "Focal: starts in one hemisphere network; generalised: starts in bilateral networks from the beginning", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns5', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the classification of seizures.

b) What does ''focal impaired awareness seizure'' mean? (1 mark)', 'b) A focal seizure in which awareness is impaired (formerly called complex partial seizure).', null, '[{"point": "Focal seizure with altered awareness (formerly complex partial)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns5', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the classification of seizures.

c) Describe an absence seizure and the EEG finding. (1 mark)', 'c) Sudden short episodes of staring and unresponsiveness lasting seconds with immediate recovery; the EEG shows generalised 3 per second spike-and-wave discharges.', null, '[{"point": "Brief staring with unresponsiveness (seconds), no post-ictal confusion; 3 Hz generalised spike-and-wave", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns5', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the classification of seizures.

d) Define epilepsy (practical definition). (1 mark)', 'd) A brain disorder diagnosed when there are two unprovoked seizures more than 24 hours apart, or one unprovoked seizure with a high (about 60 per cent or more) chance of recurrence, or an epilepsy syndrome.', null, '[{"point": "Two unprovoked seizures more than 24 h apart, or one unprovoked seizure with at least 60% recurrence risk, or an epilepsy syndrome diagnosis (ILAE)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns5', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS5d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the classification of seizures.

e) Name two causes of a provoked (acute symptomatic) seizure. (1 mark)', 'e) Hypoglycaemia, hyponatraemia, alcohol or drug withdrawal, acute head injury or acute CNS infection.', null, '[{"point": "Any two: hypoglycaemia, hyponatraemia, alcohol/ drug withdrawal, acute stroke, head injury, CNS infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns5', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS5e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on convulsive status epilepticus in an adult.

a) Give the operational definition. (1 mark)', 'a) A convulsive seizure lasting five minutes or longer, or repeated seizures without recovery of consciousness between them.', null, '[{"point": "Seizure lasting 5 minutes or more, or repeated seizures without recovery between them", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glauser T et al., Evidence-based guideline: treatment of convulsive status epilepticus in children and adults, American Epilepsy Society, Epilepsy Curr 2016 https://aesnet.org/clinical-care/clinical-guidance/guideline-prolonged-seizures (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns6', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on convulsive status epilepticus in an adult.

b) Which drug class is first-line and name two drugs that may be used? (1 mark)', 'b) Benzodiazepines: intramuscular midazolam, intravenous lorazepam or intravenous diazepam.', null, '[{"point": "Benzodiazepines: IM midazolam, IV lorazepam, IV diazepam", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glauser T et al., Evidence-based guideline: treatment of convulsive status epilepticus in children and adults, American Epilepsy Society, Epilepsy Curr 2016 https://aesnet.org/clinical-care/clinical-guidance/guideline-prolonged-seizures (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns6', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on convulsive status epilepticus in an adult.

c) Name two second-line drugs if seizures continue. (1 mark)', 'c) Fosphenytoin (or phenytoin), valproate and levetiracetam are the reasonable options.', null, '[{"point": "Any two: fosphenytoin/ phenytoin, valproate, levetiracetam", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glauser T et al., Evidence-based guideline: treatment of convulsive status epilepticus in children and adults, American Epilepsy Society, Epilepsy Curr 2016 https://aesnet.org/clinical-care/clinical-guidance/guideline-prolonged-seizures (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns6', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on convulsive status epilepticus in an adult.

d) Name two things to check or correct immediately apart from drugs. (1 mark)', 'd) Airway, breathing and oxygen, blood glucose, intravenous access and electrolytes.', null, '[{"point": "Airway/ oxygen, blood glucose, IV access, electrolytes; thiamine if alcohol; look for cause", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glauser T et al., Evidence-based guideline: treatment of convulsive status epilepticus in children and adults, American Epilepsy Society, Epilepsy Curr 2016 https://aesnet.org/clinical-care/clinical-guidance/guideline-prolonged-seizures (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns6', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS6d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on convulsive status epilepticus in an adult.

e) What is refractory status epilepticus and where is it treated? (1 mark)', 'e) Status epilepticus that continues after first- and second-line treatment; it needs intensive care, anaesthetic agents and continuous EEG monitoring.', null, '[{"point": "Seizures persisting despite adequate first- and second-line drugs; ICU with anaesthetic infusion and EEG monitoring", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glauser T et al., Evidence-based guideline: treatment of convulsive status epilepticus in children and adults, American Epilepsy Society, Epilepsy Curr 2016 https://aesnet.org/clinical-care/clinical-guidance/guideline-prolonged-seizures (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns6', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS6e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on antiseizure medicines.

a) Name the drug of choice for typical absence seizures in a child and one alternative. (1 mark)', 'a) Ethosuximide, with valproate as an alternative.', null, '[{"point": "Ethosuximide (or valproate; lamotrigine)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns7', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on antiseizure medicines.

b) Why is valproate avoided in women of child-bearing age? (1 mark)', 'b) It is strongly teratogenic, causing neural tube and other malformations and developmental problems in the child.', null, '[{"point": "Teratogenic: neural tube defects and neurodevelopmental problems in the child", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns7', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on antiseizure medicines.

c) Name a serious skin reaction linked to carbamazepine and the gene variant that increases risk in people of Asian ancestry. (1 mark)', 'c) Stevens-Johnson syndrome or toxic epidermal necrolysis, associated with HLA-B*15:02.', null, '[{"point": "Stevens-Johnson syndrome/ toxic epidermal necrolysis; HLA-B*1502", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns7', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on antiseizure medicines.

d) Name two adverse effects of phenytoin with long-term use. (1 mark)', 'd) Gum overgrowth, hirsutism, osteomalacia and cerebellar signs.', null, '[{"point": "Any two: gum hypertrophy, hirsutism, osteomalacia, cerebellar ataxia/ nystagmus, folate deficiency", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns7', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS7d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on antiseizure medicines.

e) Which two drugs are commonly used for focal epilepsy that cause fewest drug interactions? (1 mark)', 'e) Levetiracetam and lamotrigine, which do not induce liver enzymes.', null, '[{"point": "Levetiracetam and lamotrigine (non-enzyme-inducing)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns7', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS7e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Guillain-Barre syndrome (GBS).

a) Describe the typical clinical presentation. (1 mark)', 'a) Rapidly progressive, symmetrical weakness that usually starts in the legs and ascends, with loss of reflexes and mild sensory symptoms, typically 1-3 weeks after an infection.', null, '[{"point": "Rapidly progressive, usually ascending symmetrical limb weakness with areflexia and sensory symptoms, often after an infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns8', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Guillain-Barre syndrome (GBS).

b) Name one infection that commonly precedes GBS. (1 mark)', 'b) Campylobacter jejuni gastroenteritis (others: cytomegalovirus, Epstein-Barr virus and Zika virus).', null, '[{"point": "Campylobacter jejuni (also CMV, EBV, Zika, respiratory infections)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns8', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Guillain-Barre syndrome (GBS).

c) What CSF finding is characteristic? (1 mark)', 'c) Raised protein with a normal cell count (albuminocytological dissociation).', null, '[{"point": "Albuminocytological dissociation: high protein with normal cell count", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns8', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Guillain-Barre syndrome (GBS).

d) Name two treatments that hasten recovery. (1 mark)', 'd) Intravenous immunoglobulin (0.4 g/kg daily for five days) or plasma exchange; steroids are not helpful.', null, '[{"point": "Intravenous immunoglobulin (0.4 g/kg daily for 5 days) or plasma exchange", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns8', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS8d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Guillain-Barre syndrome (GBS).

e) What bedside measurements show impending respiratory failure? (1 mark)', 'e) A falling forced vital capacity (for example below about 20 mL/kg), weak neck flexion and counting to only a few numbers in one breath, together with bulbar weakness; such patients need ICU monitoring.', null, '[{"point": "Falling forced vital capacity (about 20 mL/kg or a rapid fall), weak neck flexion, difficulty counting in one breath, bulbar weakness - ICU", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns8', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS8e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on myasthenia gravis.

a) What is the basic pathology? (1 mark)', 'a) Autoantibodies against the acetylcholine receptor (or MuSK) at the neuromuscular junction cause failure of transmission.', null, '[{"point": "Autoantibodies against acetylcholine receptors (or MuSK) at the neuromuscular junction reduce receptor function", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns9', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on myasthenia gravis.

b) Describe the typical clinical feature. (1 mark)', 'b) Fatigable weakness that worsens with use and improves with rest, commonly with ptosis, double vision, and bulbar and limb weakness.', null, '[{"point": "Fatigable weakness: ptosis, diplopia, bulbar and limb weakness, worse at end of day and with exertion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns9', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on myasthenia gravis.

c) Name two bedside or laboratory tests. (1 mark)', 'c) Acetylcholine receptor antibody test, repetitive nerve stimulation or single-fibre EMG, and the ice-pack test for ptosis.', null, '[{"point": "Ice-pack test, edrophonium test, AChR antibody, repetitive nerve stimulation/ single-fibre EMG", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns9', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on myasthenia gravis.

d) Name the symptomatic drug and the long-term immunosuppressant. (1 mark)', 'd) Pyridostigmine for symptoms; prednisolone with azathioprine as long-term immunotherapy.', null, '[{"point": "Pyridostigmine; prednisolone/ azathioprine", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns9', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS9d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on myasthenia gravis.

e) Which imaging is needed at diagnosis and why? (1 mark)', 'e) A chest CT or MRI to look for thymoma or thymic hyperplasia, because thymectomy may be indicated.', null, '[{"point": "CT/ MRI chest for thymoma or thymic hyperplasia; thymectomy considered", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns9', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS9e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bell''s palsy.

a) Which nerve is affected and what type of lesion is it? (1 mark)', 'a) The facial nerve, a lower motor neuron type of lesion.', null, '[{"point": "Facial nerve (VII), lower motor neuron lesion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns10', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bell''s palsy.

b) How can it be distinguished clinically from a stroke-related facial weakness? (1 mark)', 'b) In Bell''s palsy the whole side of the face including the forehead is weak; in a stroke the forehead is spared because of bilateral cortical supply.', null, '[{"point": "Bell''s palsy involves the forehead (upper and lower face); in an upper motor neuron lesion the forehead is spared", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns10', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bell''s palsy.

c) Name the usual treatment started early. (1 mark)', 'c) A short course of oral prednisolone started within about 72 hours.', null, '[{"point": "Oral corticosteroid (prednisolone) within 72 hours (antivirals add little)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns10', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS10c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bell''s palsy.

d) What eye care is essential? (1 mark)', 'd) Artificial tears by day and lubricating ointment with eye closure or taping at night to prevent corneal damage.', null, '[{"point": "Lubricating drops by day, ointment and eye patch/ tape at night to prevent exposure keratitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns10', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS10d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bell''s palsy.

e) Name two conditions that must be excluded when the palsy is atypical. (1 mark)', 'e) Ramsay Hunt syndrome, stroke, tumour of the parotid or cerebellopontine angle, middle-ear disease and Guillain-Barre syndrome.', null, '[{"point": "Any two: stroke, Ramsay Hunt syndrome (herpes zoster), Lyme disease, tumour, otitis media/ cholesteatoma, sarcoidosis, HIV, GBS", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns10', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS10e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on carpal tunnel syndrome.

a) Which nerve is compressed and at what site? (1 mark)', 'a) The median nerve at the wrist beneath the flexor retinaculum (transverse carpal ligament).', null, '[{"point": "Median nerve at the wrist under the flexor retinaculum", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns11', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on carpal tunnel syndrome.

b) Describe the typical symptoms. (1 mark)', 'b) Tingling and numbness in the thumb, index, middle and half of the ring finger, worse at night and relieved by shaking the hand.', null, '[{"point": "Numbness/ tingling of thumb, index, middle and half of ring finger, worse at night, relieved by shaking the hand", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns11', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on carpal tunnel syndrome.

c) Name two clinical tests. (1 mark)', 'c) Tinel''s sign (tapping over the nerve) and Phalen''s test (wrist flexion).', null, '[{"point": "Tinel''s sign, Phalen''s test (and Durkan''s)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns11', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on carpal tunnel syndrome.

d) Name two associated conditions. (1 mark)', 'd) Pregnancy, diabetes mellitus, hypothyroidism and rheumatoid arthritis.', null, '[{"point": "Any two: pregnancy, diabetes, hypothyroidism, rheumatoid arthritis, obesity, repetitive wrist use, acromegaly", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns11', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS11d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on carpal tunnel syndrome.

e) Name the confirmatory test and a definitive treatment. (1 mark)', 'e) Nerve conduction studies; treatment is a night splint or steroid injection, and surgical release of the retinaculum if severe or persistent.', null, '[{"point": "Nerve conduction studies (slowed sensory/ motor conduction across wrist); wrist splint, steroid injection, surgical decompression", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns11', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS11e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Alzheimer''s disease.

a) State the earliest typical cognitive symptom. (1 mark)', 'a) Loss of recent (episodic) memory, with relative sparing of remote memory.', null, '[{"point": "Impaired recent (episodic) memory", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns12', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Alzheimer''s disease.

b) Name the two main pathological hallmarks. (1 mark)', 'b) Extracellular beta-amyloid plaques and intracellular neurofibrillary tangles of hyperphosphorylated tau.', null, '[{"point": "Extracellular amyloid-beta plaques; intracellular neurofibrillary tangles (tau)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns12', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Alzheimer''s disease.

c) Which brain region is affected first? (1 mark)', 'c) The medial temporal lobe, including the entorhinal cortex and hippocampus.', null, '[{"point": "Medial temporal lobe (entorhinal cortex and hippocampus)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns12', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS12c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Alzheimer''s disease.

d) Name two drugs approved for symptomatic treatment. (1 mark)', 'd) Cholinesterase inhibitors such as donepezil, and memantine.', null, '[{"point": "Cholinesterase inhibitors (donepezil, rivastigmine, galantamine) and memantine", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns12', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS12d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Alzheimer''s disease.

e) Name two reversible causes of dementia that should be excluded by tests. (1 mark)', 'e) Vitamin B12 deficiency, hypothyroidism, normal pressure hydrocephalus and chronic subdural haematoma.', null, '[{"point": "Any two: vitamin B12 deficiency, hypothyroidism, depression, normal pressure hydrocephalus, subdural haematoma, neurosyphilis/ HIV", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns12', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS12e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dementia with Lewy bodies and frontotemporal dementia.

a) Name the core clinical features of dementia with Lewy bodies. (1 mark)', 'a) Fluctuating cognition and alertness, well-formed visual hallucinations, REM sleep behaviour disorder and spontaneous parkinsonism.', null, '[{"point": "Fluctuating cognition, recurrent visual hallucinations, REM sleep behaviour disorder, parkinsonism (any three)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns13', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dementia with Lewy bodies and frontotemporal dementia.

b) Which drug class should be avoided in Lewy body dementia and why? (1 mark)', 'b) Conventional antipsychotics such as haloperidol, because patients are very sensitive and may have severe worsening of parkinsonism and confusion.', null, '[{"point": "Typical antipsychotics (e.g. haloperidol): severe sensitivity reactions, worsening parkinsonism", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns13', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dementia with Lewy bodies and frontotemporal dementia.

c) What is the key distinction in timing between DLB and Parkinson''s disease dementia? (1 mark)', 'c) In DLB dementia appears before or within one year of parkinsonism; in Parkinson''s disease dementia it appears after at least a year of established parkinsonism.', null, '[{"point": "DLB: dementia before or within 1 year of parkinsonism; PDD: dementia after more than 1 year of established Parkinson''s", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns13', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dementia with Lewy bodies and frontotemporal dementia.

d) Name two behavioural symptoms of behavioural-variant frontotemporal dementia. (1 mark)', 'd) Disinhibition, apathy, loss of empathy, compulsive behaviour and changes in eating.', null, '[{"point": "Any two: disinhibition, apathy, loss of empathy, compulsive behaviour, hyperorality/ dietary change", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns13', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS13d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dementia with Lewy bodies and frontotemporal dementia.

e) Which lobes show atrophy in FTD? (1 mark)', 'e) The frontal and anterior temporal lobes.', null, '[{"point": "Frontal and anterior temporal lobes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns13', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS13e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Huntington''s disease and Wilson''s disease.

a) Name the inheritance and the gene defect of Huntington''s disease. (1 mark)', 'a) Autosomal dominant; expanded CAG repeat in the huntingtin gene on chromosome 4.', null, '[{"point": "Autosomal dominant; CAG trinucleotide repeat expansion in the huntingtin gene (chromosome 4)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns14', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Huntington''s disease and Wilson''s disease.

b) List the triad of Huntington''s disease. (1 mark)', 'b) Chorea, progressive cognitive decline and psychiatric disturbance.', null, '[{"point": "Chorea (movement disorder), cognitive decline, psychiatric disturbance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns14', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Huntington''s disease and Wilson''s disease.

c) Name the inheritance and gene of Wilson''s disease. (1 mark)', 'c) Autosomal recessive; mutation of the ATP7B copper-transporting gene.', null, '[{"point": "Autosomal recessive; ATP7B (copper transport) gene", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns14', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS14c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Huntington''s disease and Wilson''s disease.

d) Name two bedside or laboratory findings that support the diagnosis of Wilson''s disease. (1 mark)', 'd) Kayser-Fleischer rings on slit-lamp examination, low serum ceruloplasmin and raised 24-hour urinary copper.', null, '[{"point": "Kayser-Fleischer rings, low serum ceruloplasmin, high 24-hour urinary copper", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns14', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS14d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Huntington''s disease and Wilson''s disease.

e) Name one drug used to treat Wilson''s disease. (1 mark)', 'e) A copper chelator such as penicillamine or trientine, or zinc to reduce absorption.', null, '[{"point": "Penicillamine, trientine (chelators) or zinc", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns14', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS14e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on multiple sclerosis (MS).

a) What is the basic pathology? (1 mark)', 'a) Immune-mediated inflammatory demyelination of the central nervous system with later axonal loss, with lesions scattered in space and in time.', null, '[{"point": "Immune-mediated inflammatory demyelination (and axonal loss) in the CNS, disseminated in time and space", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns15', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on multiple sclerosis (MS).

b) Name two typical presentations of a first attack. (1 mark)', 'b) Optic neuritis, a partial spinal cord syndrome, or a brainstem syndrome such as diplopia from internuclear ophthalmoplegia.', null, '[{"point": "Optic neuritis, partial myelitis (sensory/ motor), brainstem syndromes (internuclear ophthalmoplegia, diplopia), cerebellar ataxia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns15', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on multiple sclerosis (MS).

c) What is Uhthoff''s phenomenon? (1 mark)', 'c) Temporary worsening of existing symptoms when body temperature rises, for example after a hot bath, exercise or fever.', null, '[{"point": "Temporary worsening of symptoms with a rise in body temperature (heat, exercise, fever)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns15', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on multiple sclerosis (MS).

d) Name two investigations that support the diagnosis. (1 mark)', 'd) MRI of brain and spinal cord showing periventricular and other lesions, and CSF oligoclonal bands.', null, '[{"point": "MRI brain/ spine (periventricular, juxtacortical, spinal lesions); CSF oligoclonal bands; evoked potentials", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns15', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS15d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on multiple sclerosis (MS).

e) What is used to treat an acute relapse? (1 mark)', 'e) High-dose intravenous methylprednisolone for a few days (plasma exchange for severe steroid-resistant relapse).', null, '[{"point": "High-dose intravenous methylprednisolone (plasma exchange if severe and unresponsive)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns15', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS15e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on amyotrophic lateral sclerosis (ALS) and motor neurone disease.

a) Which neurons degenerate in ALS? (1 mark)', 'a) Both upper motor neurons in the motor cortex and lower motor neurons in the brainstem and anterior horn of the spinal cord.', null, '[{"point": "Upper motor neurons (motor cortex) and lower motor neurons (brainstem and spinal cord)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns16', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on amyotrophic lateral sclerosis (ALS) and motor neurone disease.

b) Name signs of upper and of lower motor neuron involvement found together. (1 mark)', 'b) Spasticity, brisk reflexes and extensor plantars (upper) together with muscle wasting and fasciculations (lower).', null, '[{"point": "UMN: spasticity, brisk reflexes, extensor plantar; LMN: wasting, fasciculations, weakness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns16', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on amyotrophic lateral sclerosis (ALS) and motor neurone disease.

c) Which functions are characteristically spared? (1 mark)', 'c) Sensation, bladder and eye movements are largely spared; cognition is mostly spared though some develop frontotemporal dementia.', null, '[{"point": "Sensation, bladder control, eye movements, cognition mostly (some develop FTD)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns16', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS16c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on amyotrophic lateral sclerosis (ALS) and motor neurone disease.

d) Name the disease-modifying drug available and its limitation. (1 mark)', 'd) Riluzole, which prolongs survival by only a few months.', null, '[{"point": "Riluzole; prolongs survival by only a few months", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns16', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS16d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on amyotrophic lateral sclerosis (ALS) and motor neurone disease.

e) Name two supportive measures that improve survival and quality of life. (1 mark)', 'e) Non-invasive ventilation, feeding gastrostomy, and multidisciplinary rehabilitation with palliative care.', null, '[{"point": "Non-invasive ventilation, gastrostomy feeding, multidisciplinary care, speech/ physiotherapy, palliative care", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns16', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS16e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aneurysmal subarachnoid haemorrhage (SAH).

a) Describe the typical headache. (1 mark)', 'a) A sudden, very severe ''thunderclap'' headache, often described as the worst ever, with vomiting, neck stiffness and sometimes brief loss of consciousness.', null, '[{"point": "Sudden, severe ''thunderclap'' headache, ''worst of life'', often with vomiting, neck stiffness, loss of consciousness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns17', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aneurysmal subarachnoid haemorrhage (SAH).

b) Name the first investigation and the next if it is normal but suspicion remains. (1 mark)', 'b) A non-contrast CT scan of the head; if normal and suspicion remains, lumbar puncture looking for xanthochromia.', null, '[{"point": "Non-contrast CT head (within 6 hours is most sensitive); lumbar puncture for xanthochromia if CT negative", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns17', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aneurysmal subarachnoid haemorrhage (SAH).

c) Where are most aneurysms found? (1 mark)', 'c) On the arteries of the circle of Willis, most often at the anterior communicating artery, posterior communicating artery and middle cerebral artery bifurcation.', null, '[{"point": "Circle of Willis anterior circulation: anterior communicating artery, posterior communicating, middle cerebral bifurcation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns17', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aneurysmal subarachnoid haemorrhage (SAH).

d) Name the drug given to reduce delayed cerebral ischaemia. (1 mark)', 'd) Nimodipine.', null, '[{"point": "Nimodipine (oral calcium-channel blocker)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns17', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS17d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aneurysmal subarachnoid haemorrhage (SAH).

e) Name two complications. (1 mark)', 'e) Rebleeding, vasospasm with delayed cerebral ischaemia, hydrocephalus and hyponatraemia.', null, '[{"point": "Any two: rebleeding, vasospasm/ delayed cerebral ischaemia, hydrocephalus, hyponatraemia, seizures", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns17', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS17e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spontaneous intracerebral haemorrhage (ICH).

a) Name the commonest underlying cause in a hypertensive patient and its typical site. (1 mark)', 'a) Chronic hypertension damaging small penetrating arteries, usually in the basal ganglia, thalamus, pons or cerebellum.', null, '[{"point": "Hypertensive small vessel disease; basal ganglia/ thalamus, pons, cerebellum", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns18', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spontaneous intracerebral haemorrhage (ICH).

b) Name one cause in an elderly normotensive patient with lobar haemorrhage. (1 mark)', 'b) Cerebral amyloid angiopathy.', null, '[{"point": "Cerebral amyloid angiopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns18', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spontaneous intracerebral haemorrhage (ICH).

c) Why is CT scan the first test? (1 mark)', 'c) It is fast and widely available and clearly separates haemorrhage from ischaemic stroke, which decides treatment.', null, '[{"point": "Quick, available, distinguishes haemorrhage from ischaemic stroke before any treatment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns18', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spontaneous intracerebral haemorrhage (ICH).

d) Name two measures in initial management. (1 mark)', 'd) Airway support, controlled lowering of high blood pressure, reversal of any anticoagulant, and urgent neurosurgical referral.', null, '[{"point": "Airway, careful blood pressure lowering, reversal of anticoagulation, ICU/ neurosurgical referral, avoid hypotension, treat raised ICP", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns18', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS18d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spontaneous intracerebral haemorrhage (ICH).

e) When is surgical evacuation considered? (1 mark)', 'e) A cerebellar haemorrhage with brainstem compression or hydrocephalus, or a clot causing deterioration.', null, '[{"point": "Cerebellar haemorrhage with brainstem compression or hydrocephalus; deteriorating patients with superficial lobar clot (case-by-case)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns18', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS18e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on acute ischaemic stroke.

a) What is the window for intravenous thrombolysis in eligible patients? (1 mark)', 'a) Up to 4.5 hours from onset or last known well.', null, '[{"point": "Within 4.5 hours of onset (last known well)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns19', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on acute ischaemic stroke.

b) Name two contraindications to thrombolysis. (1 mark)', 'b) Haemorrhage on CT, recent major surgery or head injury, uncontrolled severe hypertension, active bleeding or a therapeutic anticoagulant effect.', null, '[{"point": "Any two: intracranial haemorrhage on CT, recent major surgery/ head trauma/ stroke, uncontrolled hypertension, active bleeding, current anticoagulation, low platelets, hypoglycaemia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns19', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on acute ischaemic stroke.

c) What other treatment is used for large vessel occlusion and how late can it be given in selected patients? (1 mark)', 'c) Mechanical thrombectomy, which may be offered up to 24 hours from onset in carefully selected patients using imaging.', null, '[{"point": "Mechanical thrombectomy; up to 24 hours with advanced imaging selection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns19', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on acute ischaemic stroke.

d) Name two drugs for secondary prevention. (1 mark)', 'd) Antiplatelet therapy, a statin and blood pressure control (an anticoagulant if there is atrial fibrillation).', null, '[{"point": "Any two: aspirin/ clopidogrel, statin, antihypertensive, anticoagulant for atrial fibrillation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns19', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS19d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on acute ischaemic stroke.

e) What is the NIHSS and its score range? (1 mark)', 'e) The National Institutes of Health Stroke Scale, which measures stroke severity from 0 to 42.', null, '[{"point": "National Institutes of Health Stroke Scale; 0-42, higher means more severe", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns19', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS19e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transient ischaemic attack (TIA).

a) Define TIA. (1 mark)', 'a) A brief episode of focal neurological dysfunction caused by temporary ischaemia, without acute infarction on imaging, usually clearing within an hour.', null, '[{"point": "Transient episode of focal neurological dysfunction due to focal ischaemia without acute infarction (tissue-based definition), usually resolving within an hour", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns20', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transient ischaemic attack (TIA).

b) Why is TIA a medical emergency? (1 mark)', 'b) There is a high risk of a disabling stroke within the next days, especially the first 48 hours.', null, '[{"point": "High short-term risk of stroke, especially in first 48 hours", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns20', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transient ischaemic attack (TIA).

c) Name two components of the ABCD2 score. (1 mark)', 'c) Age 60 or over, blood pressure 140/90 or higher, clinical features such as unilateral weakness or speech disturbance, duration of symptoms and diabetes (any two).', null, '[{"point": "Age >= 60, BP >= 140/90, clinical features (unilateral weakness/ speech disturbance), duration, diabetes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns20', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transient ischaemic attack (TIA).

d) Name two urgent investigations. (1 mark)', 'd) Brain imaging (MRI with diffusion if possible), carotid vascular imaging and an ECG for atrial fibrillation.', null, '[{"point": "Brain imaging (MRI-DWI/ CT), vascular imaging of carotids (Doppler/ CTA), ECG/ rhythm monitoring, blood glucose, lipids", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns20', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS20d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on transient ischaemic attack (TIA).

e) Name the antiplatelet treatment usually started. (1 mark)', 'e) Aspirin, with clopidogrel added for a short period in high-risk TIA or minor stroke.', null, '[{"point": "Aspirin (with clopidogrel for 21 days in minor stroke/ high-risk TIA)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns20', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS20e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral venous thrombosis (CVT).

a) Name two risk factors. (1 mark)', 'a) Pregnancy and the puerperium, oral contraceptives, dehydration, thrombophilia and local infection.', null, '[{"point": "Any two: pregnancy/ puerperium, oral contraceptives, dehydration, thrombophilia, infection (ear, sinus), malignancy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns21', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral venous thrombosis (CVT).

b) Name the commonest symptom. (1 mark)', 'b) Headache, often with seizures, papilloedema or focal deficits.', null, '[{"point": "Headache (often with seizures, papilloedema, focal deficits)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns21', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral venous thrombosis (CVT).

c) Which investigation confirms the diagnosis? (1 mark)', 'c) MR venography or CT venography.', null, '[{"point": "MR or CT venography", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns21', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS21c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral venous thrombosis (CVT).

d) What is the treatment even if there is haemorrhagic infarction? (1 mark)', 'd) Anticoagulation, with heparin initially and later oral anticoagulant, even when there is a haemorrhagic infarct.', null, '[{"point": "Anticoagulation (heparin then warfarin or DOAC)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns21', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS21d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral venous thrombosis (CVT).

e) Name one complication needing urgent treatment. (1 mark)', 'e) Raised intracranial pressure from venous infarction, which may need decompressive surgery, or seizures.', null, '[{"point": "Raised ICP/ herniation, seizures, venous infarction (decompressive surgery)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns21', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS21e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on bacterial meningitis in adults.

a) Name the three commonest organisms in adults. (1 mark)', 'a) Streptococcus pneumoniae, Neisseria meningitidis and Haemophilus influenzae (Listeria monocytogenes in the elderly or immunosuppressed).', null, '[{"point": "Streptococcus pneumoniae, Neisseria meningitidis, Haemophilus influenzae (Listeria in elderly/ immunosuppressed)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns22', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on bacterial meningitis in adults.

b) Describe the typical CSF findings. (1 mark)', 'b) Turbid fluid with many neutrophils, high protein, low glucose and raised opening pressure.', null, '[{"point": "Turbid; high neutrophil count; high protein; low glucose (CSF:blood ratio < 0.4); high opening pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns22', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on bacterial meningitis in adults.

c) What must be started immediately and should not wait for the lumbar puncture? (1 mark)', 'c) Empirical intravenous antibiotics, usually a third-generation cephalosporin, given without delay.', null, '[{"point": "Empirical intravenous antibiotics (ceftriaxone +/- vancomycin; add ampicillin for Listeria) with dexamethasone", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns22', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS22c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on bacterial meningitis in adults.

d) When should CT head be done before lumbar puncture? (1 mark)', 'd) When there are focal neurological signs, papilloedema, a markedly reduced level of consciousness, recent seizure or immunosuppression.', null, '[{"point": "Focal neurological signs, papilloedema, reduced consciousness (GCS<=10), new seizure, immunocompromise", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns22', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS22d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on bacterial meningitis in adults.

e) Name one complication and one prophylaxis for close contacts of meningococcal disease. (1 mark)', 'e) Deafness, hydrocephalus or seizures; close contacts are given ciprofloxacin, rifampicin or ceftriaxone.', null, '[{"point": "Hydrocephalus, deafness, seizures, cerebral infarcts; ciprofloxacin/ rifampicin/ ceftriaxone for contacts", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns22', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS22e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tuberculous meningitis.

a) What is the typical onset and what part of the brain is mainly affected? (1 mark)', 'a) Subacute onset of headache, fever and vomiting over one to two weeks, with inflammation mainly at the base of the brain affecting cranial nerves.', null, '[{"point": "Subacute (1-2 weeks) headache, fever, vomiting; basal meninges with cranial nerve palsies", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns23', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tuberculous meningitis.

b) Describe the typical CSF findings. (1 mark)', 'b) Lymphocytic pleocytosis, markedly raised protein and low glucose; the organism is detected in only some samples (Xpert, culture).', null, '[{"point": "Lymphocytic pleocytosis, high protein, low glucose; AFB or PCR/ Xpert positive in some", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns23', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tuberculous meningitis.

c) Name two complications. (1 mark)', 'c) Hydrocephalus, infarcts from vasculitis, cranial nerve palsies and tuberculomas.', null, '[{"point": "Hydrocephalus, tuberculous infarcts (vasculitis), cranial nerve palsies, tuberculomas, SIADH", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns23', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS23c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tuberculous meningitis.

d) Name the standard anti-tubercular drugs used in the intensive phase. (1 mark)', 'd) Isoniazid, rifampicin, pyrazinamide and ethambutol.', null, '[{"point": "Isoniazid, rifampicin, pyrazinamide, ethambutol (HRZE)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns23', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS23d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tuberculous meningitis.

e) What adjunct treatment improves outcome? (1 mark)', 'e) Corticosteroids such as dexamethasone, tapered over several weeks.', null, '[{"point": "Corticosteroids (dexamethasone/ prednisolone) tapered over weeks", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns23', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS23e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurocysticercosis.

a) Name the causative parasite and its mode of transmission to humans. (1 mark)', 'a) Larvae of the pork tapeworm Taenia solium, acquired by swallowing its eggs from the faeces of a human tapeworm carrier.', null, '[{"point": "Taenia solium larvae (cysticerci); faeco-oral ingestion of eggs from a tapeworm carrier (not by eating pork cysts)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: White AC et al., IDSA/ASTMH guidelines for neurocysticercosis, Clin Infect Dis 2018 https://doi.org/10.1093/cid/ciy665 (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns24', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurocysticercosis.

b) Name the commonest presentation. (1 mark)', 'b) Seizures, especially focal, and also headache and signs of raised pressure.', null, '[{"point": "Seizures (focal) in a patient from an endemic area; also headache, hydrocephalus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: White AC et al., IDSA/ASTMH guidelines for neurocysticercosis, Clin Infect Dis 2018 https://doi.org/10.1093/cid/ciy665 (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns24', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurocysticercosis.

c) Describe the CT or MRI findings in the active (vesicular) and calcified stages. (1 mark)', 'c) A cyst with an eccentric dot-like scolex that later becomes ring-enhancing and finally a small calcified nodule.', null, '[{"point": "Cystic lesion with a dot-like scolex (''hole-with-dot''); later ring-enhancing then calcified nodule", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: White AC et al., IDSA/ASTMH guidelines for neurocysticercosis, Clin Infect Dis 2018 https://doi.org/10.1093/cid/ciy665 (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns24', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS24c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurocysticercosis.

d) Name the anti-parasitic drugs used. (1 mark)', 'd) Albendazole, sometimes with praziquantel, together with corticosteroids.', null, '[{"point": "Albendazole (with or without praziquantel) with corticosteroids", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: White AC et al., IDSA/ASTMH guidelines for neurocysticercosis, Clin Infect Dis 2018 https://doi.org/10.1093/cid/ciy665 (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns24', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS24d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurocysticercosis.

e) Why should anti-parasitic drugs be preceded by fundus examination and steroids? (1 mark)', 'e) To exclude eye cysts, which may be damaged by treatment, and to reduce inflammation caused by dying parasites; antiseizure medicine is also given.', null, '[{"point": "Rule out intraocular cysticercosis (damage on killing the cyst) and reduce inflammation from dying parasites; antiseizure medicine also given", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: White AC et al., IDSA/ASTMH guidelines for neurocysticercosis, Clin Infect Dis 2018 https://doi.org/10.1093/cid/ciy665 (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns24', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS24e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on herpes simplex encephalitis (HSE).

a) Which brain areas are typically involved? (1 mark)', 'a) The medial temporal lobes, often with the orbitofrontal and insular regions.', null, '[{"point": "Temporal lobes (medial temporal) and orbitofrontal/ insular regions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns25', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on herpes simplex encephalitis (HSE).

b) List the usual clinical features. (1 mark)', 'b) Fever, headache, behavioural change or confusion, seizures, focal deficits and falling consciousness.', null, '[{"point": "Fever, headache, altered behaviour/ confusion, seizures, focal deficits, memory disturbance, reduced consciousness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns25', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on herpes simplex encephalitis (HSE).

c) Which test of the CSF confirms the diagnosis? (1 mark)', 'c) Polymerase chain reaction for herpes simplex virus DNA in the CSF.', null, '[{"point": "HSV PCR on CSF", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns25', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS25c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on herpes simplex encephalitis (HSE).

d) Which drug must be started without waiting for the result? (1 mark)', 'd) Intravenous aciclovir.', null, '[{"point": "Intravenous aciclovir", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns25', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS25d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on herpes simplex encephalitis (HSE).

e) Name two MRI or EEG findings. (1 mark)', 'e) MRI shows hyperintensity of the temporal lobe (with restricted diffusion); EEG shows temporal slowing or periodic lateralised discharges.', null, '[{"point": "MRI: temporal lobe hyperintensity (diffusion restriction); EEG: periodic lateralised discharges/ temporal slowing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns25', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS25e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on raised intracranial pressure.

a) List the classic clinical triad of headache features and other symptoms of raised ICP. (1 mark)', 'a) Headache worse on lying down, in the morning or on straining, vomiting, and blurred vision with papilloedema.', null, '[{"point": "Headache (worse lying/ morning/ coughing), vomiting, papilloedema (visual obscurations)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns26', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on raised intracranial pressure.

b) What is Cushing''s response? (1 mark)', 'b) High blood pressure with a slow pulse and irregular breathing, a late sign of severe raised pressure.', null, '[{"point": "Hypertension with bradycardia and irregular respiration in severe raised ICP", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns26', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on raised intracranial pressure.

c) Name two measures to reduce ICP in an emergency. (1 mark)', 'c) Raising the head of the bed to 30 degrees, osmotic agents (mannitol or hypertonic saline) and, for impending herniation, brief hyperventilation.', null, '[{"point": "Any two: head up 30 degrees, osmotherapy (mannitol/ hypertonic saline), brief hyperventilation, sedation, CSF drainage, decompressive surgery", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns26', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS26c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on raised intracranial pressure.

d) Why is lumbar puncture dangerous in a mass lesion? (1 mark)', 'd) It may cause brain herniation through the tentorium or foramen magnum because pressure below is lowered.', null, '[{"point": "May cause tonsillar/ transtentorial herniation by pressure gradient", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns26', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS26d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on raised intracranial pressure.

e) Name one sign of transtentorial (uncal) herniation. (1 mark)', 'e) A dilated, fixed pupil on the side of the lesion with falling consciousness and weakness of the opposite side.', null, '[{"point": "Ipsilateral dilated pupil (third nerve), decreasing consciousness, contralateral hemiparesis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns26', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS26e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on brain tumours.

a) Name the commonest primary malignant brain tumour in adults. (1 mark)', 'a) Glioblastoma.', null, '[{"point": "Glioblastoma (grade 4 astrocytoma)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns27', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on brain tumours.

b) Name a common benign extra-axial tumour and its typical imaging feature. (1 mark)', 'b) Meningioma, a dural-based tumour that enhances uniformly and often shows a dural tail.', null, '[{"point": "Meningioma; dural-based, homogeneously enhancing with dural tail", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns27', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on brain tumours.

c) Name two common primary sites for brain metastases. (1 mark)', 'c) Lung and breast (also melanoma, kidney and colon).', null, '[{"point": "Lung, breast, melanoma, kidney, colon", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns27', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS27c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on brain tumours.

d) Name two presenting features of a brain tumour. (1 mark)', 'd) Progressive headache, new focal seizures, focal weakness and personality change.', null, '[{"point": "Progressive headache, seizures, focal deficit, personality change, raised ICP", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns27', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS27d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on brain tumours.

e) What drug reduces peritumoural oedema? (1 mark)', 'e) Dexamethasone.', null, '[{"point": "Dexamethasone", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns27', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS27e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spinal cord syndromes.

a) What is Brown-Sequard syndrome? (1 mark)', 'a) A hemisection of the spinal cord causing ipsilateral weakness and loss of joint position and vibration, with contralateral loss of pain and temperature below the lesion.', null, '[{"point": "Hemisection of cord: ipsilateral weakness and loss of position/ vibration, contralateral loss of pain and temperature below the lesion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns28', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spinal cord syndromes.

b) Which artery is involved in anterior spinal artery syndrome and what is spared? (1 mark)', 'b) The anterior spinal artery; the dorsal columns are spared, while motor function and pain and temperature are lost below the level.', null, '[{"point": "Anterior spinal artery; dorsal columns (position, vibration) spared; motor and pain/ temperature lost", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns28', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spinal cord syndromes.

c) Name two causes of acute spinal cord compression. (1 mark)', 'c) Vertebral metastasis, trauma, epidural abscess or tuberculosis of the spine.', null, '[{"point": "Metastasis, trauma, epidural abscess, disc prolapse, haematoma, tuberculosis (Pott''s)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns28', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS28c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spinal cord syndromes.

d) What are the features of cauda equina syndrome? (1 mark)', 'd) Saddle numbness, urinary retention or incontinence, bowel disturbance and flaccid leg weakness.', null, '[{"point": "Saddle anaesthesia, bladder/ bowel dysfunction, lower motor neuron leg weakness, bilateral sciatica", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns28', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS28d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on spinal cord syndromes.

e) Which investigation and what timing for suspected cord compression? (1 mark)', 'e) Urgent MRI of the spine, done immediately.', null, '[{"point": "Urgent MRI of the whole spine, immediately", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns28', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS28e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrocephalus.

a) Define hydrocephalus. (1 mark)', 'a) An abnormal increase in CSF volume in the ventricles, usually from obstruction of circulation or reduced absorption.', null, '[{"point": "Excess CSF in the ventricles from impaired circulation or absorption (or rarely overproduction)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns29', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrocephalus.

b) Distinguish communicating from obstructive hydrocephalus. (1 mark)', 'b) In communicating hydrocephalus the ventricles communicate with the subarachnoid space and absorption fails; in obstructive hydrocephalus a block inside the ventricular system (such as aqueduct stenosis) stops flow.', null, '[{"point": "Communicating: obstruction outside ventricles/ absorption defect with open ventricular outflow; obstructive: blockage within the ventricular system (aqueduct, foramen)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns29', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrocephalus.

c) State the classic triad of normal pressure hydrocephalus. (1 mark)', 'c) Gait disturbance, cognitive decline and urinary incontinence.', null, '[{"point": "Gait disturbance (magnetic gait), dementia, urinary incontinence", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns29', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS29c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrocephalus.

d) Name one surgical treatment. (1 mark)', 'd) A ventriculoperitoneal shunt or endoscopic third ventriculostomy.', null, '[{"point": "Ventriculoperitoneal shunt; endoscopic third ventriculostomy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns29', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS29d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrocephalus.

e) Name two features of hydrocephalus in an infant. (1 mark)', 'e) Rapidly enlarging head, tense bulging fontanelle and downward-deviated ''sunset'' eyes.', null, '[{"point": "Rapid head growth, bulging fontanelle, sunset sign, split sutures, irritability, vomiting", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns29', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS29e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the third cranial nerve.

a) List the muscles supplied by the oculomotor nerve that are not supplied by cranial nerves IV and VI. (1 mark)', 'a) Medial, superior and inferior rectus, inferior oblique and levator palpebrae superioris (plus parasympathetic supply to the pupil).', null, '[{"point": "Medial rectus, superior rectus, inferior rectus, inferior oblique, levator palpebrae superioris (plus pupillary sphincter and ciliary muscle)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns30', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS30a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the third cranial nerve.

b) Describe the eye position in a complete third nerve palsy. (1 mark)', 'b) Eye turned down and out with complete ptosis.', null, '[{"point": "Down and out, with ptosis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns30', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS30b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the third cranial nerve.

c) Why does a compressive lesion (aneurysm) often involve the pupil early? (1 mark)', 'c) The pupillomotor fibres lie on the outer surface of the nerve and are compressed first, giving a dilated pupil.', null, '[{"point": "Parasympathetic fibres lie superficially on the nerve, so are affected first (dilated pupil)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns30', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS30c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the third cranial nerve.

d) Which cause tends to spare the pupil? (1 mark)', 'd) Microvascular ischaemia, as in diabetes or hypertension.', null, '[{"point": "Microvascular ischaemia (diabetes, hypertension)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns30', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS30d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the third cranial nerve.

e) Name an urgent investigation in a painful pupil-involving third nerve palsy. (1 mark)', 'e) CT or MR angiography to look for a posterior communicating artery aneurysm.', null, '[{"point": "CT/ MR angiography to look for posterior communicating artery aneurysm", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns30', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS30e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neuroimaging.

a) Name two advantages of CT head in an emergency. (1 mark)', 'a) It is quick, widely available and shows acute haemorrhage and skull fracture.', null, '[{"point": "Fast, widely available, detects acute haemorrhage and bone injury, cheaper", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns31', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS31a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neuroimaging.

b) Name two advantages of MRI over CT. (1 mark)', 'b) Better detail of soft tissues, the posterior fossa and spinal cord, early detection of infarction on diffusion imaging, and no ionising radiation.', null, '[{"point": "Better soft-tissue and posterior fossa detail, early ischaemia (DWI), demyelination, no radiation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns31', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS31b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neuroimaging.

c) State two contraindications of MRI. (1 mark)', 'c) Some cardiac pacemakers and other metallic implants, metal fragments in the eye, and severe claustrophobia.', null, '[{"point": "Cardiac pacemaker/ some implants, metallic foreign body in eye, claustrophobia, first trimester caution", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns31', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS31c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neuroimaging.

d) What does diffusion-weighted imaging (DWI) show in stroke? (1 mark)', 'd) Acute infarction as a bright area of restricted diffusion within minutes of onset.', null, '[{"point": "Bright (restricted diffusion) in acute infarct within minutes to hours", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns31', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS31d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neuroimaging.

e) What is CT angiography used for? (1 mark)', 'e) To show arteries, for example aneurysms, large vessel occlusion, dissection and stenosis.', null, '[{"point": "Visualise arteries: aneurysm, large vessel occlusion, dissection, stenosis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns31', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS31e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurophysiological tests.

a) Which brain rhythm is seen in a relaxed awake adult with eyes closed? (1 mark)', 'a) The alpha rhythm, 8-13 Hz, over the occipital regions.', null, '[{"point": "Alpha rhythm (8-13 Hz) over occipital regions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns32', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS32a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurophysiological tests.

b) Name an EEG finding typical of absence epilepsy. (1 mark)', 'b) Generalised 3 per second spike-and-wave discharges.', null, '[{"point": "Generalised 3 Hz spike-and-wave discharges", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns32', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS32b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurophysiological tests.

c) What does nerve conduction study measure? (1 mark)', 'c) The speed, size and delay of electrical signals along motor and sensory nerves.', null, '[{"point": "Speed, amplitude and latency of conduction in sensory and motor nerves", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns32', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS32c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurophysiological tests.

d) Which findings on conduction study suggest demyelination rather than axonal loss? (1 mark)', 'd) Slowed conduction velocity, prolonged latencies and conduction block.', null, '[{"point": "Slowed conduction velocity, prolonged distal latency, conduction block/ temporal dispersion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns32', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS32d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neurophysiological tests.

e) What does needle EMG show in denervation? (1 mark)', 'e) Fibrillation potentials and positive sharp waves at rest, with large motor unit potentials after reinnervation.', null, '[{"point": "Fibrillation potentials and positive sharp waves at rest; large motor unit potentials in reinnervation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns32', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS32e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on peripheral neuropathy.

a) Name two metabolic or nutritional causes. (1 mark)', 'a) Diabetes mellitus and vitamin B12 deficiency (also alcohol, uraemia and hypothyroidism).', null, '[{"point": "Diabetes mellitus, vitamin B12 deficiency, alcohol, uraemia, hypothyroidism, thiamine deficiency", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns33', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS33a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on peripheral neuropathy.

b) What is the typical pattern of diabetic distal symmetrical polyneuropathy? (1 mark)', 'b) Symmetrical ''stocking and glove'' sensory loss with burning pain, starting in the feet and with loss of ankle jerks.', null, '[{"point": "Stocking-glove sensory loss with burning pain, loss of ankle reflexes, long-length dependent", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns33', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS33b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on peripheral neuropathy.

c) Name two drugs for neuropathic pain. (1 mark)', 'c) Amitriptyline, duloxetine, gabapentin or pregabalin.', null, '[{"point": "Amitriptyline, duloxetine, gabapentin, pregabalin, carbamazepine", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns33', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS33c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on peripheral neuropathy.

d) Name one infection that causes a neuropathy in Asia and a feature of it. (1 mark)', 'd) Leprosy, with thickened peripheral nerves, anaesthetic skin patches and a patchy mononeuropathy.', null, '[{"point": "Leprosy: thickened nerves, anaesthetic skin patches, mononeuritis multiplex", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns33', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS33d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on peripheral neuropathy.

e) What foot care advice is vital in a patient with sensory neuropathy? (1 mark)', 'e) Check the feet daily, wear protective footwear, never walk barefoot and treat any wound early to prevent ulceration.', null, '[{"point": "Daily inspection, proper footwear, avoid walking barefoot, treat injuries early to prevent ulcers", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns33', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS33e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on vertigo.

a) Define vertigo. (1 mark)', 'a) A false sensation of movement, usually spinning, due to a vestibular disorder.', null, '[{"point": "Illusion of movement (usually spinning) of self or surroundings from vestibular dysfunction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns34', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS34a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on vertigo.

b) Describe the typical features of benign paroxysmal positional vertigo (BPPV). (1 mark)', 'b) Brief episodes of spinning triggered by changes of head position such as turning over in bed, with no hearing loss.', null, '[{"point": "Brief (<1 minute) spinning on head position change (turning in bed), no hearing loss", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns34', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS34b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on vertigo.

c) Name the diagnostic manoeuvre and the treatment manoeuvre. (1 mark)', 'c) The Dix-Hallpike test for diagnosis and the Epley manoeuvre for treatment.', null, '[{"point": "Dix-Hallpike; Epley manoeuvre", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns34', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS34c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on vertigo.

d) Name two features suggesting a central cause of vertigo. (1 mark)', 'd) Vertical or direction-changing nystagmus, severe gait unsteadiness, other brainstem signs and a normal head impulse test.', null, '[{"point": "Vertical or direction-changing nystagmus, no fatigue, severe gait ataxia, other brainstem signs, negative head impulse test", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns34', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS34d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on vertigo.

e) Name two features of Meniere''s disease. (1 mark)', 'e) Recurrent vertigo lasting hours with fluctuating hearing loss, tinnitus and ear fullness.', null, '[{"point": "Episodic vertigo lasting hours, fluctuating sensorineural hearing loss, tinnitus, aural fullness", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns34', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS34e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on febrile seizures in children.

a) Define a simple febrile seizure. (1 mark)', 'a) A generalised seizure lasting less than 15 minutes, occurring once in 24 hours, in a febrile child aged about 6 months to 5 years without CNS infection.', null, '[{"point": "Generalised seizure under 15 minutes, once in 24 hours, with fever in a child (6 months-5 years) without CNS infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns35', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS35a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on febrile seizures in children.

b) List two features of a complex febrile seizure. (1 mark)', 'b) Duration over 15 minutes, a focal onset, or recurrence within 24 hours.', null, '[{"point": "Prolonged (>15 min), focal, or recurrent within 24 hours", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns35', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS35b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on febrile seizures in children.

c) When is lumbar puncture advised? (1 mark)', 'c) When meningeal signs or suspected CNS infection are present, the child is very unwell, or pre-treatment with antibiotics masks signs, particularly in infants.', null, '[{"point": "Meningism, suspected CNS infection, ill child, or age under 12 months with incomplete vaccination, prior antibiotics", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns35', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS35c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on febrile seizures in children.

d) What is the long-term risk of epilepsy after a simple febrile seizure? (1 mark)', 'd) Only slightly higher than in other children (about 1 to 2 per cent).', null, '[{"point": "Slightly above the general population (about 1-2%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns35', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS35d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on febrile seizures in children.

e) What advice should be given to parents? (1 mark)', 'e) Reassure them; teach first aid (place the child on the side, nothing in the mouth) and to seek help if the seizure lasts over five minutes; fever medicines do not prevent seizures and daily antiseizure drugs are not needed.', null, '[{"point": "Reassurance; first aid (side position, nothing in mouth); seek help if seizure over 5 minutes; antipyretics do not prevent recurrence; no routine antiseizure drugs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns35', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS35e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral palsy.

a) Define cerebral palsy. (1 mark)', 'a) A group of permanent disorders of movement and posture caused by a non-progressive disturbance of the developing foetal or infant brain.', null, '[{"point": "Group of permanent disorders of movement and posture due to a non-progressive lesion of the developing foetal/ infant brain", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns36', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS36a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral palsy.

b) Name two risk factors. (1 mark)', 'b) Prematurity, birth asphyxia, severe neonatal jaundice and neonatal infection.', null, '[{"point": "Prematurity, birth asphyxia, neonatal jaundice (kernicterus), neonatal infection, low birth weight, intrauterine infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns36', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS36b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral palsy.

c) Name the commonest clinical type. (1 mark)', 'c) The spastic type.', null, '[{"point": "Spastic (diplegia/ hemiplegia/ quadriplegia)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns36', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS36c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral palsy.

d) List two associated problems. (1 mark)', 'd) Epilepsy, intellectual disability, vision and hearing problems and feeding difficulty.', null, '[{"point": "Epilepsy, intellectual disability, visual/ hearing impairment, feeding difficulty, contractures", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns36', 4, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS36d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cerebral palsy.

e) Name two components of management. (1 mark)', 'e) Physiotherapy and orthoses, treatment of spasticity (for example botulinum toxin), speech and occupational therapy, and family and educational support.', null, '[{"point": "Physiotherapy, orthoses, spasticity treatment (baclofen, botulinum toxin), speech/ occupational therapy, education, family support", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-ns36', 5, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NS36e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Sudden weakness in a farmer
A 66-year-old farmer from Paro, known to have hypertension and irregular medication use for several years, is brought to the Emergency Department of a district hospital 2 hours after his wife found him unable to speak properly and unable to lift his right arm. At breakfast, 3 hours ago, he was normal. On arrival: blood pressure 190/105 mmHg, pulse 110/minute and irregularly irregular, random blood glucose 7.8 mmol/L. He is drowsy but obeys simple commands, has a right facial droop sparing the forehead, right arm power 1/5, right leg 3/5, a right extensor plantar, and he cannot speak fluently but understands. The hospital has a CT scanner but no neurologist; the national referral hospital is a 6-hour journey away.

Give your clinical diagnosis with the likely site of the lesion, the probable mechanism and the findings that support them. (5 marks)', 'The picture is an acute stroke in the territory of the left middle cerebral artery, in the dominant hemisphere. The right-sided weakness that affects the arm more than the leg, the right lower facial weakness sparing the forehead (upper motor neuron type) and the speech disturbance with preserved understanding (non-fluent, or Broca-type, aphasia) fit with a lesion of the left frontal cortex and its subcortical pathways supplied by the middle cerebral artery.
The mechanism is most probably an embolus from the heart, because the pulse is irregularly irregular, suggesting atrial fibrillation. Long-standing poorly controlled hypertension also gives the risk of small vessel disease and of haemorrhage, which cannot be separated from ischaemia by examination, so an urgent CT of the head is required. The patient was normal about 3 hours ago, so the time of onset (last known well) is within the treatment window for ischaemic stroke.', null, '[{"point": "Acute stroke syndrome, left middle cerebral artery territory (dominant hemisphere): right hemiparesis (arm more than leg), right facial weakness, non-fluent aphasia", "marks": 2}, {"point": "Likely ischaemic from cardio-embolism: irregularly irregular pulse suggests atrial fibrillation; hypertension is the major risk factor; haemorrhage must be excluded by CT", "marks": 2}, {"point": "Time of onset and last known well (3 hours) matter for treatment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Blood pressure limits before and after thrombolysis (185/110 and 180/105) are standard AHA/ASA values recalled; not confirmed by the search summary - editor please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case1', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Sudden weakness in a farmer
A 66-year-old farmer from Paro, known to have hypertension and irregular medication use for several years, is brought to the Emergency Department of a district hospital 2 hours after his wife found him unable to speak properly and unable to lift his right arm. At breakfast, 3 hours ago, he was normal. On arrival: blood pressure 190/105 mmHg, pulse 110/minute and irregularly irregular, random blood glucose 7.8 mmol/L. He is drowsy but obeys simple commands, has a right facial droop sparing the forehead, right arm power 1/5, right leg 3/5, a right extensor plantar, and he cannot speak fluently but understands. The hospital has a CT scanner but no neurologist; the national referral hospital is a 6-hour journey away.

Describe your emergency management in the first hour, including investigations, the decision on reperfusion treatment and the care of blood pressure, with the reasons. (10 marks)', 'Immediate care. Check airway, breathing and circulation; give oxygen only if oxygen saturation is low; place an intravenous line; monitor pulse, blood pressure and saturation; check blood glucose (7.8 mmol/L is acceptable and excludes hypoglycaemia as a mimic); record the ECG, which will probably show atrial fibrillation; send blood for count, platelets, clotting studies, urea and electrolytes. The patient is kept nil by mouth until the swallowing has been assessed. The exact time of onset is recorded, and a stroke severity score (NIHSS, range 0-42) is noted.
Imaging. A non-contrast CT scan of the head is done immediately: it shows whether there is a haemorrhage and whether there are early signs of a large infarct. If CT angiography is available it shows whether a large artery (such as the proximal middle cerebral artery) is blocked.
Reperfusion. If the scan shows no haemorrhage and the patient has no contraindication on the checklist (recent surgery, head injury, bleeding, anticoagulant effect, low platelets, blood pressure not controlled), intravenous thrombolysis can be given within 4.5 hours of onset, after discussing risks and benefits with the family. In this man the blood pressure of 190/105 is above the safe limit for thrombolysis, so it is lowered carefully with an intravenous antihypertensive to below 185/110 before lysis and kept below 180/105 for the first 24 hours afterwards. If a large vessel occlusion is seen, mechanical thrombectomy is arranged by contacting the referral hospital at once, because it is effective in selected patients, up to 24 hours with advanced imaging, and the transfer time of 6 hours is within this window.
Blood pressure. Without thrombolysis, high blood pressure is not reduced rapidly in the first 24 hours (unless it is above about 220/120 or there is another reason) because the brain tissue around the infarct depends on blood pressure for its blood flow.', null, '[{"point": "Airway, oxygen if low saturation, IV access, monitor, nil by mouth until swallow tested, blood glucose; ECG; blood tests; time record", "marks": 2}, {"point": "Urgent non-contrast CT head to exclude haemorrhage; CT angiography if available to look for large vessel occlusion; NIHSS score", "marks": 2}, {"point": "Intravenous thrombolysis if eligible within 4.5 hours (checklist: no haemorrhage, no contraindications; BP must be below the safe limit before and after lysis) - with consent", "marks": 3}, {"point": "Large vessel occlusion: refer urgently for thrombectomy (selected patients may be treated up to 24 hours with imaging); arrange transfer and communicate with referral centre", "marks": 2}, {"point": "Blood pressure: lower cautiously before lysis; do not lower aggressively otherwise (permissive hypertension) because of penumbral perfusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Blood pressure limits before and after thrombolysis (185/110 and 180/105) are standard AHA/ASA values recalled; not confirmed by the search summary - editor please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case1', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Sudden weakness in a farmer
A 66-year-old farmer from Paro, known to have hypertension and irregular medication use for several years, is brought to the Emergency Department of a district hospital 2 hours after his wife found him unable to speak properly and unable to lift his right arm. At breakfast, 3 hours ago, he was normal. On arrival: blood pressure 190/105 mmHg, pulse 110/minute and irregularly irregular, random blood glucose 7.8 mmol/L. He is drowsy but obeys simple commands, has a right facial droop sparing the forehead, right arm power 1/5, right leg 3/5, a right extensor plantar, and he cannot speak fluently but understands. The hospital has a CT scanner but no neurologist; the national referral hospital is a 6-hour journey away.

Outline the further inpatient management and secondary prevention of this patient and the plan for rehabilitation and discharge to his village. (10 marks)', 'Inpatient care. He should be nursed in a stroke unit or monitored bed, with regular neurological observation to detect deterioration from swelling or haemorrhagic transformation. The swallow is assessed before oral feeding; if unsafe, a nasogastric tube is used. The head of the bed is raised, the patient is turned two-hourly to prevent pressure sores, early sitting and mobilisation are started, and compression devices or low-dose heparin prevent deep vein thrombosis. Fever, hypoglycaemia and hyperglycaemia are treated promptly, and aspiration pneumonia is prevented by careful feeding.
Antithrombotic treatment. If he is not given thrombolysis, aspirin is started after CT excludes haemorrhage; if thrombolysed, aspirin starts after a repeat scan at 24 hours. Because atrial fibrillation is likely, an anticoagulant is started within days to weeks depending on the size of the infarct (earlier for small infarcts, later for large ones because of the risk of bleeding).
Secondary prevention. Blood pressure is controlled gradually in the following days with regular medicines, a statin is given, diabetes is looked for, and tobacco and alcohol are stopped. Echocardiography and carotid imaging look for other sources of emboli.
Rehabilitation. A team of physiotherapist, speech therapist, and occupational therapist begins early, and the family is taught how to help with movement, communication (aphasia therapy and patience), feeding and prevention of falls. On discharge, he is linked to the health centre in his gewog for continued care and medicine supply, and the home is adapted (for example a support rail and a seat).
Counselling. The patient and family are taught that missing medicines caused this event, and to recognise the warning signs of stroke (face drooping, arm weakness, speech difficulty) and to come to hospital at once, as time determines what can be done.', null, '[{"point": "Stroke unit-type care: swallow test, positioning, DVT prophylaxis, prevent aspiration pneumonia and pressure sores, treat fever, glucose, monitor for deterioration/ swelling", "marks": 3}, {"point": "Antithrombotic timing: aspirin after CT excludes haemorrhage (or 24 h after lysis); anticoagulation for atrial fibrillation started within days depending on infarct size", "marks": 2}, {"point": "Risk-factor control: BP, statin, glucose, stop smoking/ alcohol, diet; echocardiogram, carotid imaging", "marks": 2}, {"point": "Rehabilitation: physiotherapy, speech therapy, occupational therapy, family training; community follow-up, home adaptation", "marks": 2}, {"point": "Counselling: drug adherence, warning signs (FAST) and early arrival; follow-up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Powers WJ et al., 2019 update to the 2018 AHA/ASA guidelines for the early management of acute ischemic stroke https://doi.org/10.1161/STR.0000000000000211 ; ACC ''Ten points to remember'' summary (checked via search summary; full text not opened)", "Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Blood pressure limits before and after thrombolysis (185/110 and 180/105) are standard AHA/ASA values recalled; not confirmed by the search summary - editor please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case1', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: A first fit in a young woman
A 24-year-old woman, a civil servant in Thimphu, has a generalised tonic-clonic seizure at home, witnessed by her husband, lasting about two minutes, followed by confusion for 20 minutes. She reports that for the past year she has had brief morning jerks of both arms (dropping cups) and she has slept only 4 hours a night for the past week because of an examination. There is no fever, head injury or alcohol use. She is 8 weeks pregnant. Examination, blood glucose and routine blood tests are normal. A relative says that an uncle had ''fits''. She asks whether she must stop work and whether the medicine will harm her baby.

What is your most likely diagnosis? Explain the clues in the history and the investigations you would request. (5 marks)', 'The most likely diagnosis is a genetic (idiopathic) generalised epilepsy, probably juvenile myoclonic epilepsy. The clues are the age, the early-morning brief jerks of both arms (myoclonus) that went unrecognised for a year, a generalised tonic-clonic seizure after sleep deprivation, a family history of fits and the normal examination. Sleep deprivation, alcohol and stress are well-known triggers.
Investigations: an EEG, which in this syndrome typically shows generalised spike-and-wave or polyspike-and-wave discharges (and may be photosensitive); a sleep-deprived EEG improves the chance of finding abnormalities. An MRI of the brain is advised after a first seizure to exclude a structural cause; it is expected to be normal and can be done with safety in pregnancy without contrast. Routine tests include glucose, electrolytes, calcium and magnesium; the pregnancy needs to be confirmed and dated by ultrasound.', null, '[{"point": "Idiopathic (genetic) generalised epilepsy, probably juvenile myoclonic epilepsy: morning myoclonic jerks, sleep deprivation trigger, young age, family history", "marks": 2}, {"point": "EEG (generalised spike-and-wave/ polyspike; photosensitivity), done in sleep-deprived state if needed", "marks": 1}, {"point": "MRI brain (normal expected) to exclude structural cause; first seizure workup: glucose, electrolytes, calcium, pregnancy test/ ultrasound", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case2', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: A first fit in a young woman
A 24-year-old woman, a civil servant in Thimphu, has a generalised tonic-clonic seizure at home, witnessed by her husband, lasting about two minutes, followed by confusion for 20 minutes. She reports that for the past year she has had brief morning jerks of both arms (dropping cups) and she has slept only 4 hours a night for the past week because of an examination. There is no fever, head injury or alcohol use. She is 8 weeks pregnant. Examination, blood glucose and routine blood tests are normal. A relative says that an uncle had ''fits''. She asks whether she must stop work and whether the medicine will harm her baby.

Explain your plan for treatment, including the choice of drug in this woman and the advice on pregnancy. (10 marks)', 'Starting treatment. Because the diagnosis is a generalised epilepsy with myoclonus, there is a high chance of recurrence, so treatment is advised after discussion with her and her husband. The drug is chosen according to the seizure type and her pregnancy.
Choice of drug. Valproate is effective in juvenile myoclonic epilepsy but carries a high risk of birth defects and later developmental problems, so it should not be used in a woman who is pregnant or may become pregnant unless no alternative works. Levetiracetam or lamotrigine are the usual choices; they are effective and carry a lower risk to the baby. Carbamazepine and phenytoin may make myoclonic jerks worse and are avoided.
Pregnancy. She should not stop the medicine suddenly, as uncontrolled seizures also harm mother and baby. Folic acid is given (a higher dose than usual is often advised) from before conception and through early pregnancy. A detailed anomaly scan is done at the appropriate time; if lamotrigine is used, its blood level falls in pregnancy so dose adjustment is done by monitoring. Delivery is planned at a hospital with facilities, vitamin K is given to the newborn according to local practice, and breast-feeding is encouraged in general.
Lifestyle and counselling. Regular sleep, regular meals, avoiding alcohol and managing stress; she can continue to work but should avoid heights, swimming alone and bathing in a tub, and should not drive until the legal seizure-free period has been met. If hormonal contraception is used in the future, enzyme-inducing drugs reduce its effect, which another reason to avoid them.', null, '[{"point": "Start antiseizure medication since myoclonic jerks and a generalised seizure; discuss recurrence risk; shared decision", "marks": 2}, {"point": "Choice: avoid valproate (teratogenic); levetiracetam or lamotrigine are preferred in women who may become pregnant; avoid carbamazepine/ phenytoin as they can worsen myoclonic/ absence seizures", "marks": 3}, {"point": "Pregnancy: folic acid (higher dose) before and in early pregnancy; monitor drug levels (lamotrigine falls in pregnancy); do not stop drugs suddenly; detailed anomaly scan; plan delivery in a hospital; vitamin K for newborn per local protocol; breast-feeding is generally safe", "marks": 3}, {"point": "Contraception counselling and drug interactions; lifestyle advice: sleep, regular meals, avoid alcohol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case2', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: A first fit in a young woman
A 24-year-old woman, a civil servant in Thimphu, has a generalised tonic-clonic seizure at home, witnessed by her husband, lasting about two minutes, followed by confusion for 20 minutes. She reports that for the past year she has had brief morning jerks of both arms (dropping cups) and she has slept only 4 hours a night for the past week because of an examination. There is no fever, head injury or alcohol use. She is 8 weeks pregnant. Examination, blood glucose and routine blood tests are normal. A relative says that an uncle had ''fits''. She asks whether she must stop work and whether the medicine will harm her baby.

Discuss the first-aid and long-term counselling the patient and her family need, including safety, driving and work, stigma, and when a seizure becomes an emergency. (10 marks)', 'First aid. The family should stay calm, note the time, move hard objects away, loosen tight clothing and protect the head. Nothing is put in the mouth, the person is not held down, and after the jerking stops she is turned on her side. Emergency help is called if a seizure lasts more than five minutes, if one seizure follows another without recovery, if there is injury or breathing difficulty, or if it happens in water. Because she is pregnant she should also be seen by the doctor after any seizure.
Safety, driving and work. She should avoid heights, swimming alone and bathing in a deep tub, and take care when cooking over a fire, as is common in rural kitchens. Driving is not allowed until she has been free of seizures for the period required by the law or advised by her doctor. At work, she should be allowed to rest after a seizure, and the employer should be informed if she agrees.
Stigma. Many people think that epilepsy is caused by spirits or is contagious; the family and workplace should be told that it is a treatable disorder of the brain, and that most people with epilepsy lead normal lives. Education reduces fear and helps her to take medicine regularly.
Follow-up. Missing doses and lack of sleep are the commonest reasons for breakthrough seizures. She should keep a seizure diary, attend review regularly, report side-effects, and know that if seizures continue despite two well-chosen drugs, she should be referred to a specialist for further assessment.', null, '[{"point": "Seizure first aid: stay calm, time it, protect from injury, turn to recovery position after, nothing in the mouth, do not restrain; call for help if over 5 minutes, repeated, injury, pregnancy, breathing problems", "marks": 3}, {"point": "Safety: avoid heights/ open water/ unsupervised bathing, cooking safety; driving rules (seizure-free interval per Bhutanese regulation/ medical advice); work adjustments", "marks": 3}, {"point": "Stigma and myths: epilepsy is a medical condition, not spirit possession or contagious; education of family, employer, community; treatment gap", "marks": 2}, {"point": "Adherence and follow-up: regular drugs, avoid triggers, seizure diary, review, side-effects; plan if seizures continue; SUDEP awareness proportionately", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case2', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Weakness after diarrhoea
A 34-year-old driver from Samtse comes to the hospital with 3 days of tingling in both feet followed by difficulty climbing stairs and now inability to stand. Two weeks ago he had watery diarrhoea for 4 days. On examination: alert; he can speak and swallow; mild bilateral facial weakness; power in the arms 4/5 and legs 2/5, symmetrical; absent knee and ankle jerks; plantar responses flexor; reduced vibration at the ankles; no sensory level; bladder normal. Blood pressure 150/95 mmHg with a pulse of 112/min on some readings, falling to 90/min later. Single-breath count is 14. A medical officer asks about transfer.

What is the diagnosis? List the features that support it and two conditions that must be considered in the differential diagnosis. (5 marks)', 'The diagnosis is Guillain-Barre syndrome (GBS), most likely the acute inflammatory demyelinating form. It is supported by weakness that began in the legs within weeks of a diarrhoeal illness (a common trigger is Campylobacter jejuni), is symmetrical and progresses over days, with loss of the tendon reflexes, mild sensory symptoms, bilateral facial weakness and autonomic features such as fluctuating blood pressure and pulse.
Differential diagnosis includes acute transverse myelitis (but there is no sensory level or sphincter disturbance, and reflexes would be brisk later), hypokalaemic periodic paralysis (reflexes are lost but no sensory symptoms and potassium is low), myasthenia gravis (fatigable weakness with preserved reflexes), botulism (descending paralysis with pupil involvement) and acute poliomyelitis (asymmetrical and fever).', null, '[{"point": "Guillain-Barre syndrome (acute inflammatory demyelinating polyradiculoneuropathy): preceding diarrhoea (Campylobacter), ascending symmetrical weakness, areflexia, mild sensory signs, facial weakness, autonomic changes", "marks": 3}, {"point": "Differential: any two of acute myelopathy/ transverse myelitis (sensory level, bladder), hypokalaemic periodic paralysis, myasthenia gravis, botulism, acute poliomyelitis/ other infections, tick paralysis, porphyria, critical illness", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case3', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Weakness after diarrhoea
A 34-year-old driver from Samtse comes to the hospital with 3 days of tingling in both feet followed by difficulty climbing stairs and now inability to stand. Two weeks ago he had watery diarrhoea for 4 days. On examination: alert; he can speak and swallow; mild bilateral facial weakness; power in the arms 4/5 and legs 2/5, symmetrical; absent knee and ankle jerks; plantar responses flexor; reduced vibration at the ankles; no sensory level; bladder normal. Blood pressure 150/95 mmHg with a pulse of 112/min on some readings, falling to 90/min later. Single-breath count is 14. A medical officer asks about transfer.

Describe the investigations and the immediate management, including how respiratory and autonomic problems are monitored and the specific treatment and its timing. (10 marks)', 'Monitoring. He has a rapid progression with a single-breath count of 14 and autonomic instability, so he must be admitted to a high-dependency or intensive care area. Respiratory function (forced vital capacity, or single-breath count if a spirometer is unavailable), cough strength, neck flexion strength and ability to swallow are checked every few hours. Intubation and ventilation are needed if the vital capacity falls below about 20 mL/kg, if there is a rapid fall, if he cannot cope with secretions or swallow, or when blood gases are abnormal. The ECG, blood pressure and pulse are monitored continuously because arrhythmias and large swings in blood pressure may occur.
Investigations. Serum potassium and other electrolytes and blood glucose to exclude other causes; lumbar puncture, which typically shows a raised protein with a normal cell count (it may be normal in the first week); nerve conduction studies showing slowed conduction, conduction block or absent F waves; and MRI of the spine if a myelopathy is considered.
Specific treatment. Intravenous immunoglobulin at 0.4 g/kg daily for 5 days, or plasma exchange (4 to 5 exchanges), is given as soon as possible in patients who cannot walk unaided; guidelines recommend IVIg when weakness began within 2 weeks and plasma exchange within 4 weeks. Both are equally effective, and giving both is no better. Corticosteroids do not help.
Supportive care. Prevent deep vein thrombosis with low-dose heparin and compression stockings, treat neuropathic pain with drugs such as gabapentin, monitor bladder and bowel function, give nutrition (a nasogastric tube if bulbar weakness), turn the patient regularly, and begin physiotherapy early. Reassurance and psychological support are important since the patient is fully aware.', null, '[{"point": "Admission to monitored/ high-dependency area; monitor FVC or single-breath count, bulbar function, ECG, BP/ pulse; intubation criteria", "marks": 3}, {"point": "Investigations: potassium, glucose and other electrolytes, CSF (albuminocytological dissociation), nerve conduction studies; MRI spine if myelopathy suspected; stool culture optional", "marks": 2}, {"point": "Specific treatment: IVIg 0.4 g/kg daily for 5 days or plasma exchange (4-5 exchanges); within 2 weeks (IVIg) / 4 weeks (PE) of onset; steroids not helpful", "marks": 3}, {"point": "Supportive: DVT prophylaxis, pain (gabapentin/ carbamazepine), bladder/ bowel, nutrition, physiotherapy, psychological support; avoid drugs that worsen autonomic instability", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case3', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Weakness after diarrhoea
A 34-year-old driver from Samtse comes to the hospital with 3 days of tingling in both feet followed by difficulty climbing stairs and now inability to stand. Two weeks ago he had watery diarrhoea for 4 days. On examination: alert; he can speak and swallow; mild bilateral facial weakness; power in the arms 4/5 and legs 2/5, symmetrical; absent knee and ankle jerks; plantar responses flexor; reduced vibration at the ankles; no sensory level; bladder normal. Blood pressure 150/95 mmHg with a pulse of 112/min on some readings, falling to 90/min later. Single-breath count is 14. A medical officer asks about transfer.

Discuss the prognosis, the variants of GBS, complications to watch for during recovery, and the rehabilitation and follow-up plan. (10 marks)', 'Prognosis. Most patients recover, often over weeks to many months. About 20 per cent are still unable to walk unaided after six months, a small proportion (a few per cent) die, usually from respiratory, cardiac or infective complications, and some are left with fatigue and pain. Poor outcome is more likely with older age, a rapid and severe onset, need for ventilation, a preceding diarrhoeal illness (Campylobacter) and low amplitude motor responses on nerve conduction (axonal damage).
Variants. Acute motor axonal neuropathy (AMAN) and acute motor-sensory axonal neuropathy (AMSAN) are axonal forms and are more frequent in Asia; Miller Fisher syndrome is ophthalmoplegia, ataxia and areflexia, with anti-GQ1b antibodies; other forms are the pharyngeal-cervical-brachial and paraparetic variants.
Complications. In addition to respiratory failure, there may be pneumonia, thrombosis and embolism, severe autonomic instability, pressure sores, joint contractures, pain, fatigue and depression. If deterioration continues beyond 8 weeks, or relapses occur, the diagnosis should be reconsidered as chronic inflammatory demyelinating polyneuropathy (CIDP), which needs different long-term treatment. A small number of patients worsen again after treatment (treatment-related fluctuation) and need a repeat course.
Rehabilitation. A physiotherapist and occupational therapist should begin as soon as he is stable, with positioning, passive and then active exercise, orthoses for foot drop, and a gradual return to walking. As a driver, he should resume work only when strength and reflexes are safe for driving. The family is counselled on fatigue and its management, and he is reviewed at intervals for the first year.', null, '[{"point": "Prognosis: most recover over weeks to months; about 20% unable to walk at 6 months; mortality few %; poor prognostic factors (age, severe onset, ventilation, preceding diarrhoea, low CMAP)", "marks": 3}, {"point": "Variants: AMAN/ AMSAN (axonal), Miller Fisher syndrome (ophthalmoplegia, ataxia, areflexia, anti-GQ1b), pharyngeal-cervical-brachial, paraparetic", "marks": 2}, {"point": "Complications: respiratory failure, pneumonia, DVT/ PE, autonomic dysfunction, pressure sores, contractures, pain, fatigue, depression; relapse/ CIDP if progression > 8 weeks or relapses", "marks": 3}, {"point": "Rehabilitation and follow-up: physiotherapy, occupational therapy, orthoses, return to driving/ work gradual, fatigue management, review for treatment-related fluctuation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Van Doorn PA et al., EAN/PNS guideline on diagnosis and treatment of Guillain-Barre syndrome, Eur J Neurol 2023 https://pubmed.ncbi.nlm.nih.gov/37814552/ (checked via search summary; full text not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case3', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: A grandmother who is slow and falls
A 70-year-old woman from a village in Trongsa is brought by her son. Over 3 years she has become slow in daily activities, her handwriting has become small, her voice is soft, and her right hand trembles at rest, especially when she is sitting. She now shuffles with small steps, turns in several steps, and has fallen twice in the last month. She reports constipation and loss of smell, and her son says she acts out dreams at night, shouting and hitting. On examination: masked face, reduced arm swing, cogwheel rigidity of the right arm, rest tremor, slow finger tapping, a stooped posture, and a positive pull test. She is on no medicines. There is no neurologist locally.

What is the most likely diagnosis? State the findings that support it and the clinical diagnostic criteria, and name two conditions that can mimic it. (5 marks)', 'The likely diagnosis is idiopathic Parkinson''s disease. Parkinsonism is diagnosed clinically when there is bradykinesia (slowness with decrement in amplitude on repetitive movement) together with rest tremor or rigidity. This patient has all three, with asymmetrical onset on the right, small handwriting (micrographia), soft voice, shuffling gait with difficulty turning, and postural instability (a late sign). Non-motor features that often precede the motor disease are constipation, loss of smell and REM sleep behaviour disorder, and they support the diagnosis. A good response to levodopa is further support.
Conditions that can mimic it include drug-induced parkinsonism (from antipsychotics or antiemetics such as metoclopramide; she is on no drugs), vascular parkinsonism, atypical parkinsonian disorders such as progressive supranuclear palsy, multiple system atrophy and dementia with Lewy bodies, and normal pressure hydrocephalus.', null, '[{"point": "Idiopathic Parkinson''s disease: bradykinesia plus rest tremor and rigidity, asymmetrical onset, micrographia, hypophonia, shuffling gait, postural instability (late), non-motor features (constipation, hyposmia, REM sleep behaviour disorder)", "marks": 3}, {"point": "Diagnosis is clinical (bradykinesia with rest tremor or rigidity); supportive features such as good levodopa response", "marks": 1}, {"point": "Mimics: drug-induced parkinsonism, vascular parkinsonism, atypical parkinsonism (PSP, MSA, DLB), Wilson disease (young), normal pressure hydrocephalus (any two)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case4', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: A grandmother who is slow and falls
A 70-year-old woman from a village in Trongsa is brought by her son. Over 3 years she has become slow in daily activities, her handwriting has become small, her voice is soft, and her right hand trembles at rest, especially when she is sitting. She now shuffles with small steps, turns in several steps, and has fallen twice in the last month. She reports constipation and loss of smell, and her son says she acts out dreams at night, shouting and hitting. On examination: masked face, reduced arm swing, cogwheel rigidity of the right arm, rest tremor, slow finger tapping, a stooped posture, and a positive pull test. She is on no medicines. There is no neurologist locally.

Outline the management plan, including the choice of initial drug, how you would counsel about benefits and side-effects, and the non-drug measures. (10 marks)', 'Drug treatment. She has disabling slowness and falls, so treatment is justified. Levodopa combined with carbidopa (to reduce peripheral side effects) is the most effective drug and is usually chosen in older patients; it is started in small doses and slowly increased. Dopamine agonists and MAO-B inhibitors are alternatives, but agonists are avoided in the elderly because of confusion, hallucinations, sleep attacks and impulse control disorders.
Counselling. She and her son should know that levodopa improves slowness and stiffness best, but does not stop the disease. Medicines must be taken regularly at set times; nausea, low blood pressure on standing and hallucinations may occur and should be reported; the drug should never be stopped suddenly. After some years the effect may wear off between doses and involuntary movements (dyskinesias) may appear, and the regimen is then adjusted. Metoclopramide, prochlorperazine and antipsychotics, which block dopamine, must be avoided.
Non-drug measures. Exercise and physiotherapy to improve gait and balance with cueing strategies, speech therapy for voice and swallowing, occupational therapy to adapt activities, and home safety changes (remove loose mats, handrails in the toilet, good lighting) reduce falls. Dietary fibre, fluids and a laxative help constipation. 
Other symptoms. The REM sleep behaviour disorder is made safer by removing sharp objects, placing the mattress low and protecting the bed partner, and medicines such as melatonin or low-dose clonazepam may be used. Mood and sleep are reviewed at each visit.', null, '[{"point": "Start when symptoms affect function: levodopa/ carbidopa is the most effective, especially in the elderly; dopamine agonists/ MAO-B inhibitors alternatives, caution of side-effects in older patients (hallucinations, sleepiness, impulse control)", "marks": 3}, {"point": "Counselling: take levodopa regularly, with attention to protein/ timing; nausea, orthostatic hypotension, hallucinations; avoid sudden stopping; wearing-off and dyskinesia later", "marks": 3}, {"point": "Non-drug: physiotherapy (gait, balance, cueing, exercise), speech therapy, occupational therapy, home safety, fall prevention, nutrition, constipation, sleep", "marks": 2}, {"point": "Management of REM sleep behaviour disorder safety (bed safety, melatonin/ clonazepam), constipation, mood, regular review; avoid dopamine blockers", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case4', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: A grandmother who is slow and falls
A 70-year-old woman from a village in Trongsa is brought by her son. Over 3 years she has become slow in daily activities, her handwriting has become small, her voice is soft, and her right hand trembles at rest, especially when she is sitting. She now shuffles with small steps, turns in several steps, and has fallen twice in the last month. She reports constipation and loss of smell, and her son says she acts out dreams at night, shouting and hitting. On examination: masked face, reduced arm swing, cogwheel rigidity of the right arm, rest tremor, slow finger tapping, a stooped posture, and a positive pull test. She is on no medicines. There is no neurologist locally.

Describe the complications and later problems of the disease, how you would assess and manage falls and the risk of dementia, and the role of the family and community in long-term care. (10 marks)', 'Later problems. After years, the response to levodopa becomes shorter (wearing off) and involuntary movements (dyskinesias) appear; freezing of gait and loss of balance worsen; swallowing difficulty may lead to aspiration pneumonia; blood pressure may fall on standing; hallucinations and confusion may appear (often from drugs); depression, anxiety and sleep problems are frequent; and many patients develop dementia after some years.
Falls. Each fall is investigated: look for postural drop in blood pressure, medicine effects, poor vision, foot problems and hazards in the home. Physiotherapy with balance training, walking aids, treatment of orthostatic hypotension (more fluid and salt, review drugs), home modifications and supervision reduce the risk. Because falls cause fractures, calcium, vitamin D and bone health are considered.
Cognition and mood. A short cognitive test (such as MoCA or MMSE) is done at intervals; drugs that worsen confusion (anticholinergics, some sleeping medicines) are avoided; depression is treated; and if dementia develops, a cholinesterase inhibitor can help. The early onset of REM sleep behaviour disorder and hallucinations suggests a risk of cognitive problems, so the family is warned.
Family and community. The son should be taught about the disease, giving medicines on time, safe movement, feeding and mouth care. Because the nearest neurologist is far away, a plan with the local health centre ensures regular supply of drugs, review of side effects and follow-up visits or telephone advice. In late stages, comfort-focused care and discussion of the family''s wishes are important.', null, '[{"point": "Late problems: motor fluctuations/ dyskinesias, freezing, postural instability, dysphagia/ aspiration, orthostatic hypotension, psychosis, dementia, depression, sleep problems", "marks": 3}, {"point": "Falls: assess cause (gait, orthostatic BP, medicines, vision, home), physiotherapy and balance training, walking aids, vitamin D/ bone health, supervision", "marks": 3}, {"point": "Cognition and mood: screen (MoCA/ MMSE), avoid anticholinergics, treat depression; Lewy body overlap; cholinesterase inhibitor for PD dementia", "marks": 2}, {"point": "Family/ community: caregiver education and support, regular supply of drugs through health centres, review plan, palliative care/ advance planning in late stage", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case4', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: A child with fever, headache and convulsions
A 6-year-old boy from a village in Dagana, who has not received all his vaccines, is brought to a district hospital with 3 days of fever and headache, vomiting for one day, and two generalised convulsions today after which he has not regained full consciousness. On examination: temperature 39.5 C, pulse 130/min, respiratory rate 30/min, blood pressure 100/60 mmHg; Glasgow Coma Scale score 10 (E3 V3 M4); neck stiffness; Kernig''s sign positive; no rash; pupils equal and reactive; no papilloedema; no focal weakness. Blood glucose is 5.6 mmol/L. The hospital has a laboratory, basic CT is not available, and referral takes 4 hours.

What is the provisional diagnosis? Give the main differential diagnoses and explain how you would interpret the GCS score in this child. (5 marks)', 'The provisional diagnosis is acute meningitis, most likely bacterial, with involvement of the brain (meningoencephalitis) because of the seizures and reduced consciousness. Fever, headache, vomiting, neck stiffness and a positive Kernig''s sign point to meningeal inflammation; a child with incomplete vaccination is at risk of Haemophilus influenzae, pneumococcal and meningococcal infection.
The differential diagnosis includes viral meningitis or encephalitis (herpes simplex and Japanese encephalitis, which can cause seizures and altered consciousness), cerebral malaria if there has been exposure in an endemic area, tuberculous meningitis (usually subacute over weeks), a brain abscess, and a febrile seizure or sepsis from another site (these would not usually have meningism and continuing coma).
The Glasgow Coma Scale adds eye opening, verbal response and motor response and ranges from 3 to 15. A score of 10 (E3 V3 M4) shows moderate impairment of consciousness; it should be repeated frequently, because a fall shows deterioration and a score of 8 or less means that the airway may need protection.', null, '[{"point": "Acute meningitis (probably bacterial) with encephalopathy/ seizures; meningoencephalitis", "marks": 1}, {"point": "Differential: viral meningitis/ encephalitis (including herpes simplex and Japanese encephalitis), cerebral malaria (if exposure), TB meningitis (subacute), febrile seizure, other sepsis, brain abscess", "marks": 2}, {"point": "GCS 10 (E3 V3 M4) is moderate reduction (9-12); components (eye, verbal, motor; total 3-15); falling score signals deterioration and need for airway protection if 8 or below", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Adjunct dexamethasone, ceftriaxone and aciclovir are standard textbook choices; doses deliberately not stated."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case5', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: A child with fever, headache and convulsions
A 6-year-old boy from a village in Dagana, who has not received all his vaccines, is brought to a district hospital with 3 days of fever and headache, vomiting for one day, and two generalised convulsions today after which he has not regained full consciousness. On examination: temperature 39.5 C, pulse 130/min, respiratory rate 30/min, blood pressure 100/60 mmHg; Glasgow Coma Scale score 10 (E3 V3 M4); neck stiffness; Kernig''s sign positive; no rash; pupils equal and reactive; no papilloedema; no focal weakness. Blood glucose is 5.6 mmol/L. The hospital has a laboratory, basic CT is not available, and referral takes 4 hours.

Describe your immediate management at the district hospital, including investigations, antimicrobial treatment, other drugs, supportive care and the decision to refer. (10 marks)', 'First minutes. Secure the airway and give oxygen; place the child on his side; set up an intravenous line; check glucose (normal here); give a benzodiazepine if he convulses again (for example intravenous or buccal midazolam, or diazepam, according to the hospital protocol); control fever with paracetamol; give fluids carefully since over-hydration may worsen brain swelling; and record GCS, pupils, pulse, blood pressure and respiration every 15-30 minutes.
Antimicrobial treatment. A blood culture is taken and antibiotics are started within the first hour without waiting for the lumbar puncture or transfer: an intravenous third-generation cephalosporin such as ceftriaxone is the usual choice for a child; aciclovir is added if herpes encephalitis is suspected; and dexamethasone before or with the first dose of antibiotic is recommended in suspected bacterial meningitis in children, to reduce hearing loss and neurological sequelae.
Investigations. Blood count, glucose, electrolytes, malaria smear or rapid test, and lumbar puncture if safe. It should not be done if there are focal signs, papilloedema, severe reduction in consciousness, ongoing seizures, shock or a bleeding problem; in such a situation antibiotics go ahead and the puncture is delayed. Cerebrospinal fluid is examined for cells, protein, glucose, Gram stain, culture and, where available, PCR.
Referral. Because he has altered consciousness, seizures and may need CT, intensive care or neurosurgical help, he should be referred after stabilisation, with a letter of what was given and the time. He should travel with a trained escort, oxygen and anticonvulsant at hand.', null, '[{"point": "ABC, oxygen, IV access, glucose, treat seizures (benzodiazepine), fluids careful, antipyretic, monitor GCS, pupils, vitals", "marks": 3}, {"point": "Do not delay antibiotics: blood culture then empirical IV third-generation cephalosporin (ceftriaxone); add acyclovir if encephalitis suspected; steroid adjunct (dexamethasone) before/ with first antibiotic dose in suspected bacterial meningitis", "marks": 3}, {"point": "Lumbar puncture only if no contraindication (no focal signs, GCS acceptable, no raised ICP, stable); CSF cell count, protein, glucose, Gram stain, culture, PCR; malaria smear; blood tests", "marks": 2}, {"point": "Referral decision: severe disease, reduced consciousness, need for CT, ICU; stabilise and send with notes; inform family", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Adjunct dexamethasone, ceftriaxone and aciclovir are standard textbook choices; doses deliberately not stated."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case5', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: A child with fever, headache and convulsions
A 6-year-old boy from a village in Dagana, who has not received all his vaccines, is brought to a district hospital with 3 days of fever and headache, vomiting for one day, and two generalised convulsions today after which he has not regained full consciousness. On examination: temperature 39.5 C, pulse 130/min, respiratory rate 30/min, blood pressure 100/60 mmHg; Glasgow Coma Scale score 10 (E3 V3 M4); neck stiffness; Kernig''s sign positive; no rash; pupils equal and reactive; no papilloedema; no focal weakness. Blood glucose is 5.6 mmol/L. The hospital has a laboratory, basic CT is not available, and referral takes 4 hours.

Discuss the complications that can arise in the first week and later, how they are recognised and managed, and the preventive measures at community level, including vaccination and contacts. (10 marks)', 'Early complications. Seizures need continuing control and a check for hypoglycaemia and electrolyte problems. Raised intracranial pressure shows as falling GCS, a slowing pulse with rising blood pressure, abnormal pupils and posturing, and is managed by raising the head, avoiding fluid overload, osmotic agents and urgent specialist care. Septic shock and disseminated intravascular coagulation (purpura) need early fluids, antibiotics and intensive care. Syndrome of inappropriate antidiuretic hormone secretion causes low sodium, so fluids and sodium are monitored. Other early complications are subdural effusion and hydrocephalus (enlarging head, persistent fever or vomiting).
Later complications. Sensorineural deafness is common and therefore every child should have a hearing test before or soon after discharge; others are learning and behaviour problems, epilepsy, motor deficits and hydrocephalus. The child needs follow-up of development, school performance and hearing for at least some months.
Prevention. Vaccination is the most effective: completion of the childhood schedule including Haemophilus influenzae type b, pneumococcal and (in some settings) meningococcal vaccines; health education about danger signs; and quick treatment of fever. 
Contacts. If meningococcal or Haemophilus disease is confirmed, household and close contacts receive chemoprophylaxis (rifampicin, ciprofloxacin or a single dose of ceftriaxone, depending on age and national guidance), and the case is notified to the public health authority.', null, '[{"point": "Early complications: seizures, raised ICP/ cerebral oedema, shock/ DIC, SIADH/ hyponatraemia, hypoglycaemia, subdural effusion, hydrocephalus; recognised by monitoring", "marks": 3}, {"point": "Later: deafness (audiometry), cognitive/ learning problems, epilepsy, motor deficits, hydrocephalus; follow-up of hearing and development", "marks": 3}, {"point": "Prevention: Hib, pneumococcal and meningococcal vaccines, complete childhood immunisation (EPI), health education, prompt care", "marks": 2}, {"point": "Contacts: chemoprophylaxis for close contacts of meningococcal/ Hib disease (rifampicin, ciprofloxacin or ceftriaxone) and notification to public health", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Glasgow Coma Scale range 3-15 (three components: eye, verbal, motor); modified Rankin Scale 0-6; NIHSS 0-42 (stroke scale literature, search summaries) (checked via search summary; full text not opened)", "Adjunct dexamethasone, ceftriaxone and aciclovir are standard textbook choices; doses deliberately not stated."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case5', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Headache and blurred vision in a woman
A 29-year-old woman, a nurse in Mongar, has had daily headaches for 2 months, worse in the morning and on coughing, with brief episodes of vision going grey when she bends, and a whooshing sound in her ears in time with her pulse. She is obese (weight 92 kg, height 158 cm), had a recent weight gain, and takes tetracycline for acne for 3 months. Neurological examination shows bilateral papilloedema, enlarged blind spots, and a left sixth-nerve palsy; the rest is normal. Blood pressure is 120/80 mmHg. A CT scan shows normal ventricles without a mass.

What is your leading diagnosis and what are the essential steps to confirm it and to exclude other causes of raised intracranial pressure? (5 marks)', 'The leading diagnosis is idiopathic intracranial hypertension (IIH, or pseudotumour cerebri): a young obese woman with daily headache, papilloedema, transient visual obscurations, pulsatile tinnitus and a sixth cranial nerve palsy, which in this setting is a false localising sign of raised pressure. The recent weight gain and the use of tetracycline are known associations (tetracyclines and vitamin A derivatives can raise pressure).
To confirm the diagnosis and exclude secondary causes: an MRI of the brain with MR venography is needed, because a mass, hydrocephalus or cerebral venous sinus thrombosis must be excluded; then a lumbar puncture is done with the patient lying on her side to measure the opening pressure, which is above 25 cm of CSF in adults, and the CSF cell count, protein and glucose are normal. Visual acuity, visual fields (perimetry) and the optic discs are assessed and recorded as the baseline, with optical coherence tomography or photographs if available.', null, '[{"point": "Idiopathic intracranial hypertension (pseudotumour cerebri): obese young woman, headache, papilloedema, transient visual obscurations, pulsatile tinnitus, sixth nerve palsy (false localising sign), drug (tetracycline)", "marks": 2}, {"point": "MRI brain with MR venography (exclude mass, venous sinus thrombosis, hydrocephalus)", "marks": 1}, {"point": "Lumbar puncture: raised opening pressure (above 25 cm CSF in adults) with normal CSF composition", "marks": 1}, {"point": "Visual assessment: acuity, visual fields, fundus photographs/ OCT", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case6', 1, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Headache and blurred vision in a woman
A 29-year-old woman, a nurse in Mongar, has had daily headaches for 2 months, worse in the morning and on coughing, with brief episodes of vision going grey when she bends, and a whooshing sound in her ears in time with her pulse. She is obese (weight 92 kg, height 158 cm), had a recent weight gain, and takes tetracycline for acne for 3 months. Neurological examination shows bilateral papilloedema, enlarged blind spots, and a left sixth-nerve palsy; the rest is normal. Blood pressure is 120/80 mmHg. A CT scan shows normal ventricles without a mass.

Outline the treatment, explaining the aims, the drugs and measures used, the indications for surgery and the monitoring. (10 marks)', 'Aims. The main aim is to protect the vision, since the optic nerve is threatened by the raised pressure, and to treat headache.
General measures. Stop the tetracycline and any other drug that raises pressure, and aim for weight loss through a controlled diet and exercise; a loss of 5 to 10 per cent of body weight can induce remission, and bariatric surgery is considered for severe cases. A low-salt diet helps.
Drugs. Acetazolamide, which reduces CSF production, is the first-line medicine, started in a low dose and increased as tolerated; side effects are tingling in the fingers, taste change, tiredness and kidney stones (it is avoided in early pregnancy). Topiramate is an alternative that also helps weight loss and migraine-type headache. Headache is treated carefully, avoiding overuse of analgesics. Repeated lumbar punctures give only temporary relief.
Surgery. If the vision is deteriorating despite medical treatment, optic nerve sheath fenestration protects vision, or a CSF shunt (lumboperitoneal or ventriculoperitoneal) relieves pressure, and in some patients with venous sinus stenosis, stenting is used. These are urgent in fulminant disease.
Monitoring. Visual acuity, visual fields and the discs are checked regularly (first every few weeks) by an ophthalmologist and neurologist, and the patient is told to report urgently any worsening of vision.', null, '[{"point": "Aim: protect vision and relieve headache; stop causative drug (tetracycline); weight loss (the most important disease-modifying), low-salt diet", "marks": 3}, {"point": "Acetazolamide (carbonic anhydrase inhibitor) first-line; topiramate; side-effects; repeat LP/ therapeutic LP only as a temporary measure", "marks": 3}, {"point": "Surgery: optic nerve sheath fenestration, CSF shunt (lumboperitoneal/ VP), venous stenting for fulminant or progressive visual loss", "marks": 2}, {"point": "Monitoring: regular visual fields and acuity, fundus; headache management (avoid overuse of analgesics); urgent review for deterioration", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case6', 2, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Headache and blurred vision in a woman
A 29-year-old woman, a nurse in Mongar, has had daily headaches for 2 months, worse in the morning and on coughing, with brief episodes of vision going grey when she bends, and a whooshing sound in her ears in time with her pulse. She is obese (weight 92 kg, height 158 cm), had a recent weight gain, and takes tetracycline for acne for 3 months. Neurological examination shows bilateral papilloedema, enlarged blind spots, and a left sixth-nerve palsy; the rest is normal. Blood pressure is 120/80 mmHg. A CT scan shows normal ventricles without a mass.

Discuss the differential diagnosis if the MRI venogram had shown a transverse sinus thrombosis, and the further evaluation and management of that condition; also advise this nurse on pregnancy and on work. (10 marks)', 'Venous sinus thrombosis. If the venogram shows a thrombosed transverse sinus, the diagnosis changes from IIH to cerebral venous sinus thrombosis (CVT), which can also cause raised pressure, papilloedema, headache and sixth nerve palsy. Risk factors are oral contraceptives, pregnancy and the puerperium, dehydration, infections of the ear and sinuses, inherited or acquired clotting disorders, autoimmune disease and malignancy; therefore the history of hormones is reviewed and tests for thrombophilia, inflammatory and other causes are done.
Management. Anticoagulation with heparin followed by oral anticoagulant for several months is the main treatment even if there is a small haemorrhagic infarct; seizures are treated, raised pressure is treated as for IIH (acetazolamide) and vision is protected, with urgent specialist care for rapid deterioration.
Advice on pregnancy and work (for IIH). Pregnancy is not prohibited in IIH, but weight gain should be limited, acetazolamide is avoided in early pregnancy, and eye checks are done each trimester with a plan for delivery. At work, she should be fit for ward duty as long as her vision is stable; if there is field loss or double vision, duties involving driving and night work are limited until recovery, and the employer is informed with her consent.
Counselling. She needs to understand that weight loss is the most effective treatment, that regular follow-up is essential to prevent permanent visual loss, and that worsening headache, new visual symptoms or double vision should be reported at once.', null, '[{"point": "Cerebral venous sinus thrombosis: risk factors (oral contraceptives, pregnancy, thrombophilia, dehydration, infection); confirmed by MR/ CT venography", "marks": 3}, {"point": "Management: anticoagulation (heparin then oral), treat raised ICP and seizures, look for cause (thrombophilia screen, autoimmune, malignancy)", "marks": 3}, {"point": "Pregnancy advice for IIH: not contraindicated; avoid weight gain, avoid acetazolamide in early pregnancy, regular eye checks; work: night work and driving only if vision allows; visual field limits", "marks": 2}, {"point": "Counselling and follow-up: adherence, warning signs, support", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'neurology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Neurology): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-neuronew2-case6', 3, null, null, (select id from public.specialisations where code = 'neurology'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q3';
commit;

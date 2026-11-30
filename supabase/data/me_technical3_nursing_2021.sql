-- ME Paper III (Technical, Nursing): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic steps for CPR are', null, 'Current CPR follows C-A-B: compressions, airway, breathing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressions, airway and breathing', true, 1), ('B', 'Circulation, perfusion and respiration', false, 2), ('C', 'None of the above.', false, 3), ('D', 'Cardiopulmonary Resuscitation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent pressure ulcer, the nurse needs to assess which of the following risk factors?', null, 'Immobility (activity), poor perfusion and poor nutrition are key risk factors for pressure ulcers; mental health and sleep are not core risk factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Activity, perfusion and nutrition status.', true, 1), ('B', 'Sleep patterns, activity and nutrition status.', false, 2), ('C', 'Mental health, perfusion and activity status.', false, 3), ('D', 'Mental health, sleep patterns and activity status.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To focus on the needs, experiences, feelings and ideas of the patient, the nurse uses communication skills, personal strength and understanding of human behavior to interact with the patient. What type of relationship must a nurse build with the patient to meet the patient’s needs?', null, 'A therapeutic (helping) relationship focuses on the patient''s needs, experiences, feelings and ideas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Social relationship', false, 1), ('B', 'Intimate relationship', false, 2), ('C', 'Therapeutic relationship', true, 3), ('D', 'Friendly relationship', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A male baby was delivered spontaneously following a term pregnancy. Apgar scores are 8 and 9 respectively. When are the APGAR scores taken?', null, 'Apgar scores are taken at 1 minute and 5 minutes after birth (repeated at 10 minutes if the score is low).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Immediately after birth and at 30 minutes after birth.', false, 1), ('B', 'Immediately after birth and at 5 minutes after birth.', false, 2), ('C', 'At 1 minute after birth and at 5 minutes after birth.', true, 3), ('D', 'At 5 minutes after birth and at 30 minutes after birth.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the subjective assessment of the neurological system, a nurse showed the patient book and pen and asked what it is. What is the nurse trying to assess?', null, 'Asking the patient to name common objects tests language (naming, expressive aphasia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Language ability', true, 1), ('B', 'Perception', false, 2), ('C', 'Mental status', false, 3), ('D', 'Memory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The parasitic organism that lives on the outer surface of its host is called', null, 'An ectoparasite (e.g. lice, ticks, mites) lives on the outer surface of its host.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Facultative-parasite', false, 1), ('B', 'Obligate-parasite', false, 2), ('C', 'Endo-parasite', false, 3), ('D', 'Ecto-parasite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Assessment of child’s growth is a critical component of pediatric health surveillance and the growth results from the interaction of', null, 'Growth results from the interaction of genetic potential with health and nutrition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'social, health and nutrition.', false, 1), ('B', 'education, health and nutrition.', false, 2), ('C', 'emotion, health and nutrition.', false, 3), ('D', 'genetics, health and nutrition.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse should provide an appropriate care understanding the maladaptive behavioral responses commonly seen in patients. Adopting Freud’s personality theory, if a patient exhibits “irrational impulsive behaviors”, this behavior is the characteristic of', null, 'The id works on the pleasure principle: irrational, impulsive, demanding immediate gratification.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Id', true, 1), ('B', 'Ego', false, 2), ('C', 'Superego', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is NOT the function of the kidneys?', null, 'Kidneys regulate pH, activate vitamin D and produce erythropoietin; blood amino acid levels are regulated mainly by the liver.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maintains normal pH range of blood.', false, 1), ('B', 'Production of erythropoietin.', false, 2), ('C', 'Regulates the levels of amino acids in the blood.', true, 3), ('D', 'Activates vitamin D.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most appropriate expected outcome of patient with impaired physical mobility related to bone fracture is:', null, 'For the diagnosis ''impaired physical mobility'' the expected outcome is increased mobility; the others belong to pain, perfusion and infection diagnoses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patient does not develop an infection.', false, 1), ('B', 'Patient will demonstrate increased mobility.', true, 2), ('C', 'Patient will maintain peripheral pulses, warm skin, sensation, and ability to move extremity.', false, 3), ('D', 'Patient will report relief from pain using pain assessment scale.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the risk for a woman who is undergoing permanent cessation of menstrual cycles (menopause) due to declining estrogen production which the nurse must mention during health education?', null, 'Loss of oestrogen''s protective effect raises the risk of cardiovascular (heart) disease after menopause (and osteoporosis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urinary disease', false, 1), ('B', 'Heart disease', true, 2), ('C', 'Endocrine disease', false, 3), ('D', 'Muscular disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which vital sign needs to be monitored for Digoxin (Lanoxin) during medication?', null, 'Check the apical pulse for a full minute before digoxin; withhold if below 60/min (adult) and report.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pulse Rate', true, 1), ('B', 'Blood Pressure', false, 2), ('C', 'Temperature', false, 3), ('D', 'Respiration Rate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 30-year-old pregnant woman visits the hospital for her ANC visit. She has a history of a miscarriage 5 years ago at 6 weeks of gestation and at present she has two-year-old twins. How would the nurse at the ANC clinic document the above information?', null, 'Gravida 3 (miscarriage, twin pregnancy, present pregnancy); para 1 - a twin birth counts as one birth after 20 weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gravida 3 para 1', true, 1), ('B', 'Gravida 2 para 2', false, 2), ('C', 'Gravida 3 para 2', false, 3), ('D', 'Gravida 2 Para 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is caring for a patient who is advised 500 ml of 5% dextrose in normal saline solution and 500 ml of Ringer lactate solution, to be infused intravenously (IV) over a duration of 24 hours. The nurse has tubing with a drop factor of 12 drops/ml available. How many drops/minute should the nurse administer to the patient?', null, '1000 ml x 12 drops/ml / 1440 min = 8.3, about 8 drops/min.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', '83 drops/min', false, 2), ('C', '8 drops/min', true, 3), ('D', '41 drops/min', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 56-year-old blind and deaf patient without an attendant has been admitted in your ward. As the nurse on duty, what is your primary responsibility?', null, 'Safety first: orient the patient (by touch) to the surroundings and provide a safe, secure environment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continuously keep on orientating the patient on a daily basis.', false, 1), ('B', 'Orient the patient and provide secure environment for the patient.', true, 2), ('C', 'Order and let the attendants of another patient take care of the patient.', false, 3), ('D', 'Communicate with your supervisor your patient safety concerns.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse has received nursing report from the previous shift and there are a total of four patients comprising of 3 post-operative and 1 pre-operative patients in the ward. Which of the following assessment requires further nursing interventions?', null, 'Sudden relief of severe appendicitis pain suggests perforation - needs immediate action; the others are expected findings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pain rating that has decreased from severe pain to no pain in a patient who is awaiting appendectomy.', true, 1), ('B', 'No stool secretion in a patient who is post-operative day 2 following colostomy.', false, 2), ('C', 'Shoulder pain in a patient who is post-operative day 1 from laparoscopic Cholecystectomy.', false, 3), ('D', 'Orange colored urine in a patient who is taking Pyridium and is post-operative day 3 following Transurethral Resection of the Prostate (TURP).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following statements made by the parents of newborn indicate need for further teaching, EXCEPT', null, 'Hand washing before and after cord care is correct; alcohol is no longer advised (dry cord care), the diaper is folded below the cord, and a drying dark cord is normal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I should put the baby’s diaper on so that it covers the cord.', false, 1), ('B', 'I should put alcohol on baby’s cord 3 to 4 times a day.', false, 2), ('C', 'I should wash my hands before and after I take care of the cord.', true, 3), ('D', 'I should call the doctor if the cord becomes dark.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient diagnosed with trichomoniasis is being treated with metronidazole (Flagyl). When teaching the patient about this medication, which of the following will the nurse include?', null, 'Alcohol with metronidazole causes a disulfiram-like reaction (flushing, vomiting, headache): avoid alcohol during and for 48-72 hours after therapy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'Avoid milk or dairy products during therapy.', false, 2), ('C', 'Do not drink alcohol while taking this medicine.', true, 3), ('D', 'Report any occurrence of pain in your upper abdomen immediately.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient had a colon resection. A nasogastric tube was in place when a regular diet was brought to the patient. The patient did not eat the solid food and asked that the physician be called. The nurse insisted that the solid food was the correct diet. The patient ate and subsequently had additional surgery as a result of complications. The determination of negligence in this situation is based on', null, 'Negligence needs a duty of care, a breach of that duty, and harm caused by the breach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'not calling the physician.', false, 1), ('B', 'the nurse’s persistence.', false, 2), ('C', 'the nutritionist sending the wrong food.', false, 3), ('D', 'a duty existed and it was breached.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 40-year-old athletic male patient has been diagnosed with osteoarthritis of the knee. To which patient factor will the nurse likely contribute the etiology of the disease?', null, 'In a young athlete, previous joint trauma is the likely cause of knee osteoarthritis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Current weight', false, 1), ('B', 'Gender', false, 2), ('C', 'Previous trauma', true, 3), ('D', 'Age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is caring for an infant following a cleft lip repair surgery. While comforting the infant, what should the nurse avoid?', null, 'Sucking on a pacifier strains the lip suture line, so it is avoided after cleft lip repair.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Offering sterile water', false, 1), ('B', 'Providing a mobile', false, 2), ('C', 'Holding the infant', false, 3), ('D', 'Offering a pacifier', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is caring for an 8-year-old following a routine tonsillectomy. Which finding should be reported immediately?', null, 'A high-pitched sound (stridor) signals airway obstruction (oedema or bleeding) and must be reported at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reluctance to swallow.', false, 1), ('B', 'High-pitched sound when breathing.', true, 2), ('C', 'Drooling of blood-tinged saliva.', false, 3), ('D', 'An axillary temperature of 99°F.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following techniques is correct for obtaining a wound culture specimen from a surgical site?', null, 'Collect from the clean wound base: roll a sterile swab from the centre outward; not from crusts, old drainage or the dressing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thoroughly irrigate the wound before collecting the specimen.', false, 1), ('B', 'Use a sterile swab and wipe the crusty area around the outside of the wound.', false, 2), ('C', 'Use a sterile swab to collect drainage from the dressing.', false, 3), ('D', 'Gently roll a sterile swab from the center of the wound outward to collect drainage.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse has an order to administer valium (Diazepam) 10mg and phenergan (Promethazine) 25mg for a patient awaiting surgery. The correct method of administering these medications is to', null, 'Diazepam is incompatible with other drugs in a syringe, so the two are given separately.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'administer the Valium, wait 5 minutes, and then inject the Phenergan.', false, 1), ('B', 'administer the medication separately.', true, 2), ('C', 'question the order because they cannot be given at the same time.', false, 3), ('D', 'administer the medications together in one syringe.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chart of a client with schizophrenia states that the patient has perseveration. The nurse can expect the patient to', null, 'Perseveration is persistent repetition of the same word, phrase or idea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'speak using words that rhyme.', false, 1), ('B', 'include irrelevant details in conversation.', false, 2), ('C', 'make up new words with new meanings.', false, 3), ('D', 'say the same thing over and over.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The day following the admission of a male patient, the nurse communicates with the patient. He was admitted for depression and thoughts of suicide. He looks at the nurse and says “my life is so bad and no one can do anything to help me”. The most appropriate response by the nurse would be:', null, 'Reflecting his feeling (hopelessness) is therapeutic and opens discussion, including about suicide risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It will take few weeks for you to feel better, so you need to be patient.', false, 1), ('B', 'I suggest you can listen to the music so that you can get your mind off your problems for now.', false, 2), ('C', 'Why do you feel so bad when you have so many positive things in your life?', false, 3), ('D', 'You are telling me that you are feeling hopeless at this point?', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on surgical intervention.

a) Define Peri-operative Nursing care. (2 marks)', 'a) Peri-operative nursing care is the nursing care given to a patient throughout the whole surgical experience - the pre-operative phase (from the decision for surgery until transfer to the operating table), the intra-operative phase (in the operating theatre) and the post-operative phase (from admission to the recovery room until recovery and follow-up) - to keep the patient safe and help recovery.', null, '[{"point": "Nursing care given to the surgical patient throughout the surgical experience: pre-operative, intra-operative and post-operative phases", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on surgical intervention.

b) How will you prepare a patient for surgery under General Anesthesia? (3 marks)', 'b) Preparation for general anaesthesia: confirm written informed consent; take a full history (allergies, drugs, previous anaesthesia) and make sure investigations are done (blood count, grouping and cross-match, blood sugar, renal function, ECG, chest X-ray as ordered) and the anaesthetist has reviewed the patient; keep nil by mouth as instructed (usually solids 6 hours, clear fluids 2 hours before); give pre-operative teaching - deep breathing, coughing, leg exercises, pain control - and reassure the patient; prepare the skin and mark the site, give bowel preparation if ordered; remove jewellery, dentures, hairpins, make-up, nail polish, contact lenses and prostheses; ask the patient to empty the bladder; check vital signs, weight and identification band; give pre-medication as prescribed; and complete the pre-operative checklist before transfer to the theatre.', null, '[{"point": "Any six (0.5 each): informed consent; history, investigations (blood, ECG, X-ray, grouping/ cross-match) and anaesthetic review; nil by mouth (solids ~6 h, clear fluids ~2 h); remove jewellery, dentures, make-up, nail polish, prosthesis; skin/ site preparation and site marking; empty bladder/ bowel preparation as ordered; pre-medication and regular drugs as ordered; vital signs, ID band, checklist; health teaching (deep breathing, coughing, leg exercises) and reassurance", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on tracheostomy.

a) Define tracheostomy. (2 marks)', 'a) A tracheostomy is a surgical opening (stoma) made through the front of the neck into the trachea, usually at the second to fourth tracheal rings, into which a tube is inserted to provide and maintain an airway, to remove secretions, or to allow long-term mechanical ventilation.', null, '[{"point": "A surgical opening (stoma) made in the anterior wall of the trachea (usually at the 2nd-4th tracheal rings) into which a tube is placed to provide an airway, remove secretions or allow ventilation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on tracheostomy.

b) List down three warning signs of tracheostomy tube obstruction. (3 marks)', 'b) Warning signs of tube obstruction: (1) increasing difficulty in breathing - rapid, laboured breathing with use of accessory muscles; (2) noisy breathing, whistling or stridor, or no air felt or heard coming from the tube; (3) inability to pass the suction catheter; also falling oxygen saturation and cyanosis, restlessness and anxiety, and in ventilated patients a high-pressure alarm.', null, '[{"point": "Any three: increasing breathlessness/ respiratory distress, noisy breathing or stridor/ whistling, no or reduced air flow from the tube, difficulty passing a suction catheter, falling SpO2/ cyanosis, restlessness/ anxiety, use of accessory muscles, high airway pressure alarm in ventilated patients", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Basic Life Support or BLS is a type of care that the nurses are expected to provide to anyone who experiences cardiac arrest, respiratory distress or an obstructed airway.

a) Using Ambu bag, what is the two-person CPR ratio (Compression Ventilation Rate) for an adult victim and for the infant? (3 marks)', 'a) Two-rescuer CPR with a bag-valve-mask (Ambu bag): adult - 30 chest compressions to 2 ventilations; infant - 15 compressions to 2 ventilations (30:2 if there is only one rescuer). Compressions are given at 100-120 per minute, each breath over about 1 second with visible chest rise. Once an advanced airway is in place, compressions are continuous and one breath is given every 6 seconds.', null, '[{"point": "Adult: 30 compressions : 2 ventilations (1.5); infant, two rescuers: 15 : 2 (1.5); compressions 100-120/min; with an advanced airway, continuous compressions and 1 breath every 6 seconds", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Basic Life Support or BLS is a type of care that the nurses are expected to provide to anyone who experiences cardiac arrest, respiratory distress or an obstructed airway.

b) How much oxygen flow has to be set during patient resuscitation? (2 marks)', 'b) Connect the Ambu bag with its reservoir to oxygen at a high flow of 10-15 L/min (usually 15 L/min) so that close to 100% oxygen is delivered during resuscitation. After return of spontaneous circulation, oxygen is titrated to keep SpO2 at about 94-98%.', null, '[{"point": "High-flow oxygen to the bag-valve-mask with reservoir: 10-15 L/min (usually 15 L/min), giving close to 100% oxygen; titrate after return of circulation to SpO2 94-98%", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is nursing process? Briefly explain each of the five components of nursing process.', 'The nursing process is a systematic, scientific, patient-centred and goal-oriented problem-solving method that nurses use to plan and give individualised care. Its five components are:
1. Assessment - the systematic and continuous collection, organisation, validation and recording of subjective data (what the patient says) and objective data (observation, examination, investigations).
2. Diagnosis - analysing the data to identify the patient''s actual and risk health problems and stating them as nursing diagnoses (problem, related factors, defining characteristics).
3. Planning - setting priorities, writing measurable, time-bound goals/ expected outcomes, and choosing nursing interventions with rationales - the nursing care plan.
4. Implementation - carrying out the planned interventions (independent, dependent and collaborative), continuing to reassess, and documenting the care given.
5. Evaluation - comparing the patient''s responses with the expected outcomes to decide whether goals are met, partly met or not met, and continuing, modifying or ending the plan.', null, '[{"point": "Definition: a systematic, scientific, patient-centred problem-solving method for planning and giving individualised nursing care", "marks": 1}, {"point": "Assessment: systematic collection, organisation, validation and documentation of subjective and objective data", "marks": 0.8}, {"point": "Diagnosis: analysing the data to identify actual/ risk health problems - nursing diagnosis (PES)", "marks": 0.8}, {"point": "Planning: setting priorities, measurable goals/ expected outcomes and choosing interventions - care plan", "marks": 0.8}, {"point": "Implementation: carrying out the planned interventions, documenting", "marks": 0.8}, {"point": "Evaluation: comparing patient responses with the outcomes; goals met, partly met or not met; revise the plan", "marks": 0.8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient’s profile:
45-year-old Mr. Tshewang Tashi is a middle class employee of a private company. He has a history of hypertension and was on medication for the last 5 years. Due to busy schedule, he often misses his routine check-up with doctor and that led to irregular hypertensive medication. His nuclear family consists of his wife who is a housewife and two school going children in their teenage. In the morning, his wife found him unconscious in the bed and immediately called ambulance service and brought him to hospital.
Case Scenario:
The treating doctor diagnosed hemorrhagic stroke with bad prognosis as per the CT report. Blood samples were sent for CBCs, PT-INR tests and treatment was initiated as soon as these results were out. You were the charge nurse during the shift when the patient was admitted to the ward. Patient is unconscious and did not open eyes to verbal and pain stimuli. Patient has no verbal response and had abnormal flexion posturing. Patient also has urinary incontinence.
During your interaction with the wife, she mentioned her husband complained of severe headache one day prior to admission in the hospital. She asked you repeatedly, “Will my husband get well?”

1. What is stroke and what are the risk factors of Stroke? Write common symptoms of stroke and one nursing diagnosis for stroke patient management. (10 marks)', 'Stroke (cerebrovascular accident) is the sudden loss of brain function caused by interruption of the blood supply to part of the brain - either by a blocked vessel (ischaemic stroke, about 80%) or by rupture of a vessel and bleeding into or around the brain (haemorrhagic stroke, as in Mr. Tshewang) - with signs lasting more than 24 hours or leading to death.
Risk factors: modifiable - hypertension (the most important; Mr. Tshewang''s was poorly controlled because he missed check-ups and medicines), diabetes, smoking, heavy alcohol use, high cholesterol, obesity, physical inactivity, unhealthy diet, atrial fibrillation and other heart disease, anticoagulant use and stress; non-modifiable - increasing age, male sex, family history, and previous stroke or TIA.
Common symptoms (FAST - face, arm, speech, time): sudden weakness or numbness of the face, arm or leg on one side; facial droop; slurred speech or difficulty understanding; sudden loss of vision; sudden severe headache (typical of haemorrhage, as Mr. Tshewang had the day before); dizziness and loss of balance; confusion; nausea and vomiting; and loss of consciousness.
Nursing diagnosis: Ineffective cerebral tissue perfusion related to intracerebral haemorrhage and raised intracranial pressure, as evidenced by unconsciousness (GCS 5/15) and abnormal flexion posturing. (Also acceptable: risk for aspiration or ineffective airway clearance related to decreased level of consciousness.)', null, '[{"point": "Definition: sudden loss of brain function from interrupted blood supply - ischaemic (blockage) or haemorrhagic (rupture/ bleeding) - lasting >24 h or causing death (cerebrovascular accident)", "marks": 2}, {"point": "Risk factors: modifiable - hypertension (uncontrolled, as Mr Tshewang), diabetes, smoking, alcohol, dyslipidaemia, obesity, inactivity, atrial fibrillation/ heart disease, anticoagulants, stress; non-modifiable - age, male sex, family history, previous stroke/ TIA", "marks": 3}, {"point": "Symptoms: sudden weakness/ numbness of face, arm or leg (one side), facial droop, slurred speech/ aphasia, vision loss, severe headache (haemorrhagic), dizziness/ loss of balance, confusion, vomiting, loss of consciousness (FAST)", "marks": 3}, {"point": "One nursing diagnosis correctly stated, e.g. ineffective cerebral tissue perfusion related to intracerebral haemorrhage as evidenced by unconsciousness (GCS 5); or risk for aspiration/ ineffective airway clearance related to decreased consciousness", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient’s profile:
45-year-old Mr. Tshewang Tashi is a middle class employee of a private company. He has a history of hypertension and was on medication for the last 5 years. Due to busy schedule, he often misses his routine check-up with doctor and that led to irregular hypertensive medication. His nuclear family consists of his wife who is a housewife and two school going children in their teenage. In the morning, his wife found him unconscious in the bed and immediately called ambulance service and brought him to hospital.
Case Scenario:
The treating doctor diagnosed hemorrhagic stroke with bad prognosis as per the CT report. Blood samples were sent for CBCs, PT-INR tests and treatment was initiated as soon as these results were out. You were the charge nurse during the shift when the patient was admitted to the ward. Patient is unconscious and did not open eyes to verbal and pain stimuli. Patient has no verbal response and had abnormal flexion posturing. Patient also has urinary incontinence.
During your interaction with the wife, she mentioned her husband complained of severe headache one day prior to admission in the hospital. She asked you repeatedly, “Will my husband get well?”

2. During the care of Mr. Tshewang Tashi, what are the components of nursing assessment would you assess to enable you to make a systematic approach to determine the aspects of health and human function? (10 marks)', 'Nursing assessment is the systematic, continuous collection, validation, organisation and documentation of data. For Mr. Tshewang the components are:
1. Collection of data - subjective data mainly from his wife (history of hypertension for 5 years, irregular medication and missed check-ups, severe headache the day before, how and when he was found, allergies, medicines, habits such as smoking or alcohol, past illnesses, family and social situation) and objective data from observation, physical examination, records and investigations.
2. Systematic physical assessment (head-to-toe or by body systems, or Gordon''s functional health patterns): airway, breathing and circulation; vital signs including blood pressure and temperature; neurological status - Glasgow Coma Scale, pupil size and reaction, limb movement, posture, and signs of raised intracranial pressure (rising BP, slowing pulse, irregular breathing, vomiting); swallowing and gag reflex (aspiration risk); skin and pressure areas; nutrition and hydration; elimination (urinary incontinence, bowels); mobility and hygiene.
3. Psychosocial, cultural and spiritual assessment - the wife''s anxiety and coping, the teenage children, the family''s income and support, beliefs and wishes.
4. Review of investigations - CT report, CBC, PT-INR - and the medical plan.
5. Validation, organisation and documentation of the data, so that nursing diagnoses can be made and care planned and evaluated.', null, '[{"point": "Collection of subjective data from the wife (history: hypertension, missed medicines, headache, onset, family/ social, functional status) and objective data; sources and methods (interview, observation, physical examination, records, investigations)", "marks": 3}, {"point": "Systematic physical/ functional assessment: ABC/ airway and breathing, vital signs, neurological (GCS, pupils, limb movement, posture, signs of raised ICP), cardiovascular, skin/ pressure areas, nutrition/ swallowing, elimination (incontinence, catheter), mobility, hygiene", "marks": 4}, {"point": "Psychosocial, family, spiritual/ cultural, economic needs (wife''s anxiety, teenage children, income); review of lab results (CBC, PT-INR) and CT; validation, organisation (e.g. Gordon''s functional health patterns or head-to-toe) and documentation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient’s profile:
45-year-old Mr. Tshewang Tashi is a middle class employee of a private company. He has a history of hypertension and was on medication for the last 5 years. Due to busy schedule, he often misses his routine check-up with doctor and that led to irregular hypertensive medication. His nuclear family consists of his wife who is a housewife and two school going children in their teenage. In the morning, his wife found him unconscious in the bed and immediately called ambulance service and brought him to hospital.
Case Scenario:
The treating doctor diagnosed hemorrhagic stroke with bad prognosis as per the CT report. Blood samples were sent for CBCs, PT-INR tests and treatment was initiated as soon as these results were out. You were the charge nurse during the shift when the patient was admitted to the ward. Patient is unconscious and did not open eyes to verbal and pain stimuli. Patient has no verbal response and had abnormal flexion posturing. Patient also has urinary incontinence.
During your interaction with the wife, she mentioned her husband complained of severe headache one day prior to admission in the hospital. She asked you repeatedly, “Will my husband get well?”

3. What is the scale used to measure the level of consciousness? What are the parameters assessed by this scale? What is the score of the parameters assessed for level of consciousness of Mr. Tshewang Tashi as per the case scenario? (10 marks)', 'The Glasgow Coma Scale (GCS) is used to measure the level of consciousness; it scores from 3 (deep coma) to 15 (fully alert).
Parameters: (1) Eye opening (E, 1-4): 4 spontaneous, 3 to voice, 2 to pain, 1 none. (2) Verbal response (V, 1-5): 5 oriented, 4 confused, 3 inappropriate words, 2 incomprehensible sounds, 1 none. (3) Best motor response (M, 1-6): 6 obeys commands, 5 localises pain, 4 withdraws from pain (normal flexion), 3 abnormal flexion (decorticate), 2 extension (decerebrate), 1 none.
Mr. Tshewang: no eye opening to verbal or painful stimuli - E1; no verbal response - V1; abnormal flexion posturing - M3. GCS = E1 V1 M3 = 5/15. This is severe brain injury (coma; a score of 8 or less means the airway must be protected).', null, '[{"point": "Glasgow Coma Scale (GCS), score 3-15", "marks": 2}, {"point": "Parameters: eye opening (1-4), verbal response (1-5), motor response (1-6), with the meaning of the scores", "marks": 4}, {"point": "Mr Tshewang: eyes E1 (no opening to voice or pain), verbal V1 (none), motor M3 (abnormal flexion/ decorticate) = GCS 5/15 - severe brain injury/ coma (≤8: protect airway)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient’s profile:
45-year-old Mr. Tshewang Tashi is a middle class employee of a private company. He has a history of hypertension and was on medication for the last 5 years. Due to busy schedule, he often misses his routine check-up with doctor and that led to irregular hypertensive medication. His nuclear family consists of his wife who is a housewife and two school going children in their teenage. In the morning, his wife found him unconscious in the bed and immediately called ambulance service and brought him to hospital.
Case Scenario:
The treating doctor diagnosed hemorrhagic stroke with bad prognosis as per the CT report. Blood samples were sent for CBCs, PT-INR tests and treatment was initiated as soon as these results were out. You were the charge nurse during the shift when the patient was admitted to the ward. Patient is unconscious and did not open eyes to verbal and pain stimuli. Patient has no verbal response and had abnormal flexion posturing. Patient also has urinary incontinence.
During your interaction with the wife, she mentioned her husband complained of severe headache one day prior to admission in the hospital. She asked you repeatedly, “Will my husband get well?”

4. As a charge nurse, you inserted the indwelling urinary catheter (Foley catheter) to Mr. Tshewang Tashi for his urinary incontinence as advised by treating doctor. What are the complications associated with urinary catheterization and why? Write one nursing care process for urinary incontinence. (10 marks)', 'Complications of urinary catheterisation and why they occur:
- Catheter-associated urinary tract infection - the commonest; bacteria enter during insertion or travel along the outside or inside of the catheter, and a biofilm forms on it; risk rises with every day the catheter stays in.
- Urethral trauma, bleeding and false passage - from forceful insertion or inflating the balloon in the urethra.
- Urethral stricture - from trauma or prolonged pressure and inflammation.
- Blockage and encrustation - from sediment, blood clots or kinked tubing, causing retention and bypassing (leakage).
- Bladder spasm and pain - irritation by the balloon or catheter.
- Paraphimosis in men - if the foreskin is not replaced after insertion.
- Bladder stones and, if infection spreads, pyelonephritis and urosepsis.
Nursing care process for urinary incontinence: Nursing diagnosis - total (functional) urinary incontinence related to decreased level of consciousness, as evidenced by uncontrolled passage of urine. Goal - the patient will stay dry with intact perineal skin and no urinary infection during hospital stay. Interventions (with rationale) - insert the catheter with strict aseptic technique (prevents infection); keep a closed drainage system with the bag below bladder level and free of kinks (prevents back-flow and blockage); give catheter and perineal care with soap and water daily and after soiling (reduces bacteria); keep skin clean and dry and turn 2-hourly (prevents pressure ulcer and moisture damage); maintain fluid intake and an intake-output chart (dilute urine, detect oliguria); observe urine colour, cloudiness, odour and temperature (early detection of infection); review the need for the catheter daily and remove it as soon as possible. Evaluation - the patient remains dry, the skin is intact, urine is clear and he is afebrile.', null, '[{"point": "Complications with reasons (any five): catheter-associated UTI (bacteria enter along/ through the catheter, biofilm), urethral trauma/ bleeding/ false passage, urethral stricture, bladder spasm, blockage/ encrustation, bypassing/ leakage, paraphimosis, bladder stones, sepsis", "marks": 6}, {"point": "One nursing care process for incontinence: diagnosis (e.g. functional/ total urinary incontinence related to unconsciousness), goal (skin intact, no UTI), interventions with rationale (catheter care, closed drainage below bladder, perineal hygiene, skin care, fluid balance, review need daily), evaluation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Patient’s profile:
45-year-old Mr. Tshewang Tashi is a middle class employee of a private company. He has a history of hypertension and was on medication for the last 5 years. Due to busy schedule, he often misses his routine check-up with doctor and that led to irregular hypertensive medication. His nuclear family consists of his wife who is a housewife and two school going children in their teenage. In the morning, his wife found him unconscious in the bed and immediately called ambulance service and brought him to hospital.
Case Scenario:
The treating doctor diagnosed hemorrhagic stroke with bad prognosis as per the CT report. Blood samples were sent for CBCs, PT-INR tests and treatment was initiated as soon as these results were out. You were the charge nurse during the shift when the patient was admitted to the ward. Patient is unconscious and did not open eyes to verbal and pain stimuli. Patient has no verbal response and had abnormal flexion posturing. Patient also has urinary incontinence.
During your interaction with the wife, she mentioned her husband complained of severe headache one day prior to admission in the hospital. She asked you repeatedly, “Will my husband get well?”

5. During your interaction with the wife, she asked you repeatedly, “Will my husband get well?” This statement indicates wife’s anxiety therefore, you formed a nursing diagnosis “anxiety related to apprehension regarding potential outcome”. Write nursing implementations for the expected outcome; Family is coping with illness in a positive manner. (10 marks)', 'Nursing implementations: (1) Introduce myself, take her to a quiet, private place, sit with her and listen actively; let her express her fears, worries and feelings, including crying, and acknowledge them with empathy. (2) Do not give false reassurance; give honest, simple information about his present condition and the care being given, and arrange for the treating doctor to explain the diagnosis and the poor prognosis, being present to clarify and support her. (3) Explain the equipment, procedures and what she will see, so the environment is less frightening. (4) Involve her in his care if she wishes (talking to him, holding his hand, helping with simple care) and allow flexible visiting. (5) Identify her support systems - relatives, friends, the children, a counsellor or social worker - and help with practical worries such as the children, income and travel. (6) Respect and support spiritual and cultural practices such as prayers or consulting a lama. (7) Watch her own health - rest, food, sleep - and teach simple coping and relaxation methods. (8) Prepare the family gently for a possible poor outcome and support anticipatory grief. Evaluation: she verbalises understanding of his condition, asks fewer repeated questions, uses her support systems and participates in decisions - the family is coping positively.', null, '[{"point": "Establish trust: introduce self, private quiet place, active listening, empathy, allow her to express fears and cry; acknowledge her feelings without false reassurance", "marks": 3}, {"point": "Give honest, simple information about his condition, treatment and care (with the doctor - arrange a meeting for prognosis); answer questions; explain equipment and procedures", "marks": 3}, {"point": "Involve her in care as she wishes (talking/ touching him), flexible visiting, help with practical needs; identify support - relatives, children, counsellor, social worker, religious/ spiritual support (lama, prayers); assess coping, sleep, eating; teach stress-relief", "marks": 3}, {"point": "Prepare for possible poor outcome/ grief and evaluate - she verbalises understanding and shows reduced anxiety", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Patient profile:
51-year-old Mrs. Dema is admitted for total thyroidectomy. She is diagnosed as Multinodular goiter (MNG). She is survived by a husband and six children and they own a restaurant in the capital city.
Scenario:
Mrs. Dema has a history of anterior neck lump which developed a year ago. She has noticed neck swelling, which gradually increased in size over a period of 5 to 6 months. Two weeks before coming to hospital, she started developing difficulty breathing (when lying flat) and feeling of fullness in the neck while taking food. However, she did not experience any pain.
On examination, the size of the neck lump is found to be 10x6 cm, multinodular, non-tender, firm and the larynx is pushed to the left. There are also marks of local treatment present on the left side of the neck. She is diagnosed as Multinodular Goiter (MNG) and is admitted for total thyroidectomy procedure.
On surgery day, Mrs. Dema is brought back to the ward on a trolley with RL and a neck drain which had about 100 ml of bloody discharge. On post-operative day 1, patient complained of headache, tingling sensation, muscle cramps and leg spasm and was unable to ambulate. She was stressed about the post-operative symptoms and also complained of severe pain at the surgical site. When monitoring vital signs, the patient’s BP was 102/74 mmHg, PR was 62/minute and RBS was 111 mg/dl. The patient suddenly developed carpal spasm while the nurse was measuring her blood pressure. The nurse examined the surgical site and did not find any evidence of inflammation or infection, but observed facial twitching when she gently tapped on the cheeks.
The laboratory findings:
Total protein: 6.0 g/dl (normal 6.0-8.5)
Albumin: 3.5 g/dl (normal 3.2-5.5)
Calcium: 4.2 mg/dl (normal 8.6-10.8)

1. Define total thyroidectomy? What is the major post-operative complication following total thyroidectomy? What is the rationale behind sending the blood samples for serum calcium, serum albumin and protein to the laboratory? What does the laboratory findings indicate? (10 marks)', 'Total thyroidectomy is the surgical removal of the entire thyroid gland (both lobes and the isthmus); afterwards the patient needs lifelong thyroid hormone (levothyroxine) replacement.
Major post-operative complication: hypocalcaemia due to hypoparathyroidism - the parathyroid glands, which lie behind the thyroid, may be accidentally removed, bruised or lose their blood supply. Other important complications are haemorrhage and neck haematoma causing airway obstruction, recurrent laryngeal nerve injury (hoarseness, stridor) and thyroid storm.
Rationale for the tests: serum calcium is checked to detect hypocalcaemia early. About 40-45% of serum calcium is bound to albumin, so a low albumin or total protein lowers the measured total calcium without a true fall in ionised (active) calcium; albumin and protein are therefore measured to interpret (correct) the calcium value. Corrected calcium = measured Ca + 0.8 x (4.0 - albumin g/dl).
Findings: calcium 4.2 mg/dl is far below the normal 8.6-10.8 mg/dl, while total protein (6.0) and albumin (3.5) are normal; corrected calcium is about 4.6 mg/dl. This is true, severe hypocalcaemia, most likely from post-operative hypoparathyroidism, and needs urgent treatment.', null, '[{"point": "Total thyroidectomy: surgical removal of the whole thyroid gland (both lobes and isthmus); lifelong thyroid hormone replacement needed", "marks": 2}, {"point": "Major complication: hypocalcaemia from hypoparathyroidism (parathyroid glands removed/ damaged/ devascularised); others: haemorrhage/ neck haematoma with airway obstruction, recurrent laryngeal nerve injury, thyroid storm", "marks": 3}, {"point": "Rationale: to detect hypocalcaemia early; about half of serum calcium is bound to albumin, so albumin/ protein are needed to interpret (correct) total calcium", "marks": 2}, {"point": "Findings: calcium 4.2 mg/dl, far below 8.6-10.8; protein and albumin normal (corrected Ca about 4.6 mg/dl) - true, severe hypocalcaemia, most likely post-thyroidectomy hypoparathyroidism - an emergency", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Patient profile:
51-year-old Mrs. Dema is admitted for total thyroidectomy. She is diagnosed as Multinodular goiter (MNG). She is survived by a husband and six children and they own a restaurant in the capital city.
Scenario:
Mrs. Dema has a history of anterior neck lump which developed a year ago. She has noticed neck swelling, which gradually increased in size over a period of 5 to 6 months. Two weeks before coming to hospital, she started developing difficulty breathing (when lying flat) and feeling of fullness in the neck while taking food. However, she did not experience any pain.
On examination, the size of the neck lump is found to be 10x6 cm, multinodular, non-tender, firm and the larynx is pushed to the left. There are also marks of local treatment present on the left side of the neck. She is diagnosed as Multinodular Goiter (MNG) and is admitted for total thyroidectomy procedure.
On surgery day, Mrs. Dema is brought back to the ward on a trolley with RL and a neck drain which had about 100 ml of bloody discharge. On post-operative day 1, patient complained of headache, tingling sensation, muscle cramps and leg spasm and was unable to ambulate. She was stressed about the post-operative symptoms and also complained of severe pain at the surgical site. When monitoring vital signs, the patient’s BP was 102/74 mmHg, PR was 62/minute and RBS was 111 mg/dl. The patient suddenly developed carpal spasm while the nurse was measuring her blood pressure. The nurse examined the surgical site and did not find any evidence of inflammation or infection, but observed facial twitching when she gently tapped on the cheeks.
The laboratory findings:
Total protein: 6.0 g/dl (normal 6.0-8.5)
Albumin: 3.5 g/dl (normal 3.2-5.5)
Calcium: 4.2 mg/dl (normal 8.6-10.8)

2. Name the two physical examinations to identify signs linked to hypocalcemia and describe how these tests are performed? (10 marks)', '1. Chvostek''s sign: with the patient relaxed and the mouth slightly open, the examiner taps over the facial nerve with a finger or tendon hammer, just in front of the ear below the zygomatic arch (about 2 cm anterior to the earlobe), or near the angle of the mouth. A positive sign is twitching of the facial muscles on the same side - the corner of the mouth, the nose or the eyelid. Mrs. Dema''s facial twitching on tapping the cheek is a positive Chvostek''s sign.
2. Trousseau''s sign: a blood pressure cuff is placed on the upper arm and inflated to about 20 mmHg above the systolic pressure and kept there for up to 3 minutes, occluding the brachial artery. The resulting ischaemia increases nerve irritability; a positive sign is carpal spasm - flexion of the wrist and metacarpophalangeal joints, extension of the fingers and adduction of the thumb (''obstetrician''s hand''). Mrs. Dema''s carpal spasm during BP measurement is a positive Trousseau''s sign. (Trousseau''s sign is more specific than Chvostek''s.)', null, '[{"point": "Chvostek''s sign: tap the facial nerve just in front of the ear (below the zygoma, anterior to the earlobe/ near the angle of the mouth); positive = twitching of the facial muscles/ upper lip/ corner of mouth on the same side", "marks": 5}, {"point": "Trousseau''s sign: inflate a BP cuff on the upper arm above the systolic pressure (about 20 mmHg above) for up to 3 minutes; positive = carpal spasm - flexion of wrist and metacarpophalangeal joints, extension of fingers, adduction of thumb", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Patient profile:
51-year-old Mrs. Dema is admitted for total thyroidectomy. She is diagnosed as Multinodular goiter (MNG). She is survived by a husband and six children and they own a restaurant in the capital city.
Scenario:
Mrs. Dema has a history of anterior neck lump which developed a year ago. She has noticed neck swelling, which gradually increased in size over a period of 5 to 6 months. Two weeks before coming to hospital, she started developing difficulty breathing (when lying flat) and feeling of fullness in the neck while taking food. However, she did not experience any pain.
On examination, the size of the neck lump is found to be 10x6 cm, multinodular, non-tender, firm and the larynx is pushed to the left. There are also marks of local treatment present on the left side of the neck. She is diagnosed as Multinodular Goiter (MNG) and is admitted for total thyroidectomy procedure.
On surgery day, Mrs. Dema is brought back to the ward on a trolley with RL and a neck drain which had about 100 ml of bloody discharge. On post-operative day 1, patient complained of headache, tingling sensation, muscle cramps and leg spasm and was unable to ambulate. She was stressed about the post-operative symptoms and also complained of severe pain at the surgical site. When monitoring vital signs, the patient’s BP was 102/74 mmHg, PR was 62/minute and RBS was 111 mg/dl. The patient suddenly developed carpal spasm while the nurse was measuring her blood pressure. The nurse examined the surgical site and did not find any evidence of inflammation or infection, but observed facial twitching when she gently tapped on the cheeks.
The laboratory findings:
Total protein: 6.0 g/dl (normal 6.0-8.5)
Albumin: 3.5 g/dl (normal 3.2-5.5)
Calcium: 4.2 mg/dl (normal 8.6-10.8)

3. What does facial twitching when gentle tapping on the cheek near mouth indicate? Why is the patient exhibiting symptoms of headache, tingling sensation, muscle cramps and leg spasm following surgery? Why did the patient develop carpal spasm when checking blood pressure and what does this indicate? (10 marks)', 'Facial twitching on gently tapping the cheek is a positive Chvostek''s sign. It shows increased neuromuscular irritability due to hypocalcaemia (latent tetany).
Her headache, tingling (around the mouth and fingers), muscle cramps and leg spasms: during total thyroidectomy the parathyroid glands were probably removed, bruised or lost their blood supply, so parathyroid hormone falls and serum calcium drops (her calcium is 4.2 mg/dl). Calcium stabilises nerve and muscle membranes; when it is low the threshold for firing falls, so nerves fire spontaneously, causing paraesthesia, cramps, spasms and tetany. Stress, pain and anxiety after surgery add to the headache.
The carpal spasm during BP measurement is a positive Trousseau''s sign: the inflated cuff makes the forearm ischaemic, which further increases the excitability of the already irritable nerves, so the hand muscles go into spasm. It indicates tetany due to significant hypocalcaemia - an emergency, because laryngospasm, bronchospasm, seizures and cardiac arrhythmias (prolonged QT) can follow. The doctor must be informed at once and IV calcium gluconate prepared.', null, '[{"point": "Facial twitching on tapping = positive Chvostek''s sign - neuromuscular irritability from hypocalcaemia (latent tetany)", "marks": 3}, {"point": "Symptoms: removal/ injury of parathyroids during total thyroidectomy → low PTH → low serum calcium → lowered threshold, nerves and muscles become hyperexcitable → paraesthesia (tingling around mouth/ fingers), cramps, spasms, tetany; headache (and anxiety) also linked", "marks": 4}, {"point": "Carpal spasm with cuff = positive Trousseau''s sign: cuff causes ischaemia of the arm, which further increases nerve excitability in hypocalcaemia → spasm; indicates (latent) tetany from hypocalcaemia - risk of laryngospasm, seizures, arrhythmia; needs urgent IV calcium", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Patient profile:
51-year-old Mrs. Dema is admitted for total thyroidectomy. She is diagnosed as Multinodular goiter (MNG). She is survived by a husband and six children and they own a restaurant in the capital city.
Scenario:
Mrs. Dema has a history of anterior neck lump which developed a year ago. She has noticed neck swelling, which gradually increased in size over a period of 5 to 6 months. Two weeks before coming to hospital, she started developing difficulty breathing (when lying flat) and feeling of fullness in the neck while taking food. However, she did not experience any pain.
On examination, the size of the neck lump is found to be 10x6 cm, multinodular, non-tender, firm and the larynx is pushed to the left. There are also marks of local treatment present on the left side of the neck. She is diagnosed as Multinodular Goiter (MNG) and is admitted for total thyroidectomy procedure.
On surgery day, Mrs. Dema is brought back to the ward on a trolley with RL and a neck drain which had about 100 ml of bloody discharge. On post-operative day 1, patient complained of headache, tingling sensation, muscle cramps and leg spasm and was unable to ambulate. She was stressed about the post-operative symptoms and also complained of severe pain at the surgical site. When monitoring vital signs, the patient’s BP was 102/74 mmHg, PR was 62/minute and RBS was 111 mg/dl. The patient suddenly developed carpal spasm while the nurse was measuring her blood pressure. The nurse examined the surgical site and did not find any evidence of inflammation or infection, but observed facial twitching when she gently tapped on the cheeks.
The laboratory findings:
Total protein: 6.0 g/dl (normal 6.0-8.5)
Albumin: 3.5 g/dl (normal 3.2-5.5)
Calcium: 4.2 mg/dl (normal 8.6-10.8)

4. List down the three functions of calcium in the body? Name at least two drugs that need to be given to the patient following total thyroidectomy? What is the responsibility of nurses in performing post-surgical drain care? (10 marks)', 'Functions of calcium: (1) formation and strength of bones and teeth; (2) transmission of nerve impulses and contraction of skeletal, smooth and heart muscle; (3) blood clotting (factor IV); it also stabilises cell membranes and helps hormone and enzyme release.
Drugs after total thyroidectomy: calcium gluconate 10% IV (slowly, with cardiac monitoring) for acute symptomatic hypocalcaemia, followed by oral calcium (e.g. calcium carbonate); calcitriol (active vitamin D) to improve calcium absorption when parathyroid hormone is low; and levothyroxine as lifelong thyroid hormone replacement - plus analgesics for pain as ordered.
Nurse''s responsibilities in drain care: use aseptic technique; keep the drain patent, secured and free of kinks, with vacuum/ suction maintained and the container below the wound; observe and record the amount, colour and consistency of drainage regularly (expected: small, decreasing amounts of serosanguinous fluid); report a sudden increase, fresh bright red blood, or neck swelling, tightness or breathing difficulty at once (haematoma can obstruct the airway - keep suture removal equipment at the bedside as per policy); check the insertion site for leakage, redness or infection and keep the dressing clean and dry; empty and measure the drain as ordered and record on the intake-output chart; remove the drain when ordered (usually when drainage is minimal) and explain care to the patient.', null, '[{"point": "Three functions: formation and strength of bones and teeth; nerve impulse transmission and muscle contraction (including heart); blood clotting; also hormone/ enzyme secretion, cell membrane stability", "marks": 3}, {"point": "Drugs (any two): calcium gluconate 10% IV (acute symptomatic hypocalcaemia), oral calcium carbonate, calcitriol/ vitamin D, levothyroxine (lifelong replacement); analgesics as ordered", "marks": 3}, {"point": "Drain care: aseptic technique; keep drain patent, secure, not kinked, suction maintained, bottle below the wound; observe and record amount, colour, consistency (sudden increase/ fresh blood or neck swelling → report - haematoma); check site for leakage/ infection; empty and measure as ordered; remove as ordered (usually <30-50 ml/24 h); teach patient", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Patient profile:
51-year-old Mrs. Dema is admitted for total thyroidectomy. She is diagnosed as Multinodular goiter (MNG). She is survived by a husband and six children and they own a restaurant in the capital city.
Scenario:
Mrs. Dema has a history of anterior neck lump which developed a year ago. She has noticed neck swelling, which gradually increased in size over a period of 5 to 6 months. Two weeks before coming to hospital, she started developing difficulty breathing (when lying flat) and feeling of fullness in the neck while taking food. However, she did not experience any pain.
On examination, the size of the neck lump is found to be 10x6 cm, multinodular, non-tender, firm and the larynx is pushed to the left. There are also marks of local treatment present on the left side of the neck. She is diagnosed as Multinodular Goiter (MNG) and is admitted for total thyroidectomy procedure.
On surgery day, Mrs. Dema is brought back to the ward on a trolley with RL and a neck drain which had about 100 ml of bloody discharge. On post-operative day 1, patient complained of headache, tingling sensation, muscle cramps and leg spasm and was unable to ambulate. She was stressed about the post-operative symptoms and also complained of severe pain at the surgical site. When monitoring vital signs, the patient’s BP was 102/74 mmHg, PR was 62/minute and RBS was 111 mg/dl. The patient suddenly developed carpal spasm while the nurse was measuring her blood pressure. The nurse examined the surgical site and did not find any evidence of inflammation or infection, but observed facial twitching when she gently tapped on the cheeks.
The laboratory findings:
Total protein: 6.0 g/dl (normal 6.0-8.5)
Albumin: 3.5 g/dl (normal 3.2-5.5)
Calcium: 4.2 mg/dl (normal 8.6-10.8)

5. What are the two-priority nursing diagnosis for this patient? Develop nursing care plan including goals and nursing interventions for one of the mentioned nursing diagnoses? (10 marks)', 'Priority nursing diagnoses: (1) Risk for injury (tetany, laryngospasm, seizures, cardiac arrhythmia) related to hypocalcaemia secondary to parathyroid damage during total thyroidectomy, as evidenced by tingling, cramps, positive Chvostek''s and Trousseau''s signs and serum calcium 4.2 mg/dl. (2) Acute pain related to the surgical incision, as evidenced by her complaint of severe pain at the surgical site. (Also: risk for ineffective breathing pattern/ airway clearance related to neck haematoma or laryngeal nerve injury; anxiety.)
Care plan for diagnosis 1:
Goal: within 24-48 hours her serum calcium returns towards the normal range, tingling and spasms stop, and she has no laryngospasm, seizure or arrhythmia.
Interventions and rationales: inform the doctor immediately and give IV calcium gluconate 10% slowly as ordered with cardiac monitoring - corrects calcium quickly and safely; monitor serum calcium as ordered and watch for tingling, cramps, Chvostek''s and Trousseau''s signs - detects worsening early; monitor airway and breathing, listen for stridor or hoarseness and keep oxygen, suction, a tracheostomy set and calcium gluconate at the bedside - laryngospasm can block the airway; take seizure precautions (padded side rails, low bed) - prevents injury; give oral calcium and calcitriol as ordered and teach about them - maintains calcium; monitor vital signs and ECG (QT, arrhythmias); keep the environment calm and quiet and reassure her - stress and hyperventilation worsen tetany; teach her to report tingling or cramps at once and explain follow-up of calcium levels.
Evaluation: calcium normal, no spasms or tingling, airway clear and no seizure - goal met; otherwise continue and revise.', null, '[{"point": "Two priority diagnoses: risk for injury (tetany, laryngospasm, seizures, arrhythmia) related to hypocalcaemia from parathyroid damage; acute pain related to surgical incision; also risk for ineffective airway clearance/ breathing (haematoma, laryngeal nerve injury), anxiety", "marks": 3}, {"point": "Goal for one diagnosis: measurable and time-bound (e.g. serum calcium back to normal range, no tetany/ laryngospasm within 24-48 h; or pain ≤3/10 within 1 hour)", "marks": 2}, {"point": "Interventions with rationale (at least five): monitor Chvostek/ Trousseau signs, tingling, calcium levels; give IV calcium gluconate as ordered with cardiac monitoring; airway equipment, tracheostomy set at bedside; seizure precautions; oral calcium/ calcitriol; calm, quiet environment; reassure; evaluation", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Nursing", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2021-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a client mixes regular (clear, short-acting) insulin and NPH (cloudy, intermediate-acting) insulin in one syringe, the nurse teaches the client to', null, '''Clear before cloudy'': regular insulin first, so the regular vial is not contaminated with NPH. NPH is rolled gently, not shaken.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shake the NPH vial hard before drawing it up', false, 1), ('B', 'draw up the regular insulin first', true, 2), ('C', 'draw up either insulin first', false, 3), ('D', 'draw up the NPH insulin first', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse manager gives the staff almost complete freedom to make their own decisions and offers little direction. This leadership style is', null, 'Laissez-faire leadership is ''hands-off'': the leader gives little direction and leaves decisions to the group.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Laissez-faire', true, 1), ('B', 'Bureaucratic', false, 2), ('C', 'Autocratic', false, 3), ('D', 'Democratic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Four hours after surgery a patient has BP 84/50 mmHg, pulse 128/min, cold clammy skin and urine output of 15 ml/hour. These findings most likely indicate', null, 'Hypotension, tachycardia, cold clammy skin and oliguria after surgery are signs of hypovolaemic shock (often from bleeding).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urinary retention', false, 1), ('B', 'Hypovolaemic shock', true, 2), ('C', 'Normal response to anaesthesia', false, 3), ('D', 'Fluid overload', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a patient with an acute exacerbation of COPD who is at risk of carbon dioxide retention, oxygen is usually given to keep the oxygen saturation at', null, 'Controlled oxygen to a target SpO2 of 88-92% avoids hypoxaemia without worsening CO2 retention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '80-84%', false, 1), ('B', '88-92%', true, 2), ('C', '98-100%', false, 3), ('D', '70-75%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

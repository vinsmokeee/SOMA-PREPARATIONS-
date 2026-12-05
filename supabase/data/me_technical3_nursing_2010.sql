-- ME Paper III (Technical, Nursing): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What quality improvement strategy is most likely to succeed when changing existing system practices which interfere with effective pain management?', null, 'Barriers to pain management lie across disciplines and systems, so an interdisciplinary approach (doctors, nurses, pharmacists, managers) is most likely to change practice.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Using an interdisciplinary approach', true, 1), ('B', 'Lobbying for administrative support', false, 2), ('C', 'Selecting several pain rating scales', false, 3), ('D', 'Educating the medical staff', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most accurate judge of the intensity of the patient''s pain is', null, 'Pain is whatever the person says it is; the patient''s self-report is the most reliable measure of pain intensity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient''s nurse', false, 1), ('B', 'The patient', true, 2), ('C', 'The treating physician', false, 3), ('D', 'The patient''s spouse or family', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most likely explanation for why a patient with pain would request increased doses of pain medication is', null, 'A patient asking for more analgesic most likely has more pain (disease progression, tolerance or undertreatment); addiction is rare and should not be assumed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient is experiencing increased anxiety or depression', false, 1), ('B', 'The patient is requesting more staff attention', false, 2), ('C', 'The patient''s requests are related to addiction', false, 3), ('D', 'The patient is experiencing increased pain', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is instructing a patient on how to obtain a 24-hour urine sample for creatinine clearance. Which measure is appropriate for the nurse to include in the teaching plan?', null, 'The first morning urine is discarded and then every void for the full 24 hours is saved (usually kept cool); missing any sample invalidates the test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drink extra fluid to increase the amount', false, 1), ('B', 'Save all the urine for a full 24 hours', true, 2), ('C', 'Save only enough urine to fill the container', false, 3), ('D', 'Keep the urine in a glass container only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse manager is asked to prepare a budget for the new fiscal year. Identify an example of direct costs.', null, 'Direct costs are linked directly to patient care, such as nursing salaries and supplies; utilities, maintenance and plant expenses are indirect (overhead) costs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nursing salaries', true, 1), ('B', 'Maintenance costs', false, 2), ('C', 'Physical plant expenses', false, 3), ('D', 'Utility costs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse in charge of the medical ward is considering a change in the nursing care delivery system. Currently each staff nurse is responsible for 8-12 patients with one junior nurse and one nurse assistant. This is an example of which type of delivery system?', null, 'In team nursing a registered nurse leads a small team (junior nurse, nurse assistant) that cares for a group of patients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Functional nursing', false, 1), ('B', 'Primary nursing', false, 2), ('C', 'Team nursing', true, 3), ('D', 'Task nursing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Nursing Superintendent is told during an evaluation that there is a need for improvement in the area of assertiveness. Choose an appropriate example of assertiveness.', null, 'Assertive communication respects others while stating one''s own view honestly; a is aggressive, b is hostile and c is passive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '“I agree, to a point, but I have another suggestion.”', true, 1), ('B', '“It does not matter to me, do what you want.”', false, 2), ('C', '“I am sorry, but that was a useless suggestion.”', false, 3), ('D', '“We will do it my way.”', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who had surgery for cholelithiasis was sent home with a T-tube. The patient is instructed by the nurse to start clamping the tube for several hours each day starting 3 days before the return visit to the hospital. What is the reason for this procedure?', null, 'Clamping the T-tube before removal checks whether bile flows adequately into the duodenum; if the patient tolerates clamping without pain, nausea or jaundice, the duct is patent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prevents bile flow obstruction', false, 1), ('B', 'Prevents excessive bile loss', false, 2), ('C', 'Detects complications', false, 3), ('D', 'Assesses bile flow adequacy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nursing diagnosis represents the:', null, 'A nursing diagnosis is a clinical judgement about the patient''s actual or potential health problems (responses) that nurses can treat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proposed plan of care', false, 1), ('B', 'Actual nursing intervention', false, 2), ('C', 'Assessment of patient''s data', false, 3), ('D', 'Patient''s health problems', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Elderly people have a high incidence of hip fracture because of:', null, 'Osteoporosis makes bones fragile in older people, so a simple fall can fracture the hip.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carelessness', false, 1), ('B', 'Fragility of bone', true, 2), ('C', 'Sedentary existence', false, 3), ('D', 'Rheumatoid diseases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary purpose for the regulation of nursing practice is to protect:', null, 'Nursing laws and licensing (e.g. by a nursing council) exist mainly to protect the public by ensuring safe, competent practice.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Practising nurses', false, 1), ('B', 'The public', true, 2), ('C', 'Professional standards', false, 3), ('D', 'The employing agency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major role in maintaining fluid balance in the body is performed by the:', null, 'The kidneys regulate fluid balance by adjusting the volume and concentration of urine under ADH and aldosterone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lungs', false, 1), ('B', 'Heart', false, 2), ('C', 'Liver', false, 3), ('D', 'Kidneys', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has an IV infusion. If the IV infusion infiltrates, the nurse should first:', null, 'With infiltration the infusion is stopped and the cannula removed first; then the limb is elevated and compresses applied as per protocol, and a new site used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Attempt to flush the tube', false, 1), ('B', 'Apply warm, moist soaks', false, 2), ('C', 'Discontinue the infusion', true, 3), ('D', 'Elevate the IV site', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who is receiving furosemide (Lasix) and digoxin (Lanoxin) should be observed for symptoms of electrolyte depletion caused by:', null, 'Furosemide is a loop diuretic that causes loss of potassium (and sodium, magnesium); hypokalaemia increases the risk of digoxin toxicity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diuretic therapy', true, 1), ('B', 'Sodium restriction', false, 2), ('C', 'Continuous dyspnoea', false, 3), ('D', 'Inadequate oral intake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent a pulmonary embolus in a patient on bed rest, the nurse should:', null, 'Leg exercises in bed keep venous blood moving and prevent deep vein thrombosis, the source of most pulmonary emboli.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Teach the patient to move the legs when in bed', true, 1), ('B', 'Encourage deep breathing and coughing', false, 2), ('C', 'Use the bedpan while in the bed', false, 3), ('D', 'Limit the patient''s fluid intake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When instituting oxygen therapy, the nurse recognises that the method of oxygen administration least likely to increase apprehension in the patient is:', null, 'A nasal cannula leaves the face free for eating and talking and does not cause the smothering feeling that masks and tents can cause.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Catheter', false, 1), ('B', 'Mask', false, 2), ('C', 'Tent', false, 3), ('D', 'Cannula', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is aware that the term bradycardia means:', null, 'Bradycardia is a heart rate below 60 beats per minute in an adult.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A heart rate of over 90 per minute', false, 1), ('B', 'A heart rate of under 60 per minute', true, 2), ('C', 'A grossly irregular heartbeat', false, 3), ('D', 'A heartbeat that has regular “skipped” beats', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is admitted to the hospital and has oedematous ankles. To limit oedema of the feet the nurse should prepare to:', null, 'Elevating the legs uses gravity to improve venous return and reduce dependent oedema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Apply elastic bandages', false, 1), ('B', 'Do range-of-motion exercises', false, 2), ('C', 'Elevate the legs', true, 3), ('D', 'Restrict fluids', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is concerned about contracting malaria while visiting relatives in the southern region. The nurse explains that the best way to prevent malaria is to avoid:', null, 'Malaria is spread by the bite of infected female Anopheles mosquitoes; nets, repellents and protective clothing prevent it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Over-populated areas', false, 1), ('B', 'Mosquito bites', true, 2), ('C', 'Undercooked food', false, 3), ('D', 'Untreated water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamin K is essential for normal blood clotting because it promotes:', null, 'Vitamin K is needed by the liver to make prothrombin (factor II) and factors VII, IX and X.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ionisation of blood calcium', false, 1), ('B', 'Prothrombin formation by the liver', true, 2), ('C', 'Platelet aggregation', false, 3), ('D', 'Fibrinogen formation by the liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient begins to expectorate blood. The nurse describes this episode as:', null, 'Haemoptysis is coughing up blood from the respiratory tract; haematemesis is vomiting blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haematemesis', false, 1), ('B', 'Haematuria', false, 2), ('C', 'Haemoptysis', true, 3), ('D', 'Haematoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The position in which the patient with dyspnoea should be placed is:', null, 'Sitting upright and leaning forward (orthopnoeic position) lets the lungs expand fully and eases breathing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orthopnoeic', true, 1), ('B', 'Trendelenburg', false, 2), ('C', 'Supine', false, 3), ('D', 'Sims''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As a result of fractured ribs the patient may develop:', null, 'Sharp ends of broken ribs can tear the pleura and lung, letting air into the pleural space (pneumothorax).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scoliosis', false, 1), ('B', 'Herniation of the diaphragm', false, 2), ('C', 'Obstructive lung disease', false, 3), ('D', 'Pneumothorax', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse should position a patient recovering from general anaesthesia in a:', null, 'Side-lying (recovery) position keeps the airway open and lets secretions or vomit drain, preventing aspiration while the patient is drowsy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Supine position', false, 1), ('B', 'High Fowler''s position', false, 2), ('C', 'Side-lying position', true, 3), ('D', 'Trendelenburg position', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the immediate post-operative period the nurse should give the highest priority to:', null, 'Airway comes first (ABC); anaesthesia and drowsiness can cause airway obstruction by the tongue or secretions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Observing for haemorrhage', false, 1), ('B', 'Recording the intake and output', false, 2), ('C', 'Maintaining a patent airway', true, 3), ('D', 'Checking the vital signs every 15 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two nurses are eating lunch in the cafeteria when one of them states, incorrectly, that one of the patients in the ward is a commercial sex worker and has genital herpes. A close, personal friend of the patient in question was also eating lunch at the next table and overheard the conversation. The nurses are guilty of which type of tort?', null, 'Slander is spoken false statement that harms a person''s reputation; libel is written. Both are forms of defamation, but slander is the specific tort.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Slander', true, 1), ('B', 'Defamation of character', false, 2), ('C', 'Libel', false, 3), ('D', 'Invasion of privacy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient suffers from “acid indigestion” and reports taking large amounts of antacids for relief. During the teaching phase of the nursing process, the nurse explains that this practice may cause which outcome?', null, 'Large amounts of absorbable antacids (e.g. sodium bicarbonate, calcium carbonate) can cause metabolic alkalosis, with nausea, vomiting and, if severe, tetany and seizures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Respiratory alkalosis with numbness and dizziness', false, 1), ('B', 'Metabolic alkalosis with nausea, vomiting and convulsions', true, 2), ('C', 'Respiratory acidosis with weakness and tachycardia', false, 3), ('D', 'Metabolic acidosis with muscle twitching and tremors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 25-year-old is admitted for possible overdose of a controlled substance with signs and symptoms of nausea, vomiting and decreasing level of consciousness. Which nursing diagnosis is of the highest priority?', null, 'Vomiting with a falling level of consciousness threatens the airway; risk of aspiration is the priority (airway first).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Perceptual alteration related to decreased level of consciousness', false, 1), ('B', 'Ineffective individual coping related to inappropriate use of medication', false, 2), ('C', 'High risk for aspiration related to vomiting and decreased level of consciousness', true, 3), ('D', 'Fluid volume deficit related to nausea and vomiting secondary to withdrawal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In developing objectives for the unit, the nurse manager is attempting to decrease staff turnover. Identify the most appropriate objective:', null, 'A good objective is specific, measurable and time-bound: a 10% decrease in turnover in 3 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normal attrition rates will be exceeded in the next 6 months', false, 1), ('B', 'Staff satisfaction will improve in the next 3 months', false, 2), ('C', 'Patient satisfaction questionnaires will show improved staff ratings', false, 3), ('D', 'Turnover rates will decrease by 10% in the next 3 months', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on urinary catheterisation.

a) Define catheterisation. (1 mark)', 'a) Catheterisation is the introduction of a sterile catheter through the urethra into the urinary bladder, using aseptic technique, to drain urine (or to instil fluid or medicine).', null, '[{"point": "Insertion of a sterile tube (catheter) through the urethra into the urinary bladder, under aseptic technique, to drain urine (or instil fluid)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on urinary catheterisation.

b) List four purposes of catheterisation. (2 marks)', 'b) Purposes:
1. To relieve urinary retention and empty the bladder.
2. To obtain a sterile urine specimen for culture.
3. To measure residual urine or monitor urine output accurately.
4. To keep the bladder empty before, during and after surgery or delivery.
5. To irrigate the bladder or instil medicines.
6. To keep the skin dry and protect wounds in incontinent patients.', null, '[{"point": "Four purposes (0.5 each): empty the bladder/ relieve retention; collect a sterile urine specimen; measure residual urine/ accurate urine output; keep the bladder empty before/ during surgery or delivery; instil medicines or irrigate the bladder; keep the perineum dry/ protect wounds in incontinence", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on urinary catheterisation.

c) Write down four indications for catheterisation. (2 marks)', 'c) Indications:
1. Acute or chronic urinary retention (e.g. enlarged prostate, after anaesthesia or delivery).
2. Before major abdominal, pelvic or urological surgery and caesarean section.
3. Hourly urine output monitoring in critically ill patients (shock, burns).
4. Unconscious patients or neurogenic bladder (spinal injury).
5. Bladder irrigation, e.g. after prostate surgery or with blood clots.
6. Incontinence with pressure sores or perineal wounds, and some diagnostic tests.', null, '[{"point": "Four indications (0.5 each): acute or chronic urinary retention (e.g. enlarged prostate, after surgery/ delivery); before major surgery or pelvic/ abdominal operations and caesarean section; monitoring hourly output in critically ill/ shock patients; neurogenic bladder/ unconscious patients; urological surgery or bladder irrigation; incontinence with pressure sores; diagnostic tests (cystogram)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on administration of medications.

a) Mention four routes of administration of medications. (2 marks)', 'a) Routes of administration: oral (by mouth); sublingual or buccal; parenteral - intravenous, intramuscular, subcutaneous and intradermal injections; topical (applied to the skin); inhalation (inhalers, nebuliser); rectal (suppositories, enema); vaginal; and instillation into the eye, ear or nose.', null, '[{"point": "Four routes (0.5 each): oral; sublingual/ buccal; parenteral - intravenous, intramuscular, subcutaneous, intradermal; topical (skin); inhalation; rectal; vaginal; instillation into eye/ ear/ nose", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on administration of medications.

b) What are the five rights to be followed when administering medications? (2.5 marks)', 'b) The five rights of medication administration:
1. Right patient - check identity (name, hospital number, wristband).
2. Right drug - check the drug name against the prescription and label.
3. Right dose - check the prescribed dose and calculate correctly.
4. Right route - give by the prescribed route.
5. Right time - give at the correct time and frequency.
(Other rights often added: right documentation, right reason, right response and the patient''s right to refuse.)', null, '[{"point": "Five rights (0.5 each): right patient, right drug, right dose, right route, right time", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on administration of medications.

c) Define oral medication. (0.5 marks)', 'c) Oral medication is a drug given by mouth and swallowed, to be absorbed through the gastrointestinal tract - for example tablets, capsules, syrups and suspensions.', null, '[{"point": "Oral medication: a drug given by mouth and swallowed, absorbed through the gastrointestinal tract (tablets, capsules, syrups)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 0.5,
    54, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.5, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on parenteral medication.

a) Define parenteral administration of medicine. (1 mark)', 'a) Parenteral administration means giving a medicine by a route other than the digestive tract - usually by injection into the vein (intravenous), muscle (intramuscular), under the skin (subcutaneous) or into the skin (intradermal).', null, '[{"point": "Giving a drug by a route other than the alimentary tract, usually by injection - intravenous, intramuscular, subcutaneous, intradermal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on parenteral medication.

b) List four complications of injections. (2 marks)', 'b) Complications of injections:
1. Infection - abscess at the injection site, or blood-borne infections (HIV, hepatitis B and C) from unsafe needles.
2. Nerve injury, e.g. damage to the sciatic nerve from a wrongly placed gluteal injection.
3. Pain, bruising, haematoma, tissue necrosis or sloughing (especially with irritant drugs).
4. Allergic or anaphylactic reaction.
5. Accidental injection into a blood vessel, broken needle, phlebitis or air embolism with IV injections.', null, '[{"point": "Four complications (0.5 each): infection/ abscess at site; nerve injury (e.g. sciatic nerve); pain, bruising, haematoma; tissue necrosis/ sloughing; allergic/ anaphylactic reaction; needle breakage; injection into a blood vessel; phlebitis, air embolism, transmission of blood-borne infection (HIV, hepatitis B) with unsafe needles", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on parenteral medication.

c) Mention four instructions to be given for an intravenous (IV) infusion. (2 marks)', 'c) Instructions for an intravenous infusion (to the patient and for its care):
1. Check the prescription, the type of fluid, expiry date and clarity, and use strict aseptic technique; expel air from the tubing.
2. Run the infusion at the prescribed rate (drops per minute) and check the rate and the fluid level regularly; the patient must not change the rate.
3. Keep the bottle hanging above the level of the heart and the tubing free of kinks; keep the limb still (splint if needed).
4. Tell the patient to report pain, swelling, redness or wetness at the site, and fever, chills or breathlessness; record intake and output.', null, '[{"point": "Four instructions (0.5 each): check prescription, fluid, expiry date, clarity; aseptic technique, no air in tubing; correct flow rate (drops/ min) and regular checks; keep bottle above the level of the heart, do not touch/ change rate; keep limb still, report pain, swelling, redness or leakage at the site; report fever, chills, breathlessness; record intake and output", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on eye irrigation and ear instillation.

a) List four purposes of eye irrigation. (2 marks)', 'a) Purposes of eye irrigation:
1. To remove foreign bodies such as dust or grit from the eye.
2. To wash out chemicals (acids, alkalis) in chemical injuries - an emergency, with copious irrigation.
3. To remove discharge and secretions, e.g. in conjunctivitis.
4. To cleanse the eye before eye surgery or examination, and to relieve irritation.', null, '[{"point": "Four purposes (0.5 each): remove foreign bodies/ dust; wash out chemicals (acid/ alkali burns - emergency); remove discharge and secretions (conjunctivitis); cleanse the eye before eye surgery or examination; relieve irritation/ inflammation; apply antiseptic solution", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on eye irrigation and ear instillation.

b) Name two solutions used for eye irrigation. (1 mark)', 'b) Solutions: normal saline (0.9% sodium chloride) and sterile water (in an emergency, clean tap water for chemical burns); Ringer''s lactate is also used.', null, '[{"point": "Two solutions (0.5 each): normal saline 0.9%; sterile water/ clean water (in chemical burns); Ringer''s lactate; boric acid lotion (older practice); prescribed antiseptic lotion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on eye irrigation and ear instillation.

c) Define ear instillation. (1 mark)', 'c) Ear instillation is the introduction of prescribed liquid medicine (drops) into the external auditory canal.', null, '[{"point": "Ear instillation: putting prescribed liquid drops (medication) into the external auditory canal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s4', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on eye irrigation and ear instillation.

d) State two purposes of ear instillation. (1 mark)', 'd) Purposes of ear instillation: to treat infection or inflammation of the ear canal (antibiotic or steroid drops); to soften ear wax before its removal; to relieve pain; to kill or immobilise an insect in the ear.', null, '[{"point": "Two purposes (0.5 each): treat infection/ inflammation (otitis externa) with antibiotic drops; soften wax (cerumen) before removal; relieve pain; kill or immobilise an insect in the ear; local anaesthesia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-s4', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

1. What is appendicitis? (1 marks)', 'Appendicitis is inflammation of the vermiform appendix, usually caused by obstruction of its lumen (by a faecolith, lymphoid swelling or rarely a worm or tumour) followed by bacterial infection, swelling and, if untreated, gangrene and perforation.', null, '[{"point": "Acute inflammation of the vermiform appendix, usually due to obstruction of its lumen (faecolith, lymphoid hyperplasia) with infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

2. What are the signs and symptoms of appendicitis? (3 marks)', 'Symptoms: abdominal pain that begins around the umbilicus and after some hours moves to the right lower quadrant (right iliac fossa), becoming constant and worse with movement, coughing or walking; loss of appetite; nausea and vomiting; constipation (occasionally diarrhoea).
Signs: low-grade fever and raised pulse; tenderness at McBurney''s point (one-third of the way from the right anterior superior iliac spine to the umbilicus); rebound tenderness; muscle guarding and rigidity; Rovsing''s sign (pressure on the left iliac fossa causes pain in the right); psoas and obturator signs; the patient lies still with the right hip flexed. Sudden relief of pain followed by generalised pain and rigidity suggests perforation.', null, '[{"point": "Pain starting around the umbilicus, shifting to the right iliac fossa (McBurney''s point); worse on movement and coughing", "marks": 1}, {"point": "Anorexia, nausea and vomiting; low-grade fever; constipation or sometimes diarrhoea", "marks": 1}, {"point": "Signs: tenderness and rebound tenderness at McBurney''s point, guarding/ rigidity, Rovsing''s sign, psoas sign; raised pulse; patient lies still with hip flexed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

3. Why is a laxative not given in this condition? (1 marks)', 'Laxatives (and enemas) stimulate peristalsis and raise pressure in the bowel; this can make the inflamed, swollen appendix rupture, spreading infection and causing peritonitis or an abscess.', null, '[{"point": "Laxatives increase peristalsis, which can cause the inflamed appendix to rupture/ perforate, leading to peritonitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

4. What are the diagnostic tests done to confirm appendicitis? (2 marks)', '1. Clinical history and examination - tenderness at McBurney''s point, rebound tenderness, Rovsing''s, psoas and obturator signs (scored, for example, with the Alvarado score).
2. Complete blood count - leucocytosis (raised white cells, mainly neutrophils); C-reactive protein raised.
3. Ultrasound of the abdomen - an enlarged, non-compressible appendix, fluid or abscess; CT scan when the diagnosis is still unclear.
4. Urine examination to rule out urinary infection or stones, and a pregnancy test in women of child-bearing age to rule out ectopic pregnancy.', null, '[{"point": "History and physical examination (McBurney''s tenderness, rebound, Rovsing''s sign); Alvarado score", "marks": 0.5}, {"point": "Complete blood count - raised white cell count with neutrophilia; CRP", "marks": 0.5}, {"point": "Ultrasound of the abdomen (non-compressible, enlarged appendix); CT scan if unclear", "marks": 0.5}, {"point": "Urine routine to exclude urinary tract infection/ stones; pregnancy test in women to exclude ectopic pregnancy", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

5. What are the major complications of appendicitis? (1 marks)', 'The major complications are perforation (rupture) of the appendix with generalised peritonitis, an appendicular abscess or mass, septicaemia and shock, and later adhesions causing intestinal obstruction.', null, '[{"point": "Perforation/ rupture with generalised peritonitis; appendicular abscess or mass; septicaemia; (later) adhesions and intestinal obstruction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

6. Write down the immediate post-operative nursing care of a patient who has undergone surgery. (13 marks)', 'Immediate post-operative care (first 24 hours after the appendicectomy):
1. Reception and airway: receive the patient from theatre with a handover from the anaesthetist/ theatre nurse. Keep the patient in the side-lying (recovery) position until fully conscious, maintain a clear airway (airway in place, suction secretions), give oxygen as ordered; then nurse in semi-Fowler''s position to ease breathing and localise any pus to the pelvis.
2. Observation: check pulse, blood pressure, respiration, oxygen saturation and level of consciousness every 15 minutes until stable, then half-hourly and hourly; record temperature; look for signs of shock or bleeding (fast weak pulse, falling BP, pallor, cold clammy skin).
3. Wound and drains: inspect the dressing for bleeding or soakage; note and record drain output; reinforce dressing and report heavy bleeding.
4. Fluids and nutrition: maintain IV fluids at the prescribed rate; keep nil by mouth until nausea settles and bowel sounds return, then give sips of water and progress to a light diet; give antiemetics as ordered.
5. Pain and medicines: assess pain regularly and give prescribed analgesics; give antibiotics on time.
6. Elimination: monitor urine output and ensure the patient passes urine within 6-8 hours; maintain an intake-output chart.
7. Prevention of complications: encourage deep breathing and coughing (supporting the wound), leg exercises and early ambulation (within 24 hours) to prevent chest infection, DVT and paralytic ileus; keep side rails up for safety.
8. Comfort and psychological care: mouth care, positioning, explanation and reassurance to the patient and family.
9. Documentation: record all observations, drugs, fluids and care, and report abnormal findings to the surgeon at once.', null, '[{"point": "Receive from theatre with handover; position (side-lying until conscious, then semi-Fowler''s); maintain a patent airway, oxygen as ordered, suction", "marks": 3}, {"point": "Vital signs every 15 minutes until stable, then half-hourly/ hourly; level of consciousness; oxygen saturation; watch for shock and bleeding", "marks": 3}, {"point": "Wound and drains: check dressing for bleeding/ soakage, drain output; IV fluids at the prescribed rate, nil by mouth until bowel sounds return, then sips and diet progression", "marks": 3}, {"point": "Pain relief (analgesics as ordered, pain assessment); antibiotics as prescribed; urine output monitoring/ first voiding within 6-8 hours; intake-output chart", "marks": 2}, {"point": "Prevent complications: deep breathing and coughing, early ambulation, leg exercises, safety (side rails), comfort, hygiene, reassurance; accurate documentation and reporting abnormal findings", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

7. Some of the post-operative complications are shock and haemorrhage. How will you assess (i) shock and (ii) haemorrhage? (10 marks)', '(i) Assessment of shock:
- Pulse rapid (over 100/min), weak and thready; blood pressure falling (systolic below 90 mmHg or a fall of 20 mmHg or more), narrow pulse pressure.
- Respiration rapid and shallow; low oxygen saturation.
- Skin pale, cold and clammy, cyanosis of lips and nails, delayed capillary refill (over 2 seconds).
- Restlessness, anxiety, confusion and decreasing level of consciousness; thirst.
- Urine output below 30 mL per hour (0.5 mL/kg/hour); low central venous pressure if measured.
(ii) Assessment of haemorrhage:
- Inspect the wound dressing, drains and the bed linen under the patient for fresh blood; measure and record the amount; note blood in vomit, urine or stools.
- Internal bleeding: increasing abdominal pain, swelling or distension, rigidity, bruising around the wound.
- General signs of blood loss: rising pulse, falling BP, pallor, sweating, air hunger, restlessness, thirst, fainting.
- Investigations: falling haemoglobin and haematocrit; blood grouping and cross-matching.
Vital signs are checked every 15 minutes and compared with baseline values to detect these changes early.', null, '[{"point": "(i) Shock: tachycardia with weak/ thready pulse, falling blood pressure (narrow pulse pressure), rapid shallow breathing", "marks": 2}, {"point": "(i) Shock: pale, cold, clammy skin, delayed capillary refill, cyanosis; restlessness, anxiety, confusion, decreasing consciousness; thirst; urine output below 30 mL/hour (0.5 mL/kg/h); low SpO2", "marks": 3}, {"point": "(ii) Haemorrhage: external - blood soaking the dressing, blood in drains, bed linen under the patient; internal - abdominal distension, increasing pain, rigidity", "marks": 2.5}, {"point": "(ii) Haemorrhage: signs of hypovolaemia (rising pulse, falling BP, pallor, air hunger, restlessness, thirst), falling haemoglobin/ haematocrit; regular monitoring every 15 minutes", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

8. How will you manage (i) shock and (ii) haemorrhage? (8 marks)', '(i) Management of shock:
1. Call for help and inform the surgeon at once; stay with the patient.
2. Lay the patient flat with the legs raised (unless there is a head injury or breathlessness); maintain the airway and give high-flow oxygen.
3. Insert one or two wide-bore IV cannulas, take blood for tests and cross-match, and give rapid fluid replacement (normal saline/ Ringer''s lactate, then blood or plasma expanders) as ordered.
4. Give prescribed drugs (e.g. vasopressors, antibiotics for septic shock); treat the cause.
5. Keep the patient warm but not overheated; insert a urinary catheter and record hourly urine output; monitor pulse, BP, SpO2 and consciousness every 15 minutes; reassure the patient and family; record everything.
(ii) Management of haemorrhage:
1. External bleeding: apply firm direct pressure or a pressure dressing over the wound; reinforce rather than remove soaked dressings; elevate a bleeding limb.
2. Inform the surgeon immediately; keep the patient at rest and calm; treat shock as above.
3. Send blood for grouping and cross-matching and haemoglobin; transfuse blood as ordered.
4. Keep the patient nil by mouth and prepare for return to theatre to tie off the bleeding vessel if bleeding continues; give haemostatic drugs as prescribed.
5. Measure and record blood loss and vital signs.', null, '[{"point": "(i) Shock: call for help/ inform surgeon; lie flat with legs raised (unless contraindicated); airway, high-flow oxygen; keep warm (not over-heated)", "marks": 2}, {"point": "(i) Shock: wide-bore IV access, rapid fluid replacement (crystalloids, blood) as ordered; drugs (vasopressors) as prescribed; monitor vitals, urine output (catheter), consciousness; treat the cause; reassure", "marks": 3}, {"point": "(ii) Haemorrhage: apply direct pressure/ pressure dressing, reinforce, elevate if a limb; inform surgeon immediately; blood grouping and cross-match, transfusion; prepare for return to theatre to ligate the bleeding vessel; record blood loss", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Appendicitis
Sangay Wangdi, 28 years old, is admitted to the surgical ward with an acute onset of right lower quadrant pain. Appendicitis is suspected and surgery is performed.

9. Wound care is important after surgery. What are the nurse''s responsibilities in wound dressing? (11 marks)', 'Nurse''s responsibilities in wound dressing:
1. Before the dressing: check the doctor''s order and the patient''s identity; explain the procedure and obtain consent; give an analgesic beforehand if the dressing is painful; ensure privacy and a good light; position the patient comfortably; avoid dressing during meals or bed-making.
2. Asepsis: perform hand hygiene; use a sterile dressing set, sterile gloves and a no-touch technique; open packs without contaminating them; clean from the cleanest area to the dirtiest (incision first, then surrounding skin), using one swab for one stroke.
3. Assessment: observe the wound - size, edges, colour, sutures or clips, the amount, colour and odour of discharge, swelling, redness, warmth, pain and any gaping; take a swab for culture if infected.
4. Dressing: apply the prescribed solution and dressing, cover adequately and secure firmly but comfortably; check the drain.
5. After care: dispose of soiled dressings in the correct (infectious waste) bin and sharps in a sharps container; clean or send instruments for sterilisation; perform hand hygiene; leave the patient comfortable.
6. Documentation and reporting: record the wound condition and care given; report signs of infection, bleeding or wound breakdown.
7. Health education: teach the patient and family to keep the wound clean and dry, recognise signs of infection, eat a protein- and vitamin-rich diet and come for suture removal and follow-up.', null, '[{"point": "Preparation: check doctor''s order, explain the procedure and get consent, ensure privacy, give analgesic if needed before dressing, position comfortably", "marks": 2.5}, {"point": "Asepsis: hand hygiene, sterile dressing set/ gloves, no-touch technique, clean from the cleanest area outward (top to bottom, centre to outside), one swab one stroke", "marks": 3}, {"point": "Assess the wound: size, colour, discharge (amount, colour, odour), edges, sutures, signs of infection/ dehiscence; swab for culture if infected; apply prescribed dressing and secure it; check drains", "marks": 3}, {"point": "After care: dispose of waste safely (infectious waste, sharps), clean equipment, hand hygiene; document findings and report abnormal signs; teach patient and family about wound care and nutrition", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case1', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

1. (Stage I) What signs and symptoms will tell you that she is in labour? (3 marks)', 'True labour is shown by:
1. Regular, painful uterine contractions that increase in frequency, duration and strength (for example two or more in 10 minutes lasting 20 seconds or more), starting in the back and radiating to the front, not relieved by rest.
2. Progressive effacement (thinning) and dilatation of the cervix on vaginal examination.
3. A ''show'' - a blood-stained mucus discharge as the cervical plug comes away; the membranes may rupture with leaking of liquor.
(False labour has irregular contractions that do not increase and no change in the cervix.)', null, '[{"point": "Regular, painful uterine contractions increasing in frequency, duration and strength (e.g. 2 or more in 10 minutes), felt in the back and abdomen", "marks": 1}, {"point": "Progressive effacement and dilatation of the cervix on vaginal examination", "marks": 1}, {"point": "Show (blood-stained mucus discharge); rupture of membranes/ leaking liquor may occur", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

2. (Stage I) How will you know that the fetus is all right? (2 marks)', '1. Listen to the fetal heart with a fetoscope (Pinard) or Doppler for a full minute, especially after a contraction: a regular rate of 110-160 beats per minute is normal; slowing or very fast rates suggest fetal distress.
2. Ask about fetal movements (active movements are reassuring); if the membranes have ruptured, check that the liquor is clear (meconium-stained liquor suggests distress); fundal height and lie consistent with a term fetus.', null, '[{"point": "Fetal heart rate auscultated (Pinard/ Doppler) - normal 110-160 beats per minute, regular, checked after a contraction", "marks": 1}, {"point": "Fetal movements felt by the mother; clear liquor if membranes ruptured (no meconium); normal fetal growth/ fundal height and lie", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

3. (Stage II) What assessment and examinations will you carry out on her? (10 marks)', 'Admission assessment of a woman in active labour:
1. History: name, age, gravida and para; last menstrual period and expected date of delivery; onset, frequency and strength of contractions; show; leaking of liquor; fetal movements; past pregnancies and deliveries, medical and surgical history, allergies; antenatal card - blood group, haemoglobin, results of HIV, syphilis and hepatitis B tests, tetanus immunisation, any problems in this pregnancy.
2. General examination: general condition, height and weight; pallor, jaundice, oedema; vital signs - temperature, pulse, blood pressure and respiration; breasts; varicose veins; state of the bladder (encourage her to empty it).
3. Abdominal examination: inspection (size, shape, scars); fundal height; lie, presentation and position of the fetus; engagement of the head (fifths palpable above the brim); uterine contractions - frequency, duration and strength over 10 minutes; fetal heart rate.
4. Vaginal examination (with aseptic technique, after explaining): state of the vulva and vagina; cervical effacement and dilatation; whether membranes are intact or ruptured and the colour of the liquor; presenting part, its station and position; moulding and caput; adequacy of the pelvis.
5. Investigations: urine for protein and sugar (and ketones); haemoglobin and blood group if not known.
6. Record all findings and start the partograph once she is in active labour, to monitor progress, maternal and fetal condition.', null, '[{"point": "History: name, age, gravida/ para, LMP and EDD, onset and frequency of contractions, show, leaking, fetal movements; past obstetric, medical and surgical history; ANC record (blood group, Hb, HIV/ syphilis/ hepatitis B results, tetanus vaccination)", "marks": 2}, {"point": "General examination: general condition, height, weight, pallor, oedema, vital signs (temperature, pulse, BP, respiration), breast and lower limbs; bladder", "marks": 2}, {"point": "Abdominal examination: inspection, fundal height, lie, presentation, position, engagement (fifths palpable), contractions (frequency, duration, strength), fetal heart rate", "marks": 2.5}, {"point": "Vaginal examination (aseptic): cervical dilatation and effacement, membranes and liquor, presenting part, station, position, moulding/ caput, pelvic adequacy", "marks": 2.5}, {"point": "Investigations: urine for protein and sugar, Hb, blood group if not known; start partograph to record findings", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

4. (Stage III) The baby was blue and limp and did not breathe. What will you do? (5 marks)', 'Newborn resuscitation (Helping Babies Breathe / neonatal resuscitation approach):
1. Call for help. Note the time of birth. Dry the baby quickly and thoroughly with a warm cloth, remove the wet cloth and keep the baby warm (skin-to-skin or under a radiant warmer); drying and rubbing the back also stimulate breathing.
2. Position the head in a neutral, slightly extended position to open the airway; clear secretions with a suction bulb or catheter (mouth then nose) only if they block the airway.
3. If the baby is still not breathing within one minute of birth (the ''Golden Minute''), clamp and cut the cord and start bag-and-mask ventilation with room air at about 40 breaths per minute, checking that the chest rises.
4. After one minute of ventilation, reassess breathing and heart rate. If the heart rate is below 100, continue ventilation and correct the technique; if it stays below 60 per minute despite effective ventilation, start chest compressions with ventilation (3 compressions : 1 breath) and give oxygen; call the doctor/ paediatrician and prepare to refer.
5. When the baby breathes well, keep warm, monitor breathing, colour and heart rate, give to the mother for skin-to-skin contact and early breastfeeding; inform and support the mother; record the Apgar scores and the actions taken.', null, '[{"point": "Call for help; dry the baby quickly with a warm cloth, keep warm (remove wet cloth, cover, under radiant warmer); stimulate by rubbing the back", "marks": 1}, {"point": "Position the head slightly extended (neutral ''sniffing'' position); clear the airway - suction mouth then nose only if secretions block it", "marks": 1}, {"point": "If still not breathing within 1 minute (the Golden Minute): start bag-and-mask ventilation with room air, 40 breaths per minute, watch chest rise", "marks": 1.5}, {"point": "Reassess after 1 minute: heart rate/ breathing; if heart rate below 60 after effective ventilation, chest compressions with ventilation (3:1); oxygen; refer/ call doctor; record Apgar", "marks": 1}, {"point": "Keep the baby warm, inform and reassure mother, document; post-resuscitation care (monitor, early breastfeeding when stable)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

5. (Stage IV) What will you include in your initial assessment of Mrs Wangmo, and why? (6 marks)', 'Initial (rapid) assessment and the reasons:
1. General condition - level of consciousness, colour (pallor), sweating, restlessness, anxiety: to see quickly whether she is in shock and needs emergency resuscitation.
2. Vital signs - pulse, blood pressure, respiration and temperature: a fast weak pulse, low BP and rapid breathing indicate hypovolaemic shock; fever suggests infection.
3. Amount and nature of the bleeding - inspect pads, linen and clots and estimate the blood loss; check whether bleeding is continuing: to judge the severity (postpartum haemorrhage is a loss of 500 mL or more after vaginal birth, or any loss that affects her condition) and urgency.
4. Uterus - palpate its tone and height: a soft, boggy uterus means atony, the commonest cause of PPH, and needs massage and uterotonics; also check the bladder, because a full bladder stops the uterus contracting.', null, '[{"point": "Rapid general assessment: general condition, level of consciousness, pallor, anxiety - to detect shock", "marks": 1.5}, {"point": "Vital signs - pulse, blood pressure, respiration, temperature - to detect hypovolaemic shock (rapid pulse, low BP) and infection", "marks": 1.5}, {"point": "Amount of blood loss (pads, linen, clots) and whether bleeding continues - to judge severity (PPH = 500 mL or more after vaginal birth)", "marks": 1.5}, {"point": "Palpate the uterus - tone (soft/ firm), height; bladder full or not - atony is the commonest cause; full bladder prevents contraction", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

6. (Stage IV) What particular aspects of Mrs Wangmo''s examination will help you make a diagnosis or identify her problems/ needs, and why? (3 marks)', 'The causes of postpartum haemorrhage are the ''4 Ts'' - tone, tissue, trauma and thrombin - and the examination looks at each:
1. Uterine tone - a soft, poorly contracted uterus means atonic PPH; a firm, well-contracted uterus means the cause is elsewhere.
2. The placenta and membranes - if they are incomplete, retained placental tissue is preventing contraction.
3. The perineum, vagina and cervix - tears or lacerations bleed even when the uterus is firm.
(Also check whether the blood clots - failure to clot suggests a coagulation disorder.)', null, '[{"point": "Uterine tone: soft and relaxed = atonic PPH; firm and contracted points to other causes", "marks": 1}, {"point": "Placenta and membranes: incomplete = retained products/ fragments", "marks": 1}, {"point": "Perineum, vagina and cervix: tears/ lacerations cause bleeding with a firm uterus; (also clotting - blood that does not clot suggests coagulopathy)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

7. (Stage V) Based on these findings, what is Mrs Wangmo''s diagnosis (problem/ need)? (1 marks)', 'Primary postpartum haemorrhage (bleeding within 24 hours of birth) most probably due to trauma - tears of the cervix or upper vagina - because the uterus is firm and well contracted, the placenta is complete and the perineum is intact.', null, '[{"point": "Primary postpartum haemorrhage most probably due to genital tract trauma (cervical/ vaginal tears), since the uterus is firm and the placenta complete", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

8. (Stage V) Based on your diagnosis, what is your plan of care for Mrs Wangmo, and why? (5 marks)', 'Plan of care:
1. Call for help and inform the doctor; stay with her, keep her lying flat and warm, and reassure her - she is still bleeding and at risk of shock.
2. Insert a wide-bore IV cannula, take blood for haemoglobin, grouping and cross-matching; start IV fluids (normal saline/ Ringer''s lactate) and arrange blood transfusion if needed - to replace the volume lost.
3. Monitor pulse, blood pressure, respiration, consciousness, uterine tone and blood loss every 15 minutes; catheterise to empty the bladder and measure urine output - to detect deterioration early and keep the uterus contracted.
4. Under a good light and with adequate pain relief or anaesthesia, examine the cervix and vagina with a speculum to find the tears, and repair them (or apply firm pressure/ a vaginal pack and refer if repair is beyond the facility) - because trauma is the probable cause and the bleeding stops only when the tears are sutured.
5. Continue oxytocin as ordered to keep the uterus contracted; after repair, monitor bleeding and vital signs, give iron and folic acid, watch for infection, encourage breastfeeding, and record everything.', null, '[{"point": "Call for help/ doctor; keep her warm, lying flat; monitor vitals and bleeding closely - she is still bleeding and may go into shock", "marks": 1}, {"point": "IV access with wide-bore cannula, blood for Hb, grouping and cross-match; IV fluids; blood transfusion if needed - replace losses and prevent shock", "marks": 1}, {"point": "Good light, speculum examination of cervix and vagina (with analgesia/ anaesthesia) to locate tears; repair tears; apply pressure/ pack if needed until repair - stop the source of bleeding", "marks": 1.5}, {"point": "Empty the bladder/ catheter, keep the uterus contracted (oxytocin as ordered), record intake-output; refer if repair not possible", "marks": 1}, {"point": "Reassure, explain; post-repair monitoring, iron supplements, observe for infection; document", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

9. (Stage VI) What advice/ instructions will you give her on discharge? (5 marks)', 'Discharge advice:
1. Diet and medicines: eat a balanced diet with extra protein, green leafy vegetables, meat, eggs and pulses and plenty of fluids; continue iron and folic acid tablets for at least 3 months because of the blood loss.
2. Breastfeeding and baby care: breastfeed exclusively for 6 months, on demand, day and night; keep the baby warm and clean; keep the cord stump clean and dry; complete the baby''s immunisations on schedule.
3. Hygiene and rest: daily bath, perineal hygiene and changing pads regularly; adequate rest and sleep; gradual return to activity; postnatal exercises.
4. Family planning: discuss birth spacing and choose a method (e.g. lactational amenorrhoea, progestogen-only pill, injectable, IUCD, condoms).
5. Danger signs: return at once for heavy bleeding, fever, foul-smelling discharge, severe headache or fits, painful swollen breasts, calf pain, or depression; for the baby - poor feeding, fever, fast breathing, jaundice, convulsions or a red cord.
6. Attend postnatal check-ups as advised.', null, '[{"point": "Nutrition: balanced diet with extra protein, iron-rich foods, fluids; continue iron and folic acid (anaemia after PPH)", "marks": 1}, {"point": "Exclusive breastfeeding for 6 months, on demand; breast care; cord care and keeping baby warm; baby''s immunisation", "marks": 1}, {"point": "Personal hygiene, perineal care, rest and sleep, gradual activity, postnatal exercises", "marks": 1}, {"point": "Family planning/ birth spacing advice and methods; resume intercourse when comfortable", "marks": 1}, {"point": "Danger signs in mother (heavy bleeding, fever, foul discharge, severe headache, breast pain) and baby (poor feeding, fever, jaundice, difficult breathing) - come at once; postnatal follow-up visits", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

10. (Stage VI) What are the things to be included in the postnatal examination of the mother? (6 marks)', 'Postnatal examination of the mother:
1. General condition and history - how she feels, sleep, appetite, mood (screen for postnatal depression), any complaints.
2. Vital signs - temperature, pulse, blood pressure and respiration; pallor and haemoglobin (anaemia after the haemorrhage).
3. Breasts - engorgement, cracked or sore nipples, lumps or signs of mastitis; how breastfeeding is going.
4. Abdomen - involution of the uterus (fundal height decreasing, no tenderness); bladder (passing urine normally, no retention or incontinence) and bowels.
5. Lochia - amount, colour (rubra, serosa, alba) and smell; perineum and vagina - healing of tears and sutures, signs of infection.
6. Legs - calf pain, swelling or tenderness (deep vein thrombosis), oedema, varicose veins.
7. Counselling - family planning, nutrition and supplements, rest, hygiene, danger signs and the baby''s immunisation; record findings and plan the next visit.', null, '[{"point": "General condition, vital signs (temperature, pulse, BP), pallor/ Hb (anaemia after PPH), sleep, mood (postnatal depression)", "marks": 1.5}, {"point": "Breasts: engorgement, cracked nipples, mastitis; breastfeeding problems", "marks": 1}, {"point": "Abdomen: involution of the uterus (fundal height, tenderness); bladder and bowel function", "marks": 1}, {"point": "Lochia (amount, colour, odour); perineum/ tears and suture line healing; signs of infection", "marks": 1.5}, {"point": "Legs (calf tenderness, DVT), oedema; counselling on family planning, nutrition, immunisation of the baby; supplements given", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 10, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Labour and delivery
I. You are on duty in the maternity ward and Mrs Wangmo, a 39-weeks pregnant woman complaining of labour pain, comes to you seeking admission. You want to make sure that she is actually in labour before proceeding with the admission process.
II. Realising that Mrs Wangmo is in the active first stage of labour, you decide to admit her and carry out the routine examinations.
III. Mrs Wangmo had a normal spontaneous vaginal birth. She gave birth to a baby boy weighing 2.8 kg. The baby was blue and limp and did not breathe.
IV. At the completion of the second stage she was given ergometrine 0.2 mg. The placenta was delivered 5 minutes later, without complication. Thirty minutes later, she reports that she has heavy vaginal bleeding.
V. You have completed your assessment of Mrs Wangmo, and your main findings include the following: her temperature is 37 °C, her pulse rate is 88, her blood pressure is 110/80 mmHg and her respiration rate is 18 per minute. Her uterus is firm and well contracted. The placenta is complete. She has no perineal trauma. Examination of the vagina and cervix is difficult because she continues to have heavy vaginal bleeding; therefore, tears of the cervix and vagina have not yet been ruled out.
VI. Mrs Wangmo and her baby remained in the hospital for about 2 weeks and finally they were discharged.

11. List the types of routine immunisation/ vaccination given to children in Bhutan. (4 marks)', 'Routine childhood vaccines in Bhutan''s Expanded Programme on Immunisation (EPI):
1. BCG - against tuberculosis, given at birth (with a birth dose of hepatitis B vaccine).
2. Polio vaccines - oral polio vaccine (OPV) in several doses and inactivated polio vaccine (IPV).
3. Pentavalent vaccine - diphtheria, pertussis, tetanus, hepatitis B and Haemophilus influenzae type b (DPT-HepB-Hib), three doses in infancy, followed by a DPT booster.
4. Measles-rubella (MR) vaccine - two doses (introduced in 2006, replacing measles vaccine).
5. Pneumococcal conjugate vaccine (PCV) and rotavirus vaccine - in the newer schedule.
6. HPV vaccine for girls of about 12 years (from 2010-2011; boys added later) against cervical cancer, and tetanus-diphtheria (Td) boosters for school children.
(In 2010 the schedule was BCG, OPV, pentavalent/ DPT-HepB, measles/ MR, DT/ TT and HPV; newer vaccines were added later.)', null, '[{"point": "BCG (tuberculosis) at birth; hepatitis B birth dose", "marks": 0.5}, {"point": "Polio vaccines - oral polio vaccine (OPV) and inactivated polio vaccine (IPV)", "marks": 0.5}, {"point": "Pentavalent vaccine (DPT + hepatitis B + Haemophilus influenzae type b); DPT booster; Td/ tetanus-diphtheria for older children", "marks": 1}, {"point": "Measles-rubella (MR) vaccine (two doses); pneumococcal conjugate vaccine (PCV)", "marks": 1}, {"point": "Rotavirus vaccine (where included); HPV vaccine for 12-year-old girls (and later boys) against cervical cancer", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s current routine schedule (hepatitis B birth dose, PCV, rotavirus, HPV for boys, exact doses) should be confirmed by a nursing/ EPI expert against the latest Ministry of Health EPI manual."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Nursing", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2010-case2', 11, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of immunity results when a person receives tetanus immunoglobulin after a deep, dirty wound?', null, 'Ready-made antibodies given by injection give immediate but short-lived artificially acquired passive immunity; a tetanus toxoid vaccine gives active immunity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["New question written by Claude to replace 2010 MCQ 19 (see module notes); please check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Artificially acquired passive immunity', true, 1), ('B', 'Naturally acquired passive immunity', false, 2), ('C', 'Naturally acquired active immunity', false, 3), ('D', 'Artificially acquired active immunity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

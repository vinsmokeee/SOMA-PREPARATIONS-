-- ME Paper III (Technical, Nursing): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client’s burn wounds are being cleaned twice a day in a hydrotherapy tub. Which of the following interventions should be included in the plan of care before a hydrotherapy treatment is initiated?', null, 'Hydrotherapy wound cleaning is very painful: give analgesia about 30 minutes before so it acts during the procedure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase the intravenous flow rate to offset fluids lost through the therapy.', false, 1), ('B', 'Administer pain medication 30 minutes before therapy to help manage pain.', true, 2), ('C', 'Apply a topical antibiotic cream to burns to prevent infection.', false, 3), ('D', 'Limit food and fluids 45 minutes before therapy to prevent nausea and vomiting.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse may be able to minimise the client’s discomfort during parenteral medication in the following ways EXCEPT:', null, 'Injecting slowly (about 10 seconds per mL) reduces pain; injecting fast increases tissue pressure and discomfort.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diverting the client’s attention from the procedure through conversation', false, 1), ('B', 'Positioning the client as comfortable as possible', false, 2), ('C', 'Selecting proper injection site.', false, 3), ('D', 'Injecting the medication as fast as possible', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The partial or total separation of a wound is called:', null, 'Dehiscence is partial or total separation of wound layers; evisceration is protrusion of organs through the open wound.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fistula', false, 1), ('B', 'Evisceration', false, 2), ('C', 'Decubitus ulcer', false, 3), ('D', 'Dehiscence', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are a paediatric nurse caring for a 13-year-old boy. His mother states: “I think my son is sexually interested in girls”. Which is the most appropriate response?', null, 'Interest in the opposite sex is a normal part of early adolescence; the nurse reassures the mother with this information.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Has this been going on for a while?', false, 1), ('B', 'Teenagers often show signs of sexual interest in girls', true, 2), ('C', 'How do you know this?', false, 3), ('D', 'I will talk to the doctor about it', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When assessing a dark skinned client for cyanosis, the nurse should examine:', null, 'In dark-skinned clients cyanosis is best seen in the oral mucous membranes (and conjunctivae).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A client’s nail bed', false, 1), ('B', 'A client’s oral mucous membrane', true, 2), ('C', 'A client’s palm', false, 3), ('D', 'A client’s retina', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Older adults with known cardiovascular disease must balance which of the following measures for optimum health?', null, 'Diet, exercise and prescribed medication together control cardiovascular risk factors in older adults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diet, exercise, and medication.', true, 1), ('B', 'Stress, hypertension, and pain.', false, 2), ('C', 'Social events, diet, and smoking.', false, 3), ('D', 'Mental health, diet, and stress.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time taken by a medicine to produce a therapeutic response is called:', null, 'Onset of action is the time from giving a drug to the start of its therapeutic effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Onset', true, 1), ('B', 'Plateau', false, 2), ('C', 'Duration', false, 3), ('D', 'Peak', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An adolescent who sustained a tibia fracture in a motor vehicle accident has a cast. What should the nurse do to help relieve the itching?', null, 'Cool air from a hair dryer on a cool setting relieves itching; never put objects, water or creams inside a cast.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use sterile applicators to scratch the itch', false, 1), ('B', 'Apply cool air under the cast with a blow-dryer', true, 2), ('C', 'Apply hydrocortisone cream under the cast using sterile applicator.', false, 3), ('D', 'Apply cool water under the cast', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following nursing diagnostic statements is NOT correct?', null, 'The problem and its cause say the same thing (low self-esteem related to low self-esteem), so the statement is incorrect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ineffective airway clearance related to obesity', false, 1), ('B', 'Impaired skin integrity related to altered circulation', false, 2), ('C', 'Ineffective individual coping related to fear about unknown prognosis', false, 3), ('D', 'Self esteem disturbance related to low self esteem', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Measurement of vital signs is very important as it provides data to determine the patient’s', null, 'Vital signs show the state of health and the response to both medical and nursing care.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'State of health', false, 1), ('B', 'Response to nursing therapy', false, 2), ('C', 'Response to medical therapy', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of wound healing for a caesarean wound is:', null, 'A clean surgical incision closed with sutures, like a caesarean wound, heals by primary intention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Healing by tertiary intention', false, 2), ('C', 'Healing by primary intention', true, 3), ('D', 'Healing by secondary intention', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are the parts of a needle?', null, 'A needle has a hub, a shaft and a bevel; the barrel and plunger are parts of the syringe.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bevel, plunger, shaft', false, 1), ('B', 'None of the above', false, 2), ('C', 'Shaft, bevel, hub', true, 3), ('D', 'Hub, barrel, bevel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse receives the pre-operative blood reports for a client who is scheduled to undergo surgery. Which of the following laboratory findings should you report to the surgeon?', null, 'Normal creatinine is about 0.6-1.2 mg/dl; 2.6 mg/dl shows impaired kidney function and must be reported.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Creatinine is 2.6 mg/dl', true, 1), ('B', 'Haematocrit is 44%', false, 2), ('C', 'Haemoglobin is 12.2 g/dl', false, 3), ('D', 'BUN is 15 mg/dl', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are the complications associated with immobility EXCEPT', null, 'Empyema (pus in the pleural space) is an infection, not a direct complication of immobility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Muscle atrophy', false, 1), ('B', 'Osteoporosis', false, 2), ('C', 'Empyema', true, 3), ('D', 'Hypostatic pneumonia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'We should complete transfusion of whole blood within four hours to prevent', null, 'Blood left at room temperature for more than 4 hours allows bacterial growth, causing pyrogenic (febrile/septic) reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pyrogenic reaction', true, 1), ('B', 'Extravasation of blood.', false, 2), ('C', 'Thrombophlebitis', false, 3), ('D', 'Haemolytic jaundice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a patient has a seizure, you will need to do all of the following EXCEPT', null, 'Never force the mouth open or put anything in it during a seizure: it can injure teeth and soft tissues.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Loosen the clothing around his neck and abdomen', false, 1), ('B', 'Help him lie down immediately', false, 2), ('C', 'Force the patient’s mouth open during the seizure', true, 3), ('D', 'Clear away the objects close to him', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following interventions is most appropriate to prevent bed sores in a bedridden elderly patient?', null, 'Regular turning at least every 2 hours relieves pressure, the main cause of bed sores; vigorous massage and sliding damage skin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Turn or reposition him at least every 1-2 hourly', true, 1), ('B', 'Apply lotion after bathing him and vigorously massage his skin', false, 2), ('C', 'Make wrinkle free bed', false, 3), ('D', 'Slide or lift the patient when turning him', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The signs and symptoms associated with Volkmann’s contracture are', null, 'Volkmann''s ischaemic contracture follows forearm compartment ischaemia: numbness, severe persistent pain and motor paralysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Foot drop, wrist drop, stiff joint', false, 1), ('B', 'Prolonged nausea, vomiting, and abdominal pain', false, 2), ('C', 'Numbness, persistent pain, motor paralysis', true, 3), ('D', 'Absence of finger and toe movement, absence of pulse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kegel exercises are done to strengthen the', null, 'Kegel exercises strengthen the pelvic floor (perineal) muscles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Muscles of uterus', false, 1), ('B', 'Muscles of perineum', true, 2), ('C', 'Muscles of abdomen', false, 3), ('D', 'Muscles of bladder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Sniffing the morning air” is the phrase which describes the appropriate position of a patient’s neck during the insertion of', null, 'The sniffing position (neck flexed, head extended) aligns the airway axes for endotracheal intubation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tracheostomy tube', false, 1), ('B', 'Nasogastric tube', false, 2), ('C', 'Orogastric tube', false, 3), ('D', 'Endotracheal tube', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the early postoperative period, the nurse notes a bright red, soaked dressing on the client’s surgical wound. What should the nurse do FIRST in response to this observation?', null, 'Bright red soaked dressing suggests haemorrhage: first assess vital signs for shock, then reinforce the dressing and report.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Change the dressing', false, 1), ('B', 'Ignore it because drainage is normal', false, 2), ('C', 'Increase the IV flow rate', false, 3), ('D', 'Take the client’s vital signs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You have just started the evening shift in the surgical ward. Which of the following patients should you check (attend to) first?', null, 'New urinary incontinence after back surgery may mean spinal cord or cauda equina compression - an emergency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A 34 year old man who is complaining of low back pain following back surgery and has an onset of urinary incontinence in the last hour', true, 1), ('B', 'A 27 year old female who has received 2 units of RBC via transfusion half an hour ago.', false, 2), ('C', 'A 21 year old male who had amputation of his lower extremity yesterday, complaining of pain.', false, 3), ('D', 'A 75 year old man who is scheduled for open cholecystectomy in 12 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 68-year-old woman is diagnosed with thrombocytopenia due to acute lymphocytic leukemia. She is admitted to the hospital for treatment. The nurse should assign the patient', null, 'Leukaemia and its treatment make her immunocompromised: a private room protects her from infection (protective isolation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To a private room so she will not infect other patients and health care workers.', false, 1), ('B', 'To a semiprivate room so she will have the opportunity to express her feelings about her illness.', false, 2), ('C', 'To a private room so she will not be infected by other patients and health care workers.', true, 3), ('D', 'To a semiprivate room so she will have stimulation during her hospitalization.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is getting discharged from the medical ward. The patient has a history of severe COPD. The patient is primarily concerned about his ability to breathe easily. Which of the following would be the best instruction for this patient?', null, 'Coughing after using a bronchodilator clears secretions best because the airways are open.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deep breathing techniques to increase O2 levels.', false, 1), ('B', 'Cough following bronchodilator utilization', true, 2), ('C', 'Cough regularly and deeply to clear airway passages.', false, 3), ('D', 'Decrease CO2 levels by increasing oxygen intake during meals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 5-year-old boy has been admitted to the paediatric ward for abdominal surgery. When do discharge teaching and planning begin for him?', null, 'Discharge planning begins on admission.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Within 48 hours of discharge', false, 1), ('B', 'Preoperative discussion', false, 2), ('C', 'Following surgery.', false, 3), ('D', 'Upon admission', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following roles of the nurse in research is least appropriate for the beginning researcher?', null, 'A beginning researcher is not prepared to lead a study as principal investigator.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Principal investigator', true, 1), ('B', 'Evaluator of the research findings', false, 2), ('C', 'User of research findings', false, 3), ('D', 'Participant in studies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT an active immunising agent?', null, 'Hepatitis B immune globulin gives ready-made antibodies (passive immunity); the others are vaccines (active immunity).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MMR (measles, mumps, rubella)', false, 1), ('B', 'Varicella vaccine', false, 2), ('C', 'Hepatitis B immune globulin', true, 3), ('D', 'Haemophilus influenzae type B (Hib) vaccine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse teaches a group of mothers of toddlers how to prevent accidental poisoning. Which of the following suggestions should the nurse give regarding medications?', null, 'Locking all medicines in a cabinet is the safest; child-resistant caps and high shelves are not child-proof.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lock all medications in a cabinet.', true, 1), ('B', 'Store medications on the highest shelf in a cupboard.', false, 2), ('C', 'Place medications in different containers.', false, 3), ('D', 'Child proof all the caps to medication bottles.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain how you will locate the correct site for giving an intramuscular injection in each of the following muscles.

a) Ventrogluteal muscle (2.5 marks)', 'a) Ventrogluteal site: position the patient on the side (or supine) with the knee slightly bent to relax the muscle. Place the heel of your hand on the greater trochanter of the femur (use the left hand on the patient''s right hip and the right hand on the left hip), point the index finger to the anterior superior iliac spine and spread the middle finger back along the iliac crest. The injection is given into the centre of the V-shaped triangle between the index and middle fingers (gluteus medius and minimus), with the needle at 90°. This site is free of major nerves and vessels and is preferred for adults and children.', null, '[{"point": "Patient lying on side (or supine/ prone); heel of the opposite hand on the greater trochanter (right hand for left hip), index finger on the anterior superior iliac spine, middle finger spread along the iliac crest", "marks": 1.5}, {"point": "Inject in the centre of the V (triangle) formed between the index and middle fingers, into gluteus medius/ minimus, needle at 90°", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain how you will locate the correct site for giving an intramuscular injection in each of the following muscles.

b) Deltoid muscle (2.5 marks)', 'b) Deltoid site: expose the whole upper arm (remove the sleeve) with the arm relaxed at the side. Find the lower edge of the acromion process; the site is in the centre of an inverted triangle whose base is 2-3 finger breadths (2.5-5 cm) below the acromion and whose apex is level with the axilla. Inject at 90° into the thickest part of the muscle, keeping well above and lateral to the lower arm to avoid the radial and brachial nerves and the brachial artery. Only small volumes (up to about 1 mL, e.g. vaccines) are given here.', null, '[{"point": "Expose the whole upper arm; locate the acromion process; site is in the centre of the triangle 2.5-5 cm (2-3 finger breadths) below the acromion, above the axilla level", "marks": 1.5}, {"point": "Avoid the radial and brachial nerves/ artery (lower and posterior arm); small volume only (up to 1 mL); needle at 90°", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pema is admitted to the maternity ward with hyperemesis gravidarum. She cannot take anything by mouth, so the physician orders 2 pints of 5% dextrose in water, 2 pints of dextrose normal saline (DNS) and 1 pint of 10% dextrose in water over 48 hours. Calculate the IV infusion rate in drops per minute (drip factor 20 drops/mL; take 1 pint as one 500 mL bottle).', 'Total volume = 2 pints (5% DW) + 2 pints (DNS) + 1 pint (10% DW) = 5 pints = 5 x 500 mL = 2500 mL.
Time = 48 hours = 48 x 60 = 2880 minutes (hourly rate 2500 / 48 = about 52 mL/hour).
Drops per minute = total volume (mL) x drop factor (drops/mL) / time (minutes) = 2500 x 20 / 2880 = 50 000 / 2880 = 17.4.
So the infusion should run at about 17 drops per minute. (If a US pint of 473 mL is used, 2365 x 20 / 2880 = 16.4, about 16 drops per minute.) The bottles are given one after another as ordered, and the rate is checked regularly.', null, '[{"point": "Total volume: 2 + 2 + 1 = 5 pints x 500 mL = 2500 mL", "marks": 1}, {"point": "Time in minutes: 48 x 60 = 2880 min (or 52 mL/hour)", "marks": 1}, {"point": "Formula: drops/min = volume (mL) x drop factor / time (min)", "marks": 1}, {"point": "= 2500 x 20 / 2880 = 50 000 / 2880 = 17.4", "marks": 1}, {"point": "Answer about 17 drops per minute (with units; 16 drops/min if a 473 mL pint is used)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the names of two drugs each that are used to treat the following conditions.

a) Hypotension (1.25 marks)', 'a) Hypotension: dopamine and noradrenaline (norepinephrine) - also adrenaline, ephedrine, phenylephrine or midodrine.', null, '[{"point": "Two of: dopamine, noradrenaline (norepinephrine), adrenaline (epinephrine), ephedrine, phenylephrine, dobutamine, midodrine", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the names of two drugs each that are used to treat the following conditions.

b) Malaria (1.25 marks)', 'b) Malaria: artemether-lumefantrine and chloroquine - also artesunate, primaquine (radical cure of P. vivax) and quinine.', null, '[{"point": "Two of: artemether-lumefantrine, artesunate, chloroquine, primaquine, quinine, mefloquine", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the names of two drugs each that are used to treat the following conditions.

c) HIV/AIDS (1.25 marks)', 'c) HIV/AIDS: tenofovir and lamivudine (with dolutegravir, the usual first-line combination) - also efavirenz, zidovudine.', null, '[{"point": "Two antiretrovirals: tenofovir, lamivudine, dolutegravir, efavirenz, zidovudine, nevirapine", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the names of two drugs each that are used to treat the following conditions.

d) Constipation (1.25 marks)', 'd) Constipation: lactulose and bisacodyl - also senna, liquid paraffin, ispaghula husk or polyethylene glycol.', null, '[{"point": "Two of: lactulose, bisacodyl, senna, liquid paraffin, ispaghula (psyllium), polyethylene glycol, glycerine suppository", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s3', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on immobility and surgical care.

a) Write down two purposes of skeletal traction. (1.5 marks)', 'a) Skeletal traction (a pull applied through a pin or wire in the bone): 1. to reduce a fracture or dislocation and keep the bone ends in correct alignment (e.g. femoral shaft fracture); 2. to immobilise and rest the part, relieving muscle spasm and pain - also to prevent or correct deformities and contractures.', null, '[{"point": "Two purposes: reduce and keep alignment of a fracture/ dislocation, immobilise and rest the part, relieve muscle spasm and pain, prevent/ correct deformity and contracture, allow healing before surgery", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on immobility and surgical care.

b) Write down two purposes of suturing a wound. (1.5 marks)', 'b) Suturing a wound: 1. to bring and hold the wound edges together so that it heals by primary intention with less scarring; 2. to control bleeding (haemostasis) - also to reduce the risk of infection and restore function and appearance.', null, '[{"point": "Two purposes: bring wound edges together for healing by primary intention, stop bleeding (haemostasis), prevent infection, reduce scarring, restore function/ appearance", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on immobility and surgical care.

c) List four complications associated with immobility. (2 marks)', 'c) Any four: pressure sores; hypostatic pneumonia and atelectasis; deep vein thrombosis and pulmonary embolism; muscle atrophy and weakness; joint contractures; osteoporosis; constipation; urinary stasis, infection and renal stones; orthostatic hypotension; depression and loss of independence.', null, '[{"point": "Four complications (0.5 each): pressure sores, hypostatic pneumonia/ atelectasis, DVT/ embolism, muscle atrophy, contractures, osteoporosis, constipation, urinary stasis/ infection/ stones, orthostatic hypotension, depression", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-s4', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Karma is a 61-year-old man who comes to the emergency department with his wife Pema. He complains of nausea and vomiting for two days and confusion. His blood sugar level is 700 mg/dL. Regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Karma is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight: he is 5 feet 8 inches tall and weighs 79 kg. He reports no regular exercise. He does not follow a special diet at home. He says, "I eat whatever my wife cooks for me. She is a very good cook." For the past few months Mrs Pema has noticed that her husband is very thirsty and goes to the toilet "a hundred times a day". She says the condition seems to be getting worse and worse.

1. Discuss how culture may influence Mr Karma''s diabetes management in terms of choice of food, diet and exercise. (10 marks)', 'Culture shapes what, how much and when Mr Karma eats and how active he is. Food: the Bhutanese diet is based on large servings of white rice, often three times a day, with dishes cooked with cheese, butter and oil (ema datshi, kewa datshi), fatty meat (pork, beef), salty ezay, butter tea (suja) and sweet milk tea; ara and beer are part of hospitality. He eats what his wife cooks, so family cooking habits decide his diet and his wife must be part of the teaching. Social and religious life: festivals (tshechu, Losar), rituals and family gatherings involve rich food and alcohol, and refusing food offered by hosts can be seen as impolite; there may be days of fasting or vegetarian meals, which affect insulin timing. Beliefs about illness (karma, spirits) may lead him to rely on lamas, rituals or traditional medicine and to miss treatment. Exercise: older people may see farm work as enough activity and planned exercise as unusual; in towns life is more sedentary. The nurse should respect these beliefs, use local foods to plan meals (smaller rice portions, red rice, more vegetables and dal, less butter and cheese, tea without sugar), plan for festivals rather than forbid foods, and suggest culturally accepted activities such as daily walking, kora around a temple, prostrations or archery.', null, '[{"point": "Food and diet: traditional diet high in white rice (large portions), butter/ fat (suja, fatty pork/ beef), salty ezay/ cheese dishes, sweet tea, alcohol (ara) at social/ religious events; wife cooks for the family - she must be included", "marks": 4}, {"point": "Social and religious occasions (festivals, tshechus, offerings, hospitality - refusing food impolite), fasting/ vegetarian days, beliefs about illness, traditional medicine/ rituals, gender roles in cooking", "marks": 3}, {"point": "Exercise: farming/ walking culture vs sedentary urban life, limited culture of planned exercise, use of archery, walking, circumambulation (kora), prostrations as acceptable activity; nurse adapts advice to culture rather than forbidding foods", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Karma is a 61-year-old man who comes to the emergency department with his wife Pema. He complains of nausea and vomiting for two days and confusion. His blood sugar level is 700 mg/dL. Regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Karma is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight: he is 5 feet 8 inches tall and weighs 79 kg. He reports no regular exercise. He does not follow a special diet at home. He says, "I eat whatever my wife cooks for me. She is a very good cook." For the past few months Mrs Pema has noticed that her husband is very thirsty and goes to the toilet "a hundred times a day". She says the condition seems to be getting worse and worse.

2. Name at least two hypoglycaemic agents, besides insulin, used to control diabetes, and give the drug group of each. (4 marks)', '1. Metformin - a biguanide (reduces glucose production by the liver and improves insulin sensitivity; first-line in type 2 diabetes). 2. Glibenclamide or gliclazide - sulphonylureas (stimulate insulin release from the pancreas; risk of hypoglycaemia). Others: pioglitazone (thiazolidinedione), sitagliptin (DPP-4 inhibitor), empagliflozin or dapagliflozin (SGLT2 inhibitors), acarbose (alpha-glucosidase inhibitor), and injectable GLP-1 agonists such as liraglutide.', null, '[{"point": "Two agents named (1 each): metformin, glibenclamide/ gliclazide/ glimepiride, pioglitazone, sitagliptin, dapagliflozin/ empagliflozin, acarbose", "marks": 2}, {"point": "Correct group for each (1 each): biguanide, sulphonylurea, thiazolidinedione, DPP-4 inhibitor, SGLT2 inhibitor, alpha-glucosidase inhibitor", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Karma is a 61-year-old man who comes to the emergency department with his wife Pema. He complains of nausea and vomiting for two days and confusion. His blood sugar level is 700 mg/dL. Regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Karma is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight: he is 5 feet 8 inches tall and weighs 79 kg. He reports no regular exercise. He does not follow a special diet at home. He says, "I eat whatever my wife cooks for me. She is a very good cook." For the past few months Mrs Pema has noticed that her husband is very thirsty and goes to the toilet "a hundred times a day". She says the condition seems to be getting worse and worse.

3. Write four nursing diagnoses applicable to Mr Karma in his current condition, in order of priority, with the nursing objective, nursing interventions and expected outcome for each. (36 marks)', '1. Deficient fluid volume related to osmotic diuresis from severe hyperglycaemia (700 mg/dL) and vomiting, as evidenced by polyuria, excessive thirst and nausea.
Objective: to restore fluid and electrolyte balance within 24 hours. Interventions: give IV fluids (normal saline) as prescribed; keep an intake and output chart and hourly urine output (catheter if needed); check vital signs, skin turgor and mucous membranes; monitor electrolytes, especially potassium, as insulin moves potassium into cells; give antiemetics as ordered. Expected outcome: stable BP and pulse, urine output above 30 mL/hour, moist mucous membranes and normal electrolytes.
2. Unstable blood glucose level (risk of hypoglycaemia during treatment) related to new diabetes and insulin therapy.
Objective: to bring blood glucose down gradually to the target range without hypoglycaemia. Interventions: give regular insulin as prescribed (often by infusion); check capillary glucose every hour at first; watch for signs of hypoglycaemia (sweating, tremor, confusion) and give glucose if below 70 mg/dL; when glucose falls to about 250 mg/dL change to dextrose-containing fluids as ordered; check ketones and HbA1c results. Expected outcome: glucose falls steadily (about 50-75 mg/dL per hour) to 140-180 mg/dL with no hypoglycaemia.
3. Risk for injury (acute confusion) related to hyperosmolar hyperglycaemic state and altered level of consciousness.
Objective: the patient stays free from injury and his confusion clears as glucose and fluids are corrected. Interventions: assess level of consciousness, orientation and GCS regularly; keep the bed low with side rails, call bell in reach and wife at the bedside; reorient him calmly; assist with walking to the toilet; report worsening confusion or seizures. Expected outcome: no falls or injury; oriented to time, place and person within 24-48 hours.
4. Deficient knowledge related to the new diagnosis of diabetes and its management, as evidenced by no diet control or exercise and his statement that he eats whatever his wife cooks.
Objective: by discharge Mr Karma and his wife will explain and show how to manage diabetes at home. Interventions: assess their understanding and readiness to learn; teach both of them in simple Dzongkha or their language - what diabetes is, healthy meal planning with local foods (plate method, smaller rice portions, less butter, oil and sugar), regular exercise such as a 30-minute daily walk, medicines and insulin technique if prescribed, glucose self-monitoring, signs and first aid of hypoglycaemia and hyperglycaemia, foot care, and follow-up; give written or picture materials; use teach-back. Expected outcome: they correctly describe a day''s meals, demonstrate glucose testing and say what to do for hypoglycaemia; he agrees to attend the diabetes clinic. (Imbalanced nutrition - more than body requirements, related to high intake and inactivity, is another accepted diagnosis.)', null, '[{"point": "Diagnosis 1: risk for/ deficient fluid volume related to osmotic diuresis (glucose 700 mg/dL), vomiting, as evidenced by polyuria, thirst, nausea; objective, interventions (IV fluids, I/O, vitals, electrolytes/ potassium, insulin infusion and hourly glucose) and outcome (stable vitals, urine output > 30 mL/h, glucose falling safely)", "marks": 9}, {"point": "Diagnosis 2: unstable blood glucose/ risk for injury related to hyperglycaemia and insulin therapy (risk of hypoglycaemia, confusion); objective, interventions (glucose monitoring, insulin as ordered, signs of hypo/ hyperglycaemia, safety/ fall precautions, neuro checks), outcome", "marks": 9}, {"point": "Diagnosis 3: acute confusion/ risk for injury related to hyperosmolar state; or imbalanced nutrition: more than body requirements / nausea and vomiting; objective, interventions, outcome", "marks": 9}, {"point": "Diagnosis 4: deficient knowledge related to new diagnosis of diabetes (diet, exercise, medicines, monitoring, foot care) and/ or risk for ineffective health management; objective, teaching interventions with wife, outcome (demonstrates glucose testing, explains diet/ hypo management)", "marks": 9}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 36,
    3888, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 21.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 9.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 5.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

1. Discuss the significance of Lhamo''s laboratory findings. (3 marks)', 'All three cell lines are low (pancytopenia) because chemotherapy and leukaemia suppress the bone marrow. Hb 9 g/dL and haematocrit 25% (normal about 12-16 g/dL and 36-46%) show anaemia: fatigue, pallor, breathlessness; she may need packed red cells. Platelets 50 x 10^3/mm3 (normal 150-400 x 10^3) is thrombocytopenia: risk of bleeding from gums, nose and skin, so bleeding precautions are needed (no IM injections, soft toothbrush). WBC 2000/mm3 (normal 4000-11 000) is leucopenia, probably with neutropenia: she cannot fight infection, and with a fever of 39 °C this is febrile neutropenia - a medical emergency needing cultures and IV antibiotics at once.', null, '[{"point": "Hb 9 g/dL and haematocrit 25% low - anaemia from bone marrow suppression (chemotherapy, leukaemia): fatigue, breathlessness, may need transfusion", "marks": 1}, {"point": "Platelets 50 x 10^3/mm3 low - thrombocytopenia, risk of bleeding (bleeding precautions)", "marks": 1}, {"point": "WBC 2000/mm3 low - leucopenia/ neutropenia, high infection risk; with fever 39 °C = febrile neutropenia, an emergency", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

2. Lhamo is diagnosed with a central venous access device line infection. Discuss how these infections occur and how they can be prevented. (4 marks)', 'How they occur: bacteria (often skin organisms such as Staphylococcus) from the skin at the insertion site travel along the outside of the catheter, or enter the inside through a contaminated hub, cap or connector each time the line is opened for flushing, infusions or blood sampling; less often through contaminated fluids or from infection elsewhere in the blood. Lhamo''s low white cell count and long-term line, cared for at home, increase the risk. Prevention: careful hand hygiene and aseptic non-touch technique whenever the line is handled; clean the skin with chlorhexidine and keep a sterile, dry, intact transparent dressing changed as per policy; scrub the hub (needleless connector) for at least 15 seconds with alcohol or chlorhexidine before each access; keep access to a minimum and use closed systems; flush as per protocol and change administration sets on time; check the site daily for redness, swelling, discharge and fever; teach Lhamo and her parents these steps and when to report; and remove the line when it is no longer needed.', null, '[{"point": "How they occur: organisms from skin at the insertion site migrate along the catheter; contaminated hub/ connectors during handling (parents, staff); contaminated infusions; spread from other infection; risk higher with neutropenia, long dwell time", "marks": 2}, {"point": "Prevention: hand hygiene and aseptic non-touch technique, sterile dressing (chlorhexidine), scrub the hub before access, minimise line access, regular flushing, change dressings/ sets as per policy, teach family, daily review, remove when not needed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

3. What are the common complications of chemotherapy? Mention at least four and the nursing interventions (care) for each of them. (8 marks)', '1. Bone marrow suppression - infection (neutropenia): protective isolation, strict hand hygiene, avoid sick visitors, well-cooked food and safe water, check temperature 4-hourly and report fever at once; bleeding (thrombocytopenia): soft toothbrush, no IM injections or rectal temperatures, pressure on puncture sites, watch for bruising, nosebleeds and blood in urine or stools, platelet transfusion as ordered; anaemia: rest periods, iron-rich diet, red cell transfusion as ordered.
2. Nausea and vomiting: give antiemetics before and after chemotherapy, small frequent bland meals, cold foods, avoid strong smells, oral fluids, monitor intake-output and weight.
3. Stomatitis (mucositis): oral assessment daily, gentle mouth care with a soft brush and saline or bicarbonate rinses after meals, avoid hot, spicy and acidic foods, soft or liquid diet, analgesic or local anaesthetic gel, treat thrush with antifungals.
4. Alopecia: prepare her before hair loss, encourage a scarf, cap or wig, protect the scalp from sun and cold, reassure that hair grows back, support body image and self-esteem.
Others: fatigue (plan rest and activity), diarrhoea or constipation, kidney damage and tumour lysis (fluids, intake-output, uric acid), extravasation at the site, loss of fertility and psychological distress (counselling, school and peer support).', null, '[{"point": "Four complications named with nursing care (2 each): bone marrow suppression - infection (neutropenic precautions, hand hygiene, fever monitoring, no raw food), bleeding (platelet precautions, soft brush, no IM, watch bleeding), anaemia (rest, transfusion); nausea and vomiting (antiemetics before chemo, small bland meals, fluids); stomatitis/ mucositis (oral care, saline rinses, soft food, analgesia); alopecia (prepare, scarf/ cap, body-image support); fatigue; diarrhoea/ constipation; nephrotoxicity/ tumour lysis (fluids, I/O); extravasation; infertility, psychological effects", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

4. Lhamo tells the nurse that sores have developed in her mouth and throat and she cannot eat or drink anything. Discuss your impression of Lhamo''s complaints and the appropriate nursing actions to help her. (5 marks)', 'Impression: Lhamo has chemotherapy-induced stomatitis (oral mucositis) together with oral candidiasis (thrush) - the white patches - made worse by her low white cell count. The pain stops her eating and drinking, so she is at risk of dehydration, weight loss and spread of infection (including oesophageal candidiasis, as her throat is affected). Nursing actions: inspect the mouth daily and assess pain with a scale; give gentle oral care after meals and at bedtime with a soft toothbrush or swabs and saline or sodium bicarbonate rinses (no alcohol mouthwashes); give prescribed antifungals (nystatin suspension or fluconazole) and analgesics, including a local anaesthetic gel before meals; offer cool, soft, bland, high-protein foods and drinks (porridge, soups, milk, curd, jelly) in small amounts often, using a straw, and avoid hot, spicy, rough and acidic foods; keep an intake-output chart and weigh her; give IV fluids or nutritional support as ordered if she still cannot take enough; keep lips moist; and report bleeding or worsening sores.', null, '[{"point": "Impression: stomatitis/ mucositis from chemotherapy with oral candidiasis (white patches) due to neutropenia; risk of dehydration, malnutrition, infection, pain", "marks": 2}, {"point": "Actions: assess mouth and pain, mouth care (soft brush/ swabs, saline/ bicarbonate rinses), antifungal (nystatin/ fluconazole) and analgesics/ topical anaesthetic as ordered, soft bland cool foods and fluids, IV fluids if unable, monitor intake/ weight, avoid irritants, report", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

5. Lhamo is prescribed gentamicin 100 mg IV every 8 hours and cefoxitin 1 g IV every 6 hours. Briefly discuss these agents, including their mechanism of action and side effects. (5 marks)', 'Gentamicin is an aminoglycoside antibiotic. It is bactericidal: it binds to the 30S subunit of bacterial ribosomes and causes misreading and stops protein synthesis; it acts mainly on Gram-negative bacteria (e.g. Pseudomonas, E. coli) and works with beta-lactams. Side effects: nephrotoxicity (rising creatinine, low urine output), ototoxicity (hearing loss, tinnitus, dizziness) and, rarely, neuromuscular blockade. Nursing care: monitor blood levels, kidney function, urine output and hearing, and keep her well hydrated. Cefoxitin is a second-generation cephalosporin (a cephamycin), a beta-lactam antibiotic. It is bactericidal: it binds penicillin-binding proteins and blocks bacterial cell wall synthesis; it covers many Gram-negative organisms and anaerobes. Side effects: allergic reactions from rash to anaphylaxis (ask about penicillin allergy), diarrhoea and C. difficile colitis, phlebitis at the IV site, and rarely blood disorders or raised liver enzymes. Both are given on time to keep effective levels, infused as directed and not mixed in the same line.', null, '[{"point": "Gentamicin: aminoglycoside, bactericidal, binds 30S ribosomal subunit - stops protein synthesis; mainly Gram-negative; side effects nephrotoxicity, ototoxicity (hearing/ balance), neuromuscular block; monitor levels, renal function, hearing", "marks": 2.5}, {"point": "Cefoxitin: second-generation cephalosporin (cephamycin), beta-lactam, bactericidal, inhibits cell wall synthesis (binds penicillin-binding proteins); Gram-negative and anaerobes; side effects hypersensitivity/ rash/ anaphylaxis (penicillin cross-allergy), diarrhoea/ C. difficile, phlebitis, blood disorders", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

6. Write four nursing diagnoses in order of priority, with the nursing interventions against each diagnosis and appropriate nursing objectives and expected outcomes. (20 marks)', '1. Hyperthermia and risk for (spreading) infection related to neutropenia (WBC 2000/mm3), the central line and chemotherapy, as evidenced by temperature 39 °C.
Objective: control the infection and bring the temperature to normal within 48-72 hours. Interventions: take blood cultures (from the line and a vein) and give prescribed IV antibiotics on time; protective isolation with strict hand hygiene; aseptic line care; check vital signs 2-4 hourly; tepid sponging, light clothing and paracetamol as ordered; oral or IV fluids. Expected outcome: temperature below 37.5 °C, no signs of sepsis, cultures cleared.
2. Impaired oral mucous membrane with imbalanced nutrition (less than body requirements) related to stomatitis and oral thrush, as evidenced by mouth and throat sores and inability to eat or drink.
Objective: healing of the mouth and adequate intake within a week. Interventions: oral care with saline rinses and soft brush after meals; antifungal and analgesic gel as ordered; soft, cool, high-energy, high-protein food in small frequent amounts; intake-output chart and daily weight; IV fluids or supplements if needed. Expected outcome: less pain, takes at least 75% of meals and enough fluids, no weight loss.
3. Risk for bleeding related to thrombocytopenia (platelets 50 x 10^3/mm3).
Objective: Lhamo will have no bleeding episodes. Interventions: check skin, gums, urine and stools for bleeding; avoid IM injections, rectal temperatures and hard toothbrushes; apply pressure to puncture sites for 5 minutes; prevent falls; give platelet transfusion as ordered and monitor counts. Expected outcome: no bruising, bleeding or blood in excreta; stable haemoglobin.
4. Disturbed body image and social isolation related to alopecia, repeated admissions and fear of infection, as evidenced by refusing to meet her friends and missing school.
Objective: Lhamo will express her feelings and keep safe contact with friends and school. Interventions: let her talk about her feelings; give her choices (scarf, cap); explain how to meet friends safely (healthy friends, hand-washing, outdoor or short visits when counts allow); arrange schoolwork or hospital teaching; involve parents, counsellor and support groups. Expected outcome: Lhamo talks about her feelings, keeps in touch with friends, takes part in schoolwork and accepts her appearance.', null, '[{"point": "Diagnosis 1: risk for infection/ hyperthermia related to neutropenia (WBC 2000), CVAD and chemotherapy as evidenced by temperature 39 °C; objective, interventions (cultures, IV antibiotics on time, protective isolation, hand hygiene, line care, tepid sponging, fluids), outcome", "marks": 5}, {"point": "Diagnosis 2: impaired oral mucous membrane/ imbalanced nutrition: less than body requirements related to stomatitis and candidiasis; objective, interventions (oral care, antifungal, analgesia, soft diet, fluids, weight), outcome", "marks": 5}, {"point": "Diagnosis 3: risk for bleeding/ injury related to thrombocytopenia (50 x 10^3); objective, interventions (bleeding precautions, monitor, platelets as ordered), outcome", "marks": 5}, {"point": "Diagnosis 4: disturbed body image/ social isolation/ risk for delayed development related to alopecia, illness and fear of infection; objective, interventions (support, counselling, safe contact with friends, school/ education support, family), outcome", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Leukaemia on chemotherapy
Patient''s profile: Lhamo is a 13-year-old girl with leukaemia. She lives at home with her parents and younger siblings. She has been receiving chemotherapy for the past three months. She has a central venous access device that is cared for by her parents and herself. She has missed school many times because of hospital admissions, chemotherapy and its effects. She has alopecia and has been admitted before with a line infection, stomatitis and bleeding needing platelet transfusion. She refuses to meet her friends, although she speaks with them on the phone; she tells them she is prone to infection and does not want to risk exposure and be admitted again.
Scenario: Lhamo is now admitted to the paediatric ward with a temperature of 39 °C that has not responded to the paracetamol prescribed since yesterday. On admission her lungs are clear and heart sounds normal; she has alopecia and white patches in her mouth. Laboratory results: Hb 9 g/dL; haematocrit 25%; platelets 50 x 10^3/mm3; white blood cell count 2000/mm3.

7. Define the following:
(i) Sarcoma
(ii) Carcinoma
(iii) Lymphoma
(iv) Leukaemia
(v) Benign tumour (5 marks)', '(i) Sarcoma: a malignant tumour arising from connective (mesenchymal) tissue such as bone (osteosarcoma), cartilage, muscle or fat. (ii) Carcinoma: a malignant tumour arising from epithelial cells that line the skin, organs and glands (e.g. carcinoma of the cervix, stomach or breast) - the commonest type of cancer. (iii) Lymphoma: a malignant tumour of lymphocytes, arising mainly in lymph nodes and lymphoid tissue (Hodgkin and non-Hodgkin lymphoma). (iv) Leukaemia: a malignant disease of the bone marrow in which immature white blood cells multiply uncontrollably, crowd out normal blood cells and appear in the blood (acute or chronic, lymphoid or myeloid). (v) Benign tumour: a non-cancerous growth that grows slowly, is usually encapsulated and well defined, does not invade nearby tissue and does not spread (metastasise), e.g. lipoma, fibroid.', null, '[{"point": "(i) Sarcoma: malignant tumour of connective/ mesenchymal tissue (bone, muscle, cartilage, fat)", "marks": 1}, {"point": "(ii) Carcinoma: malignant tumour of epithelial tissue (skin, lining of organs, glands)", "marks": 1}, {"point": "(iii) Lymphoma: malignant tumour of lymphocytes in lymph nodes/ lymphoid tissue (Hodgkin, non-Hodgkin)", "marks": 1}, {"point": "(iv) Leukaemia: malignant proliferation of white blood cell precursors in the bone marrow, abnormal cells in blood", "marks": 1}, {"point": "(v) Benign tumour: non-cancerous growth, slow, well-defined/ encapsulated, does not invade or metastasise", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Nursing", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2013-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The mother of a 3-year-old says her child is a fussy eater who refuses new vegetables. What is the nurse''s best advice?', null, 'Young children often need many tastes before accepting a new food; repeated, pressure-free offers work best. Drinks between meals spoil appetite and food rewards create poor habits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Promise sweets as a reward for eating the vegetables', false, 1), ('B', 'Offer the new food often in small amounts next to foods the child likes, without pressure', true, 2), ('C', 'Give milk or juice freely between meals so the child does not go hungry', false, 3), ('D', 'Insist that the child finishes everything on the plate before leaving the table', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

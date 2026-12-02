-- ME Paper III (Technical, Nursing): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While administering gentamicin, the most common side effect the patient needs to be aware of is', null, 'Aminoglycosides such as gentamicin are nephrotoxic (and ototoxic): urine output, creatinine and drug levels are monitored and the patient reports less urine, tinnitus or hearing loss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nephrotoxicity.', true, 1), ('B', 'insomnia.', false, 2), ('C', 'dryness of mucous membranes.', false, 3), ('D', 'constipation.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Heartburn and flatulence, which is common in the second trimester, are most likely the result of which of the following?', null, 'Progesterone relaxes smooth muscle, so gastric emptying and intestinal motility slow; with the enlarging uterus this causes heartburn (reflux) and flatulence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased plasma HCG levels.', false, 1), ('B', 'Decreased intestinal motility.', true, 2), ('C', 'Decreased gastric acidity.', false, 3), ('D', 'Elevated estrogen level.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Total lung capacity in a newborn is', null, 'A term newborn''s total lung capacity is about 150-160 ml (about 40-47 ml/kg); 350-500 ml is far too large.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '350 ml.', false, 1), ('B', '500 ml.', false, 2), ('C', '150 ml.', true, 3), ('D', '100 ml.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse plays a key role by serving as change agent within the healthcare system as mentioned below, EXCEPT as', null, 'As change agents nurses act as educators, researchers and leaders; ''consumer'' is not a change-agent role of the nurse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Educator', false, 1), ('B', 'Leader', false, 2), ('C', 'Researcher', false, 3), ('D', 'Consumer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kernicterus, which may occur as a complication of jaundice, is a pathological condition of', null, 'Kernicterus is bilirubin encephalopathy: unconjugated bilirubin crosses the blood-brain barrier and stains and damages the basal ganglia and brainstem nuclei.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heart', false, 1), ('B', 'Brain', true, 2), ('C', 'Kidney', false, 3), ('D', 'Liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does half-life of the drug mean?', null, 'Half-life is the time for the plasma concentration (and so the effect) of a drug to fall by half; it decides the dosing interval.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The time it takes for a medication to lose half of its pharmacologic effect.', true, 1), ('B', 'None of the above.', false, 2), ('C', 'The expiry date of the drug is half way.', false, 3), ('D', 'The effect of medicine when taken under dose.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the hormone responsible for the development of ovum during the menstrual cycle?', null, 'Follicle stimulating hormone (FSH) from the anterior pituitary stimulates the growth and maturation of the ovarian follicle containing the ovum; LH triggers ovulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Estrogen', false, 1), ('B', 'Follicle stimulating hormone', true, 2), ('C', 'Luteinizing hormone', false, 3), ('D', 'Progesterone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nursing process consists of', null, 'The nursing process has five steps: assessment, nursing diagnosis, planning, implementation and evaluation (ADPIE).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 steps', false, 1), ('B', '4 steps', false, 2), ('C', '5 steps', true, 3), ('D', '6 steps', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are posted in emergency unit in a district hospital and a patient is brought in to treat for overdose of oral ingestion of poison and the doctor advised you to prepare activated charcoal. As a clinical nurse, what type of oral ingestion of poison you should be aware of, that must NOT be treated with activated charcoal?', null, 'Cyanide is poorly adsorbed by activated charcoal (like alcohols, iron, lithium, acids and alkalis); carbamazepine, beta blockers and chloroquine are well adsorbed. Cyanide poisoning is treated with oxygen and specific antidotes (hydroxocobalamin).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chloroquine', false, 1), ('B', 'Beta Blockers', false, 2), ('C', 'Cyanide', true, 3), ('D', 'Carbamazepine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following components are blocks to therapeutic communication techniques EXCEPT', null, 'Restatement (repeating the main idea) is a therapeutic technique; assumptions, social (superficial) responses and giving advice block therapeutic communication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Giving Advice', false, 1), ('B', 'Restatement', true, 2), ('C', 'Social Response', false, 3), ('D', 'Assumption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When talking with a pregnant client who is experiencing aching swollen leg veins, the nurse would explain that this is most probably the result of which of the following?', null, 'The enlarging uterus presses on the pelvic veins and impedes venous return from the legs, causing aching, swollen (varicose) leg veins; progesterone also relaxes vein walls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pregnancy induced hypertension.', false, 1), ('B', 'Thrombophlebitis.', false, 2), ('C', 'The force of gravity pulling down the uterus.', false, 3), ('D', 'Pressure on blood vessels from the enlarging uterus.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE regarding the fontanels of the newborn?', null, 'The anterior fontanelle (diamond-shaped, closes at 12-18 months) is larger than the posterior (triangular, closes by about 2-3 months); a normal fontanelle is flat, not bulging or sunken.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The posterior closes at 18 months; the anterior closes at 8 to 12 weeks.', false, 1), ('B', 'The anterior is large in size when compared to the posterior fontanel.', true, 2), ('C', 'The anterior is triangular shaped; the posterior is diamond shaped.', false, 3), ('D', 'The anterior is bulging; the posterior appears sunken.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following describes the Babinski reflex in a newborn?', null, 'Babinski reflex: stroking the sole from the heel along the outer side and across the ball of the foot makes the big toe dorsiflex and the other toes fan out; it is normal until about 1-2 years. (b) is the Moro reflex, (c) rooting, (d) crawling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The newborn turns the head in the direction of stimulus, opens the mouth, and begins to suck when cheek, lip, or corner of mouth is touched.', false, 1), ('B', 'The newborn abducts and flexes all extremities and may begin to cry when exposed to sudden movement or loud noise.', false, 2), ('C', 'The newborn will attempt to crawl forward with both arms and legs when he is placed on his abdomen on a flat surface.', false, 3), ('D', 'The newborn’s toes will hyperextend and fan apart from dorsiflexion of the big toe when one side of foot is stroked upward from the ball of the heel and across the ball of the foot.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is described as premature separation of a normally implanted placenta during the second half of pregnancy, usually with severe hemorrhage?', null, 'Abruptio placentae is premature separation of a normally implanted placenta after 20 weeks, often with painful bleeding and a hard, tender uterus; placenta praevia is an abnormally low-lying placenta with painless bleeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incompetent cervix', false, 1), ('B', 'Ectopic pregnancy', false, 2), ('C', 'Abruptio placentae', true, 3), ('D', 'Placenta previa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During blood transfusion, if a patient shows sign and symptoms of blood reaction, what is the immediate nursing intervention?', null, 'At the first sign of a reaction the transfusion is stopped at once (keep the IV line open with normal saline), then the doctor is informed, vital signs monitored and the bag and set returned to the blood bank.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Send the blood bag to the blood bank.', false, 1), ('B', 'Stop transfusion.', true, 2), ('C', 'Monitor vital signs and document in the record chart.', false, 3), ('D', 'Consult the treating doctor.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child who has received an immunization for diphtheria, tetanus, and pertussis develops swelling at the injection site, tenderness, low-grade fever, and malaise. The nurse informs the child''s parents that', null, 'Local swelling, tenderness, low-grade fever and malaise after DTP are common mild reactions: parents are taught to give paracetamol, apply a cool compress and watch for severe signs; immunization continues.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'they should delay future immunizations until seen by an allergist.', false, 1), ('B', 'this is a severe reaction and that they should bring the child to the emergency room.', false, 2), ('C', 'this is a mild reaction and teach them how to manage it.', true, 3), ('D', 'this is an appropriate reaction and they need not do anything.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent hypoxemic complications induced by suctioning, a patient should not be suctioned more than', null, 'Each suction pass should last no more than about 15 seconds (AARC guideline: under 15 s) to limit hypoxaemia; pre-oxygenate and allow recovery between passes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 seconds', false, 1), ('B', '30 seconds', false, 2), ('C', '60 seconds', false, 3), ('D', '15 seconds', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse leads an adolescent health information group, which often expands into other areas of discussion. She knows that these youths are trying to find out “who they are,” and discussion often focuses on which directions they want to take in school and life, as well as peer relationships. According to Erikson, this stage is known as', null, 'Erikson''s stage of adolescence (about 12-18 years) is identity versus role confusion: young people explore who they are, their goals and relationships.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'identity vs. role confusion.', true, 1), ('B', 'career experimentation.', false, 2), ('C', 'relationship testing.', false, 3), ('D', 'adolescent rebellion.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse answers a call bell and finds a frightened mother whose child is having a seizure. Which of following actions should the nurse take?', null, 'During a seizure the nurse clears the area, protects the head and places the child safely (on the side when possible); nothing is put in the mouth and the child is not restrained.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The nurse should call the operator to page for seizure assistance.', false, 1), ('B', 'The nurse should help the mother restrain the child to prevent him from injuring himself.', false, 2), ('C', 'The nurse should clear the area and position the client safely.', true, 3), ('D', 'Insert a padded tongue blade in the patient’s mouth to prevent the child from swallowing or choking on his tongue.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The global incidence of Dengue has grown dramatically in recent decades and half of the world’s population is now at risk. It is a mosquito-borne viral infection with flu like symptoms and occasionally develops into a potentially lethal complication called severe dengue.

a) How is the virus transmitted to humans? (2 marks)', 'a) Dengue virus is transmitted to humans through the bite of an infected female Aedes mosquito, mainly Aedes aegypti (also Aedes albopictus), which bites mostly in the daytime and breeds in clean stored water. A mosquito becomes infected when it bites a person who has the virus in the blood; after an incubation period of about 8-12 days in the mosquito it can pass the virus on for the rest of its life. Dengue does not spread directly from person to person (rare routes are blood transfusion, organ transplant and mother to baby).', null, '[{"point": "Through the bite of an infected female Aedes mosquito (mainly Aedes aegypti, also Aedes albopictus), a day-time biter (1); the mosquito becomes infected by biting a person with dengue virus in the blood (viraemia) and after about 8-12 days can transmit it; not spread person to person (rarely by transfusion, transplant or mother to baby) (1)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The global incidence of Dengue has grown dramatically in recent decades and half of the world’s population is now at risk. It is a mosquito-borne viral infection with flu like symptoms and occasionally develops into a potentially lethal complication called severe dengue.

b) What are the common signs and symptoms of Dengue? (2 marks)', 'b) Common signs and symptoms appear 4-10 days after the bite: sudden high fever (about 40 °C); severe headache and pain behind the eyes; severe muscle and joint pain (''break-bone fever''); nausea and vomiting; a skin rash; swollen glands; and mild bleeding such as gum or nose bleeding and petechiae. Warning signs of severe dengue (usually when the fever falls) are severe abdominal pain, persistent vomiting, rapid breathing, bleeding gums, fatigue and restlessness, and blood in vomit.', null, '[{"point": "Any four (0.5 each): sudden high fever; severe headache and pain behind the eyes; muscle and joint pain (''break-bone fever''); nausea and vomiting; skin rash; swollen glands; mild bleeding (gums, nose, petechiae); warning signs - severe abdominal pain, persistent vomiting, bleeding, lethargy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The global incidence of Dengue has grown dramatically in recent decades and half of the world’s population is now at risk. It is a mosquito-borne viral infection with flu like symptoms and occasionally develops into a potentially lethal complication called severe dengue.

c) How can a hospital nurse assist in the treatment when a patient with dengue infection is admitted? (1 mark)', 'c) The nurse monitors temperature, pulse, blood pressure, fluid intake and output and watches for warning signs (falling platelet count, rising haematocrit, signs of shock or bleeding) and reports them at once; gives intravenous fluids as prescribed and encourages oral fluids; gives paracetamol for fever and avoids aspirin and other NSAIDs; encourages rest and tepid sponging; and nurses the patient under a mosquito net to prevent further spread.', null, '[{"point": "Any two (0.5 each): monitor vital signs, fluid intake/output and warning signs (falling platelets, rising haematocrit, shock); give fluids as prescribed and encourage oral fluids; paracetamol for fever - avoid aspirin/ NSAIDs; rest, tepid sponging; mosquito net to prevent spread; report bleeding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss the values of play to the preschoolers. (5 marks)', 'Play is the ''work'' of the preschool child (3-6 years) and has many values.
Physical value: active play such as running, jumping, climbing and ball games develops the large muscles, balance and coordination, while drawing, colouring, puzzles and building blocks develop fine motor skills and hand-eye coordination; play also uses energy and promotes sleep and appetite.
Intellectual value: through play the child explores and learns colours, shapes, sizes, textures and numbers, develops problem-solving, memory, imagination and creativity, and builds language as he talks and sings with others.
Social value: preschoolers enjoy associative and cooperative play, through which they learn to share, take turns, follow rules, make friends and cooperate; in pretend play they act out adult roles (mother, doctor, teacher) and learn about the society around them.
Emotional value: play lets the child express feelings, release tension and work through fears; success in play builds self-confidence and a sense of initiative (Erikson''s initiative versus guilt).
Moral and therapeutic value: in games the child learns right and wrong, honesty and fair play. In hospital, therapeutic play (doll play, medical play kits) reduces fear and anxiety, helps the child understand and cope with procedures and lets the nurse assess the child''s feelings and development.', null, '[{"point": "Physical/ motor development: running, climbing, ball games build gross motor skills; drawing, puzzles, building blocks build fine motor skills and coordination", "marks": 1}, {"point": "Intellectual/ cognitive development: learns colours, shapes, sizes, numbers; problem-solving, imagination and creativity; language and vocabulary grow through talking in play", "marks": 1}, {"point": "Social development: cooperative/ associative play teaches sharing, taking turns, rules, making friends; learns roles (pretend play of parents, doctor, teacher)", "marks": 1}, {"point": "Emotional development: expresses feelings, fears and tension; builds self-confidence and sense of achievement (initiative vs guilt); creativity and self-expression", "marks": 1}, {"point": "Moral and therapeutic value: learns right and wrong, honesty, fair play; in hospital, therapeutic play reduces fear and helps the child understand procedures; nurse uses play to assess and prepare the child", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Loss is part of the experience of dying, both for the individual as well as for the family members and significant others. In relation to end of life care answer the following questions.

a) What are the stages of grief? (2 marks)', 'a) Elisabeth Kubler-Ross described five stages of grief: denial (''this cannot be happening to me''), anger (''why me?''), bargaining (trying to make a deal for more time), depression (sadness and withdrawal as the loss is felt) and acceptance (coming to terms with the loss). People do not always pass through them in order and may move back and forth.', null, '[{"point": "Kubler-Ross''s five stages (0.4 each): denial, anger, bargaining, depression, acceptance", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Loss is part of the experience of dying, both for the individual as well as for the family members and significant others. In relation to end of life care answer the following questions.

b) State one nursing diagnosis which is appropriate in a care plan when a patient is in the process of dying. (1 mark)', 'b) Anticipatory grieving related to the expected loss of life, as shown by expressions of sadness and distress (other suitable diagnoses: death anxiety, acute pain, ineffective breathing pattern, spiritual distress).', null, '[{"point": "Any one appropriate diagnosis, e.g. anticipatory grieving related to impending death; death anxiety related to the unknown; acute/ chronic pain related to disease; ineffective breathing pattern; risk of impaired skin integrity related to immobility; spiritual distress", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Loss is part of the experience of dying, both for the individual as well as for the family members and significant others. In relation to end of life care answer the following questions.

c) What are the core principles of end of life care? (2 marks)', 'c) The core principles of end-of-life (palliative) care are: relief of pain and other distressing symptoms so the patient is comfortable; respect for the patient''s dignity, values, culture and religious and spiritual wishes; respect for the patient''s autonomy and choices, including advance wishes and where to die; honest, sensitive and timely communication with the patient and family; holistic care that meets physical, psychological, social and spiritual needs; support for the family during the illness and in bereavement; a coordinated team approach; and care that neither hastens nor postpones death.', null, '[{"point": "Any four (0.5 each): relief of pain and other symptoms (comfort); respect for dignity, values, culture and religious wishes; patient''s autonomy and choices (advance wishes, place of death); honest, sensitive communication; holistic care - physical, psychological, social, spiritual; support for the family including bereavement; team approach and continuity of care; neither hastening nor postponing death", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

a) Tetralogy of fallot. (2 marks)', 'a) Tetralogy of Fallot is a congenital cyanotic heart disease made up of four defects: a ventricular septal defect, pulmonary stenosis (obstruction of the right ventricular outflow), an overriding aorta (the aorta sits over the VSD and receives blood from both ventricles) and right ventricular hypertrophy. Deoxygenated blood is shunted from right to left, causing cyanosis, ''tet spells'' and squatting in children.', null, '[{"point": "A congenital (cyanotic) heart defect with four features (0.5 each): ventricular septal defect; pulmonary (right ventricular outflow) stenosis; overriding aorta; right ventricular hypertrophy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following:

b) Infantile autism. (3 marks)', 'b) Infantile autism (now part of autism spectrum disorder) is a lifelong neurodevelopmental disorder that begins in early childhood, usually noticed before 3 years of age. It is marked by persistent difficulties in social interaction and communication (poor eye contact, little interest in people, not responding to their name, delayed or absent or unusual speech such as echolalia) and by restricted, repetitive patterns of behaviour and interests (rocking, hand-flapping, strict routines and distress at change, intense interest in particular objects, unusual responses to sound, light or touch). Intellectual ability varies.', null, '[{"point": "A neurodevelopmental disorder appearing in early childhood, usually before 3 years (autism spectrum disorder) (1); persistent problems in social interaction and communication - poor eye contact, delayed or absent speech, does not respond to name (1); restricted, repetitive behaviour and interests - rocking, hand-flapping, insistence on sameness, unusual reactions to sounds/ touch (1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications.

1. If you are the assigned nurse, how are you going to provide health education in relation to indication, contra-indications, cautions, side effects and how to take Ibuprofen to Ms. Peldon? Prepare one expected outcome/goal and nursing diagnosis with independent nursing implementations. (10 marks)', 'Health education on ibuprofen (in simple language, with her aunt present, checking her understanding by teach-back):
Indication: ibuprofen is a non-steroidal anti-inflammatory drug (NSAID) given to relieve pain and inflammation after her operation (it also lowers fever); it works with the paracetamol.
Contraindications: it must not be taken by people with a stomach or duodenal ulcer or bleeding from the gut, allergy to ibuprofen, aspirin or other NSAIDs (including asthma triggered by them), severe kidney, liver or heart failure, or in late pregnancy - so she should tell us if any of these apply.
Cautions: care in asthma, kidney disease, high blood pressure, and when taking other NSAIDs, steroids or blood thinners; avoid alcohol.
Side effects: indigestion, nausea, heartburn or stomach pain; rarely bleeding from the stomach (black stools or vomiting blood), rash, swelling or wheeze - she should report these at once.
How to take it: one 400 mg tablet three times a day for three days, taken with or just after food and a full glass of water, at regular times; not to take extra doses or other pain killers containing NSAIDs; finish the course as prescribed.
Nursing diagnosis: acute pain related to the surgical incision, as shown by facial grimacing and a pain score of 6/10.
Expected outcome/goal: Ms. Peldon will report a pain score of 3/10 or less within 24 hours and will be able to move, cough and walk with little discomfort; she will also correctly state how to take ibuprofen before discharge.
Independent nursing implementations: assess pain (site, type, score 0-10) every 4 hours and after giving analgesics; place her in a comfortable position (semi-Fowler''s) and teach her to support the wound with a pillow when coughing or moving; teach relaxation, deep breathing and diversion (music, talking); give the prescribed analgesics on time and record their effect; keep a calm, quiet environment and plan rest; encourage early, gradual mobilisation; evaluate pain relief and the goal and record.', null, '[{"point": "Health education on ibuprofen: indication (NSAID - post-operative pain, inflammation, fever); contraindications (peptic ulcer/ GI bleeding, allergy to aspirin/ NSAIDs or asthma triggered by them, severe kidney/ liver/ heart failure, late pregnancy); cautions (asthma, kidney disease, hypertension, other NSAIDs/ anticoagulants, alcohol); side effects (dyspepsia, nausea, gastric pain, GI bleeding - black stools, rash, fluid retention); how to take (400 mg three times a day with or after food and a full glass of water, do not crush/ exceed dose, report side effects)", "marks": 5}, {"point": "Nursing diagnosis, e.g. acute pain related to surgical incision / deficient knowledge about medicines, with a measurable goal (e.g. pain score below 3/10 within 24 h; patient states correct use of ibuprofen before discharge)", "marks": 2}, {"point": "Independent nursing implementations (any three): assess pain with a scale regularly; position of comfort, splint the wound when coughing; relaxation, diversion, deep breathing; give drugs on time and check effect; teach-back of drug knowledge; calm environment, rest; evaluate", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications.

2. What are the components of pre-operative nursing assessment? Prepare two nursing care process for Ms. Peldon as pre-operative intervention in surgical ward. (10 marks)', 'Components of the pre-operative nursing assessment: a health history (present complaint, past medical and surgical history, previous anaesthesia and reactions); allergies (drugs, latex, food); current medicines; vital signs, weight and height; nutritional and hydration status (vomiting, intake, time of last meal - nil by mouth); cardiovascular, respiratory, renal and neurological status; elimination; skin condition; the results of investigations (complete blood count, blood grouping and cross-match, urine, ultrasound, urine pregnancy test in a woman of child-bearing age); the patient''s psychological state, fears and knowledge of the operation; family and social support; informed consent; and risks such as infection, bleeding and venous thrombosis.
Nursing care process 1
Assessment: Ms. Peldon is restless and asks many questions about the operation.
Nursing diagnosis: anxiety related to the planned surgery and unfamiliar hospital surroundings, as shown by restlessness and frequent questions.
Goal: she will say she feels less anxious and appear calm before going to theatre.
Interventions with rationale: establish rapport and listen to her worries (builds trust); explain in simple words what will happen before, during and after surgery and answer her questions honestly (knowledge reduces fear of the unknown); allow her aunt to stay with her (family support); teach deep breathing and relaxation (reduces tension); keep the environment calm; inform the doctor or anaesthetist of unresolved fears.
Evaluation: she is calm, can describe what will happen and goes to theatre without distress.
Nursing care process 2
Assessment: severe lower abdominal pain, nausea, vomiting, slight fever.
Nursing diagnosis: acute pain related to inflammation of the appendix, as shown by her complaint of severe pain.
Goal: her pain will be reduced to a tolerable level (3/10 or less) before surgery.
Interventions with rationale: assess pain with a pain scale and watch for sudden relief followed by worsening, rigidity or high fever (signs of perforation); position her in semi-Fowler''s or with knees flexed (reduces tension on the abdomen); keep her nil by mouth as ordered and give intravenous fluids, recording intake and output (vomiting and NPO risk dehydration); give prescribed analgesics, antiemetics and antibiotics; do not apply heat or give enemas or laxatives (may cause rupture); monitor vital signs.
Evaluation: pain score falls, vital signs are stable and there are no signs of perforation.', null, '[{"point": "Components of pre-operative assessment (any eight, 0.5 each): health history - present illness, past medical/ surgical/ anaesthetic history; allergies; current medicines; physical examination and vital signs, height/ weight; nutritional and hydration status (vomiting, NPO); cardiovascular and respiratory status; renal/ elimination; investigations (CBC, blood group and crossmatch, urine, ultrasound, pregnancy test in women); psychological status - anxiety, knowledge; social support/ family; consent; risk assessment (bleeding, DVT, infection)", "marks": 4}, {"point": "Care plan 1 (e.g. anxiety related to surgery and unfamiliar environment, shown by restlessness and many questions): goal, interventions (explain procedure, answer questions, involve aunt, relaxation), rationale, evaluation", "marks": 3}, {"point": "Care plan 2 (e.g. acute pain related to inflamed appendix / risk of fluid volume deficit related to vomiting and NPO / hyperthermia): goal, interventions (assess pain, position, analgesia as ordered - no heat pad, no enema; IV fluids, intake-output; NPO; vital signs to detect perforation), rationale, evaluation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications.

3. State three pre-operative teachings with rationale to prevent post-operative complications. (10 marks)', '1. Deep breathing, coughing and use of an incentive spirometer: before surgery Ms. Peldon is taught to breathe in slowly and deeply through the nose, hold for a few seconds and breathe out through the mouth, 5-10 times every hour while awake, and then to cough while supporting the wound with a pillow or her hands. Rationale: anaesthesia, pain and lying in bed cause shallow breathing and retained secretions; deep breathing and coughing expand the alveoli and clear secretions, preventing atelectasis and pneumonia, and splinting reduces pain on coughing.
2. Leg exercises, turning and early ambulation: she is taught ankle pumping, foot circles and knee bending every hour, turning from side to side, and to sit up and walk with help as soon as allowed (usually the same day or the next morning). Rationale: movement keeps blood flowing in the leg veins and prevents venous stasis, deep vein thrombosis and pulmonary embolism; it also prevents pressure injury, improves lung expansion and helps bowel movement return, preventing paralytic ileus and constipation.
3. Pain management: she is taught to use a 0-10 pain scale, to report pain early rather than waiting until it is severe, how her pain medicines will be given, and non-drug methods (splinting the wound, positioning, relaxation). Rationale: well-controlled pain lets her breathe deeply, cough and walk, which prevents respiratory and circulatory complications and speeds recovery.
(Other valid teachings: wound care and hand hygiene, not touching the dressing, to prevent wound infection; fasting before surgery to prevent aspiration.)', null, '[{"point": "Teaching 1: deep breathing, coughing (with wound splinting) and incentive spirometry - rationale: expands the lungs, clears secretions, prevents atelectasis and pneumonia", "marks": 3.5}, {"point": "Teaching 2: leg and foot exercises (ankle pumps, circles, knee bending) and early ambulation/ turning in bed - rationale: improves venous return, prevents DVT and pulmonary embolism, prevents pressure injury, helps bowel function", "marks": 3.5}, {"point": "Teaching 3: pain control - report pain early, use of pain scale, analgesia, splinting (or other valid teaching: wound care and hand hygiene to prevent infection; nil by mouth before surgery to prevent aspiration) - rationale: controlled pain allows breathing, moving and coughing; reduces complications", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications.

4. Prepare three nursing care process for Ms. Peldon as post-operative nursing interventions in surgical ward. (10 marks)', 'Nursing care process 1
Nursing diagnosis: acute pain related to the surgical incision, as shown by the patient''s report of pain 6/10 and guarding of the wound.
Goal: the pain will be reduced to 3/10 or less within 24 hours and she will move and cough with little discomfort.
Interventions: assess pain regularly with a pain scale; place her in a comfortable semi-Fowler''s position; teach her to splint the wound when coughing or moving; give paracetamol and ibuprofen (with food) on time as prescribed and record their effect; use relaxation and diversion; plan care to allow rest.
Evaluation: she reports pain 2-3/10 and walks and coughs comfortably.
Nursing care process 2
Nursing diagnosis: risk for infection related to the surgical wound and intravenous line.
Goal: she will remain free from infection - afebrile, wound clean and healing, until suture removal on day 7.
Interventions: wash hands before and after care; inspect the wound and IV site daily for redness, swelling, heat, pain or discharge; change dressings with aseptic technique; check temperature 4-hourly; give injection ampicillin 1 g six-hourly on time and complete the course; encourage a protein-rich diet and fluids once allowed; teach her not to touch the wound; remove the sutures on day 7 as ordered.
Evaluation: temperature normal, wound clean and dry, no signs of infection.
Nursing care process 3
Nursing diagnosis: risk of ineffective breathing pattern and airway clearance related to anaesthesia, pain and reduced mobility.
Goal: she will keep clear lungs, a normal respiratory rate and SpO2 of 95% or more.
Interventions: monitor respiratory rate, breath sounds and SpO2; encourage deep breathing, coughing with wound support and incentive spirometry every hour; position in semi-Fowler''s; help her to turn and walk early; give adequate pain relief so she can breathe deeply; encourage fluids to loosen secretions.
Evaluation: chest clear, SpO2 normal, no fever or cough with sputum.
(Other suitable care plans: risk of fluid volume deficit, risk of constipation or paralytic ileus, impaired physical mobility.)', null, '[{"point": "Care plan 1: acute pain related to surgical incision - goal, interventions (pain assessment, positioning, splinting, prescribed analgesics paracetamol/ ibuprofen, relaxation), evaluation", "marks": 3.5}, {"point": "Care plan 2: risk for infection related to surgical wound/ invasive lines - goal, interventions (aseptic dressing, hand hygiene, observe wound for redness/ discharge, temperature, IV ampicillin on time, nutrition, suture removal day 7), evaluation", "marks": 3.5}, {"point": "Care plan 3 (any valid): risk of ineffective airway clearance/ breathing pattern after anaesthesia; risk of fluid volume deficit; impaired physical mobility; risk of constipation/ ileus; deficient knowledge - goal, interventions, evaluation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Ms. Peldon (22 years) was referred to the hospital from BHU with severe lower abdomen pain, nausea and vomiting since a night ago. The treating doctor diagnosed acute appendicitis after ultrasound report and planned for appendectomy the next day. The patient was admitted to surgical ward. The admitting nurse observed Ms. Peldon was restless and asked lots of questions. Her vital signs were in normal range with slightly raised temperature. Since the patient was unmarried she was accompanied by her aunt who stays at Thimphu.
After surgery the patient was treated with:
- Tab Paracetamol 500 mg 3 times a day for three days
- Tab Ibuprofen 400 mg 3 times a day for three days
- Inj. Ampicillin 1 gm 4 times a day for 7 days
- Inj. Ranitidine 50 mg 2 times a day
- Removal of suture after 7 days
Doctor planned to discharge patient after 3 days if there are no post-surgery complications.

5. What are the components you should include in the discharge plan when you prepare Ms. Peldon for discharge? State why discharge teaching is very important. (10 marks)', 'Components of the discharge plan (the METHOD approach - medications, environment, treatment, health teaching, outpatient referral, diet):
- Medications: the names, doses, times and purpose of the medicines she goes home with, how to take ibuprofen with food, possible side effects, and to complete any antibiotic course.
- Wound care: keep the wound clean and dry, how to bathe without wetting the dressing, not to touch or scratch it, and to change the dressing as advised.
- Suture removal and follow-up: sutures to be removed on day 7 - the date and place (the hospital or her nearest BHU, as she may stay with her aunt in Thimphu), and the follow-up appointment.
- Activity: walk daily and increase activity gradually; avoid heavy lifting and strenuous work for about 4-6 weeks; when she can return to study or work.
- Diet and elimination: a balanced diet rich in protein, fruits, vegetables and fibre, and plenty of fluids to promote healing and prevent constipation.
- Danger signs to report at once: fever, increasing pain, redness, swelling or pus from the wound, persistent vomiting, abdominal distension or no bowel movement.
- Environment and support: her aunt''s support at home, contact numbers of the ward, and referral back to the BHU if needed.
Why discharge teaching is very important: it ensures continuity of care after she leaves the hospital; it gives the patient and family the knowledge and skills for safe self-care at home; it helps them recognise complications early and seek help, which prevents serious complications and readmission; it improves adherence to medicines and follow-up; and it reduces anxiety and promotes independence and faster recovery, saving cost for the family and the health system.', null, '[{"point": "Components (any seven, 1 each, max 7): medicines - names, dose, times, side effects, completing antibiotics (METHOD: medication); wound care - keep clean and dry, dressing, signs of infection; suture removal on day 7 / follow-up date and place (nearest BHU/ hospital); activity - gradual increase, walking, no heavy lifting about 4-6 weeks; diet - balanced, high protein and fibre, fluids; hygiene and bathing; danger signs to report - fever, wound redness/ pus, severe pain, vomiting, no stools; when to return to work/ school; family support (aunt) and contact numbers; referral back to BHU", "marks": 7}, {"point": "Why discharge teaching is important (any three, 1 each): continuity of care at home; prevents complications and readmission; patient and family know medicines and warning signs - safe self-care; adherence to treatment and follow-up; reduces anxiety, promotes independence and recovery; saves cost", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

1. Explain dehydration. (5 marks)', 'Dehydration is a condition in which the body loses more water than it takes in, usually together with electrolytes such as sodium and potassium, so that the total body water - mainly the extracellular fluid - is reduced. In children the commonest causes are diarrhoea and vomiting; others are poor intake, fever and sweating, burns and excessive urine output (diabetes mellitus or insipidus, adrenal insufficiency, diuretics). Children are at greater risk than adults because water makes up a larger part of their body weight, they have a larger surface area and higher metabolic rate, their kidneys concentrate urine less well and they depend on others to give them fluids. Loss of fluid reduces the circulating blood volume, so the heart rate rises, capillary refill slows, blood pressure falls and, if untreated, shock, kidney failure, electrolyte and acid-base disturbance and death can follow. Dehydration is graded by severity (percentage weight loss - mild, moderate, severe; or WHO ''no'', ''some'', ''severe'' dehydration) and by type of fluid lost (isotonic, hypotonic, hypertonic). This boy has lost 6% of his body weight, with tachycardia and capillary refill of 2.5 seconds - moderate (''some'') dehydration.', null, '[{"point": "Definition: a state in which the body loses more water (and electrolytes) than it takes in, so total body water - especially extracellular fluid - falls below normal", "marks": 2}, {"point": "Causes (any two): diarrhoea, vomiting, poor intake, fever/ sweating, burns, polyuria (diabetes, adrenal insufficiency, diuretics)", "marks": 1}, {"point": "Effects/ why children are at risk (any two): reduced circulating volume -> tachycardia, low BP, poor perfusion, shock; electrolyte and acid-base imbalance; children have higher body water, surface area and turnover and depend on others for fluids", "marks": 1}, {"point": "Graded by weight loss/ severity (mild, moderate, severe or no/ some/ severe dehydration) and by type (isotonic, hypotonic, hypertonic)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

2. List the clinical signs and symptoms based on the severity of dehydration. (10 marks)', 'Mild dehydration (about 3-5% loss of body weight in children; WHO ''no dehydration''): the child is alert and thirsty; mucous membranes are slightly dry; pulse, blood pressure and breathing are normal; eyes and fontanelle are normal; tears are present; skin turgor and capillary refill (under 2 seconds) are normal; urine output is normal or slightly reduced.
Moderate dehydration (about 6-9%; WHO ''some dehydration''): the child is restless and irritable, thirsty and drinks eagerly; mouth and tongue are dry; eyes are sunken and tears reduced; the anterior fontanelle is sunken in infants; skin pinch goes back slowly; the pulse is rapid; capillary refill is about 2-3 seconds; blood pressure is normal or slightly low; urine output is reduced and dark.
Severe dehydration (10% or more; WHO ''severe dehydration''): the child is lethargic, floppy or unconscious and drinks poorly or not at all; eyes are very sunken with no tears; mouth is very dry; skin pinch goes back very slowly (more than 2 seconds); the pulse is rapid and weak or impalpable; blood pressure is low; extremities are cold and mottled with capillary refill over 3 seconds; breathing is deep and rapid (acidosis); there is little or no urine - the child is in or near hypovolaemic shock.', null, '[{"point": "Mild (about 3-5% weight loss in children / WHO ''no dehydration''): alert, thirsty, slightly dry mucous membranes, normal pulse and BP, normal or slightly reduced urine, normal skin turgor and capillary refill", "marks": 3}, {"point": "Moderate (about 6-9% / ''some dehydration''): restless, irritable, thirsty - drinks eagerly; dry mouth, sunken eyes, reduced tears; skin pinch goes back slowly; tachycardia; capillary refill 2-3 s; reduced urine output; sunken fontanelle in infants; normal or slightly low BP", "marks": 3.5}, {"point": "Severe (10% or more / ''severe dehydration''): lethargic or unconscious; drinks poorly or unable; very sunken eyes, no tears, very dry mouth; skin pinch goes back very slowly (>2 s); rapid weak pulse, low BP, cold mottled extremities, capillary refill >3 s; deep rapid breathing; little or no urine; signs of shock", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

3. Classify dehydration based on type of fluid loss and explain them. (10 marks)', 'By the type of fluid lost (the relation between water and sodium loss), dehydration is classified into three types:
1. Isotonic (isonatraemic) dehydration: water and sodium are lost in roughly equal proportion, so serum sodium stays normal (about 135-145 mmol/L). It is the commonest type, seen in most cases of diarrhoea and vomiting. The loss is mainly from the extracellular fluid, so the signs are those of reduced circulating volume and, if severe, hypovolaemic shock.
2. Hypotonic (hyponatraemic) dehydration: proportionally more sodium than water is lost (serum sodium below about 130-135 mmol/L). It occurs when losses are replaced with plain water or low-salt fluids, and in adrenal insufficiency, salt-losing conditions or diuretic use. Because the extracellular fluid is hypotonic, water moves into the cells; the circulating volume falls more for the same loss, so shock appears early, and water entering brain cells can cause lethargy, headache and seizures.
3. Hypertonic (hypernatraemic) dehydration: proportionally more water than sodium is lost (serum sodium above about 145-150 mmol/L), for example with high fever, high-solute feeds or diabetes insipidus. Water moves out of the cells into the extracellular fluid, so circulation is relatively maintained and the degree of dehydration is often underestimated; the child is very thirsty and irritable, the skin feels doughy, and there may be a high-pitched cry, muscle twitching and seizures. Rehydration must be slow (over about 48 hours) because rapid correction causes cerebral oedema.
(In this boy the generalised hyperpigmentation with dehydration and low blood pressure suggests possible adrenal insufficiency (Addison''s disease), which typically causes hyponatraemic dehydration with high potassium - serum electrolytes are needed.)', null, '[{"point": "Isotonic (isonatraemic) dehydration: water and sodium lost in equal proportion; serum sodium normal (about 130/135-145/150 mmol/L); commonest type (most diarrhoea); loss mainly from extracellular fluid -> hypovolaemia and shock if severe", "marks": 3.5}, {"point": "Hypotonic (hyponatraemic) dehydration: more sodium than water lost; serum sodium below about 130-135 mmol/L; water moves from ECF into cells -> greater fall in circulating volume, shock occurs early; cerebral oedema, lethargy, seizures; seen in diarrhoea replaced with plain water, adrenal insufficiency, diuretics", "marks": 3.5}, {"point": "Hypertonic (hypernatraemic) dehydration: more water than sodium lost; serum sodium above about 145-150 mmol/L; water moves out of cells -> circulation relatively preserved so dehydration underestimated; doughy skin, thirst, irritability, high-pitched cry, seizures; correct slowly (over 48 h) to avoid cerebral oedema", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

4. Explain the medical management of dehydration in children. (10 marks)', '1. Assessment: assess the degree of dehydration (signs, percentage weight loss) and its type; check serum sodium, potassium, glucose, urea and creatinine and acid-base status; find and treat the cause. In this boy the hyperpigmentation, low blood pressure and gastrointestinal symptoms suggest adrenal insufficiency, so serum cortisol and ACTH should be checked and, if confirmed, hydrocortisone is life-saving.
2. Mild or no dehydration (WHO Plan A): give extra fluids and ORS at home after each loose stool (about 10 ml/kg, or 100-200 ml for a child over 2 years), continue normal feeding, give zinc for 10-14 days in diarrhoea, and teach danger signs.
3. Moderate or ''some'' dehydration (Plan B): oral rehydration with low-osmolarity ORS, about 75 ml/kg over 4 hours (for this 32 kg boy roughly 2.4 litres), given in small frequent sips; reassess after 4 hours; replace continuing losses; resume feeding; nasogastric ORS if he cannot drink but is not in shock.
4. Severe dehydration (Plan C): intravenous Ringer''s lactate (or normal saline) 100 ml/kg - in a child over 12 months 30 ml/kg in 30 minutes then 70 ml/kg over 2.5 hours (infants over 6 hours); in shock give 20 ml/kg boluses and repeat as needed; reassess every 1-2 hours and give ORS (about 5 ml/kg/hour) as soon as the child can drink.
5. Correct electrolyte and sugar problems: hypernatraemic dehydration is corrected slowly over 48 hours; hyponatraemia and potassium abnormalities are corrected as indicated; treat hypoglycaemia.
6. Other drugs: antiemetic only if prescribed; antibiotics only for dysentery or cholera; no antidiarrhoeal drugs in children.
7. Monitoring: vital signs, weight, intake and output, urine output, level of consciousness and electrolytes until rehydrated.', null, '[{"point": "Assess degree and type: history, signs, weight loss; investigations - serum electrolytes (Na, K), glucose, urea/ creatinine, acid-base; look for and treat the cause (here consider adrenal insufficiency - cortisol, ACTH)", "marks": 2}, {"point": "Mild/ moderate (Plan A/ B): oral rehydration with low-osmolarity ORS - about 75 ml/kg over 4 hours for some dehydration (Plan B), then replace ongoing losses (about 10 ml/kg per loose stool); continue feeding; zinc for 10-14 days in diarrhoea", "marks": 3}, {"point": "Severe (Plan C): IV Ringer''s lactate or normal saline 100 ml/kg (older child: 30 ml/kg in 30 min then 70 ml/kg in 2.5 h; infant over 6 h); bolus 20 ml/kg for shock, repeat as needed; reassess often; switch to ORS when able to drink", "marks": 3}, {"point": "Correct electrolyte/ type-specific problems (hypernatraemia slowly over 48 h; hyponatraemia, hypokalaemia/ hyperkalaemia), glucose; treat cause (e.g. hydrocortisone if adrenal crisis; antibiotics only if indicated); monitor weight, intake-output, vital signs; antiemetic if needed; no antidiarrhoeals", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

5. Prepare three nursing care process for care of this child. (10 marks)', 'Nursing care process 1
Assessment: diarrhoea, vomiting, 6% weight loss, heart rate 116/min, capillary refill 2.5 s, BP 94/68 mmHg.
Nursing diagnosis: deficient fluid volume related to diarrhoea, vomiting and reduced intake.
Goal: within 24 hours the child''s heart rate and capillary refill (under 2 seconds) will be normal, mucous membranes moist and urine output at least 1 ml/kg/hour.
Interventions: give ORS in small frequent sips or intravenous fluids as prescribed and monitor the drip rate; record intake and output (including stools and vomit) and weigh daily; check vital signs, capillary refill and level of consciousness every 1-2 hours; watch for signs of shock and report them; send and follow serum electrolytes and glucose.
Evaluation: vital signs normal, passing adequate urine, weight rising.
Nursing care process 2
Nursing diagnosis: imbalanced nutrition, less than body requirements, related to anorexia, nausea and losses, as shown by thin build and weight loss.
Goal: he will take at least three-quarters of his meals and stop losing weight.
Interventions: continue feeding; offer small, frequent, easily digested meals he likes (rice porridge, banana, eggs, soups); oral care before meals; give antiemetics as ordered; avoid sugary drinks and fizzy drinks; monitor intake and weight.
Evaluation: he eats well and his weight is stable or rising.
Nursing care process 3
Nursing diagnosis: risk of impaired skin integrity (perianal area) related to frequent loose stools.
Goal: the perianal skin will stay intact.
Interventions: wash the area gently with water after each stool and pat dry; apply a barrier cream; keep clothes and bedding clean and dry; inspect the skin daily.
Evaluation: skin intact without redness.
(Other suitable care plans: activity intolerance and risk of falls related to weakness; anxiety of the child and parents; deficient knowledge of the parents about ORS and hygiene; risk of spread of infection.)', null, '[{"point": "Care plan 1: deficient fluid volume related to diarrhoea, vomiting and poor intake (6% weight loss, tachycardia, CRT 2.5 s) - goal (normal pulse, CRT <2 s, urine >1 ml/kg/h, moist mucosa); interventions (ORS/ IV fluids as ordered, intake-output, daily weight, vital signs, signs of worsening, electrolytes); evaluation", "marks": 4}, {"point": "Care plan 2: imbalanced nutrition less than body requirements related to anorexia, nausea and losses - goal; interventions (small frequent feeds, continue feeding, appealing diet, antiemetic as ordered, weight); evaluation", "marks": 3}, {"point": "Care plan 3 (any valid): risk of impaired skin integrity (perianal) related to diarrhoea; activity intolerance/ weakness - risk of falls; anxiety of child/ parents; deficient knowledge of parents; risk of infection spread - goal, interventions, evaluation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 11-year-old boy presents to the emergency department with a 3-day history of nausea, anorexia, weakness, abdominal pain, diarrhea, and an episode of vomiting. He has no history of fever, respiratory or urinary symptoms, or use of laxatives or diuretics or any other illness.
Physical examination reveals a thinly built boy with signs of dehydration and generalized skin hyperpigmentation, especially noticed on the extensor surfaces of the fingers of both hands. He is afebrile, with capillary refill time of 2.5 seconds, blood pressure of 94/68 mm Hg, and a heart rate of 116 beats/min. His weight is 32 kg (weight loss of 6% in the previous 3 days). Findings on the rest of the physical examination are normal.

6. What public awareness can you advocate to prevent diarrheal disease in children which can result in severe dehydration? (5 marks)', 'I would advocate the following through health talks, the media, schools and community health workers:
- Safe drinking water: boil or treat drinking water and store it in clean, covered containers.
- Hand washing with soap and water at critical times - after using the toilet, after cleaning a child''s bottom, before preparing food and before eating or feeding a child.
- Sanitation: use and keep clean toilets/ latrines, dispose of children''s faeces safely and stop open defecation.
- Food hygiene and nutrition: exclusive breastfeeding for the first 6 months and continued breastfeeding with safe complementary food; cook food well, eat it fresh, keep it covered and wash fruits and vegetables; good nutrition (and vitamin A supplementation) to build resistance.
- Immunisation: rotavirus and measles vaccines as per the national schedule.
- Early home management: give ORS and zinc as soon as diarrhoea starts, continue feeding, and take the child to the health centre at once if there are danger signs (unable to drink, repeated vomiting, blood in stool, sunken eyes, lethargy).', null, '[{"point": "Safe drinking water - boil or treat water, store safely", "marks": 1}, {"point": "Hand washing with soap at critical times (after toilet, before preparing food and eating, after cleaning a child)", "marks": 1}, {"point": "Sanitation - use of latrines/ toilets, safe disposal of faeces including children''s; no open defecation", "marks": 1}, {"point": "Food hygiene and nutrition - exclusive breastfeeding to 6 months, safe complementary food, cook and store food well, wash fruits and vegetables; vitamin A", "marks": 1}, {"point": "Rotavirus and measles vaccination; early home management - ORS and zinc, continue feeding, seek care for danger signs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Nursing", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2019-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When planning care for a patient admitted with severe depression, which nursing action is the PRIORITY?', null, 'Safety comes first: a severely depressed patient may harm himself, so suicide risk is asked about directly and assessed, and the environment made safe; other care follows.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Assess the patient''s risk of suicide and keep the environment safe', true, 1), ('B', 'Allow the patient to stay in bed as long as he wishes', false, 2), ('C', 'Teach the patient about the side effects of antidepressants', false, 3), ('D', 'Encourage the patient to join group activities at once', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Immediately after the membranes rupture during labour (spontaneously or artificially), the nurse''s FIRST action is to', null, 'The fetal heart rate is checked at once (and the liquor''s colour and amount noted) because cord prolapse or compression can follow rupture of the membranes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ask the woman to push', false, 1), ('B', 'Check the fetal heart rate', true, 2), ('C', 'Give the woman a full bed bath', false, 3), ('D', 'Start oxytocin infusion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An infection is usually classified as healthcare-associated (nosocomial) when it', null, 'A healthcare-associated infection is one acquired in the facility: not present or incubating on admission and usually appearing 48 hours or more after admission (or soon after discharge).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Appears 48 hours or more after admission and was not incubating on admission', true, 1), ('B', 'Is caused only by viruses', false, 2), ('C', 'Occurs only in the intensive care unit', false, 3), ('D', 'Was present or incubating at the time of admission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To reduce the risk of aspiration in a patient receiving continuous nasogastric tube feeding, the head of the bed should be kept raised to at least', null, 'Keeping the head of the bed at 30-45 degrees during feeding (and for about an hour after an intermittent feed) reduces reflux and aspiration pneumonia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 degrees', false, 1), ('B', 'Only during the night', false, 2), ('C', '0 degrees (flat)', false, 3), ('D', '30-45 degrees', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the gate control theory of pain, rubbing or massaging a painful area reduces pain because', null, 'Melzack and Wall: large A-beta (touch, pressure) fibres activate inhibitory interneurons in the substantia gelatinosa of the dorsal horn, closing the gate to impulses from small pain fibres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stimulation of large-diameter touch fibres closes the ''gate'' in the dorsal horn of the spinal cord', true, 1), ('B', 'It destroys the pain receptors in the skin', false, 2), ('C', 'It increases the speed of the pain impulses', false, 3), ('D', 'It blocks pain fibres in the cerebral cortex only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the electrocardiogram, the QRS complex represents', null, 'P wave = atrial depolarisation; QRS complex = ventricular depolarisation (atrial repolarisation is hidden in it); T wave = ventricular repolarisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ventricular depolarisation', true, 1), ('B', 'Ventricular repolarisation', false, 2), ('C', 'Atrial depolarisation', false, 3), ('D', 'The resting phase of the heart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Respiratory distress syndrome (hyaline membrane disease) in a preterm newborn is mainly caused by', null, 'Immature type II pneumocytes produce too little surfactant, so the alveoli collapse (atelectasis), causing hypoxia; antenatal corticosteroids and surfactant therapy reduce it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Congenital heart disease', false, 1), ('B', 'Aspiration of meconium', false, 2), ('C', 'Excess surfactant in the alveoli', false, 3), ('D', 'Deficiency of surfactant because of immature lungs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following tests are advised for monitoring the patients with renal failure EXCEPT:', null, 'Renal failure is monitored with urea/ creatinine, electrolytes and 24-hour urine (creatinine clearance, protein); HbA1c monitors diabetic glucose control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrolytes', false, 1), ('B', 'Urine 24 hours', false, 2), ('C', 'Urea/Creatinine', false, 3), ('D', 'HbA1C', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'HbA1C is called Glycated hemoglobin because:', null, 'HbA1c is formed by non-enzymatic attachment (glycation) of glucose to the N-terminal valine of the haemoglobin β-chain; it reflects mean glucose over about 2-3 months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Albumin is conjugated with hemoglobin.', false, 1), ('B', 'Carbon dioxide is attached to hemoglobin.', false, 2), ('C', 'Glucose is attached with hemoglobin.', true, 3), ('D', '1 molecule of Amino acid is attached to hemoglobin.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chemistry laboratory at JDWNRH uses two different quality control sera, Level I and Level II. If their instrument is working perfectly, and results are normally distributed, what is the percentage of probability that their control values will fall within ±2 SD:', null, 'In a normal (Gaussian) distribution about 95.5% (95.45%) of values lie within mean ± 2 SD (68.3% within ±1 SD, 99.7% within ±3 SD).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100%', false, 1), ('B', '68.2%', false, 2), ('C', '99.7%', false, 3), ('D', '95.5%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the laboratory analyzers are wrongly calibrated due to electronic or reagent drift and the control is outside of ±2 SD range, what do you expect the result of an immediate repeat of the same control?', null, 'Wrong calibration or drift is a systematic error: repeating the same control gives the same biased result, so it stays outside ±2 SD until the cause is corrected (recalibration, new reagent).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100% chances that the result will be corrected.', false, 1), ('B', 'The result will probably stay outside the ±2 SD range.', true, 2), ('C', 'All the above', false, 3), ('D', '50% probability to get the results corrected.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Haemostatic Process includes:', null, 'Haemostasis has three parts: primary haemostasis (vessel constriction, platelet plug), secondary haemostasis (coagulation cascade, fibrin) and fibrinolysis (clot removal).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primary hemostasis', false, 1), ('B', 'All of the above', true, 2), ('C', 'Fibrinolysis', false, 3), ('D', 'Coagulation cascade', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average volume of blood in adult human is:', null, 'An adult has about 5 litres of blood (about 70 mL/kg body weight).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 liters of blood', true, 1), ('B', '10 liters of blood', false, 2), ('C', '15 liters of blood', false, 3), ('D', '3 liters of blood', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'More than 95% of plasma proteins are synthesized by :', null, 'The liver makes albumin, fibrinogen, most globulins and most clotting factors - the great majority of plasma proteins (immunoglobulins are made by plasma cells).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Liver', true, 1), ('B', 'Kidney', false, 2), ('C', 'Any organ', false, 3), ('D', 'Bone marrow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal average life span of RBC is:', null, 'Red cells live about 120 days before removal by macrophages of the spleen and liver.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It depends on individual RBC', false, 1), ('B', '80 day', false, 2), ('C', '120 days', true, 3), ('D', '110 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are true with regard to bacteria EXCEPT', null, 'Bacterial cell walls are made of peptidoglycan (murein), not cellulose (cellulose is found in plant cell walls).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Most have a rigid cell wall made of cellulose.', true, 1), ('B', 'Many have flagella for movement.', false, 2), ('C', 'They multiply by binary fission.', false, 3), ('D', 'They are single-celled or prokaryotes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An example of a chemoautotrophic bacterium is:', null, 'Thiobacillus obtains energy by oxidising inorganic sulphur compounds and fixes CO₂ - a chemolithoautotroph; E. coli, Klebsiella and S. aureus are chemoheterotrophs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Klebsiella pneumoniae', false, 1), ('B', 'Thiobacillus', true, 2), ('C', 'E.coli', false, 3), ('D', 'Staphylococcus aureus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The usual infective stage of malaria to man is the', null, 'The infective stage for man is the sporozoite, injected by the bite of an infected female Anopheles mosquito.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'merozoites', false, 1), ('B', 'gametocytes', false, 2), ('C', 'sporozoites', true, 3), ('D', 'schizonts', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following animals would be most likely to serve as a source of Taenia saginata in humans?', null, 'Taenia saginata (beef tapeworm) is acquired by eating raw or undercooked beef containing cysticerci (Cysticercus bovis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cattle', true, 1), ('B', 'Deer', false, 2), ('C', 'Sheep', false, 3), ('D', 'Bear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct properties of Cryo precipitate.', null, 'Cryoprecipitate is rich in fibrinogen, factor VIII, von Willebrand factor, factor XIII and fibronectin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is rich in Factor IX.', false, 1), ('B', 'It is rich in Fibrinogen and Factor VIII.', true, 2), ('C', 'It is a pasteurized product and not made from UK plasma.', false, 3), ('D', 'It is the preferred treatment for coagulation factor deficiencies.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The largest cells are typically found in which of the following?', null, 'LSIL cells are mature superficial/ intermediate squamous cells (with koilocytes) - the largest cells; HSIL cells are smaller, immature cells with a high N:C ratio.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Squamous cell carcinoma', false, 1), ('B', 'Adenocarcinoma', false, 2), ('C', 'High grade squamous intraepithelial lesion (HSIL)', false, 3), ('D', 'Low grade Squamous intraepithelial lesion (LSIL)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of following features are helpful in diagnosing dysplasia EXCEPT', null, 'Dysplasia shows nuclear enlargement, hyperchromasia and coarse chromatin; nucleoli are usually inconspicuous - prominent nucleoli suggest invasive carcinoma or reactive/ repair changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nuclear enlargement', false, 1), ('B', 'Prominent nucleolus', true, 2), ('C', 'Nuclear hyperchromasia', false, 3), ('D', 'Coarsening and clumping of chromatin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Within the cell, DNA is found in the nucleus. Which of the other structures within the cell listed below normally contains DNA as well?', null, 'Mitochondria contain their own circular DNA (mtDNA).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Smooth ER', false, 1), ('B', 'Mitochondrion', true, 2), ('C', 'Golgi apparatus', false, 3), ('D', 'Peroxisome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Steroid synthesis occurs within which of the following structure?', null, 'Steroid hormones and other lipids are synthesised in the smooth endoplasmic reticulum (with some steps in mitochondria).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mitochondrion', false, 1), ('B', 'Golgi apparatus', false, 2), ('C', 'Smooth ER', true, 3), ('D', 'Peroxisome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the principle, procedure and interpretation of the Gram stain technique. (5 marks)', 'Principle: The Gram stain divides bacteria into two groups by their cell wall. All cells take up the primary stain crystal violet, which forms a large crystal violet-iodine complex with the mordant (Gram''s iodine). On decolorisation with acetone or alcohol, Gram-positive bacteria, with a thick, highly cross-linked peptidoglycan layer that is dehydrated by the solvent, trap the complex and stay purple. Gram-negative bacteria have a thin peptidoglycan layer and an outer lipid membrane that the solvent dissolves, so the complex washes out; they are then stained by the red counterstain.
Procedure:
1. Make a thin smear of the specimen or colony on a clean slide; air dry and fix by passing through a flame (or methanol).
2. Cover with crystal violet for about 1 minute; rinse gently with water.
3. Cover with Gram''s iodine for about 1 minute; rinse.
4. Decolorise with acetone-alcohol (or 95% alcohol) for a few seconds until no more violet colour runs off; rinse immediately with water.
5. Counterstain with safranin (or dilute carbol fuchsin/ neutral red) for 30 seconds to 1 minute; rinse, blot or air dry.
6. Examine under the oil-immersion objective (100x).
Interpretation: Gram-positive organisms appear dark purple/ violet (e.g. Staphylococcus, Streptococcus, Bacillus, Clostridium); Gram-negative organisms appear pink/ red (e.g. E. coli, Klebsiella, Neisseria, Pseudomonas). The report gives the Gram reaction, shape (cocci, bacilli), arrangement (clusters, chains, pairs) and the presence of pus cells and epithelial cells. Errors: over-decolorisation makes Gram-positive cells look negative; old cultures and thick smears give false results.', null, '[{"point": "Principle: differences in cell wall - Gram-positive thick peptidoglycan retains crystal violet-iodine complex after alcohol/ acetone decolorisation; Gram-negative thin peptidoglycan + outer lipid membrane loses it and takes the counterstain", "marks": 1.5}, {"point": "Procedure: smear, air dry, heat fix; crystal violet 1 min; wash; Gram''s iodine (mordant) 1 min; wash", "marks": 1}, {"point": "Decolorise with acetone-alcohol a few seconds until no more colour runs; wash; counterstain safranin (or dilute carbol fuchsin) 30 s-1 min; wash, dry, oil immersion", "marks": 1.5}, {"point": "Interpretation: Gram-positive purple/ violet (e.g. Staphylococcus, Streptococcus); Gram-negative pink/ red (e.g. E. coli, Neisseria); report shape, arrangement, pus cells", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define coagulation and draw a flow diagram of the coagulation cascade. (5 marks)', 'Coagulation is the process by which blood changes from a liquid to a gel (a clot) to stop bleeding. It is a cascade of enzyme reactions in which inactive clotting factors are activated in turn, ending with thrombin converting soluble fibrinogen into an insoluble fibrin mesh that stabilises the platelet plug.
Flow diagram of the coagulation cascade (classical model):
Intrinsic (contact) pathway: contact with collagen/ negatively charged surface → Factor XII → XIIa → Factor XI → XIa → Factor IX → IXa; IXa + VIIIa + Ca²⁺ + phospholipid (tenase) → activates Factor X.
Extrinsic (tissue factor) pathway: tissue injury → tissue factor (Factor III) + Factor VII → TF-VIIa (+ Ca²⁺) → activates Factor X (and also IX).
Common pathway: Factor X → Xa; Xa + Va + Ca²⁺ + phospholipid (prothrombinase) → prothrombin (Factor II) → thrombin (IIa); thrombin → fibrinogen (Factor I) → fibrin monomers → fibrin polymer; Factor XIII → XIIIa (activated by thrombin) cross-links fibrin → stable clot.
Thrombin also feeds back to activate V, VIII, XI and platelets. Calcium (Factor IV) is needed at several steps. Laboratory tests: PT tests the extrinsic and common pathways; APTT tests the intrinsic and common pathways; the clot is later removed by fibrinolysis (plasmin).', null, '[{"point": "Definition: process by which liquid blood is changed into a gel (clot) - a cascade of clotting factor activations ending in thrombin converting fibrinogen into a stable fibrin mesh", "marks": 1}, {"point": "Intrinsic (contact) pathway: XII → XIIa → XI → XIa → IX → IXa (+ VIIIa, Ca²⁺, phospholipid) activates X", "marks": 1.25}, {"point": "Extrinsic pathway: tissue factor (III) + VII → TF-VIIa (+ Ca²⁺) activates X (and IX)", "marks": 1}, {"point": "Common pathway: X → Xa (+ Va, Ca²⁺, phospholipid = prothrombinase) → prothrombin (II) → thrombin (IIa) → fibrinogen (I) → fibrin → stabilised by XIIIa; tests: PT (extrinsic/ common), APTT (intrinsic/ common)", "marks": 1.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Draw a flow chart to show the steps of blood processing for transfusion. (5 marks)', 'Flow chart of blood processing:
Donor registration and selection (questionnaire, medical check, weight, haemoglobin, blood pressure)
↓
Blood collection - aseptic venepuncture into a sterile blood bag containing anticoagulant-preservative (CPDA-1, or CPD with SAGM additive); pilot samples taken for testing; bag labelled with a unique number
↓
Transport to the blood bank (at the right temperature) and quarantine storage
↓
Laboratory testing - ABO and Rh(D) grouping, red-cell antibody screening; screening for transfusion-transmissible infections: HIV, hepatitis B (HBsAg), hepatitis C and syphilis (malaria where relevant)
↓
Component preparation - centrifugation of whole blood within the set time, separation into packed red cells, platelet concentrate and fresh frozen plasma (cryoprecipitate from thawed FFP)
↓
Release - units with non-reactive tests labelled and released; reactive units discarded safely (and donor counselled/ referred)
↓
Storage - whole blood/ red cells 2-6 °C (35 days CPDA-1, 42 days SAGM); platelets 20-24 °C with continuous agitation (up to 5 days); FFP and cryoprecipitate at -25 °C or colder
↓
Request from ward → patient sample → grouping, antibody screen and cross-match (compatibility testing)
↓
Issue of compatible unit → bedside identity check → transfusion and monitoring for reactions.', null, '[{"point": "Donor selection and collection: registration, medical screening, haemoglobin check; aseptic venepuncture into a blood bag with anticoagulant (CPDA-1/ CPD-SAGM); samples in pilot tubes", "marks": 1}, {"point": "Testing: ABO and Rh(D) grouping, antibody screening; TTI screening - HIV, HBsAg, HCV, syphilis (malaria where needed); quarantine until results", "marks": 1.5}, {"point": "Component separation by centrifugation: packed red cells, platelet concentrate, fresh frozen plasma, cryoprecipitate", "marks": 1}, {"point": "Labelling and storage: red cells 2-6 °C (35-42 days), platelets 20-24 °C with agitation (5 days), FFP ≤ -25 °C; positive units discarded", "marks": 1}, {"point": "Issue: request, patient sample, grouping and cross-match (compatibility test), issue and bedside check", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the blood collection (venepuncture) procedure, breaking it down into 15 steps. (5 marks)', 'Venepuncture in 15 steps:
1. Check the request form: patient details, tests requested and any special requirements (fasting, timing).
2. Assemble the materials: correct tubes (by order of draw), needle and holder (or syringe), tourniquet, 70% alcohol swabs, gauze/ cotton, plaster, gloves, labels and a sharps container.
3. Perform hand hygiene and put on gloves.
4. Greet and identify the patient with at least two identifiers (name and date of birth/ hospital number) and match them with the form.
5. Explain the procedure and obtain consent; check fasting status, allergies (latex, alcohol) and history of fainting.
6. Position the patient comfortably, arm extended and supported.
7. Apply the tourniquet 7-10 cm above the puncture site and ask the patient to make a fist (do not pump).
8. Select a suitable vein, usually the median cubital vein in the antecubital fossa, by palpation.
9. Clean the site with 70% alcohol in a circular motion and let it air dry; do not touch it again.
10. Anchor the vein by pulling the skin taut below the site with the thumb.
11. Insert the needle, bevel up, at an angle of 15-30° in one smooth movement.
12. Fill the tubes in the correct order of draw (blood culture, citrate, plain/ serum, heparin, EDTA, fluoride), gently inverting each tube the correct number of times; release the tourniquet as soon as blood flows (within 1 minute).
13. Place gauze over the site, withdraw the needle and apply pressure (arm straight, not bent) for 2-3 minutes; apply a plaster.
14. Dispose of the needle immediately in the sharps container (no recapping) and label each tube at the bedside with patient details, date, time and collector''s initials.
15. Check the patient is well, remove gloves, perform hand hygiene, and send the samples with the request form to the laboratory promptly in the right conditions.', null, '[{"point": "Preparation: check request form; assemble materials (tubes in correct order, needle/ vacutainer, tourniquet, swabs, gloves, sharps box); hand hygiene and gloves", "marks": 1}, {"point": "Identify patient (two identifiers), explain procedure, consent, check fasting/ allergy; position patient", "marks": 1}, {"point": "Select vein (median cubital), apply tourniquet 7-10 cm above (< 1 min), clean with 70% alcohol and let dry", "marks": 1}, {"point": "Anchor vein, insert needle bevel up at 15-30°, fill tubes in correct order of draw, invert gently, release tourniquet before removing needle", "marks": 1}, {"point": "Apply pressure with gauze, dispose needle in sharps box, label tubes at bedside, check patient, remove gloves/ hand hygiene, send samples with form promptly", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis.

1. Describe:
(i) the causative agent;
(ii) the mode of transmission. (10 marks)', '(i) Causative agent: pulmonary tuberculosis is caused by Mycobacterium tuberculosis, a member of the M. tuberculosis complex (which also includes M. bovis and M. africanum). It is a slender, straight or slightly curved, non-motile, non-spore-forming, non-capsulated bacillus (about 1-4 µm long). Its cell wall is rich in lipids, especially mycolic acids, which make it acid-fast (it resists decolorisation by acid after staining with hot carbol fuchsin), resistant to drying and many disinfectants, and poorly stained by Gram stain. It is an obligate aerobe and grows very slowly (generation time about 15-20 hours), so colonies appear on Löwenstein-Jensen medium only after 3-8 weeks.
(ii) Mode of transmission: mainly airborne. A person with active pulmonary TB, especially sputum smear-positive, releases droplet nuclei (1-5 µm) when coughing, sneezing, talking or singing; these stay suspended in the air for hours and are inhaled into the alveoli of contacts. The risk is highest with close, prolonged contact in crowded, poorly ventilated rooms, and in people with weak immunity (HIV, diabetes, malnutrition, smoking, alcohol use). M. bovis can be transmitted by drinking unpasteurised milk. TB is not spread by sharing utensils or by touch; extrapulmonary TB is usually not infectious.', null, '[{"point": "(i) Mycobacterium tuberculosis (M. tuberculosis complex, also M. bovis, M. africanum); slender, slightly curved, non-motile, non-spore-forming, acid-fast bacillus", "marks": 3}, {"point": "(i) Cell wall rich in mycolic acids (acid-fast, resists drying and disinfectants); obligate aerobe; slow growing (generation time 15-20 h; colonies in 3-8 weeks on LJ medium)", "marks": 2}, {"point": "(ii) Airborne - droplet nuclei from coughing, sneezing, talking by a person with infectious (smear-positive) pulmonary TB, inhaled into the alveoli", "marks": 3}, {"point": "(ii) Risk: close/ prolonged contact, crowded, poorly ventilated rooms, HIV, diabetes, malnutrition; M. bovis by unpasteurised milk (rare); extrapulmonary TB not usually infectious", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2018-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis.

2. Describe:
(i) the specimen;
(ii) specimen collection. (10 marks)', '(i) Specimen: sputum - material coughed up from deep in the lungs, not saliva or nasal secretion. A good specimen is mucoid or mucopurulent, sometimes blood-stained, and 3-5 mL in volume. For diagnosis two sputum specimens are examined - a spot specimen at the first visit and an early-morning specimen the next day, or two spot specimens collected about one hour apart on the same day, as national guidelines allow. Where the patient cannot produce sputum: induced sputum (hypertonic saline nebulisation), gastric aspirate or lavage (children), bronchoalveolar lavage or bronchial washings.
(ii) Specimen collection:
1. Give the patient a clean, sterile, wide-mouthed, leak-proof, screw-capped plastic container labelled on the body (not the lid) with name, ID and date.
2. Explain the procedure: rinse the mouth with plain water (no food, toothpaste or mouthwash just before).
3. Collect in the open air or a well-ventilated sputum-collection area, away from other people (never in the laboratory or a small room).
4. Take two or three deep breaths, hold, then cough deeply from the chest and spit the sputum into the container without soiling the outside.
5. Close the lid tightly; the health worker checks the volume and quality (repeat if only saliva).
6. Fill the request form (patient details, diagnosis or follow-up, specimen number).
7. Send to the laboratory as soon as possible; if delayed, keep at 2-8 °C away from sunlight; for referral to a culture/ molecular laboratory pack in triple packaging with a cold box.', null, '[{"point": "(i) Sputum (not saliva): mucopurulent/ purulent, 3-5 mL; two specimens (spot + early morning, or two spot specimens 1 hour apart); other specimens if no sputum - induced sputum, gastric aspirate (children), BAL", "marks": 4}, {"point": "(ii) Sterile, wide-mouthed, leak-proof, screw-capped, labelled container; explain to patient; rinse mouth with water; collect in open air/ ventilated sputum area away from others", "marks": 3}, {"point": "(ii) Deep breaths and deep cough from the chest; close lid tightly; check quality and volume; fill request form; transport promptly (refrigerate 2-8 °C if delayed; triple packing for referral)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2018-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis.

3. Describe:
(i) the methods of diagnosis;
(ii) the materials and reagents needed for sputum smear microscopy. (10 marks)', '(i) Methods of diagnosis of pulmonary TB:
1. Sputum smear microscopy - Ziehl-Neelsen staining with light microscopy, or auramine staining with (LED) fluorescence microscopy, to detect acid-fast bacilli (AFB); cheap and rapid but needs about 5,000-10,000 bacilli/ mL.
2. Rapid molecular tests (WHO-recommended initial tests) - Xpert MTB/RIF or Xpert MTB/RIF Ultra (cartridge-based PCR detecting M. tuberculosis and rifampicin resistance in about 2 hours), Truenat MTB/ MTB-RIF, TB-LAMP.
3. Culture - solid Löwenstein-Jensen medium (3-8 weeks) or liquid culture (MGIT 960, about 1-6 weeks) - the reference standard, more sensitive than smear, and needed for drug susceptibility testing and follow-up.
4. Line probe assays and phenotypic drug susceptibility testing for drug-resistant TB.
5. Supporting methods - chest X-ray, histopathology of biopsies (caseating granulomas), urine LF-LAM in people with advanced HIV; tuberculin skin test and interferon-gamma release assays show infection but cannot diagnose active disease.
(ii) Materials and reagents for ZN sputum smear microscopy:
Materials: new, clean, grease-free glass slides (frosted end); diamond pencil or marker; applicator sticks (or wire loops); slide rack and staining rack over a sink; spirit lamp or Bunsen burner; forceps; timer; wash bottle with clean water; filter paper or funnel; discard container with disinfectant (5% phenol or 0.5-1% hypochlorite); gloves, N95 respirator and lab coat; a binocular microscope with 100x oil-immersion objective; immersion oil; lens paper; slide box; laboratory register and report forms.
Reagents: 1% (or 0.3%) carbol fuchsin (basic fuchsin in phenol and alcohol) - primary stain; 25% sulphuric acid (or 3% hydrochloric acid in alcohol) - decolourising agent; 0.1% methylene blue - counterstain. (For fluorescence microscopy: 0.1% auramine O, 0.5% acid alcohol, 0.5% potassium permanganate.)', null, '[{"point": "(i) Smear microscopy - Ziehl-Neelsen (light) and auramine/ LED fluorescence microscopy", "marks": 1.5}, {"point": "(i) Rapid molecular tests - Xpert MTB/RIF (Ultra), Truenat, LAMP, line probe assays; culture on LJ (solid) or MGIT (liquid) medium with drug susceptibility testing; supporting - chest X-ray, histopathology, LF-LAM in HIV, TST/ IGRA (infection only)", "marks": 3.5}, {"point": "(ii) Materials: new clean grease-free slides, applicator sticks/ wire loop, diamond marker, slide rack, staining rack, spirit lamp/ burner, forceps, timer, wash bottle, filter paper, sputum container, gloves, N95 masks, discard jar with disinfectant, microscope with 100x oil objective, immersion oil, register", "marks": 2.5}, {"point": "(ii) Reagents (ZN): 1% carbol fuchsin, 25% sulphuric acid (or 3% acid alcohol) decolouriser, 0.1% methylene blue counterstain; 5% phenol/ hypochlorite disinfectant; (FM: auramine O, acid alcohol, potassium permanganate)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2018-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis.

4. Describe:
(i) the procedure for sputum smear microscopy (Ziehl-Neelsen);
(ii) the examination of the slides. (10 marks)', '(i) Procedure (Ziehl-Neelsen hot method):
1. Label a new clean slide with the laboratory serial number.
2. Using an applicator stick, pick the thickest, purulent part of the sputum and spread it evenly in an oval smear about 2 x 3 cm in the centre of the slide (not too thick: newsprint should be just readable through it). Discard the stick in disinfectant.
3. Air dry for 15-30 minutes (never heat to dry), then heat fix by passing the slide 2-3 times through the flame, smear side up.
4. Place slides on the staining rack, flood with 1% carbol fuchsin and heat gently from below until steam rises (do not boil or let it dry); leave for 5 minutes, re-flooding if needed.
5. Rinse gently with clean water.
6. Decolourise with 25% sulphuric acid (or 3% acid alcohol) for 2-3 minutes until the smear is pale pink; rinse well.
7. Counterstain with 0.1% methylene blue for 30-60 seconds; rinse and let the slide air dry in a rack (do not blot).
Biosafety: smears are prepared in a well-ventilated area or biosafety cabinet, wearing gloves and a respirator, with all waste disinfected or autoclaved.
(ii) Examination of slides:
1. Place a drop of immersion oil on the smear (without touching the dropper to the slide) and examine with the 100x oil-immersion objective (1000x magnification).
2. Scan systematically along the long axis of the smear, field by field; examine at least 100 fields (about one length of a 2 cm smear) before reporting a smear negative, and count the AFB seen.
3. AFB appear as bright red, slender, straight or slightly curved rods, sometimes beaded, single, in pairs or small clumps, against a blue background of pus cells, epithelial cells and other bacteria.
4. Clean the oil objective between slides (to avoid carry-over of AFB), record results in the laboratory register, and keep slides for external quality assessment (blinded rechecking).', null, '[{"point": "(i) Label slide; pick the purulent part with a stick, spread an even oval smear about 2 x 3 cm; air dry 15-30 min; heat fix (pass 2-3 times through flame); work in a well-ventilated area/ biosafety cabinet", "marks": 2}, {"point": "(i) Flood with 1% carbol fuchsin, heat gently until steam rises (do not boil/ dry), leave 5 min; rinse", "marks": 1.5}, {"point": "(i) Decolourise with 25% H₂SO₄ (or 3% acid alcohol) 2-3 min until pale pink; rinse; counterstain with 0.1% methylene blue 30-60 s; rinse, air dry (no blotting)", "marks": 1.5}, {"point": "(ii) Oil immersion (100x objective, 1000x); scan systematically along the length of the smear; examine at least 100 fields (about one length) before reporting negative; count AFB", "marks": 3}, {"point": "(ii) AFB: red, slender, slightly curved rods, single, pairs or clumps, on a blue background of pus cells/ debris; check quality of smear and stain; record results in register; quality assurance (rechecking)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2018-case2', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
A 25-year-old man visited Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) with the following complaints:
- coughing that lasted about 2 weeks;
- coughing up blood;
- chest pain, or pain with breathing or coughing;
- unintentional weight loss and loss of appetite;
- fatigue, fever and night sweats with chills.
The doctor suspected pulmonary tuberculosis and advised the patient to give sputum for examination. The patient is received at your laboratory unit. Describe the laboratory diagnosis of pulmonary tuberculosis.

5. Describe:
(i) the interpretation (grading) of the results;
(ii) other methods for confirmation of TB and MDR-TB. (10 marks)', '(i) Interpretation - WHO/ IUATLD grading of ZN smears examined at 1000x:
- No AFB in at least 100 fields: negative (no AFB seen).
- 1-9 AFB in 100 fields: scanty - report the exact number (e.g. "scanty 4").
- 10-99 AFB in 100 fields: positive 1+.
- 1-10 AFB per field (in at least 50 fields): positive 2+.
- More than 10 AFB per field (in at least 20 fields): positive 3+.
A patient with at least one positive smear is a bacteriologically confirmed pulmonary TB case (per the national TB programme guideline) and is started on treatment. A negative smear does not exclude TB, because microscopy needs many bacilli: smear-negative patients with symptoms are tested with Xpert MTB/RIF or culture and assessed clinically/ by chest X-ray. The grade gives an idea of infectiousness, and smears are repeated during treatment (end of the intensive phase and end of treatment) to monitor response.
(ii) Other methods for confirmation of TB and MDR-TB:
TB confirmation: Xpert MTB/RIF or Xpert Ultra (and Truenat) - nucleic-acid amplification detecting M. tuberculosis complex DNA; TB-LAMP; culture on Löwenstein-Jensen (solid) or MGIT (liquid) medium with identification of the isolate (e.g. MPT64 antigen test, biochemical tests) - the gold standard; histopathology of tissue; LF-LAM urine test in advanced HIV.
MDR-TB (resistance to at least isoniazid and rifampicin) and other drug resistance: Xpert MTB/RIF/ Ultra detects rifampicin resistance (rpoB mutations) - a marker of MDR-TB; Xpert MTB/XDR (isoniazid, fluoroquinolones, ethionamide, amikacin); first-line line probe assay (GenoType MTBDRplus: rpoB, katG and inhA mutations - rifampicin and isoniazid) and second-line LPA (MTBDRsl: fluoroquinolones and second-line injectables); phenotypic drug susceptibility testing on cultures (MGIT 960 or LJ proportion method), which also confirms XDR-TB; targeted or whole-genome sequencing in reference laboratories.', null, '[{"point": "(i) WHO/ IUATLD grading (ZN, 1000x): no AFB in 100 fields = negative; 1-9 AFB in 100 fields = scanty (record the number); 10-99 AFB in 100 fields = 1+; 1-10 AFB per field (at least 50 fields) = 2+; more than 10 AFB per field (at least 20 fields) = 3+", "marks": 3}, {"point": "(i) Positive patient: at least one positive smear (per national guideline); a negative smear does not rule out TB - send for Xpert/ culture; follow-up smears at end of intensive phase and treatment", "marks": 2}, {"point": "(ii) TB confirmation: Xpert MTB/RIF (Ultra)/ Truenat, culture on LJ or MGIT with identification (MPT64 antigen test), LAMP, histopathology", "marks": 2}, {"point": "(ii) MDR-TB (resistance to at least isoniazid and rifampicin): Xpert MTB/RIF (rpoB, rifampicin), Xpert MTB/XDR, first-line LPA (MTBDRplus - rpoB, katG, inhA) and second-line LPA (MTBDRsl), phenotypic DST on culture (MGIT/ LJ), sequencing", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2018-case2', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Jendrassik-Grof method for serum bilirubin, caffeine-benzoate is added to', null, 'Caffeine-benzoate acts as an accelerator: it releases unconjugated bilirubin from albumin so that it reacts with the diazo reagent, giving total bilirubin; without it only direct (conjugated) bilirubin reacts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'remove interference from haemoglobin', false, 1), ('B', 'precipitate the serum proteins', false, 2), ('C', 'stop the diazo reaction', false, 3), ('D', 'accelerate the coupling of unconjugated bilirubin with diazotised sulphanilic acid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To reconstitute a lyophilised control serum with exactly 5.0 mL of diluent, the most suitable device is', null, 'A class A volumetric (transfer) pipette delivers one fixed volume with the highest accuracy, which is needed for reconstituting control and calibrator material.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a 5 mL class A volumetric pipette', true, 1), ('B', 'a 10 mL beaker', false, 2), ('C', 'a 10 mL measuring cylinder', false, 3), ('D', 'a Pasteur pipette', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, anaemia in a non-pregnant adult woman is a haemoglobin concentration below', null, 'WHO cut-offs: non-pregnant women (15 years and over) < 12 g/dL; pregnant women < 11 g/dL; men < 13 g/dL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 g/dL', false, 1), ('B', '13 g/dL', false, 2), ('C', '11 g/dL', false, 3), ('D', '12 g/dL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The haematocrit (packed cell volume) is the', null, 'PCV/ haematocrit = volume of packed red cells as a percentage of whole blood (about 40-50% in men); MCV is the mean cell volume and MCH the mean cell haemoglobin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'percentage of the blood volume occupied by red cells', true, 1), ('B', 'average volume of one red cell', false, 2), ('C', 'haemoglobin content of one red cell', false, 3), ('D', 'number of red cells per microlitre of blood', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Reticulocytes are counted after staining blood with', null, 'Supravital stains (new methylene blue or brilliant cresyl blue) precipitate the residual ribosomal RNA of reticulocytes as a blue reticulum; the cells must be stained while still living.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leishman stain', false, 1), ('B', 'Gram stain', false, 2), ('C', 'new methylene blue (a supravital stain)', true, 3), ('D', 'Ziehl-Neelsen stain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Class I biological safety cabinet protects', null, 'Room air flows in through the front opening and is HEPA-filtered before exhaust, so the operator and environment are protected, but unfiltered room air passes over the work (no product protection); Class II cabinets protect all three.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the worker, the environment and the product', false, 1), ('B', 'the product only', false, 2), ('C', 'neither the worker nor the product', false, 3), ('D', 'the worker and the environment, but not the product (specimen)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ABO blood group system was discovered in 1900-1901 by', null, 'Karl Landsteiner described the A, B and O groups in 1900-1901 (Nobel Prize 1930), which made safe transfusion possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Robert Koch', false, 1), ('B', 'Louis Pasteur', false, 2), ('C', 'Karl Landsteiner', true, 3), ('D', 'Alexander Fleming', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'WHO recommends that all donated blood be screened for HIV, hepatitis B, hepatitis C and syphilis. Which of the following is NOT one of these mandatory screening tests?', null, 'The WHO minimum is screening for HIV, HBV, HCV and syphilis; CMV, malaria, HTLV and others are screened only for selected patients or where the infection is common.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cytomegalovirus', true, 1), ('B', 'Hepatitis B (HBsAg)', false, 2), ('C', 'HIV-1/2', false, 3), ('D', 'Hepatitis C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

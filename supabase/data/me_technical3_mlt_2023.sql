-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the clinical laboratory internal quality control system, the deviation of the laboratory results from IQC reference value is termed as', null, 'Systematic deviation from the target value is bias.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Precision', false, 1), ('B', 'Target range', false, 2), ('C', 'Accuracy', false, 3), ('D', 'Bias', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most correct cause of systemic errors from the following is', null, 'A change of reagent or control lot causes systematic shift.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'change in laboratory personnel.', false, 1), ('B', 'inappropriate pipetting.', false, 2), ('C', 'change in reagent and control lot.', true, 3), ('D', 'expiring of reagents.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most appropriate characteristic of lyophilized serum used as quality control material?', null, 'Lyophilised material is stable longer at 2-8 °C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is stable for longer period at 2-8oC', true, 1), ('B', 'It is in liquid form which is ready made to be used.', false, 2), ('C', 'It can be stored at room temperature.', false, 3), ('D', 'Doesn’t affect by the light', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Setting the equipment to generate laboratory results in reportable range is termed as', null, 'Calibration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Analysis', false, 1), ('B', 'Calibration', true, 2), ('C', 'Measurement', false, 3), ('D', 'Validation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The CORRECT statement of the Lambert-Beer’s Law is', null, 'A = εbc: absorbance is directly proportional to path length (and concentration).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Absorbance is directly proportional to the thickness of the cuvette.', true, 1), ('B', 'Absorbance is indirectly proportional to the concentration of the solution in the cuvette.', false, 2), ('C', 'Absorbance is indirectly proportional to the temperature of the solution.', false, 3), ('D', 'Absorbance is indirectly proportional to the intensity of the monochromatic light striking the cuvette with solution.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum magnification of electron microscope is', null, 'Electron microscopes magnify up to about 10⁶-10⁷ times.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400x', false, 1), ('B', '1500x', false, 2), ('C', '10⁷ x', true, 3), ('D', '100x', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Breath analyzer is used to detect', null, 'Urea breath test for H. pylori.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H. pylori', true, 1), ('B', 'Shigella', false, 2), ('C', 'E. coli', false, 3), ('D', 'Entamoeba species', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following tests indicate liver condition EXCEPT', null, 'HbA1c is a diabetes marker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ALT', false, 1), ('B', 'ALP', false, 2), ('C', 'HbA1c', true, 3), ('D', 'Bilirubin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sexual life cycle of the malaria parasites occurs in', null, 'The sexual cycle (sporogony) occurs in the female Anopheles mosquito.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'human host.', false, 1), ('B', 'In all of the above', false, 2), ('C', 'in the environment.', false, 3), ('D', 'female anopheles mosquito.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scientific name for whip worm is', null, 'Trichuris trichiura.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ancylostoma duodenale', false, 1), ('B', 'Trichuris trichiura', true, 2), ('C', 'Ascaris lumbricoides', false, 3), ('D', 'Wuchereria bancrofti', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Beef tapeworm infection is caused by', null, 'Taenia saginata.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ancylostoma duodenale', false, 1), ('B', 'Taenia solium', false, 2), ('C', 'Ascaris lumbricoides', false, 3), ('D', 'Taenia saginata', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The name of the parasite that causes kala-azar is', null, 'Leishmania donovani.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leishmania donovani', true, 1), ('B', 'Plasmodium vivax', false, 2), ('C', 'Trichomonas vaginalis', false, 3), ('D', 'Leptospira', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following vector transmits Dengue?', null, 'Aedes aegypti.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ochlerotatus triseriatus', false, 1), ('B', 'Cules spp', false, 2), ('C', 'Anopheles gambiae', false, 3), ('D', 'Aedes aegypti', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is considered a major incompatibility?', null, 'Group A red cells to a group B patient (anti-A) is a major incompatibility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transfuse PRBCs group A to group B patients', true, 1), ('B', 'Transfuse PRBCs group O to group B patients', false, 2), ('C', 'Transfuse PRBCs group A to group AB patients', false, 3), ('D', 'Transfuse PRBCs group B to group AB patients', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Molarity of the solution is defined as', null, 'Moles of solute per litre of solution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'number of grams of substance per liter of solution.', false, 1), ('B', 'the number of moles of a substance per liter of solution.', true, 2), ('C', 'number of grams of solute per kilogram of solvent.', false, 3), ('D', 'the number of moles of solute per kilogram of solvent.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of EDTA in the blood collection is', null, 'EDTA chelates calcium and prevents clotting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to prevent chemical reaction.', false, 1), ('B', 'to prevent bacterial action.', false, 2), ('C', 'to preserve glucose.', false, 3), ('D', 'to prevent clotting of blood in the vial.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What percent of formalin is used for preservation of tissue samples?', null, '10% formalin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20%', false, 1), ('B', '10%', true, 2), ('C', '15%', false, 3), ('D', '5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mounting fluid for skin scraping for fungal identification is', null, '10% KOH clears keratin to show fungal elements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.85% saline', false, 1), ('B', 'Lactophenol cotton blue', false, 2), ('C', '10% KOH solution', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an acid-fast bacterium?', null, 'Mycobacterium tuberculosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mycobacterium tuberculosis', true, 1), ('B', 'Corynebacterium diphtheriae', false, 2), ('C', 'Pseudomonas aeruginosa', false, 3), ('D', 'Escherichia coli', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following virus causes flu in Human being?', null, 'H5N1, H1N1 and influenza B all cause flu.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H5N1', false, 1), ('B', 'Influenza virus type B', false, 2), ('C', 'All of the above', true, 3), ('D', 'H1N1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal reference range of Hemoglobin in adult women is', null, 'About 12-16 g/dL in adult women.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10-11 g%', false, 1), ('B', '12-16 g%', true, 2), ('C', '15-17 g%', false, 3), ('D', '9-11 g%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are given 10ml stock solution of 20mg/mL. What would be the concentration of the solution if it is diluted to a final volume of 500 mL?', null, 'C1V1 = C2V2: 20 × 10/500 = 0.4 mg/mL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.0 mg/mL', false, 1), ('B', '2.5 mg/mL', false, 2), ('C', '25mg/mL', false, 3), ('D', '0.4 mg/mL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How would you safely prepare 500 ML of 1.00 M H2SO4 solution from a 12.4 M H2SO4 stock solution?', null, 'Always add acid to water: 40.3 mL acid into about 459.7 mL water (then adjust to 500 mL).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Add 459.7 mL of water to 40.3 mL of 12.4 M H2SO4.', false, 1), ('B', 'Add 40.3 mL of 12.4 M H2SO4 to 459.7 mL of water.', true, 2), ('C', 'Add 12.4 mL of 12.4 M H2SO4 to 500. mL of water.', false, 3), ('D', 'Add 40.3 mL of 12.4 M H2SO4 to 500. mL of water.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1000 micro-liter (uL) is equal to:', null, '1000 µL = 1 mL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 ml', true, 1), ('B', '10 ml', false, 2), ('C', '0.1 ml', false, 3), ('D', '1000 ml', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name and describe the principle, procedures and interpretation of the staining technique for AFB bacilli. (5 marks)', 'Ziehl-Neelsen (hot) staining. Principle: mycobacteria have a waxy, mycolic acid-rich cell wall; with heat, the primary stain carbol fuchsin penetrates and is retained even after strong decolourisation with acid (acid-fast), while other bacteria and cells lose it and take the counterstain. Procedure: make a thin smear of sputum, air dry and heat fix; flood with 1% carbol fuchsin and heat gently until steaming for about 5 minutes (do not boil); wash with water; decolourise with 20-25% sulphuric acid or 3% acid-alcohol until no more red colour runs; wash; counterstain with methylene blue for about 1 minute; wash, dry and examine under oil immersion (100x). Interpretation: acid-fast bacilli appear as red, slender, slightly curved rods on a blue background; report as negative or graded by number per field (scanty, 1+, 2+, 3+) according to WHO/ IUATLD guidelines.', null, '[{"point": "Name: Ziehl-Neelsen (hot) staining (also auramine fluorescent)", "marks": 1}, {"point": "Principle: mycolic acid-rich cell wall retains carbol fuchsin (helped by heat) and resists decolourisation with acid-alcohol - acid fast", "marks": 1.5}, {"point": "Procedure: smear, air dry, heat fix; flood carbol fuchsin and heat to steaming 5 min; wash; decolourise 20-25% sulphuric acid/ acid alcohol; wash; counterstain methylene blue 1 min; wash, dry, oil immersion", "marks": 1.5}, {"point": "Interpretation: red rods on blue background = AFB positive; grading (scanty, 1+, 2+, 3+) per IUATLD/ WHO", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List down the material requirements and procedures for blood specimen collection for biochemistry and hematology tests. Explain the precautions to be taken during blood collection and specimen processing to produce reliable results. (5 marks)', 'Materials: request form, gloves, tourniquet, 70% alcohol swabs, needles with vacutainer holder or syringe, correct tubes - plain/ gel (red/ yellow) for biochemistry, EDTA (purple) for haematology, fluoride (grey) for glucose, citrate (blue) for coagulation - labels, cotton and plaster, sharps container. Procedure: verify the request and identify the patient (two identifiers), explain and get consent, check fasting status; position the arm, apply the tourniquet, select a vein (median cubital), clean and let dry; perform venepuncture; fill tubes in the correct order of draw; release the tourniquet within one minute; invert tubes gently to mix with additives; withdraw needle and apply pressure; dispose of sharps; label tubes at the bedside. Precautions: correct identification and labelling; tourniquet for less than one minute (avoid haemoconcentration); avoid haemolysis (suitable needle size, no forceful expulsion or shaking); correct tube, fill volume and mixing; avoid drawing from an arm with an IV drip; transport promptly; centrifuge and separate serum within the recommended time; store at the correct temperature; follow biosafety.', null, '[{"point": "Materials: request form, gloves, tourniquet, alcohol swab, needles/ vacutainer holder or syringe, tubes (plain/ gel - biochemistry; EDTA - haematology; fluoride - glucose; citrate - coagulation), labels, cotton/ plaster, sharps box", "marks": 1.5}, {"point": "Procedure: identify patient, explain, position, apply tourniquet, select vein (median cubital), clean and dry, venepuncture, order of draw, release tourniquet, fill and mix tubes gently, apply pressure, label at bedside", "marks": 1.5}, {"point": "Precautions: correct ID/ labelling, fasting where needed, tourniquet <1 min, avoid haemolysis (gentle, right gauge), correct tube and fill volume/ mixing, order of draw, avoid IV arm, timely transport, centrifuge and separate promptly, storage temperature, biosafety", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name the important parts of Automated Chemistry analyzer shown in the diagram and explain the functions of each part. Write down at least 5 advantages of automation in the clinical laboratory. (5 marks)', 'Parts (numbered in the figure; names vary by model): sample probe/ arm - aspirates and dispenses sample; reagent probe/ arm - dispenses reagents; reagent tray/ compartment (refrigerated) - holds reagent bottles; sample tray - holds patient samples, calibrators and controls; reaction tray/ cuvette rotor - where sample and reagent react at controlled temperature; stirrer/ mixer - mixes the reaction; wash station and wash solution/ water bottles - clean probes and cuvettes; photometer with lamp - measures absorbance; cover/ lid - protects the mechanism; control panel/ power buttons - operation; computer/ software - programming and results. Advantages of automation: high speed and throughput, better precision and reproducibility, small sample and reagent volumes, fewer manual errors, walk-away time for staff, standardised procedures, direct data transfer to the laboratory information system, improved safety and lower cost per test at high volumes.', null, '[{"point": "Parts named with functions (from the figure): sample probe/ arm, reagent probe/ arm, reagent tray/ bottles (cooled), sample tray, reaction tray/ cuvette rotor, stirrer/ mixer, wash station, photometer/ light source, cover/ lid, wash solution bottle, power/ control buttons", "marks": 3}, {"point": "Advantages (any five): speed/ throughput, precision and accuracy, less reagent/ sample volume, reduced human error, walk-away time, standardisation, data management/ LIS link, safety, cost-effectiveness for large volumes", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The analyser''s numbered parts are model-specific: an expert should check the part names against the figure."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2023-analyser.png')
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Match the test parameters in Column A to their correct options in Column B (write the number and corresponding letter). Column A: A. Male sex hormones; B. Uracil; C. T4; D. Albumin; E. Lipid panel; F. Alpha feto protein (AFP); G. CRP; H. PO2; I. ALT; J. GFR. Column B: i. Water soluble proteins; ii. Triglyceride; iii. Ribonucleic acid; iv. Testosterone; v. Tetra iodothyronine; vi. Deoxyribonucleic acid; vii. Estrogen; viii. Tumor marker; ix. Marker of infections; x. Blood gas; xi. Liver enzyme; xii. Kidney function test; xiii. Diabetic profile test; xiv. Cardiac marker; xv. Hormone. (5 marks)', 'A - iv (testosterone); B - iii (ribonucleic acid); C - v (tetra-iodothyronine); D - i (water-soluble protein); E - ii (triglyceride); F - viii (tumour marker); G - ix (marker of infection/ inflammation - CRP); H - x (blood gas); I - xi (liver enzyme); J - xii (kidney function test).', null, '[{"point": "A-iv, B-iii, C-v, D-i, E-ii (0.5 each)", "marks": 2.5}, {"point": "F-viii, G-ix, H-x, I-xi, J-xii (0.5 each)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor''s physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%.

1. List down all the abnormal tests results seen in biochemistry, urine microscopy and hematology. (10 marks)', 'Biochemistry: random blood sugar 250 mg/dL (high); AST 50 IU/L and ALT 60 IU/L (mildly raised); total bilirubin 2.1 mg/dL (raised); creatinine 1.2 mg/dL (at or slightly above the upper limit for women); urea 14 mg/dL is normal. Urine: glucose 2+ (glycosuria), albumin 3+ (heavy proteinuria), numerous pus cells (pyuria), RBCs 5/hpf (microscopic haematuria), nitrite positive (bacteriuria), casts 3-5/hpf, crystals 5/hpf. Haematology: haemoglobin 7.5 g/dL (moderate-severe anaemia), neutrophils 85% (neutrophilia) with relative lymphopenia, total WBC 10 x 10³/µL at the upper limit; the RBC count of 6 x 10⁶/µL does not fit an Hb of 7.5 (suggests microcytosis or a reporting error and should be rechecked).', null, '[{"point": "Biochemistry: RBS 250 (high), AST 50 and ALT 60 (mildly high), total bilirubin 2.1 (high), creatinine 1.2 (upper limit/ slightly high for a woman); urea normal", "marks": 3}, {"point": "Urine: glucose 2+, albumin/ protein 3+, numerous WBCs (pyuria), RBCs 5/hpf (haematuria), nitrite positive, casts 3-5/hpf, crystals", "marks": 4}, {"point": "Haematology: Hb 7.5 g/dL (low - anaemia), neutrophilia 85%, WBC upper normal/ borderline; RBC count 6 x 10⁶ inconsistent with low Hb (microcytosis or error - recheck)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor''s physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%.

2. State the reason and clinical significance of abnormal results given above. (10 marks)', 'Raised blood glucose with glycosuria shows poorly controlled diabetes - glucose exceeds the renal threshold (about 180 mg/dL), and infection worsens control. Heavy proteinuria (3+) with borderline creatinine and raised diastolic BP suggests diabetic nephropathy, possibly aggravated by infection. Pyuria, positive nitrite (Gram-negative bacteria such as E. coli reduce nitrate to nitrite), microscopic haematuria and casts (WBC casts suggest upper tract involvement) indicate urinary tract infection, probably pyelonephritis given fever and headache. Neutrophilia reflects acute bacterial infection. Mildly raised AST, ALT and bilirubin suggest liver involvement - from sepsis, fatty liver in diabetes, drugs or haemolysis - needing further tests. Anaemia may be due to chronic kidney disease (reduced erythropoietin), chronic disease/ infection, or iron/ nutritional deficiency, and explains weakness.', null, '[{"point": "High glucose and glycosuria: poorly controlled diabetes (renal threshold exceeded), worsened by infection", "marks": 2}, {"point": "Proteinuria 3+: diabetic nephropathy and/ or infection; creatinine/ BP rise - kidney involvement", "marks": 2}, {"point": "Pyuria, nitrite positive, haematuria, casts (WBC casts - pyelonephritis): urinary tract infection by nitrate-reducing Gram-negative bacteria (E. coli)", "marks": 2}, {"point": "Neutrophilia: acute bacterial infection", "marks": 1}, {"point": "Raised AST/ ALT/ bilirubin: liver involvement - sepsis, haemolysis, fatty liver/ drugs - needs further tests", "marks": 1.5}, {"point": "Anaemia: chronic kidney disease (low erythropoietin), chronic disease, nutritional deficiency - needs work-up", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor''s physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%.

3. What is the diagnosis for her fresh symptoms beside the diabetes what is the cause of her new diseases? (10 marks)', 'Diagnosis: acute urinary tract infection, most likely acute pyelonephritis (dysuria, frequency, lower abdominal pain, fever, pyuria, nitrite, casts) in a woman with poorly controlled diabetes and diabetic nephropathy, with anaemia. Cause: bacteria ascending from the urethra and bladder to the kidney - most commonly Escherichia coli (also Klebsiella, Proteus, Enterococcus); diabetes predisposes because glucose in the urine supports bacterial growth, immunity is impaired and bladder emptying may be incomplete (autonomic neuropathy); women have a short urethra. Confirm with a mid-stream urine culture and antibiotic sensitivity and blood culture if febrile.', null, '[{"point": "Diagnosis: urinary tract infection - likely acute pyelonephritis (upper UTI) on diabetic nephropathy, with anaemia", "marks": 4}, {"point": "Cause: bacterial infection (E. coli most common; Klebsiella, Proteus) ascending from bladder; predisposed by hyperglycaemia/ glycosuria, impaired immunity, female sex, neurogenic bladder; confirm with urine culture and sensitivity", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor''s physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%.

4. Does the patient need blood transfusion? If so, what is the next step for further investigation? (10 marks)', 'At Hb 7.5 g/dL with stable vital signs and no heart failure or bleeding, transfusion is not essential - current restrictive practice transfuses mostly below 7 g/dL or if symptomatic (chest pain, breathlessness, haemodynamic instability). The priority is to find and treat the cause. Next investigations: repeat CBC with red cell indices (MCV, MCH, MCHC) and peripheral blood smear, reticulocyte count, iron studies (serum iron, ferritin, TIBC), vitamin B12 and folate, renal function and eGFR (anaemia of CKD), haemolysis screen (LDH, indirect bilirubin, haptoglobin) given raised bilirubin, and stool for occult blood. If transfusion becomes necessary: blood grouping, antibody screening and cross-match, then transfuse packed red cells slowly with monitoring.', null, '[{"point": "Hb 7.5 g/dL, haemodynamically stable, no heart failure: transfusion not routinely needed (restrictive threshold ~7 g/dL) unless symptomatic/ bleeding; treat cause", "marks": 4}, {"point": "Investigations: peripheral smear and red cell indices (MCV, MCH), reticulocyte count, iron studies (ferritin), B12/ folate, renal function/ eGFR, haemolysis tests (LDH, indirect bilirubin), stool occult blood; if transfusion - blood group, antibody screen and cross-match", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
55-year-old woman with type 1 diabetes first diagnosed at Jigme Dorji Wangchuck National Referral Hospital (JDWNRH) visits one of the district hospitals. She presents now with the following fresh symptoms with which she suffered since 10 days ago: frequent urge for urination; burning sensation during urination; lower abdominal pain; frequent headache and fever; weakness and loss of appetite.
Doctor''s physical examination reveals anemia with blood pressure of 136/95 mmHg, and a regular pulse of 80 beats/min. There was no retinopathy, thyromegaly, hepatomegaly or splenomegaly. There is no clinical evidence of congestive heart failure or peripheral vascular diseases. Laboratory results:
Biochemistry: RBS 250 mg/dl; urea 14 mg/dl; creatinine 1.2 mg/dl; AST 50 IU/L; ALT 60 IU/L; total bilirubin 2.1 mg/dl.
Urine analysis: urine sugar 2+; albumin 3+; WBCs numerous; RBCs 5/hpf; nitrite test positive; casts 3-5/hpf; crystals 5/hpf.
Blood routine: WBC 10 x 10³/µL; RBC 6 x 10⁶/µL; Hb 7.5 (printed mg/dl); neutrophils 85%; lymphocytes 12%; eosinophils 3%.

5. What are your advices to recover from her recent infection and Diabetes? (10 marks)', 'Infection: take the full course of antibiotics chosen according to culture results; drink plenty of fluids; empty the bladder frequently and completely and do not hold urine; maintain perineal hygiene (wipe front to back) and wear clean cotton underwear; come back if fever, flank pain or vomiting persist; repeat urine examination after treatment. Diabetes: take insulin regularly with home glucose monitoring and correct injection technique; follow a diabetic diet (regular meals, less sugar and refined rice, more vegetables and fibre); regular physical activity once recovered; check HbA1c every 3 months, kidney function and urine albumin, eyes and feet regularly; control blood pressure (ACE inhibitor if prescribed for proteinuria); avoid NSAIDs and other drugs harmful to the kidney. Anaemia: iron-rich foods and supplements as prescribed, and follow-up of the anaemia work-up.', null, '[{"point": "Infection: complete prescribed antibiotics (per culture), plenty of fluids, frequent and complete voiding, perineal hygiene (front to back), avoid holding urine, follow-up urine test", "marks": 4}, {"point": "Diabetes: adherence to insulin and glucose monitoring, diet, exercise, foot care, regular checks (HbA1c, kidney, eyes), BP control", "marks": 4}, {"point": "Anaemia/ kidney: iron-rich diet/ supplements as prescribed, avoid nephrotoxic drugs, follow-up", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case1', 5, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
One of the district laboratory in-charges established his Internal Quality Control for glucose Level 1 using the control results for 15 consecutive days. Daily IQC results are plotted on an LJ chart and Westgard''s multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 79, 87, 88, 87, 87, 87, 90, 87, 83, 80, 83, 86, 78, 81, 78.

1. Complete the table (Xi, Xi - X̄, (Xi - X̄)²) and calculate: a) Mean b) Standard Deviation (SD) c) Coefficient of variation (CV) d) Mean ± 3SD. (20 marks)', 'Sum of results = 1261; mean X̄ = 1261/15 = 84.07 mg/dL. Deviations (X - X̄) for days 1-15: -5.07, 2.93, 3.93, 2.93, 2.93, 2.93, 5.93, 2.93, -1.07, -4.07, -1.07, 1.93, -6.07, -3.07, -6.07; squared: 25.67, 8.60, 15.47, 8.60, 8.60, 8.60, 35.20, 8.60, 1.14, 16.54, 1.14, 3.74, 36.80, 9.40, 36.80; Σ(X - X̄)² = 224.93. SD = √(224.93/(15 - 1)) = √16.07 = 4.01 mg/dL. CV = 4.01/84.07 × 100 = 4.77%. Mean ± 3SD = 84.07 ± 12.02, i.e. 72.04 to 96.09 mg/dL (± 2SD = 76.05 to 92.08; ± 1SD = 80.06 to 88.08).', null, '[{"point": "Mean = ΣX/n = 1261/15 = 84.07 mg/dL", "marks": 4}, {"point": "Deviations and squared deviations tabulated; Σ(X - X̄)² = 224.93", "marks": 6}, {"point": "SD = √[Σ(X - X̄)²/(n - 1)] = √(224.93/14) = √16.07 = 4.01 mg/dL", "marks": 4}, {"point": "CV = SD/mean × 100 = 4.01/84.07 × 100 = 4.77%", "marks": 3}, {"point": "Mean ± 3SD = 84.07 ± 12.02 = 72.04 to 96.09 mg/dL", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
One of the district laboratory in-charges established his Internal Quality Control for glucose Level 1 using the control results for 15 consecutive days. Daily IQC results are plotted on an LJ chart and Westgard''s multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 79, 87, 88, 87, 87, 87, 90, 87, 83, 80, 83, 86, 78, 81, 78.

2. Define the following terms and terminologies of Laboratory QC system: a) Standard deviation (SD) b) Variance (V) c) Coefficient of variation (CV) d) Reference Range e) Internal Quality Control (IQC). (20 marks)', 'a) Standard deviation: a measure of how widely individual results are scattered around the mean; in QC it reflects random error (imprecision); SD = √variance. b) Variance: the average of the squared deviations of results from the mean, Σ(x - x̄)²/(n - 1); it is the square of the SD. c) Coefficient of variation: the SD expressed as a percentage of the mean (CV = SD/mean × 100); it shows relative imprecision and allows comparison between levels or methods. d) Reference range: the range of values (usually the central 95%, about mean ± 2SD) found for a test in a defined healthy reference population, used to interpret patient results. e) Internal quality control: the set of procedures carried out within the laboratory, using control materials of known concentration analysed with patient samples in every run and plotted on Levey-Jennings charts with Westgard rules, to detect errors and decide whether patient results can be released.', null, '[{"point": "a) SD: measure of dispersion/ spread of values around the mean (random error, imprecision), √variance", "marks": 4}, {"point": "b) Variance: mean of squared deviations from the mean (Σ(x - x̄)²/(n - 1)), SD²", "marks": 4}, {"point": "c) CV: SD expressed as % of mean (SD/mean × 100) - relative imprecision, compare methods/ levels", "marks": 4}, {"point": "d) Reference range: interval of values (usually central 95%, mean ± 2SD) found in a healthy reference population for a test", "marks": 4}, {"point": "e) IQC: daily procedures within the lab using control materials of known value run with patient samples to monitor precision/ accuracy and decide whether to accept or reject runs", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
One of the district laboratory in-charges established his Internal Quality Control for glucose Level 1 using the control results for 15 consecutive days. Daily IQC results are plotted on an LJ chart and Westgard''s multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 79, 87, 88, 87, 87, 87, 90, 87, 83, 80, 83, 86, 78, 81, 78.

3. In the control chart shown, what are the control rule violations seen in the graph? For each rule violation, state the possible causes and suggest some corrective actions to be taken for each violation. (10 marks)', 'Violations: (1) Day 11 - the result falls at/ beyond the -3SD limit: a 1-3s violation, usually random error (or a large error) - causes: pipetting or sampling error, air bubble, clot, wrong or mishandled control, instrument malfunction; action: reject the run, do not report patient results, check and repeat with a fresh control, check the instrument, then re-run patients. (2) Days 19-24 - a steady upward trend with consecutive results above +1SD (4-1s), two consecutive results beyond +2SD (2-2s) and finally reaching +3SD (1-3s): systematic error (shift/ trend) - causes: deteriorating reagent or a new reagent lot, calibration drift, ageing photometer lamp, temperature problems, evaporation or deterioration of the control material; actions: stop reporting, investigate - recalibrate, replace reagent/ control with new lot, perform maintenance (lamp, cuvettes, probes), verify with fresh controls, repeat affected patient samples, and document corrective action.', null, '[{"point": "Day 11 at/ beyond -3SD: 1-3s - random (or large systematic) error; causes - pipetting/ sample error, bubble, wrong control, instrument fault; action - reject run, recheck control/ fresh vial, inspect instrument, repeat", "marks": 4}, {"point": "Days 20-24 rising trend: values above +1SD (4-1s), consecutive above +2SD (2-2s), reaching +3SD (1-3s), trend across mean (10x/ 7T) - systematic error; causes - reagent deterioration/ new lot, calibration drift, lamp ageing, temperature, deteriorating control; action - stop reporting, recalibrate, new reagent/ control, maintenance, repeat patient samples", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2023-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2023-lj-chart.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The standard deviation of a set of IQC results is calculated as', null, 'SD = √variance = √[Σ(x - x̄)²/(n - 1)].', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the median minus the mean', false, 1), ('B', 'the square root of the variance', true, 2), ('C', 'the range divided by 2', false, 3), ('D', 'the mean divided by the variance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Unconjugated bilirubin is conjugated with glucuronic acid mainly in the', null, 'Hepatocytes conjugate bilirubin (UDP-glucuronyl transferase) so it can be excreted in bile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'bone marrow', false, 1), ('B', 'spleen', false, 2), ('C', 'kidney', false, 3), ('D', 'liver', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For glucose estimation, a blood sample that cannot be tested quickly should be collected in a tube containing', null, 'Fluoride inhibits glycolysis, preventing a falsely low glucose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'heparin and left unseparated', false, 1), ('B', 'plain tube left at room temperature overnight', false, 2), ('C', 'sodium fluoride (fluoride oxalate)', true, 3), ('D', 'EDTA only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Ziehl-Neelsen staining, acid-fast bacilli appear', null, 'Carbol fuchsin is retained after acid-alcohol decolourisation; methylene blue counterstains the background.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'green on a black background', false, 1), ('B', 'colourless', false, 2), ('C', 'red/ pink on a blue background', true, 3), ('D', 'blue on a red background', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Internal quality control material should be run', null, 'IQC is run with every run to verify the system before reporting patient results.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'only when a problem is suspected', false, 1), ('B', 'with each analytical run/ batch of patient samples (at least daily)', true, 2), ('C', 'once a year', false, 3), ('D', 'only by external agencies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an end-point colorimetric method, absorbance is read', null, 'End-point methods read after completion; kinetic methods read at intervals during the reaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'once, after the reaction has gone to completion', true, 1), ('B', 'before adding reagent only', false, 2), ('C', 'repeatedly at fixed intervals during the reaction', false, 3), ('D', 'at random times', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

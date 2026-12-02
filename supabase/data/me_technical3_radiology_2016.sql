-- ME Paper III (Technical, Radiology): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'radiology', 'Radiology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'radiology') is null then raise exception 'unknown specialisation radiology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most of the I.V. contrast media contain iodine, which has the atomic number', null, 'Iodine has atomic number 53; its K-edge (33 keV) suits diagnostic X-ray energies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '68', false, 1), ('B', '74', false, 2), ('C', '53', true, 3), ('D', '54', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ideal time to perform an HSG examination is', null, 'HSG is done in the follicular phase after menstruation stops and before ovulation (about day 7-10), to avoid an early pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'above 20 days of LMP', false, 1), ('B', '11-20 days of LMP', false, 2), ('C', 'within 11 days of LMP', true, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The common bile duct is formed by', null, 'The common hepatic duct joins the cystic duct to form the common bile duct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hepatic duct and pancreatic duct', false, 1), ('B', 'Right hepatic duct and left hepatic duct', false, 2), ('C', 'Cystic duct and pancreatic duct', false, 3), ('D', 'Common hepatic duct and cystic duct', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sound wave which has a frequency higher than the upper limit of human hearing is', null, 'Sound above about 20 kHz (the upper limit of hearing) is ultrasound.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ultrasonic', true, 1), ('B', 'Supersonic', false, 2), ('C', 'Megasonic', false, 3), ('D', 'Infrasonic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'X-rays are filtered before reaching the human body by using', null, 'Aluminium is the standard added filter in diagnostic X-ray tubes; it absorbs low-energy photons.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copper absorber', false, 1), ('B', 'Cadmium absorber', false, 2), ('C', 'Carbon absorber', false, 3), ('D', 'Aluminium absorber', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sound waves cannot travel through', null, 'Sound is a mechanical wave and needs a medium; it cannot travel through a vacuum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lead', false, 1), ('B', 'Vacuum', true, 2), ('C', 'Bone', false, 3), ('D', 'Air', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At 1.5 T the precessional frequency of hydrogen is', null, 'Larmor frequency = 42.58 MHz/T x 1.5 T = about 63.9 MHz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21.28 MHz', false, 1), ('B', '63.86 MHz', true, 2), ('C', '0.5 MHz', false, 3), ('D', '42.57 MHz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Typical pathology as seen on DWI and ADC images is', null, 'Restricted diffusion (e.g. acute infarct) is bright on DWI and dark on the ADC map.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bright on DWI and bright on ADC', false, 1), ('B', 'Dark on DWI and bright on ADC', false, 2), ('C', 'Dark on DWI and dark on ADC', false, 3), ('D', 'Bright on DWI and dark on ADC', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with SE, GRE sequences use', null, 'Gradient echo sequences use a smaller flip angle with a much shorter TR, and usually a short TE, so they are faster than spin echo.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Longer TR and longer TE', false, 1), ('B', 'Shorter TR and shorter TE', true, 2), ('C', 'Longer TR and shorter TE', false, 3), ('D', 'Shorter TR and longer TE', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With a tungsten target, there are no characteristic x-rays in the beam when the kVp is set', null, 'The K-shell binding energy of tungsten is 69.5 keV, so below about 70 kVp no (useful K-) characteristic x-rays are produced.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Above 90 kVp', false, 1), ('B', 'Above 80 kVp', false, 2), ('C', 'Above 70 kVp', false, 3), ('D', 'Below 70 kVp', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The circulatory route that runs from the digestive tract to the liver is called', null, 'The hepatic portal vein carries blood from the digestive tract and spleen to the liver.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hepatic portal circulation', true, 1), ('B', 'Pulmonary circulation', false, 2), ('C', 'Coronary circulation', false, 3), ('D', 'Systemic circulation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which division of the nervous system initiates the response known as fight or flight?', null, 'The sympathetic nervous system produces the fight or flight response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The sympathetic nervous system', true, 1), ('B', 'None of the above', false, 2), ('C', 'The somatic nervous system', false, 3), ('D', 'The parasympathetic nervous system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The size and shape of the electron stream are determined by I. Dimension of the filament tungsten wire coil II. The construction of the focusing cup III. The position of the filament in the focusing cup IV. The melting point of the tungsten target', null, 'The filament size and the focusing cup''s shape and the filament''s position in it shape the electron beam; the target''s melting point does not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I and III', false, 1), ('B', 'I, II and III', true, 2), ('C', 'I and II', false, 3), ('D', 'I, II, III and IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The precessional frequency is often called the Larmor frequency, because it is determined by the', null, 'It is given by the Larmor equation: frequency = gyromagnetic ratio x field strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Linear frequency', false, 1), ('B', 'Higher frequency', false, 2), ('C', 'Lower frequency', false, 3), ('D', 'Larmor equation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Heating a transducer above ____________ will cause depolarization.', null, 'Above the Curie temperature the piezoelectric crystal loses its polarisation (depolarises).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The boiling point', false, 1), ('B', 'Room temperature', false, 2), ('C', 'The Curie temperature', true, 3), ('D', 'The body temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'X-radiation is part of the ____________ spectrum.', null, 'X-rays are part of the electromagnetic spectrum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radiation', false, 1), ('B', 'Electromagnetic', true, 2), ('C', 'Energy', false, 3), ('D', 'Atomic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which X-ray tube component serves as the source of electrons for x-ray production?', null, 'The heated tungsten filament releases electrons by thermionic emission.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stator', false, 1), ('B', 'Target', false, 2), ('C', 'Filament', true, 3), ('D', 'Focusing cup', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What percentage of the kinetic energy is converted to heat when moving electrons strike the anode target?', null, 'About 99% of the electrons'' kinetic energy becomes heat; under 1% becomes x-rays.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1%', false, 1), ('B', '25%', false, 2), ('C', '99%', true, 3), ('D', '59%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Grid ratio is defined as the ratio of the', null, 'Grid ratio = height of the lead strips / distance (interspace) between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Width of the lead strips to the width of the interspace material', false, 1), ('B', 'Height of the lead strips to the distance between them', true, 2), ('C', 'Number of lead strips to their height', false, 3), ('D', 'Width of the lead strips to their height', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cystogram is used to visualize the', null, 'A cystogram shows the urinary bladder (contrast via a catheter).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urinary bladder', true, 1), ('B', 'Ureter', false, 2), ('C', 'Urethra', false, 3), ('D', 'Kidney', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on radiation protection.

a) What is meant by the term ''justification'' in radiation protection? (3 marks)', 'a) Justification is the first principle of radiation protection (with optimisation and dose limitation): no exposure to ionising radiation should be made unless it produces enough benefit to the exposed person, or to society, to outweigh the harm it may cause. For medical exposures it is applied to each examination: there must be a valid request from a referring practitioner with enough clinical information; the result should be expected to change the patient''s diagnosis or management; previous images should be checked to avoid repeats; an alternative without ionising radiation (ultrasound, MRI) should be considered; and special care is taken in pregnancy and in children. The radiologist or radiographer acting as practitioner checks and justifies the request and does not perform an unjustified examination.', null, '[{"point": "Justification: no practice/ exposure unless it produces enough benefit to the person (or society) to offset the radiation harm - benefit must outweigh risk (ICRP principle, with optimisation and dose limits) (1); applied at the level of the individual examination: a valid clinical request by a referring practitioner, the result will change management, check previous imaging, consider non-ionising alternatives (ultrasound, MRI), pregnancy status (1); the practitioner (radiologist/ radiographer) justifies each request; refuse or discuss unjustified requests (1)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-s1', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on radiation protection.

b) Outline the ways in which a radiographer can reduce the dose to staff and other patients on the ward during a mobile chest X-ray. (2 marks)', 'b) During a mobile chest X-ray on the ward: ask staff, visitors and patients who can move to leave the area and keep everyone at least 2 metres from the tube and out of the primary beam (inverse square law); warn everyone clearly before the exposure and stand as far away as the exposure cable allows; wear a lead apron, and give one to any nurse who must support the patient; collimate tightly to the chest and direct the beam away from other beds, using a mobile lead screen if available; choose correct exposure factors (higher kVp, lower mAs) so the image is right first time and no repeat is needed; and wear a personal dosimeter.', null, '[{"point": "Any four (0.5 each): ask staff and visitors to move away - at least 2 m from the tube (inverse square law); lead apron for the radiographer and any staff who must hold/ support the patient; tight collimation to the chest; correct exposure first time (avoid repeats), use the highest practical kVp/ lowest mAs; point the beam away from other patients, use mobile screens; warn people before exposure, use the full length of the exposure cable; draw curtains/ screen beds; personal dosimeter", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-s1', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the lateral skull projection.

a) Write down the part position and centring for a lateral skull projection with the patient supine, using a horizontal beam. (3 marks)', 'a) Part position: the patient lies supine on the trolley without being moved more than necessary (suspected head and neck injury). The head is raised on a radiolucent foam pad so that the occiput is clear of the trolley and included on the image. The head is adjusted so that the median sagittal plane is vertical and parallel to the detector, the interpupillary line is horizontal (perpendicular to the detector), and the infraorbitomeatal line is parallel to the long edge of the detector. The detector, with a grid, is held vertically (in a holder) against the side of the head being examined, extending above the vertex and in front of the face.
Centring: a horizontal central ray at right angles to the detector, centred about 5 cm above the external auditory meatus, midway between the glabella and the external occipital protuberance. Collimate to include the whole skull and apply the side marker.', null, '[{"point": "Patient supine (trauma, not moved), head raised on a radiolucent pad so the occiput is included; median sagittal plane vertical and parallel to the detector, interpupillary line perpendicular to the detector/ vertical, infraorbitomeatal line parallel to the edge of the detector (1.5); detector (with grid) held vertically against the side of the head; horizontal central ray at right angles to the detector, centred to a point about 5 cm above the external auditory meatus/ midway between glabella and external occipital protuberance; collimate to the skull, side marker (1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-s3', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the lateral skull projection.

b) Add a note on the exposure factors. (2 marks)', 'b) Exposure factors: focus-to-detector distance 100 cm; a grid is used to reduce scatter; typically about 65-75 kVp and 16-25 mAs (adjusted for the equipment, the detector and the patient''s size - more with a grid); the shortest possible exposure time and the small focal spot. The horizontal beam is used so that fluid levels show (e.g. blood or CSF in the sphenoid sinus in a base-of-skull fracture).', null, '[{"point": "FFD 100 cm; grid (stationary grid/ grid cassette); about 65-75 kVp and about 16-25 mAs depending on equipment and patient (higher with grid); short exposure time to reduce movement; small focal spot; horizontal beam shows fluid levels (e.g. sphenoid sinus - CSF/ blood in base of skull fracture) (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-s3', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is the purpose of the gel used during an ultrasound scan? Explain, using acoustic impedance, why the image is poor if no gel is used.', 'The gel is an acoustic coupling agent. It fills the tiny air gaps between the transducer face and the skin so that the ultrasound beam can pass into the body and the returning echoes can reach the transducer; it also lets the probe slide smoothly over the skin.
Acoustic impedance (Z) is the product of the density of a medium and the speed of sound in it. When sound meets a boundary between two media, the fraction reflected depends on the difference in their impedances. Air has a very low impedance compared with the transducer and skin/ soft tissue, so at a skin-air or transducer-air boundary almost all the sound (about 99.9%) is reflected and almost none enters the body - the image would be blank or very poor. The gel has an impedance close to that of soft tissue, so very little is reflected at the skin and most of the energy is transmitted into the patient.', null, '[{"point": "Purpose: acoustic coupling agent - removes air between the transducer and the skin so the sound passes into the body (and returning echoes reach the transducer) (1.5)", "marks": 1.5}, {"point": "Explanation: acoustic impedance (Z = density x speed of sound) of air is very low compared with skin/ soft tissue and the transducer; at an interface with a large impedance difference almost all (about 99.9%) of the sound is reflected (2)", "marks": 2}, {"point": "Gel has an impedance close to soft tissue, so little is reflected at the skin and most energy is transmitted; also lets the probe glide smoothly; without gel - no or very poor image (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

1. How would you ensure that the students during attachment in the X-ray department are protected from X-ray radiation? (12 marks)', '1. Induction before attachment: teach the hazards of radiation, the local rules, the meaning of controlled areas, warning lights and signs, and the three basic rules - time, distance and shielding (ALARA).
2. Working rules: students enter the X-ray room during exposures only when needed for learning, and then stand behind the lead protective screen in the control area; they never stand in the primary beam, never hold a patient or a detector during an exposure, and never make exposures unsupervised.
3. Protective equipment: lead aprons (0.25-0.5 mm lead equivalent), thyroid collars and lead glasses for fluoroscopy, theatre and interventional work; during mobile radiography they stand at least 2 metres from the tube, out of the beam.
4. Monitoring: each student wears a personal dosimeter (TLD badge) at the correct position, and dose records are checked; trainees aged 16-18 follow the lower trainee limit (6 mSv a year) and adults the occupational limits; a student who is or may be pregnant declares it and her work is adjusted.
5. Supervision and safe practice: a qualified radiographer supervises them at all times; doors are closed and warning lights on during exposures; good collimation, correct exposure factors and no unnecessary repeats keep scatter low; rooms are properly shielded and equipment is checked (quality assurance); any incident is reported.', null, '[{"point": "Induction/ training before attachment: radiation hazards, local rules, controlled areas, warning lights/ signs, ALARA - time, distance, shielding (2)", "marks": 2}, {"point": "Students never in the room during exposure unless needed; stand behind the lead/ control screen; never in the primary beam; never hold patients or cassettes; do not operate equipment unsupervised (3)", "marks": 3}, {"point": "Lead aprons (0.25-0.5 mm Pb eq.), thyroid shields, lead glasses in fluoroscopy/ theatre/ mobile work; keep 2 m+ from the tube on mobiles (2)", "marks": 2}, {"point": "Personal dosimeters (TLD) issued, worn correctly, dose records reviewed; students are not classified workers - dose limits for trainees (16-18 years: 6 mSv/yr); pregnancy declaration (2)", "marks": 2}, {"point": "Supervision by qualified radiographer at all times; doors closed during exposure; collimation and correct exposures; equipment QA, shielding of rooms; incident reporting (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

2. Answer the following on X-ray interactions with matter.
(i) What are the interactions that take place between X-rays and matter? (3 marks)
(ii) Describe the two interactions that take place most frequently in diagnostic radiology. (7 marks) (10 marks)', '(i) The interactions of X-rays with matter are: coherent (classical, Rayleigh or Thomson) scattering, photoelectric absorption, Compton scattering, pair production and photodisintegration. Pair production (above 1.02 MeV) and photodisintegration (above about 10 MeV) do not occur at diagnostic energies.
(ii) Photoelectric absorption: an incoming photon interacts with a tightly bound inner-shell electron (usually K-shell) and is totally absorbed; the electron is ejected as a photoelectron with the photon''s energy minus the binding energy. An outer electron fills the vacancy and characteristic (secondary) radiation of very low energy is emitted and absorbed locally. The probability is roughly proportional to Z cubed and inversely proportional to the photon energy cubed, so it is high in bone, iodine and barium and at low kVp. It produces the contrast in the image (differential absorption) but adds to patient dose because all the energy is absorbed.
Compton scattering: a photon interacts with a loosely bound outer-shell electron, ejects it (the recoil or Compton electron), and continues in a new direction with less energy. The probability depends on the electron density of the tissue, is almost independent of atomic number and falls slowly as energy increases, so it dominates in soft tissue at higher kVp. The scattered photons reduce image contrast (fog), are controlled with collimation and grids, and are the main source of radiation to staff.', null, '[{"point": "(i) Coherent (classical/ Rayleigh, Thomson) scattering, photoelectric absorption, Compton scattering, pair production, photodisintegration - last two above diagnostic range (>1.02 MeV, >10 MeV) (3)", "marks": 3}, {"point": "(ii) Photoelectric absorption: photon interacts with an inner-shell (K) electron, is completely absorbed, electron ejected (photoelectron), vacancy filled with characteristic (secondary) radiation; probability proportional to Z cubed / E cubed; gives image contrast (bone/ contrast media), increases patient dose; more at low kVp (3.5)", "marks": 3.5}, {"point": "(ii) Compton scattering: photon interacts with an outer-shell (loosely bound) electron, ejects it (recoil electron) and is scattered with reduced energy and changed direction; probability depends on electron density, almost independent of Z, decreases slowly with energy; main source of scatter - fog reduces contrast and is the main source of occupational exposure; dominant at higher kVp (3.5)", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

3. Answer the following on X-ray tube filtration.
(i) What are the advantages and disadvantages of an X-ray tube filter? (3 marks)
(ii) Explain the types of X-ray filtration. (6 marks) (9 marks)', '(i) Advantages: the filter absorbs low-energy (soft) photons that cannot reach the detector and would only add to the patient''s skin dose; it hardens the beam (raises its mean energy and penetrating power), so the patient''s dose is reduced. Disadvantages: it also reduces the quantity (intensity) of the beam, so a higher mAs and more tube loading are needed; and the harder beam slightly reduces subject contrast - too much filtration gives poor contrast.
(ii) Types:
1. Inherent filtration - filtration by the tube itself: the glass (or metal) envelope, the insulating oil and the window of the tube housing, about 0.5-1 mm aluminium equivalent; it increases as the tube ages (tungsten deposits on the glass).
2. Added filtration - sheets of aluminium (usually 1-3 mm) placed in the beam between the tube window and the collimator; the collimator mirror also adds filtration. Compound filters of copper and aluminium are used for higher energies, with the copper facing the tube and the aluminium facing the patient to absorb the characteristic radiation from the copper.
3. Total filtration = inherent + added; it must be at least 2.5 mm aluminium equivalent for tubes working above 70 kVp.
4. Special (compensating) filters - wedge and trough filters that even out the density of body parts of uneven thickness (foot, thoracic spine, chest), the bow-tie filter in CT, and K-edge filters (molybdenum, rhodium) in mammography.', null, '[{"point": "(i) Advantages: removes low-energy photons that only add skin/ patient dose, hardens the beam (higher mean energy, better penetration), reduces skin dose; disadvantages: reduces beam intensity so higher mAs/ tube loading, slight reduction of contrast; too much filtration lowers image contrast (3)", "marks": 3}, {"point": "(ii) Inherent filtration: glass envelope, insulating oil, window of the tube housing - about 0.5-1 mm Al equivalent (1.5)", "marks": 1.5}, {"point": "(ii) Added filtration: aluminium (1-3 mm), sometimes copper + aluminium compound filters (Cu faces the tube, Al the patient to absorb Cu characteristic radiation), collimator mirror counts (1.5)", "marks": 1.5}, {"point": "(ii) Total filtration = inherent + added, at least 2.5 mm Al equivalent above 70 kVp (1.5); special filters: wedge/ trough filters to even out density (feet, thoracic spine), bow-tie filter in CT, molybdenum/ rhodium K-edge filters in mammography (1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

4. Answer the following on beam restriction and the tube housing.
(i) What are the main purposes of using an X-ray beam restrictor? (3 marks)
(ii) What are the functions of the X-ray tube shield (protective housing)? (3 marks) (6 marks)', '(i) A beam restrictor (aperture diaphragm, cone or cylinder, or variable light-beam collimator) limits the X-ray field to the area of clinical interest. This reduces the volume of tissue irradiated and so the patient dose; reduces the amount of scattered radiation produced, so the image has better contrast with less fog; and reduces scattered radiation reaching staff. The light-beam collimator also shows the field on the patient, helping accurate centring.
(ii) The lead-lined protective tube housing: absorbs leakage radiation (x-rays emitted in directions other than through the window), keeping it below 1 mGy per hour at 1 metre at maximum rating; provides mechanical support and protection for the fragile glass tube; contains the insulating oil that insulates the high-voltage parts and carries heat away from the tube (cooling); and protects users from electric shock.', null, '[{"point": "(i) Limits the beam to the area of interest - reduces patient dose (volume irradiated); reduces scatter production - better contrast, less fog; reduces scatter dose to staff; types: aperture diaphragm, cone/ cylinder, variable collimator with light beam (positive beam limitation) (3)", "marks": 3}, {"point": "(ii) Absorbs leakage radiation - lead-lined housing limits leakage to under 1 mGy/hr at 1 m; supports and protects the tube mechanically; contains insulating oil for electrical insulation and cooling (heat dissipation); prevents electric shock (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 4, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

5. Answer the following on X-ray production.
(i) How are X-rays produced in an X-ray tube? (4 marks)
(ii) Which of the prime exposure factors influences both the quality and the quantity of the X-ray photons? Explain. (3 marks) (7 marks)', '(i) The tungsten filament in the cathode is heated by the filament current and releases electrons by thermionic emission, forming an electron cloud (space charge) held by the focusing cup. When the exposure is made, a high potential difference (kVp) between cathode and anode accelerates the electrons across the tube at high speed towards the tungsten target on the anode. On striking the target their kinetic energy is converted: about 99% to heat and under 1% to x-rays, by two processes. Bremsstrahlung (braking) radiation - an electron passing close to a nucleus is slowed and deflected and loses energy as an x-ray photon; this gives a continuous spectrum of energies up to the kVp and forms most of the beam. Characteristic radiation - an electron knocks an inner-shell (K) electron out of a tungsten atom; an outer electron fills the vacancy and an x-ray of a fixed energy is emitted (about 69.5 keV for the K-shell of tungsten, so above about 70 kVp).
(ii) The kilovoltage (kVp). Raising the kVp increases the energy and penetrating power of the photons (beam quality) and also increases the number of photons produced (quantity rises roughly with the square of the kVp), whereas mAs changes only the quantity.', null, '[{"point": "(i) Filament heated - thermionic emission, electron cloud (space charge); high potential difference (kVp) accelerates electrons from cathode to anode; electrons strike tungsten target - kinetic energy converted: about 99% heat, under 1% x-rays (1.5); bremsstrahlung - electron slowed/ deflected by the nucleus, continuous spectrum (most x-rays) (1.25); characteristic - incident electron ejects an inner-shell electron, outer electron fills the vacancy, x-ray of specific energy (K-shell 69.5 keV for tungsten) (1.25)", "marks": 4}, {"point": "(ii) kVp (1); higher kVp gives higher energy (penetrating power - quality) and more photons (quantity proportional to kVp squared) (2)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 5, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
You are the Radio-technologist, and in this capacity you have been given the task of teaching radiation hazard and protection to the X-ray students of the Faculty of Nursing and Public Health. In this context, answer the following questions.

6. Answer the following on film processing.
(i) What is the function of replenishment? (3 marks)
(ii) If the processing temperature is not maintained at a constant level, what will happen? (3 marks) (6 marks)', '(i) Replenishment adds measured amounts of fresh developer and fixer to the processor tanks as films are processed (in automatic processors, in proportion to the length of film fed in). It replaces the chemicals used up by development and fixing and the solution carried out by the films, so the volume, concentration, pH and activity of the solutions stay constant and every film gets the same density and contrast. Without it the solutions become exhausted and oxidised, giving pale, low-contrast, poorly fixed films; over-replenishment gives raised density and fog.
(ii) Development is very sensitive to temperature. If it is too high, the film is over-developed: density and fog increase and contrast falls, and the emulsion may soften or be damaged. If it is too low, the film is under-developed: it is pale with poor contrast, and fixing and washing are incomplete (films stay wet or turn yellow later). A changing temperature gives inconsistent images and leads to repeat exposures, increasing patient dose.', null, '[{"point": "(i) Adds fresh developer/ fixer to the tanks for each film processed (automatically by film length) to replace chemicals used up and removed with the film, keep the solution volume and activity (concentration, pH) constant - consistent density and contrast; prevents exhaustion, oxidation; over-/ under-replenishment changes density and fog (3)", "marks": 3}, {"point": "(ii) Too high temperature: over-development - increased density, fog, reduced contrast, possibly soft emulsion/ frilling; too low: under-development - low density, poor contrast, incomplete fixing/ washing - wet or yellow films; inconsistent images, repeats - extra patient dose (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case1', 6, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

1. Answer the following.
(i) What does PROPELLER stand for, and why is it useful? (2 marks)
(ii) Describe the patient positioning for an MRI brain. (2 marks) (4 marks)', '(i) PROPELLER stands for Periodically Rotated Overlapping ParallEL Lines with Enhanced Reconstruction (GE; similar techniques are BLADE on Siemens and MultiVane on Philips). k-space is filled in rotating strips (''blades'') that all pass through the centre of k-space, so patient movement can be detected and corrected; it greatly reduces motion artefacts in restless or confused patients such as stroke patients.
(ii) After MRI safety screening and removal of all metal, the patient lies supine, head first, with the head in the head coil, padded with foam to keep it still and comfortable, with a support under the knees. The median sagittal plane is aligned with the centre of the coil and the interpupillary line is horizontal; the laser light is centred at the nasion (glabella) and the patient is moved to the isocentre. Ear protection and the call bell are given, and the patient is told to keep still.', null, '[{"point": "(i) Periodically Rotated Overlapping ParallEL Lines with Enhanced Reconstruction (GE; BLADE - Siemens, MultiVane - Philips) (1); k-space filled with rotating blades, each crossing the centre - motion correction, reduces motion artefact in restless/ stroke patients (1)", "marks": 2}, {"point": "(ii) Safety screening done; supine, head first, head in the head coil, comfortable with pads/ foam to immobilise, knee support; median sagittal plane at the centre of the coil, interpupillary line horizontal; laser centring at the nasion/ glabella (or orbitomeatal level); ear protection, call bell (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 1, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

2. Explain the planning of the axial, sagittal and coronal sequences of the brain. (7 marks)', 'A three-plane localiser (scout) is taken first.
Axial: planned on the mid-sagittal localiser with the slices parallel to the line joining the anterior and posterior commissures (AC-PC line), or to the line along the lower border of the genu and splenium of the corpus callosum; on the coronal localiser the block is angled so the slices are at right angles to the midline (correcting head tilt). Coverage is from the foramen magnum (skull base) to the vertex.
Sagittal: planned on the axial and coronal localisers with the slices parallel to the midline (the falx/ interhemispheric fissure), covering the whole brain from one temporal lobe to the other.
Coronal: planned on the sagittal image with slices perpendicular to the AC-PC line (parallel to the brainstem), and on the axial image perpendicular to the midline, covering from the frontal sinus/ frontal pole to the occiput; for the temporal lobes and hippocampi they are angled perpendicular to the long axis of the hippocampus.
Typical slice thickness is about 4-5 mm with a small gap (about 10%), and the field of view covers the whole head.', null, '[{"point": "Localiser/ scout in three planes first (1)", "marks": 1}, {"point": "Axial: planned on the sagittal localiser parallel to the AC-PC line (or the genu-splenium line of the corpus callosum), checked on the coronal for straightening (perpendicular to the midline); coverage from foramen magnum/ skull base to the vertex (2)", "marks": 2}, {"point": "Sagittal: planned on the axial and coronal images parallel to the midline (falx/ interhemispheric fissure), from one temporal lobe to the other (2)", "marks": 2}, {"point": "Coronal: planned on the sagittal image perpendicular to the AC-PC line (parallel to the brainstem), checked on the axial perpendicular to the midline; from frontal pole/ sinus to occiput; for temporal lobes/ hippocampus perpendicular to the hippocampal long axis; slice thickness about 4-5 mm, gap 10% (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 2, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

3. What are the contraindications for an MRI scan? (4 marks)', 'Absolute contraindications: cardiac pacemakers and implantable defibrillators that are not MR-conditional; ferromagnetic intracranial aneurysm clips; metallic foreign bodies in the eye (e.g. metal workers - X-ray orbits first); cochlear implants, neurostimulators and implanted drug pumps that are not MR-safe; other ferromagnetic implants near vital structures.
Relative contraindications: pregnancy, especially the first trimester (scan only if essential); claustrophobia or inability to keep still (sedation may be needed); MR-conditional implants such as prosthetic heart valves, stents, joint prostheses and some clips - scanned only within the manufacturer''s conditions; tattoos and medication patches (heating); critically ill patients needing monitoring with MR-compatible equipment; and, for gadolinium contrast, severe renal impairment (risk of nephrogenic systemic fibrosis) or a previous reaction.', null, '[{"point": "Absolute: cardiac pacemakers/ ICDs not MR-conditional; ferromagnetic intracranial aneurysm clips; metallic foreign body in the eye; cochlear implants/ some neurostimulators and implanted pumps not MR-safe (2)", "marks": 2}, {"point": "Relative: first-trimester pregnancy; claustrophobia; MR-conditional implants (prosthetic heart valves, stents, joint prostheses) - check conditions; tattoos/ medication patches; critically ill/ unstable patients, inability to keep still; for gadolinium - severe renal impairment (eGFR <30), previous reaction (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 3, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

4. Describe how an MRI scanner works. (6 marks)', '1. The main magnet (usually a superconducting magnet, e.g. 1.5 or 3 tesla) produces a strong, uniform field (B0). The hydrogen protons in the body''s water and fat align with it, producing a small net magnetisation along the field, and precess at the Larmor frequency (about 63.9 MHz at 1.5 T).
2. The RF transmitter coil sends a radiofrequency pulse at the Larmor frequency. The protons absorb energy (resonance), the net magnetisation is tipped (e.g. 90 degrees) into the transverse plane, and the protons precess in phase.
3. When the RF pulse stops, the protons relax: longitudinal magnetisation recovers (T1 recovery) and transverse magnetisation decays (T2 decay). The rotating transverse magnetisation induces a small voltage - the MR signal - in the receiver coil.
4. Gradient coils vary the field along the x, y and z directions to select the slice and to encode the signal by phase and frequency, so the position of each signal is known. The signals are stored in k-space and a computer reconstructs the image by Fourier transform. Shim coils make the field uniform, and an RF-shielded room (Faraday cage) keeps out outside radio signals.', null, '[{"point": "Main magnet (superconducting, e.g. 1.5 T) - hydrogen protons align, net magnetisation along B0, precess at the Larmor frequency (1.5)", "marks": 1.5}, {"point": "RF coil transmits pulse at Larmor frequency - resonance, net magnetisation tipped into transverse plane, protons precess in phase (1.5)", "marks": 1.5}, {"point": "RF switched off - relaxation (T1 recovery, T2 decay); rotating transverse magnetisation induces a signal (FID/ echo) in the receiver coil (1.5)", "marks": 1.5}, {"point": "Gradient coils encode position (slice selection, phase and frequency encoding) - signal stored in k-space - Fourier transform by computer forms the image; shim coils, RF shielding (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 4, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

5. Describe how fat and water look different on a T1-weighted and a T2-weighted image. (6 marks)', 'T1-weighted image (short TR, short TE): fat has a short T1, recovers its longitudinal magnetisation quickly and gives a high signal - fat is bright. Water (CSF, oedema, cysts) has a long T1, recovers slowly and gives a low signal - water is dark. T1 images show anatomy well (white matter brighter than grey matter).
T2-weighted image (long TR, long TE): water has a long T2, keeps its transverse magnetisation and gives a high signal - water and CSF are bright. Fat has a shorter T2 and appears intermediate (grey) on conventional spin echo, but remains fairly bright on fast (turbo) spin echo T2 images.
Because most disease increases water content, pathology such as oedema, infarct or tumour is usually dark on T1 and bright on T2; fat-suppression techniques (STIR, chemical fat saturation) are used to tell fat from fluid.', null, '[{"point": "T1W: fat bright (short T1, recovers quickly); water/ CSF dark (long T1) (2)", "marks": 2}, {"point": "T2W: water/ CSF bright (long T2, slow decay); fat intermediate to bright on fast spin echo (moderately bright), darker than water on conventional SE (2)", "marks": 2}, {"point": "Reason: T1W uses short TR/ short TE - differences in T1 recovery; T2W uses long TR/ long TE - differences in T2 decay; pathology (oedema) usually dark on T1, bright on T2; fat suppression (STIR, fat-sat) to separate fat from fluid (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 5, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

6. List the main factors that make gradient echo sequences different from spin echo sequences. (5 marks)', '1. Echo formation: gradient echo (GRE) forms the echo by reversing a gradient; spin echo (SE) uses a 180-degree RF refocusing pulse.
2. Flip angle: GRE usually uses a flip angle smaller than 90 degrees (partial flip); SE uses 90 degrees followed by 180 degrees.
3. Speed: GRE allows much shorter TR (and TE), so scans are faster - used for breath-hold, dynamic, 3D and angiographic imaging.
4. Weighting: because there is no 180-degree pulse, GRE does not correct for magnetic field inhomogeneities, giving T2* rather than true T2 weighting; contrast depends on the flip angle as well as TR and TE.
5. Artefacts and uses: GRE is more sensitive to magnetic susceptibility (blooming of blood products, calcium and metal - useful for detecting haemorrhage) and chemical shift; it has a lower signal-to-noise ratio but lower SAR, and flowing blood appears bright.', null, '[{"point": "Any five (1 each): GRE uses a gradient reversal to form the echo, SE uses a 180-degree refocusing RF pulse; GRE uses a flip angle usually less than 90 degrees (partial flip); much shorter TR and TE - faster (3D, breath-hold, dynamic); no correction of field inhomogeneities - T2* weighting, more susceptibility artefact (useful for blood/ calcium); weighting controlled by flip angle as well as TR/ TE; lower SNR, more chemical shift; flowing blood bright (MRA); lower SAR", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 6, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

7. What parameters are used in FLAIR sequences, and why? (6 marks)', 'FLAIR (fluid-attenuated inversion recovery) is an inversion recovery sequence: it begins with a 180-degree inversion pulse, followed after the inversion time (TI) by the usual 90-180 degree spin echo (usually fast spin echo) read-out.
Parameters (typical at 1.5 T): a long TI of about 2000-2500 ms, chosen at the null point of CSF (about 0.69 times the T1 of CSF), when CSF has no longitudinal magnetisation and so gives no signal; a very long TR of about 8000-10000 ms to allow full recovery between inversions; and a long TE of about 100-140 ms to give T2 weighting.
Why: the result is a T2-weighted image in which CSF is dark. Lesions next to CSF - periventricular and cortical infarcts, oedema, multiple sclerosis plaques, and subarachnoid haemorrhage - stand out clearly instead of being hidden by bright CSF, which makes FLAIR essential in this stroke patient.', null, '[{"point": "FLAIR = fluid attenuated inversion recovery - an inversion recovery sequence starting with a 180-degree inversion pulse (1)", "marks": 1}, {"point": "Long TI (about 2000-2500 ms at 1.5 T) chosen at the null point of CSF (about 0.69 x T1 of CSF) so CSF gives no signal (2)", "marks": 2}, {"point": "Very long TR (about 8000-10000 ms) to allow full recovery, long TE (about 100-140 ms) for T2 weighting (1.5)", "marks": 1.5}, {"point": "Why: suppresses bright CSF so periventricular/ cortical lesions (infarct, MS plaques, oedema), subarachnoid haemorrhage stand out; useful in stroke (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 7, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

8. Answer the following on magnetic susceptibility.
(i) What is magnetic susceptibility? (3 marks)
(ii) How do you reduce susceptibility artefacts? (3 marks) (6 marks)', '(i) Magnetic susceptibility is the ability of a substance to become magnetised when placed in an external magnetic field. Diamagnetic substances (water, most tissues) have a small negative susceptibility; paramagnetic substances (gadolinium, deoxyhaemoglobin, methaemoglobin, haemosiderin) a small positive one; and ferromagnetic materials (iron, steel, nickel) a very large positive one. Where tissues of different susceptibility meet (tissue-air at the sinuses and skull base, metal implants, blood products) the local field is distorted, causing rapid dephasing, signal loss, bright rims and geometric distortion - the susceptibility artefact. It is worst on gradient echo and echo-planar (DWI) sequences and at higher field strength (it is also used deliberately, e.g. SWI/ T2* to detect haemorrhage).
(ii) To reduce it: remove all metal objects (hair clips, dental work where possible); use spin echo or fast spin echo instead of gradient echo; use a shorter TE; increase the receiver bandwidth; use smaller voxels (thinner slices, higher matrix); swap the phase and frequency encoding directions; use metal artefact reduction sequences (e.g. MAVRIC, SEMAC, view-angle tilting); use STIR rather than chemical fat saturation; shim well; and scan at a lower field strength where possible.', null, '[{"point": "(i) The ability of a substance to become magnetised in an external field; diamagnetic (water, tissue - slightly negative), paramagnetic (gadolinium, deoxyhaemoglobin, haemosiderin - positive), ferromagnetic (iron, steel - strongly positive) (1.5); at boundaries of different susceptibility (tissue-air, metal, blood products) local field distortion - dephasing, signal loss, geometric distortion - susceptibility artefact, worse on GRE/ EPI and at higher field (1.5)", "marks": 3}, {"point": "(ii) Any (0.5-1 each, 3): remove metal objects; use spin echo/ fast spin echo instead of GRE; shorter TE; increase receiver bandwidth; smaller voxels/ thinner slices; swap phase and frequency directions; metal artefact reduction sequences (MAVRIC, SEMAC, VAT); lower field strength; good shimming; STIR instead of chemical fat-sat", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 8, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 56-year-old male came to the emergency department with severe headache associated with weakness of the right lower limb. The physician on duty suspects a CVA and has advised an MRI brain. In this context, answer the following questions.

9. Answer the following.
(i) What conditions are necessary for resonance? (3 marks)
(ii) What is the purpose of shielding in MRI? (3 marks) (6 marks)', '(i) Resonance needs: 1. nuclei with a net magnetic moment (an odd number of protons or neutrons - in clinical MRI the hydrogen nucleus, a single proton) placed in a strong, static magnetic field so that they align and precess; 2. an energy input in the form of an RF pulse at exactly the same frequency as the precession - the Larmor frequency (frequency = gyromagnetic ratio x field strength; 42.58 MHz/T for hydrogen); and 3. the RF field applied at right angles to the main field, so the nuclei absorb energy, the net magnetisation is tipped away from B0 and the protons precess in phase.
(ii) Shielding in MRI is of two kinds. Magnetic shielding - active (extra superconducting coils in the magnet) or passive (steel in the walls) - confines the fringe field so that the 5-gauss line stays inside or close to the scan room, protecting people with pacemakers and implants, and equipment (monitors, cards) outside, and making siting easier. RF shielding - a Faraday cage of copper or aluminium in the walls, floor, ceiling, door and window - stops external radio signals (radio, TV, electrical equipment) from entering and causing noise or zipper artefacts, and stops the scanner''s RF pulses from escaping.', null, '[{"point": "(i) Nuclei with a magnetic moment (odd number of protons/ neutrons, e.g. hydrogen) in a strong static magnetic field so that they precess (1); an RF pulse applied at exactly the Larmor (precessional) frequency (omega = gamma x B0) (1); RF field applied perpendicular to B0, so energy is absorbed and the net magnetisation tips and protons precess in phase (1)", "marks": 3}, {"point": "(ii) Magnetic shielding (active - extra coils, or passive - steel): confines the fringe field, reduces the 5 gauss line, protects people/ equipment (pacemakers, credit cards, monitors) outside the room and makes siting easier (1.5); RF shielding (Faraday cage of copper/ aluminium in walls, door, window): keeps outside radio signals out (avoids noise/ zipper artefacts) and keeps the scanner''s RF in (1.5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Radiology", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-radio2016-case2', 9, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The tube current (mA) of an X-ray tube is mainly controlled by the', null, 'A hotter filament emits more electrons by thermionic emission, so the filament current sets the tube current (mA) and therefore the quantity of x-rays.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Filament temperature (filament current)', true, 1), ('B', 'Amount of added filtration', false, 2), ('C', 'Speed of anode rotation', false, 3), ('D', 'Anode target angle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In helical (spiral) CT, increasing the pitch while other factors stay the same will', null, 'A higher pitch moves the table faster per rotation: the volume is covered more quickly with less dose, at the cost of a wider slice profile and more noise.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduce image noise', false, 1), ('B', 'Increase the patient dose', false, 2), ('C', 'Improve the z-axis (longitudinal) resolution', false, 3), ('D', 'Reduce the scan time and the patient dose', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In MRI, the RF pulse that tips the net magnetisation fully from the longitudinal axis into the transverse plane is the', null, 'A 90 degree RF pulse flips the net magnetisation into the transverse plane, giving the maximum signal; a 180 degree pulse inverts or refocuses it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '360 degree pulse', false, 1), ('B', '45 degree pulse', false, 2), ('C', '90 degree pulse', true, 3), ('D', '180 degree pulse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a lead apron is worn during fluoroscopy and only one personal dosimeter is used, it should be worn at the', null, 'At collar level outside the apron the dosimeter records the dose to the unshielded head, neck and eyes (thyroid and lens), which is the highest likely exposure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'radiology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Radiology): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'radiology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Collar level, outside the apron', true, 1), ('B', 'Chest level, under the apron', false, 2), ('C', 'Wrist', false, 3), ('D', 'Waist level, under the apron', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

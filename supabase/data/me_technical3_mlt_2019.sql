-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of these functions of proteins is the least important?', null, 'Proteins are mainly structural, enzymes and plasma (osmotic) proteins; they are used for energy only when carbohydrate and fat are short.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convert to enzymes.', false, 1), ('B', 'Become blood osmotic proteins.', false, 2), ('C', 'Utilization for energy.', true, 3), ('D', 'Component of structures.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anemia is not a microcytic hypochromic?', null, 'Megaloblastic anaemia (vitamin B12/ folate deficiency) is macrocytic; iron deficiency, thalassaemia and (often) chronic disease are microcytic hypochromic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Megaloblastic anemia', true, 1), ('B', 'Iron deficiency anemia', false, 2), ('C', 'Anemia of chronic disease', false, 3), ('D', 'Thalassemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The formula used to calculate Absolute Reticulocyte count is', null, 'Absolute reticulocyte count = reticulocyte % x total red cell count.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reticulocyte% x Total red blood cell count (TRBC).', true, 1), ('B', 'Reticulocyte% x HCT.', false, 2), ('C', 'Reticulocyte% x Hb.', false, 3), ('D', 'Reticulocyte% x Reticulocyte production index (RPI).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the major metabolically available storage form of iron in the body?', null, 'Ferritin is the main readily available storage form of iron; haemosiderin is a less available form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hemosiderin', false, 1), ('B', 'Haemoglobin', false, 2), ('C', 'Ferritin', true, 3), ('D', 'Transferrin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ability of the test to identify affected individuals correctly is', null, 'Sensitivity is the ability of a test to detect those who have the condition (true positive rate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'negative predictive value.', false, 1), ('B', 'positive predictive value.', false, 2), ('C', 'specificity of the test.', false, 3), ('D', 'sensitivity of the test.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does not kill endospores?', null, 'Free-flowing steam at 100 °C kills vegetative cells but not spores (it needs repeated cycles - Tyndallisation); autoclaving, incineration and hot air kill spores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hot air sterilization', false, 1), ('B', 'Free flowing steam', true, 2), ('C', 'Autoclave', false, 3), ('D', 'Incineration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is not an immune cell?', null, 'Erythrocytes carry oxygen; lymphocytes, monocytes and neutrophils are white cells of the immune system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neutrophil', false, 1), ('B', 'Monocyte', false, 2), ('C', 'Erythrocyte', true, 3), ('D', 'Lymphocyte', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statement is FALSE regarding benign tumors?', null, 'Benign tumours are not always harmless: by their size or site (e.g. in the brain) or hormone secretion they can cause serious illness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They never metastasise.', false, 1), ('B', 'Usually do not require treatment.', false, 2), ('C', 'They grow slowly.', false, 3), ('D', 'They are always harmless.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Primarily Role of Cytotechnician in the Cytopathology laboratory is', null, 'The cytotechnician processes specimens and screens slides for abnormal cells; the final diagnostic interpretation is the pathologist''s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'specimen processing.', false, 1), ('B', 'screening abnormalities.', false, 2), ('C', 'diagnostic interpretation.', false, 3), ('D', 'specimen processing and screening cytological abnormalities.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are correct description of exofoliative cytology, EXCEPT', null, 'Exfoliative cytology (e.g. Pap smear, fluids) is used mainly to detect malignant and pre-malignant cells, not only benign tumours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Important only for detecting benign tumor.', true, 1), ('B', 'Does not need biopsy for sampling.', false, 2), ('C', 'Use PAP staining technique for examination.', false, 3), ('D', 'Body fluids can be used for examination.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of these factors described are characteristics of fixation, EXCEPT', null, 'Fixation prevents autolysis AND bacterial decomposition (putrefaction); it does not activate it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stabilises tissue for further processing and treatment.', false, 1), ('B', 'Activates bacterial decomposition.', true, 2), ('C', 'Minimises loss of soluble cytoplasmic components.', false, 3), ('D', 'Arrests autolysis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common of all histological stains is hematoxylin and eosin (H&E). If a tissue is stained using H&E, the cell nucleus would appear dark blue/purple because', null, 'Nuclear DNA/ RNA are acidic, so the nucleus is basophilic and binds the basic dye haematoxylin (blue-purple); eosin stains the cytoplasm pink.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the nucleus is a basophilic organelle which reacts strongly with hematoxylin.', true, 1), ('B', 'the nucleus is an acidophilic organelle which reacts strongly with hematoxylin.', false, 2), ('C', 'the nucleus is a basophilic organelle which reacts strongly with eosin.', false, 3), ('D', 'the nucleus is an acidophilic organelle which reacts strongly with eosin.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the normal reference ranges, with units, for the following test parameters in adults: fasting glucose; creatinine; urea; AST; ALT; ALP; bilirubin (total); total protein.', 'Adult reference ranges (they vary slightly with the method, analyser and population; each laboratory should verify its own):
- Fasting plasma glucose: 70-100 mg/dL (3.9-5.6 mmol/L); 100-125 mg/dL is impaired fasting glucose and 126 mg/dL or more suggests diabetes.
- Creatinine (serum): men about 0.7-1.2 mg/dL (62-106 µmol/L), women about 0.5-1.0 mg/dL (44-88 µmol/L).
- Urea (serum): about 15-40 mg/dL (2.5-6.7 mmol/L); expressed as blood urea nitrogen, 7-20 mg/dL.
- AST (aspartate aminotransferase): about 5-40 IU/L at 37 °C.
- ALT (alanine aminotransferase): about 5-40 IU/L at 37 °C (upper limit often a little lower in women).
- ALP (alkaline phosphatase): about 40-130 IU/L in adults; higher in growing children and in pregnancy (placental ALP).
- Bilirubin: total 0.2-1.2 mg/dL (3-21 µmol/L); direct (conjugated) up to 0.3 mg/dL (5 µmol/L).
- Total protein (serum): 6.0-8.0 g/dL (60-80 g/L), of which albumin is 3.5-5.0 g/dL and globulin 2.0-3.5 g/dL.', null, '[{"point": "Fasting glucose 70-100 mg/dL (3.9-5.6 mmol/L); creatinine about 0.6-1.2 mg/dL (53-106 µmol/L), lower in women", "marks": 1.5}, {"point": "Urea 15-40 mg/dL (2.5-6.7 mmol/L) (BUN 7-20 mg/dL); AST up to about 40 IU/L; ALT up to about 40 IU/L (method dependent, 37 °C)", "marks": 1.5}, {"point": "ALP about 40-130 IU/L in adults (higher in children, pregnancy); total bilirubin 0.2-1.2 mg/dL (3-21 µmol/L), direct up to 0.3 mg/dL", "marks": 1.5}, {"point": "Total protein 6.0-8.0 g/dL (60-80 g/L), albumin 3.5-5.0 g/dL; note ranges vary with method and laboratory", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'short_answer', 'Name at least four important anticoagulants used in the clinical laboratory and write their functions with actions.', '1. EDTA (ethylenediaminetetra-acetic acid, as dipotassium or tripotassium salt; lavender/ purple top, about 1.5-2 mg per mL of blood): it chelates (binds) calcium ions firmly, so calcium is not available for the coagulation cascade and blood does not clot. It preserves the shape and staining of blood cells best, so it is used for complete blood count, blood films, reticulocyte count, HbA1c and blood grouping/ cross-matching. Not suitable for coagulation tests or calcium/ potassium estimation.
2. Trisodium citrate (3.2%, light blue top, 1 part citrate to 9 parts blood; black top 1:4 for ESR): it binds calcium in a soluble, reversible complex; clotting can be started again in the test by adding calcium. It is the anticoagulant for coagulation tests (PT/ INR, APTT, fibrinogen) and for the Westergren ESR; citrate (with dextrose, as ACD or CPDA-1) is also used in blood bags.
3. Heparin (lithium or sodium heparin, green top, about 15-20 IU per mL): it works with antithrombin III, greatly speeding the inactivation of thrombin and factor Xa, so fibrin does not form. It does not remove calcium, so it is used for plasma biochemistry, electrolytes, arterial blood gases and ammonia; it is not used for blood films (blue background) or coagulation tests.
4. Sodium fluoride with potassium oxalate (grey top): potassium oxalate precipitates calcium as calcium oxalate (anticoagulant), and sodium fluoride inhibits the glycolytic enzyme enolase, so cells do not use up glucose. It is used for glucose and lactate (and blood alcohol) estimation.', null, '[{"point": "EDTA (K2/K3) - chelates calcium irreversibly; preserves cell morphology - CBC, blood film, HbA1c, blood grouping", "marks": 1.25}, {"point": "Trisodium citrate 3.2% (1:9 for coagulation, 1:4 for ESR) - binds calcium reversibly so clotting can be restarted with calcium - PT/ INR, APTT, ESR", "marks": 1.25}, {"point": "Heparin (lithium/ sodium) - activates antithrombin, which inactivates thrombin and factor Xa - plasma chemistry, electrolytes, blood gases, ammonia", "marks": 1.25}, {"point": "Sodium fluoride with potassium oxalate - oxalate precipitates calcium; fluoride inhibits enolase (glycolysis) - glucose, lactate (also ACD/ CPDA-1 for blood bags)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write down the differences between serum grouping and cell grouping.', 'Cell grouping (forward grouping) and serum grouping (reverse grouping) are the two halves of ABO grouping; both are done and must agree.
- What is tested: cell grouping tests the patient''s red cells; serum grouping tests the patient''s serum or plasma.
- Reagent used: cell grouping uses known antisera (monoclonal anti-A, anti-B, often anti-A,B, and anti-D for Rh); serum grouping uses known reagent red cells (A1 cells and B cells, with O cells as a control for other antibodies).
- What is detected: cell grouping detects the A and B antigens on the red cells; serum grouping detects the naturally occurring anti-A and anti-B antibodies in the plasma.
- Interpretation: e.g. group A - cells agglutinate with anti-A, serum agglutinates B cells; group O - no agglutination with antisera, serum agglutinates both A1 and B cells; group AB - the reverse of O.
- Strength of reactions: cell grouping usually gives strong (3+ to 4+) agglutination; serum grouping reactions are weaker and may need incubation.
- Limits: serum grouping is not reliable in newborns and infants under about 4-6 months (antibodies not yet formed or maternal) and may be weak in the elderly, in hypogammaglobulinaemia or after bone marrow transplant; cell grouping can be affected by weak subgroups (A2, Ax), recent transfusion or acquired B antigen.
- Rh D typing is done only by cell grouping (anti-D is not naturally present).
- Use: the two act as a check on each other; any discrepancy must be resolved before blood is issued.', null, '[{"point": "Cell (forward) grouping: patient''s red cells tested with known antisera anti-A, anti-B (anti-AB, anti-D) - detects antigens on red cells", "marks": 1.5}, {"point": "Serum (reverse) grouping: patient''s serum/ plasma tested with known A1 and B reagent red cells (O cells as control) - detects the naturally occurring antibodies", "marks": 1.5}, {"point": "Other differences: reactions strong (3-4+) in cell grouping vs weaker in serum grouping; serum grouping not reliable in newborns (<4-6 months) and elderly/ immunodeficient; Rh D typed only by cell grouping; results must agree - discrepancy investigated before issuing blood", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
One of the laboratories at the district hospital established internal quality control for aspartate aminotransferase (AST) level I using the control results for 11 consecutive days, as shown in the table. Assayed lyophilised serum control was used for this establishment. The control results of 11 days were trimmed at ±2SD or by using the CLIA CV. Daily IQC results were plotted on an LJ chart; precision was determined using the coefficient of variation and accuracy using the manufacturer''s mean. Westgard''s multi-QC rules were used for detection of errors. The package insert of the control lot gives a mean of 12 IU/L.
AST control results (Xi, IU/L), days 1-11: 9, 11, 12, 11, 12, 11, 10, 12, 11, 11, 10.
The LJ chart shown was then generated using the level I quality control results plotted up to 24 days.

1. Complete the table (Xi - X̄ and (Xi - X̄)² for each day) and calculate the following parameters using the data given. Correct steps of calculation and units must be shown for each parameter.
(i) Mean (ii) Standard deviation (SD) (iii) Coefficient of variation (CV) (iv) Mean ± 2SD (v) Mean ± 3SD (vi) Bias (20 marks)', 'Completed table (X̄ = 10.91 IU/L):
Day 1: 9, Xi - X̄ = -1.91, (Xi - X̄)² = 3.65
Days 2, 4, 6, 9, 10: 11, +0.09, 0.008 each (total 0.04)
Days 3, 5, 8: 12, +1.09, 1.19 each (total 3.57)
Days 7, 11: 10, -0.91, 0.83 each (total 1.65)
Σ(Xi - X̄)² = 3.65 + 0.04 + 3.57 + 1.65 = 8.91
(i) Mean X̄ = ΣXi / n = 120 / 11 = 10.91 IU/L.
(ii) Variance = Σ(Xi - X̄)² / (n - 1) = 8.91 / 10 = 0.891 (IU/L)²; SD = √0.891 = 0.94 IU/L.
(iii) CV = SD / X̄ x 100 = 0.94 / 10.91 x 100 = 8.65% (about 8.7%).
(iv) Mean ± 2SD = 10.91 ± 1.89 → 9.02 to 12.80 IU/L.
(v) Mean ± 3SD = 10.91 ± 2.83 → 8.08 to 13.74 IU/L.
(vi) Bias (inaccuracy) = (laboratory mean - manufacturer''s mean) / manufacturer''s mean x 100 = (10.91 - 12) / 12 x 100 = -9.1%; the laboratory recovers about 9% lower than the target value.
Comment: the day 1 value (9 IU/L) lies just below the -2SD limit (9.02); strict trimming at ±2SD would exclude it and the statistics would be recalculated from the other 10 values (mean 11.1, SD 0.74). The chart limits shown use all 11 values.', null, '[{"point": "Table completed: deviations 9 → -1.91 (3.65); 11 → +0.09 (0.008) x5; 12 → +1.09 (1.19) x3; 10 → -0.91 (0.83) x2; Σ(Xi - X̄)² = 8.91", "marks": 4}, {"point": "(i) Mean = ΣXi/n = 120/11 = 10.91 IU/L", "marks": 3}, {"point": "(ii) Variance = 8.91/(n - 1) = 8.91/10 = 0.891; SD = √0.891 = 0.94 IU/L", "marks": 4}, {"point": "(iii) CV = SD/mean x 100 = 0.94/10.91 x 100 = 8.65% (about 8.7%)", "marks": 3}, {"point": "(iv) Mean ± 2SD = 10.91 ± 1.89 = 9.02 to 12.80 IU/L; (v) Mean ± 3SD = 10.91 ± 2.83 = 8.08 to 13.74 IU/L", "marks": 3}, {"point": "(vi) Bias = (lab mean - target mean)/target x 100 = (10.91 - 12)/12 x 100 = -9.1% (results run lower than the manufacturer''s mean); comment that day 1 (9) is just outside -2SD", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
One of the laboratories at the district hospital established internal quality control for aspartate aminotransferase (AST) level I using the control results for 11 consecutive days, as shown in the table. Assayed lyophilised serum control was used for this establishment. The control results of 11 days were trimmed at ±2SD or by using the CLIA CV. Daily IQC results were plotted on an LJ chart; precision was determined using the coefficient of variation and accuracy using the manufacturer''s mean. Westgard''s multi-QC rules were used for detection of errors. The package insert of the control lot gives a mean of 12 IU/L.
AST control results (Xi, IU/L), days 1-11: 9, 11, 12, 11, 12, 11, 10, 12, 11, 11, 10.
The LJ chart shown was then generated using the level I quality control results plotted up to 24 days.

2. Name the control rule violated on:
(i) the 6th day of the analysis;
(ii) the 8th to 15th days of the analysis;
(iii) the 18th to 24th days of the analysis. (10 marks)', '(i) Day 6: the result (about 14.5 IU/L) is above the +3SD limit (13.7 IU/L) - violation of the 1-3s rule (a rejection rule; random error).
(ii) Days 8-15: all eight results (about 12.4 to 13.4 IU/L) lie above +1SD (11.9 IU/L) on the same side of the mean - violation of the 4-1s rule (systematic error - a shift upwards); several points are also beyond +2SD (1-2s warnings), and the results stay above the mean from day 8 to day 18, so the 10x rule is also broken by day 17.
(iii) Days 18-24: the results fall steadily from about 12.6 to 8.0 IU/L - a trend (drift) showing a developing systematic error; within it days 20-23 (and 24) are below -1SD (4-1s), days 22 and 23 are both below -2SD (2-2s), and day 24 is on or just below -3SD (1-3s).', null, '[{"point": "(i) Day 6: one result (about 14.5) above +3SD (13.7) - 1-3s rule, random error, run rejected", "marks": 3}, {"point": "(ii) Days 8-15: eight consecutive results above +1SD (11.9), several above +2SD - 4-1s rule (systematic error, shift); results stay above the mean to day 18 (10x)", "marks": 3}, {"point": "(iii) Days 18-24: steady fall (trend/ drift, 7 points decreasing); days 20-23 beyond -1SD - 4-1s; days 22-23 below -2SD - 2-2s; day 24 at/ below -3SD - 1-3s; systematic error", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2019-lj-chart.png')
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
  values ('ME', 'passage', 'CASE I
One of the laboratories at the district hospital established internal quality control for aspartate aminotransferase (AST) level I using the control results for 11 consecutive days, as shown in the table. Assayed lyophilised serum control was used for this establishment. The control results of 11 days were trimmed at ±2SD or by using the CLIA CV. Daily IQC results were plotted on an LJ chart; precision was determined using the coefficient of variation and accuracy using the manufacturer''s mean. Westgard''s multi-QC rules were used for detection of errors. The package insert of the control lot gives a mean of 12 IU/L.
AST control results (Xi, IU/L), days 1-11: 9, 11, 12, 11, 12, 11, 10, 12, 11, 11, 10.
The LJ chart shown was then generated using the level I quality control results plotted up to 24 days.

3. List at least three causes of the above control rule violations and the ways of rectifying the errors caused. (10 marks)', 'Causes and corrective actions:
1. Random error (1-3s on day 6). Causes: pipetting or sampling error, air bubble or fibrin clot in the sample probe, control not mixed or wrongly reconstituted, wrong control vial, electrical (power) fluctuation, transcription error. Rectify: reject the run and hold patient results; repeat with a freshly mixed control; check pipettes, probe and tubing; correct the cause and document it; if the repeat is within limits, run the patient samples.
2. Systematic shift (4-1s, days 8-15). Causes: change of reagent, calibrator or control lot without verification; wrong calibration or calibrator value; change of operator or technique; replacement of the lamp or a change in incubation temperature. Rectify: stop reporting, check lot numbers and set-up values, recalibrate with fresh calibrator, verify the new lot (or establish a new mean if it is a valid new lot), retrain staff, re-run controls, re-test affected patient samples.
3. Systematic trend/ drift (days 18-24, 4-1s, 2-2s, 1-3s). Causes: gradual deterioration of reagent or control material (wrong storage temperature, evaporation, light exposure, past stability or expiry), ageing photometer lamp, dirty cuvettes or flow cell, drifting incubator temperature, overdue maintenance. Rectify: replace with fresh reagent and new control vials stored at 2-8 °C, carry out maintenance (clean cuvettes, replace lamp, check temperature), recalibrate, confirm controls return to the target range, re-test patient samples run since the trend began and issue corrected reports.
In every case the violation, cause and action are written in the QC log and the LJ chart is reviewed daily so that shifts and trends are acted on early.', null, '[{"point": "Random error (day 6) causes: pipetting/ sampling error, air bubble or clot in probe, wrong or badly reconstituted control, electrical fluctuation, transcription error - repeat with fresh control, check pipette/ probe", "marks": 3}, {"point": "Shift (days 8-15) causes: new reagent or calibrator lot, wrong calibration, change of operator/ technique, change in lamp or temperature - recalibrate, verify lot, retrain", "marks": 3}, {"point": "Trend (days 18-24) causes: deteriorating reagent or control (storage, evaporation, expiry), ageing lamp, dirty cuvettes, temperature drift - fresh reagent/ control, maintenance; general: stop reporting, rerun patient samples, document", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'CASE I
One of the laboratories at the district hospital established internal quality control for aspartate aminotransferase (AST) level I using the control results for 11 consecutive days, as shown in the table. Assayed lyophilised serum control was used for this establishment. The control results of 11 days were trimmed at ±2SD or by using the CLIA CV. Daily IQC results were plotted on an LJ chart; precision was determined using the coefficient of variation and accuracy using the manufacturer''s mean. Westgard''s multi-QC rules were used for detection of errors. The package insert of the control lot gives a mean of 12 IU/L.
AST control results (Xi, IU/L), days 1-11: 9, 11, 12, 11, 12, 11, 10, 12, 11, 11, 10.
The LJ chart shown was then generated using the level I quality control results plotted up to 24 days.

4. Lyophilised human serum is the most recommended control material in Bhutan. State the reasons for choosing lyophilised human serum. (10 marks)', 'Reasons for choosing lyophilised (freeze-dried) human serum as IQC material:
1. Same matrix as patient samples: it is human serum, so it contains the same proteins, enzymes, lipids and viscosity as patient specimens and reacts with reagents and analysers in the same way (commutable), so it reflects the real performance of the test.
2. Long stability: in the dried state it is stable for one to two years at 2-8 °C (unopened), so one lot can be used for a long time, giving a stable mean and SD and fewer lot changes.
3. Easy storage and transport: it needs only a refrigerator, not a deep freezer or dry ice, and can be sent to district and BHU laboratories without a strict cold chain.
4. Uniformity: the vials of one lot are homogeneous, so vial-to-vial variation is small.
5. Assayed values: the manufacturer provides target means and ranges for many analytes at several levels, which helps assess accuracy (bias) as well as precision.
6. Multi-analyte and economical: one vial serves many tests (biochemistry, enzymes), and lyophilised controls cost less than liquid ready-to-use ones.
7. Safety: it is screened and found non-reactive for HBsAg, anti-HCV and anti-HIV.
(Its drawbacks - reconstitution errors and short stability after reconstitution - are controlled by accurate pipetting with distilled water and following the insert.)', null, '[{"point": "Human matrix behaves like patient samples (commutable; same proteins, enzymes, viscosity) - same reactions and interferences", "marks": 3}, {"point": "Stable for a long time (1-2 years unopened at 2-8 °C) - one lot can be used for a long period, fewer new lot changes", "marks": 3}, {"point": "Easy to store and transport (no freezer or dry ice), suitable for district laboratories; cheaper than liquid controls; assayed values for many analytes; uniform vials (small vial-to-vial variation); screened for HBV, HCV, HIV", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'passage', 'CASE II
A 25-year-old man visited Phuentsholing General Hospital with the following complaints: severe abdominal pain; persistent vomiting; bleeding from the gums or nose; blood in the urine, stools or vomit; bleeding under the skin, which might look like bruising; difficult or rapid breathing.
Looking at the clinical signs and symptoms, the doctor suspected dengue haemorrhagic fever or severe dengue.

1. Describe the laboratory diagnosis of dengue haemorrhagic fever. The description should include:
(i) causative agents; (ii) pathogenesis; (iii) mode of transmission; (iv) specimens for diagnosis of dengue; (v) methods of diagnosis. (25 marks)', '(i) Causative agent: dengue virus, an arbovirus of the genus Flavivirus (family Flaviviridae) - a small enveloped virus with single-stranded, positive-sense RNA. There are four serotypes (DENV-1, -2, -3 and -4); infection with one gives lifelong immunity to that serotype but only short cross-protection against the others.
(ii) Pathogenesis: after the mosquito bite the virus multiplies in skin dendritic cells, then in monocytes/ macrophages in lymph nodes, and spreads in the blood (viraemia, days 1-5 of fever). Severe dengue/ DHF is most common in a second infection with a different serotype: non-neutralising antibodies from the first infection bind the new virus and help it enter monocytes (antibody-dependent enhancement), giving higher viral load, T-cell activation and release of cytokines (TNF-α, IL-6 and others) and of NS1 antigen. These damage the vascular endothelium and glycocalyx, causing increased capillary permeability and plasma leakage (rising haematocrit, pleural effusion, ascites, hypotension and dengue shock syndrome), usually in the critical phase around defervescence (days 3-7). Bone marrow suppression and immune destruction cause thrombocytopenia, and with coagulopathy and vasculopathy they cause bleeding (gums, nose, skin, gut, urine) as in this patient.
(iii) Mode of transmission: bite of an infected female Aedes mosquito - mainly Aedes aegypti, also Aedes albopictus - which bites during the day and breeds in clean water collected in containers, tyres, flower pots and tanks. The cycle is human - mosquito - human; the mosquito becomes infective about 8-12 days after biting a viraemic person and stays infective for life (transovarial transmission also occurs). Rare routes: blood transfusion, organ transplant, needle-stick and mother to baby. Phuentsholing, on the southern border, is an endemic area.
(iv) Specimens: venous blood collected aseptically - serum (plain or gel tube) for NS1 antigen, antibody (IgM/ IgG) tests and RT-PCR/ virus isolation; EDTA blood for complete blood count, platelet count and haematocrit; paired (acute and convalescent) sera 10-14 days apart when needed; in fatal cases tissue (liver, spleen). Timing: during the first 5 days of fever (viraemic phase) - NS1 antigen and RT-PCR; from day 5 onwards - IgM (and IgG). Specimens are labelled, kept at 2-8 °C and sent quickly to the laboratory with a request form giving the date of onset; serum for PCR is frozen if delayed.
(v) Methods of diagnosis: (a) virus detection - NS1 antigen by ELISA or rapid test (days 1-5), RT-PCR/ real-time PCR (confirms and identifies the serotype), virus isolation in cell culture (mosquito C6/36 cells; reference laboratories). (b) Serology - IgM capture ELISA (positive from about day 5, lasts 2-3 months), IgG ELISA (high early IgG and IgM:IgG ratio below about 1.2 suggest secondary infection), rapid combination tests, haemagglutination inhibition, a fourfold rise in paired sera. (c) Supportive laboratory findings for DHF: leucopenia, thrombocytopenia (platelets ≤100 000/µL), haemoconcentration (rise in haematocrit of 20% or more), low albumin/ protein, raised AST and ALT, prolonged APTT, positive tourniquet test; imaging shows pleural effusion or ascites. Results are interpreted with the day of illness.', null, '[{"point": "(i) Dengue virus, a flavivirus (family Flaviviridae), single-stranded positive-sense RNA, enveloped; four serotypes DENV-1 to 4", "marks": 4}, {"point": "(ii) Pathogenesis: virus replicates in dendritic cells/ monocytes; secondary infection with another serotype - antibody-dependent enhancement, cytokine release, endothelial dysfunction - plasma leakage (haemoconcentration, effusions, shock), thrombocytopenia and coagulopathy - bleeding; critical phase around defervescence (days 3-7)", "marks": 6}, {"point": "(iii) Transmission: bite of infected female Aedes aegypti (and Aedes albopictus) mosquitoes, day-biting, breed in clean stored water; man-mosquito-man cycle, extrinsic incubation 8-12 days; rarely transfusion, vertical", "marks": 4}, {"point": "(iv) Specimens: venous blood - serum (plain/ SST) for NS1, IgM/ IgG and RT-PCR; EDTA blood for CBC and haematocrit; paired sera; timing - days 1-5 NS1/ PCR, after day 5 IgM; transport at 2-8 °C", "marks": 5}, {"point": "(v) Methods: NS1 antigen (ELISA/ RDT), RT-PCR, virus isolation; IgM capture ELISA, IgG, rapid combo tests, IgM:IgG ratio for secondary infection, HI test; supportive - platelets ≤100 000/µL, rising haematocrit ≥20%, leucopenia, albumin, LFT, tourniquet test", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old man visited Phuentsholing General Hospital with the following complaints: severe abdominal pain; persistent vomiting; bleeding from the gums or nose; blood in the urine, stools or vomit; bleeding under the skin, which might look like bruising; difficult or rapid breathing.
Looking at the clinical signs and symptoms, the doctor suspected dengue haemorrhagic fever or severe dengue.

2. Describe the test principle, procedure and interpretation of the rapid test kits currently used in Bhutan for dengue. (15 marks)', 'Dengue rapid tests used in Bhutanese hospital laboratories are lateral flow immunochromatographic cassettes; the combination ("duo") type detects dengue NS1 antigen on one strip and IgM and IgG antibodies on another (e.g. SD Bioline Dengue Duo). Separate NS1 or IgM/IgG cassettes work the same way.
Principle: NS1 strip - the nitrocellulose membrane has anti-NS1 antibody fixed at the test line and a control antibody at the control line; the conjugate pad has anti-NS1 antibody labelled with colloidal gold. NS1 in the sample binds the gold conjugate, the complex moves along the membrane by capillary action and is captured at the test line, giving a red-purple line. IgM/IgG strip - recombinant dengue envelope antigen labelled with gold binds dengue antibodies in the sample; the complexes are captured by anti-human IgM (M line) and anti-human IgG (G line) fixed on the membrane. Excess conjugate is captured at the control (C) line, which shows that the test worked.
Procedure: bring the kit and the specimen (serum, plasma or whole blood) to room temperature; check the expiry date; label the cassette with the patient ID; with the dropper add the stated volume of sample to the NS1 well (about 100 µL) and to the antibody well (about 10 µL followed by the buffer drops); keep the cassette flat; read the result at 15-20 minutes, not after the time stated in the insert; record the result and run kit controls with each new lot.
Interpretation: a test is valid only when the control line appears - no control line means invalid, repeat with a new cassette. NS1 line present - dengue antigen detected, early acute infection (days 1-5). IgM line present - recent (primary) infection. IgM and IgG lines present - acute secondary infection (or recent infection). IgG alone - past infection or late secondary infection. All test lines absent - negative; early in illness a negative antibody test does not exclude dengue, so repeat after day 5 or test NS1/ PCR. Faint lines are read as positive. Rapid tests are screening tests: positives in doubtful cases and outbreaks are confirmed by NS1/IgM ELISA or RT-PCR at the reference laboratory, and false positives can occur from other flaviviruses (cross-reactivity) and rheumatoid factor.', null, '[{"point": "Kit type: lateral flow immunochromatographic combination test - NS1 antigen and IgM/ IgG antibody (e.g. Dengue Duo), on serum, plasma or whole blood", "marks": 2}, {"point": "Principle NS1: sample NS1 binds gold-labelled anti-NS1 antibody, complex captured by anti-NS1 on the test line; IgM/ IgG: patient antibody binds gold-labelled dengue antigen and is captured by anti-human IgM and anti-human IgG lines; control line captures conjugate", "marks": 5}, {"point": "Procedure: kit and sample at room temperature, label, add stated volume of sample (and buffer for antibody side) to the wells, read at 15-20 minutes (not after the stated time), record and use IQC", "marks": 4}, {"point": "Interpretation: control line must appear (else invalid - repeat); NS1 positive - early acute infection; IgM positive - recent/ primary; IgM + IgG or IgG alone with high titre - secondary/ past infection; negative early may need repeat; confirm by ELISA/ PCR; cross-reactions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case2', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 25-year-old man visited Phuentsholing General Hospital with the following complaints: severe abdominal pain; persistent vomiting; bleeding from the gums or nose; blood in the urine, stools or vomit; bleeding under the skin, which might look like bruising; difficult or rapid breathing.
Looking at the clinical signs and symptoms, the doctor suspected dengue haemorrhagic fever or severe dengue.

3. List the dengue preventive and precautionary messages you would like to spread to the people living in endemic areas and to travellers. (10 marks)', 'Messages for people in endemic areas (e.g. Phuentsholing, Samtse, Gelephu) and travellers:
1. Destroy mosquito breeding places: Aedes breeds in clean standing water. Empty, scrub and cover water drums, tanks and buckets at least once a week; change water in flower vases and pet bowls; remove or puncture old tyres, cans, bottles, coconut shells and plastic; keep roof gutters and drains clear; support community clean-up campaigns; use larvicides in stored water and fogging during outbreaks as advised by health workers.
2. Protect yourself from bites: Aedes bites mostly during the day (early morning and late afternoon). Wear long-sleeved shirts and long trousers; use mosquito repellents (DEET, picaridin) on exposed skin; fit screens on windows and doors; use mosquito coils or vaporisers; sleep under insecticide-treated bed nets, including children and anyone resting during the day.
3. Travellers to dengue areas: check outbreak news before travel, carry and use repellent, stay in screened or air-conditioned rooms, and watch for fever for two weeks after return, telling the doctor about the travel.
4. Seek care early: anyone with sudden high fever, headache, pain behind the eyes, muscle and joint pain or rash should visit the nearest health centre for a test. Danger signs needing immediate hospital care: severe abdominal pain, persistent vomiting, bleeding from gums or nose, blood in vomit, stool or urine, difficult breathing, restlessness or drowsiness, cold clammy skin.
5. Treatment at home: take paracetamol only - avoid aspirin, ibuprofen and other NSAIDs (they increase bleeding); drink plenty of fluids (ORS, juices, soups); rest; follow up for platelet counts as advised.
6. Prevent spread: a person with dengue should rest under a bed net so mosquitoes do not bite and carry the virus to others; report cases so the health team can act in the neighbourhood.', null, '[{"point": "Eliminate breeding sites: empty, cover and clean water containers weekly, dispose of tyres, cans and coconut shells, clean drains/ gutters, change flower-vase water; community clean-up, larvicides, fogging during outbreaks", "marks": 4}, {"point": "Personal protection: long sleeves and trousers, mosquito repellent (DEET etc.), window/ door screens, bed nets for daytime sleepers, especially at dawn and dusk; travellers protect themselves and check local outbreaks", "marks": 3}, {"point": "Seek care early for fever; danger signs (abdominal pain, vomiting, bleeding, breathlessness, lethargy); avoid aspirin/ NSAIDs - use paracetamol, drink fluids; patients use bed nets to prevent spread; report cases", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2019-case2', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'mcq', 'Which ion combines with calcium to form hydroxyapatite, the main mineral of bone matrix?', null, 'Bone mineral is hydroxyapatite, a calcium phosphate, Ca10(PO4)6(OH)2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Iron', false, 1), ('B', 'Phosphate', true, 2), ('C', 'Chloride', false, 3), ('D', 'Sodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most of the bilirubin in the body comes from the breakdown of', null, 'About 80% of bilirubin comes from haem of senescent red cells broken down in the reticulo-endothelial system (spleen); the liver conjugates and excretes it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plasma albumin', false, 1), ('B', 'Haemoglobin from old red blood cells', true, 2), ('C', 'Nuclei of white blood cells', false, 3), ('D', 'Bile salts in the intestine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the WHO, anaemia in an adult man is classed as moderate when the haemoglobin concentration is', null, 'WHO bands for men: mild 11.0-12.9, moderate 8.0-10.9, severe below 8.0 g/dL (non-pregnant women: mild 11.0-11.9).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13.0-17.0 g/dL', false, 1), ('B', 'Below 8.0 g/dL', false, 2), ('C', '11.0-12.9 g/dL', false, 3), ('D', '8.0-10.9 g/dL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which measure of spread is expressed in the same units as the measured results?', null, 'SD has the units of the data (e.g. IU/L); variance is in squared units and the CV is a percentage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coefficient of variation', false, 1), ('B', 'Chi-square value', false, 2), ('C', 'Standard deviation', true, 3), ('D', 'Variance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a benefit of the normal intestinal flora to the host?', null, 'Gut bacteria make vitamin K and some B vitamins and compete with pathogens (colonisation resistance).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Synthesis of vitamin K', true, 1), ('B', 'Production of exotoxins', false, 2), ('C', 'Invasion of the intestinal wall', false, 3), ('D', 'Suppression of antibody production', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT one of Koch''s postulates?', null, 'Koch''s postulates say nothing about Gram reaction; the fourth postulate is re-isolation of the same organism from the inoculated animal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The organism must be isolated and grown in pure culture', false, 1), ('B', 'The organism must stain Gram-positive', true, 2), ('C', 'The organism must be found in every case of the disease', false, 3), ('D', 'The pure culture must cause the same disease when inoculated into a healthy susceptible animal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The method of choice for sterilising heat-labile solutions such as serum or antibiotic solutions is', null, 'Filtration through a 0.22 µm membrane removes bacteria without heat, so heat-labile solutions are not damaged.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Membrane filtration (0.22 µm)', true, 1), ('B', 'Incineration', false, 2), ('C', 'Hot air oven', false, 3), ('D', 'Autoclaving', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following body sites normally carries a resident microbial flora?', null, 'The colon has the largest normal flora; blood, CSF and bladder urine are normally sterile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cerebrospinal fluid', false, 1), ('B', 'Blood', false, 2), ('C', 'Large intestine', true, 3), ('D', 'Urinary bladder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of biological safety cabinet protects the worker, the environment and the specimen (product)?', null, 'Class II cabinets have an inward airflow (worker) and HEPA-filtered downflow and exhaust (product and environment); Class I protects only the worker and environment; a clean bench protects only the product.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clean bench (horizontal laminar flow)', false, 1), ('B', 'Chemical fume hood', false, 2), ('C', 'Class I', false, 3), ('D', 'Class II', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

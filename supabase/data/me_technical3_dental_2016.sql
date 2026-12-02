-- ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'dental-surgery', 'Dental Surgery' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'dental-surgery') is null then raise exception 'unknown specialisation dental-surgery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamin that is useful in treatment of cancer is', null, 'Vitamin A derivatives (retinoids such as all-trans retinoic acid) are used in cancer treatment, e.g. acute promyelocytic leukaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin D', false, 1), ('B', 'Vitamin E', false, 2), ('C', 'Vitamin A', true, 3), ('D', 'Vitamin K', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the adhesive and the adherent are compatible, which means good wetting, the contact angle tends to be', null, 'Good wetting means the adhesive spreads on the surface: a low contact angle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low', true, 1), ('B', 'High', false, 2), ('C', 'Medium', false, 3), ('D', 'Unpredictable', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When plaster or stone (calcium sulphate hemihydrates) is heated to above 130°C to 200°C, it produces a product that maybe represented by a formula:', null, 'Above about 130-200 °C the hemihydrate loses its remaining water and becomes anhydrite, CaSO4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(CaSO4)2.H2O', false, 1), ('B', 'CaSO4', true, 2), ('C', '(CaSO4)2', false, 3), ('D', 'CaSO4.H2O', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A skin lesion that is fluid filled raised area of more than 5 mm is called', null, 'A bulla is a fluid-filled blister larger than about 5 mm; a vesicle is smaller.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bulla', true, 1), ('B', 'Papule', false, 2), ('C', 'Pustule', false, 3), ('D', 'Vesicle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug that might cause Reye Syndrome in children younger than 12 years age is', null, 'Aspirin given to children with viral illness is linked with Reye syndrome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cisplatin', false, 1), ('B', 'Aspirin', true, 2), ('C', 'Paracetamol', false, 3), ('D', 'Ibuprofen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement about early dental development is INCORRECT?', null, 'In the cap stage the inner enamel epithelium (columnar) and outer enamel epithelium (cuboidal) differ - so b is incorrect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'In the cap stage the inner and outer enamel epithelial cells are completely alike.', true, 1), ('B', 'Cap stage is accomplished by unequal growth in different parts.', false, 2), ('C', 'The transition from cap stage to bell stage is particularly marked by the full differentiation of stellate reticulum.', false, 3), ('D', 'The dental papilla and the dental sac develop in the cap stage.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does contribute to the formation of the upper lip?', null, 'The upper lip forms from the two maxillary processes and the merged medial nasal processes (philtrum).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lateral nasal process.', false, 1), ('B', 'First branchial arch.', false, 2), ('C', 'Medial nasal process.', false, 3), ('D', 'Two maxillary processes & medial nasal process.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Immunoglobulin produced locally and protects mucosa is:', null, 'Secretory IgA is made locally by plasma cells in mucosa and protects mucosal surfaces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ig E', false, 1), ('B', 'Ig M', false, 2), ('C', 'Ig A', true, 3), ('D', 'Ig G', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All statements regarding dentinal hypersensitivity (DH) is correct EXCEPT', null, 'Dentinal hypersensitivity peaks around 20-40 years, so ''least between 20-30 years'' is wrong.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Canines and premolars are mostly affected', false, 1), ('B', 'Least between 20-30 years of age', true, 2), ('C', 'Incidence more in questionnaire than clinical study', false, 3), ('D', 'Most common sites are Cervical and Buccal surfaces of teeth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the recommended method for sterilizing metal dental instruments?', null, 'Autoclaving (steam under pressure) at 134 °C for about 3 minutes is the recommended cycle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlorhexidine 5% for 24 hours', false, 1), ('B', 'Steam at 134°C for 3 minutes', true, 2), ('C', 'Steam at 100°C for 5 minutes', false, 3), ('D', 'Boiling water for 30 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In research, if a sample is unrepresentative, this implies that', null, 'An unrepresentative (biased) sample should not be used to generalise to the population.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above', false, 1), ('B', 'the data are not normally distributed', false, 2), ('C', 'the sample should not be used to make inferences about the population', true, 3), ('D', 'not enough data were collected', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before performing oral surgery on a patient who is taking warfarin, which of the following should be evaluated?', null, 'Warfarin is monitored with the prothrombin time (INR).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clotting time', false, 1), ('B', 'Bleeding time', false, 2), ('C', 'Coagulation time', false, 3), ('D', 'Prothrombin time', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You notice a lesion on the labial alveolar mucosa of the lower right lateral incisor tooth of one of your patients and decide to take a biopsy to send for oral pathology report. Which nerve would require local anaesthesia in order to carry out a pain-free biopsy?', null, 'The mental nerve supplies the labial mucosa and gingiva of the lower anterior teeth and the lower lip.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The mental nerve', true, 1), ('B', 'The incisive nerve', false, 2), ('C', 'The buccal branch of facial nerve', false, 3), ('D', 'Lingual nerve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the extraction of a wisdom tooth, a pregnant woman in the late stage of second trimester faints. In which of the following positions should she be placed?', null, 'Left lateral position relieves pressure of the uterus on the inferior vena cava (supine hypotension).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Supine, head up', false, 1), ('B', 'Supine, head down', false, 2), ('C', 'Left lateral', true, 3), ('D', 'Supine, horizontal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'History of excessive thirst, hunger, micturition during nights and recent loosening of teeth usually indicate that the patient is suffering from', null, 'Polydipsia, polyphagia, nocturia and periodontal breakdown suggest diabetes mellitus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypertension', false, 1), ('B', 'Glomerulonephritis', false, 2), ('C', 'Hypothyroidism', false, 3), ('D', 'Diabetes mellitus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the primary cause of periodontal disease?', null, 'Dental plaque (bacterial biofilm) is the primary cause; the others are modifying factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plaque', true, 1), ('B', 'Occlusal trauma', false, 2), ('C', 'Vitamin deficiency', false, 3), ('D', 'Systemic disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A successful infraorbital nerve block will produce anaesthesia of the', null, 'Infraorbital block numbs maxillary incisors and canine, labial gingiva, upper lip and lateral nose - not the palate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maxillary anterior teeth , labial gingiva, upper lip and anterior hard palate', false, 1), ('B', 'Maxillary anterior teeth', false, 2), ('C', 'Maxillary anterior teeth , labial gingiva and upper lip', true, 3), ('D', 'Maxillary anterior teeth and labial gingiva', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a patient with a normal healthy mouth, you would expect the mucosa covering the alveolar process supporting the mandibular teeth to be', null, 'In the mandible the attached gingiva is above the mucogingival junction (pink) and the alveolar mucosa below it (red).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'red on both sides of the mucogingival junction', false, 1), ('B', 'red below the mucogingival junction and light pink above it', true, 2), ('C', 'light pink below the mucogingival junction and red above it', false, 3), ('D', 'light pink in colour on both sides of the mucogingival junction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Skin over the prominence of the cheek is supplied by', null, 'The zygomaticofacial nerve supplies the skin over the prominence of the cheek.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zygomaticotemporal', false, 1), ('B', 'Infra trochlear', false, 2), ('C', 'Zygomaticofacial', true, 3), ('D', 'Auriculotemporal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common clinical sign of occlusal trauma is', null, 'Increasing tooth mobility is the most common clinical sign of trauma from occlusion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cracks on enamel', false, 1), ('B', 'Abrasion of teeth', false, 2), ('C', 'Wear facets', false, 3), ('D', 'Mobility of teeth', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The frequency of bacteremia is highest with', null, 'Tooth extraction gives the highest frequency of bacteraemia among these procedures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Root canal therapy', false, 1), ('B', 'Pulpectomy', false, 2), ('C', 'Scaling', false, 3), ('D', 'Extractions', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'House and Brackmann test is used to evaluate the function of', null, 'The House-Brackmann scale grades facial nerve function.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trigeminal nerve', false, 1), ('B', 'Trochlear nerve', false, 2), ('C', 'Facial nerve', true, 3), ('D', 'Hypoglossal nerve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 4-year-old child has a normal complement of primary teeth, but they are grey and exhibit extensive occlusal and incisal wear. Radiographic examination indicates extensive deposits of secondary dentin in these teeth. Most likely this condition is', null, 'Grey-blue, rapidly worn primary teeth with obliterated pulps (excess dentine) = dentinogenesis imperfecta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neonatal hypoplasia', false, 1), ('B', 'Dentinogenesis imperfecta', true, 2), ('C', 'Amelogenesis imperfecta', false, 3), ('D', 'Cleidocranial dysplasia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following about dental caries and the factors that cause it.

a) What do you mean by dental caries? (1 mark)', 'a) Dental caries is a multifactorial, microbial disease of the calcified tissues of the teeth in which acids produced by plaque bacteria fermenting dietary carbohydrates demineralise the inorganic part and then break down the organic part of the tooth, leading to cavitation.', null, '[{"point": "Definition: microbial disease of the calcified tissues of teeth - demineralisation of the inorganic part and breakdown of the organic part by acids from bacterial fermentation of carbohydrates", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following about dental caries and the factors that cause it.

b) Name the main bacterial species most commonly associated with the initiation and progression of caries. (2 marks)', 'b) Mutans streptococci (Streptococcus mutans, S. sobrinus) are linked with the initiation of caries on enamel; lactobacilli are linked with progression and deep dentinal (cavitated) caries; Actinomyces species are associated with root-surface caries.', null, '[{"point": "Streptococcus mutans (and S. sobrinus) - initiation; Lactobacilli - progression into dentine/cavitated lesions; Actinomyces - root caries", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
  values ('ME', 'short_answer', 'Answer the following about dental caries and the factors that cause it.

c) Draw a labelled Keyes diagram to show how different factors interplay to form dental caries. (2 marks)', 'c) Keyes diagram: three overlapping circles labelled HOST (tooth and saliva), MICROFLORA (cariogenic plaque bacteria) and SUBSTRATE (fermentable carbohydrates in the diet); the shaded central area where all three overlap is labelled CARIES. Newbrun added a fourth factor, TIME, often drawn as a fourth circle or an arrow around the three. Caries occurs only when all factors act together over time.', null, '[{"point": "Three overlapping circles: host (tooth, saliva), microflora (plaque bacteria), substrate (diet, sugars); caries in the common overlap; time added (Newbrun)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define or explain the following terms.

a) Ductility (1 mark)', 'a) Ductility: the ability of a material to undergo large permanent deformation under tensile load, i.e. to be drawn into a wire, before it fractures (gold is the most ductile metal).', null, '[{"point": "Ductility: ability of a material to be drawn into a wire under tensile stress without fracture (permanent deformation in tension)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define or explain the following terms.

b) Malleability (1 mark)', 'b) Malleability: the ability of a material to undergo permanent deformation under compression, i.e. to be hammered or rolled into thin sheets, without rupture (gold, then silver).', null, '[{"point": "Malleability: ability to be hammered or rolled into thin sheets under compressive stress without fracture", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define or explain the following terms.

c) Anchorage (1 mark)', 'c) Anchorage: in orthodontics, the resistance to unwanted tooth movement; the teeth, palate, head or implants that provide the reaction force so that only the planned teeth move (simple, reciprocal, intra-oral, extra-oral, absolute anchorage with mini-implants).', null, '[{"point": "Anchorage (orthodontics): resistance to unwanted tooth movement - the source of resistance to the reaction force of an appliance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define or explain the following terms.

d) Major connector (1 mark)', 'd) Major connector: the rigid unit of a removable partial denture that joins the parts of the denture on one side of the arch to those on the other side, to which all other parts are attached directly or indirectly (e.g. palatal plate or strap, lingual bar, lingual plate).', null, '[{"point": "Major connector: rigid part of a removable partial denture joining the components on one side of the arch to the other (e.g. palatal strap, lingual bar)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define or explain the following terms.

e) Anaphylactic reaction (1 mark)', 'e) Anaphylactic reaction: a sudden, severe, potentially fatal systemic type I hypersensitivity reaction in which an allergen (e.g. penicillin, latex) cross-links IgE on mast cells and basophils, releasing histamine and other mediators; it causes urticaria, angioedema, bronchospasm and hypotension, and is treated with intramuscular adrenaline 0.5 mg (1:1,000) in adults, oxygen and airway support.', null, '[{"point": "Anaphylactic reaction: acute, life-threatening type I (IgE-mediated) hypersensitivity reaction with mast-cell release causing bronchospasm, hypotension, urticaria, angioedema", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on fractures.

a) Define fracture. (1 mark)', 'a) A fracture is a break in the continuity of a bone (or of a tooth), which may be complete or incomplete, simple or compound, caused by trauma or by pathology.', null, '[{"point": "Fracture: a break in the continuity of a bone (or tooth), complete or incomplete", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s3', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on fractures.

b) Briefly describe the various Le Fort maxillofacial fractures. (4 marks)', 'b) Le Fort fractures are the classical patterns of midface (maxillary) fracture, all passing through the pterygoid plates:
Le Fort I (low level, horizontal, Guérin): runs above the root apices, through the lower nasal septum, the lateral and medial walls of the maxillary sinus and the pterygoid plates, separating the tooth-bearing maxilla and palate ("floating palate"); signs - mobile upper dentition, malocclusion, haematoma in the buccal sulcus (Guérin sign).
Le Fort II (pyramidal): runs through the nasal bones, frontal process of the maxilla, medial orbital wall, orbital floor, infraorbital rim near the zygomaticomaxillary suture, lateral maxillary wall and pterygoid plates; the central midface moves as a pyramid ("floating maxilla"); signs - circumorbital bruising, step at the infraorbital margin, paraesthesia of the infraorbital nerve, anterior open bite, possible CSF rhinorrhoea.
Le Fort III (high level, craniofacial dysjunction): runs through the nasofrontal suture, medial orbital wall, orbital floor, lateral orbital wall (frontozygomatic suture) and zygomatic arch, separating the whole facial skeleton from the cranial base ("floating face"); signs - elongated "dish face", gross oedema, bilateral black eyes, CSF rhinorrhoea, mobility of the whole midface.
Fractures may be unilateral, bilateral or mixed levels; management is airway first, then reduction and fixation (mini-plates, IMF).', null, '[{"point": "Le Fort I: horizontal, above the apices through the floor of nose, maxillary sinus and pterygoid plates - floating palate", "marks": 1.5}, {"point": "Le Fort II: pyramidal, through nasal bones, medial orbital wall, orbital floor, infraorbital rim, zygomaticomaxillary suture, pterygoid plates", "marks": 1.5}, {"point": "Le Fort III: craniofacial dysjunction through nasofrontal suture, orbits and zygomatic arches; signs (mobility, dish face, CSF rhinorrhoea, circumorbital bruising)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s3', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You frequently see green stains on children''s teeth.

a) What causes these stains? (1 mark)', 'a) Green stain is an extrinsic stain seen mostly in children with poor oral hygiene. It is caused by chromogenic (fluorescent) bacteria and fungi such as Penicillium and Aspergillus species in the plaque, often retained on remnants of the primary enamel cuticle (Nasmyth''s membrane); breakdown of haemoglobin from bleeding gingiva may add to it.', null, '[{"point": "Chromogenic (fluorescent) bacteria and fungi (e.g. Penicillium, Aspergillus) in plaque/remnants of Nasmyth''s membrane, with poor oral hygiene; also blood pigment breakdown", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s4', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You frequently see green stains on children''s teeth.

b) What is their significance in relation to caries, and how can you differentiate between extrinsic and intrinsic stains? (4 marks)', 'b) Significance: it usually lies on the cervical third of the labial surfaces of the maxillary anterior teeth; the enamel beneath it is often demineralised and rough, so it marks a higher caries risk and poor plaque control; it should be removed carefully (without damaging the softened enamel), followed by fluoride application and oral hygiene instruction.
Extrinsic stains lie on the tooth surface or in the pellicle, come from outside sources (bacteria, tea, coffee, tobacco, chlorhexidine, iron), and are removed by scaling and polishing. Intrinsic stains lie within the enamel or dentine, come from developmental or systemic causes (fluorosis, tetracycline, amelogenesis or dentinogenesis imperfecta) or from inside the tooth (pulp necrosis, haemorrhage, root canal materials); they are not removed by polishing and need bleaching (external or internal), microabrasion, veneers or crowns. Examination after prophylaxis, the site and pattern, and the history help to tell them apart.', null, '[{"point": "Significance: usually on the cervical third of labial surfaces of maxillary anterior teeth; enamel under the stain is often decalcified/rough - higher caries risk, a sign of poor oral hygiene", "marks": 2}, {"point": "Extrinsic: on the surface, removable by scaling/polishing, from external sources; intrinsic: within the tooth structure, not removed by polishing (fluorosis, tetracycline, pulp necrosis, dentinogenesis imperfecta) - needs bleaching/veneers", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-s4', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(i) State the chief complaint(s) of this patient. (1)
(ii) What is the recommended method to brush periodontally diseased teeth? (1)
(iii) What other brushing methods could be recommended to patients? (4) (6 marks)', '(i) Chief complaint: poor appearance and difficulty in chewing - he wants his missing teeth replaced with fixed bridges (FPD) and his damaged teeth crowned.
(ii) For periodontally diseased teeth the modified Bass (sulcular) technique with a soft multitufted brush is recommended: bristles at 45° to the long axis, directed into the gingival sulcus, short vibratory strokes, then a sweep towards the occlusal surface.
(iii) Other methods: Stillman and modified Stillman (gingival massage, recession areas); Charters (bristles towards the occlusal surface - for interdental spaces, bridges and after periodontal surgery); roll (rolling stroke) technique for healthy gingiva; Fones (circular) technique for young children; vertical (Leonard) and horizontal scrub methods for simple use; with interdental brushes, floss and single-tufted brushes for bridges and furcations.', null, '[{"point": "(i) Wants aesthetics and function restored: replacement of missing teeth with FPD and crowns for deteriorated teeth", "marks": 1}, {"point": "(ii) Modified Bass (sulcular) technique with a soft brush", "marks": 1}, {"point": "(iii) Any four with indications: Stillman / modified Stillman, Charters, roll (rolling stroke), Fones (circular - children), horizontal scrub, vertical (Leonard), plus interdental aids", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(iv) How can you assess the effectiveness of oral hygiene in patients? (2)
(v) Mention some adverse effects of adopting improper brushing methods. (4) (6 marks)', '(iv) Use disclosing solution or tablets to show plaque and record it with an index - O''Leary plaque control record (aim below 10-20%), Silness and Löe plaque index, Greene and Vermillion OHI-S - together with gingival and bleeding-on-probing indices; compare scores at each recall visit and watch the patient brush.
(v) Adverse effects: gingival recession, Stillman''s clefts and McCall''s festoons; traumatic gingival ulcers and lacerations; cervical toothbrush abrasion (V-shaped notches, especially on canines and premolars); dentine hypersensitivity; wear of restorations; and, with ineffective brushing, persistent plaque causing caries, gingivitis and periodontitis.', null, '[{"point": "(iv) Disclosing agents and plaque indices (O''Leary plaque control record, Silness-Löe plaque index, OHI-S), gingival and bleeding indices at recall", "marks": 2}, {"point": "(v) Gingival recession and clefts/festoons, cervical abrasion (V-shaped notches), dentine hypersensitivity, gingival laceration/ulceration, plaque left behind (caries, gingivitis)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(vi) Enumerate the functions of the different types of permanent teeth. (5) (5 marks)', 'Incisors: cut (incise) food; give aesthetics and support to the lips; help speech (f, v, th sounds); provide anterior (incisal) guidance in protrusion.
Canines: grasp and tear food; the longest roots give strong anchorage; provide canine guidance that disoccludes the posterior teeth in lateral movements; support the corner of the mouth and facial contour (canine eminence).
Premolars: hold and tear food and help the molars crush it; maintain the vertical dimension and support the cheeks; aesthetics in the smile line.
Molars: main grinding and chewing teeth; maintain the vertical dimension of occlusion and support the face; keep the arch stable (first molar is the key to occlusion).', null, '[{"point": "Incisors: cutting/incising food, aesthetics, phonetics (f, v, th), lip support, guidance", "marks": 1.5}, {"point": "Canines: tearing, canine guidance (protects posterior teeth in lateral movements), facial contour, anchorage", "marks": 1.5}, {"point": "Premolars: holding/tearing and assisting molars in crushing, support of facial height, cheek support", "marks": 1}, {"point": "Molars: grinding/chewing, main support of the vertical dimension of occlusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(vii) Define attachment loss. What are the risk factors for tooth loss in adults? (1+3)
(viii) Mention the normal pocket (sulcus) depth and the pocket depths for the diseased periodontium. (3) (7 marks)', '(vii) Clinical attachment loss is the loss of the periodontal ligament and connective tissue attachment from the root surface, measured with a probe as the distance from the cemento-enamel junction to the base of the pocket (pocket depth + recession).
Risk factors for tooth loss in adults: dental caries and its sequelae; periodontitis; tobacco smoking and chewing; diabetes mellitus and other systemic disease; poor oral hygiene and irregular dental visits; increasing age; low socio-economic status and poor access to care; trauma; failed restorations, root fractures and failed root canal treatment.
(viii) Normal gingival sulcus: about 1-3 mm on probing (histologically about 0.5-2 mm). A probing depth above 3 mm with apical migration of the junctional epithelium is a periodontal pocket: about 4-5 mm moderate (early/moderate periodontitis) and 6 mm or more deep (advanced periodontitis). A gingival (pseudo) pocket is deepened by gingival enlargement without attachment loss.', null, '[{"point": "(vii) Attachment loss: loss of periodontal connective tissue attachment measured from the cemento-enamel junction to the base of the pocket", "marks": 1}, {"point": "(vii) Risk factors: caries, periodontitis, smoking/tobacco, diabetes, poor oral hygiene, age, low income/education and access to care, trauma, prosthetic and restorative failures", "marks": 3}, {"point": "(viii) Normal sulcus 1-3 mm (histologic ~0.5-2 mm); pocket > 3 mm is pathological: 4-5 mm moderate, ≥ 6 mm deep; pseudo vs true pockets", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(ix) What are the possible causes of tooth discolouration? How would you treat discolouration arising from within the tooth? (4+3) (7 marks)', 'Causes - Extrinsic: tea, coffee, red wine, tobacco and doma (areca nut) use, chlorhexidine, chromogenic bacteria (green, black, orange stains), metallic salts such as iron.
Intrinsic: pulp necrosis or pulp haemorrhage after trauma; materials left in the pulp chamber (sealer, gutta-percha, silver points) and amalgam restorations; calcific metamorphosis; internal resorption (pink spot); fluorosis; tetracycline staining; amelogenesis and dentinogenesis imperfecta; ageing (secondary dentine) and systemic conditions (e.g. neonatal jaundice).
Treatment of discolouration from within the tooth: for root-treated teeth such as 11, 13 and 22, check the root filling, then internal (walking) bleaching - remove the pulp-chamber contents, place a 2 mm cervical barrier (GIC) over the root filling, seal sodium perborate (with water or hydrogen peroxide) in the chamber and renew every few days, then restore with composite; for vital teeth, external (at-home or in-office) bleaching with carbamide or hydrogen peroxide; microabrasion or resin infiltration for superficial defects; composite or porcelain veneers or full crowns when bleaching fails.', null, '[{"point": "Extrinsic causes: tea, coffee, tobacco, chlorhexidine, chromogenic bacteria, iron", "marks": 1}, {"point": "Intrinsic causes: pulp necrosis/haemorrhage, root canal materials and restorations (amalgam), fluorosis, tetracycline, amelogenesis/dentinogenesis imperfecta, ageing, trauma, internal resorption", "marks": 3}, {"point": "Treatment of intrinsic discolouration: internal (walking) bleaching of root-filled teeth (sodium perborate/hydrogen peroxide with a cervical seal), external/vital bleaching, microabrasion/ resin infiltration, composite or porcelain veneers, crowns", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(x) Classify dental alloys and mention the gold composition (%) in each class. How does this differ from the revised classification of alloys for fixed prosthodontics by the American Dental Association Council on Scientific Affairs? (5)
(xi) Enumerate the composition of dental ceramic. (3) (8 marks)', '(x) Classical classification of gold casting alloys (ADA Specification No. 5, by hardness and use), with approximate gold content (textbook values differ slightly):
Type I - soft (small inlays, low-stress areas): about 83-87% gold.
Type II - medium (inlays and onlays): about 77-80% gold.
Type III - hard (crowns, onlays, bridge pontics): about 75-78% gold.
Type IV - extra hard (partial denture frameworks, long-span bridges, clasps): about 65-75% gold.
Gold content falls, and copper, silver, palladium and platinum rise, from Type I to IV, so hardness and strength increase.
The revised ADA (Council on Scientific Affairs) classification for fixed prosthodontics is based on noble-metal content instead of hardness: high noble alloys - at least 60% noble metal (gold + platinum group) with at least 40% gold; noble alloys - at least 25% noble metal with no gold requirement; predominantly base-metal alloys - less than 25% noble metal (Ni-Cr, Co-Cr); titanium and its alloys form a separate group. So the new system is about composition and cost, while the old one was about hardness and use.
(xi) Dental (feldspathic) porcelain: feldspar (potash and soda feldspar, about 75-85%) - forms the glassy matrix and leucite; quartz/silica (about 12-22%) - strengthening filler; kaolin (0-5%) - binder (little in modern porcelain); glass modifiers and fluxes (Na2O, K2O, CaO, borax) - lower the firing temperature; opacifiers (zirconium, tin or titanium oxides); colour pigments (metal oxides: iron, chromium, cobalt, titanium); alumina in aluminous porcelain for strength.', null, '[{"point": "(x) Old ADA Specification No. 5 by hardness: Type I soft (about 83-87% gold), Type II medium (about 77-80%), Type III hard (about 75-78%), Type IV extra-hard (about 65-75%); gold content falls and hardness rises from I to IV", "marks": 3}, {"point": "(x) Revised ADA classification by noble-metal content: high noble (≥ 60% noble, ≥ 40% gold), noble (≥ 25% noble, no gold minimum), predominantly base metal (< 25% noble); titanium separate", "marks": 2}, {"point": "(xi) Feldspar (75-85%), quartz/silica (12-22%), kaolin (0-5%), glass modifiers/fluxes (Na2O, K2O, borax), opacifiers (ZrO2, SnO2, TiO2), pigments (metal oxides)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["FLAGGED: gold content of Type I-IV casting golds given as textbook ranges (sources differ) - dental expert to confirm. ADA noble-metal classification checked: ANSI/ADA Specification No. 5 preview (https://webstore.ansi.org/preview-pages/ADA/preview_ANSI+ADA+Specification+No.+5-1997.pdf).", "Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(xii) What is the most advanced method to replace a lost tooth? (2)
(xiii) How can you prevent the formation of ledges in endodontic practice? (1)
(xiv) Name some main causes of root canal treatment (RCT) failure. (3) (6 marks)', '(xii) The most advanced method is a root-form titanium (or zirconia) dental implant that osseointegrates in the jaw and carries an implant-supported crown or bridge; it replaces the root as well as the crown, preserves bone and does not need preparation of neighbouring teeth - suitable here (e.g. for 45, 46) once the periodontal disease is controlled.
(xiii) Ledges are prevented by straight-line access, an accurate working length, pre-curving small stainless-steel files, keeping patency, using files in sequence without skipping sizes, copious irrigation and lubrication, never forcing a file, and crown-down shaping with flexible NiTi instruments.
(xiv) Causes of RCT failure: persistent or new intraradicular infection (e.g. Enterococcus faecalis); missed or untreated canals; inadequate cleaning and shaping; poor obturation (short, overextended, voids); coronal leakage from a poor or delayed coronal restoration; procedural errors - ledges, perforations, separated instruments, zips; vertical root fracture; extraradicular infection or cysts; combined endodontic-periodontal lesions.', null, '[{"point": "(xii) Osseointegrated dental implant with an implant-supported crown (with indications/benefits)", "marks": 2}, {"point": "(xiii) Straight-line access, pre-curved small files, patency, sequential sizes, irrigation/lubrication, no forcing, crown-down/NiTi rotary", "marks": 1}, {"point": "(xiv) Missed canals, poor cleaning/shaping, inadequate obturation, coronal leakage, procedural errors (ledges, perforation, separated instruments), persistent infection (E. faecalis), vertical root fracture, periodontal involvement", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A patient comes to the dental clinic wanting the aesthetics and function of his mouth restored; his mouth is badly deteriorated because of a long history of careless oral hygiene. He has consulted many dentists but refused their treatment plans, insisting on replacing his missing teeth with fixed partial dentures (FPD) and crowning the deteriorated teeth. On examination (FDI notation): 18, 28, 46 and 45 are missing; wear facets on 23, 24, 34, 35; deep pockets around 16, 26, 36, 47; 21 and 23 are discoloured; 11, 13 and 22 are endodontically treated.

(xv) Outline your treatment plan for this patient in sequential order. (5) (5 marks)', '1) Preliminary/systemic phase: full medical and dental history, clinical charting, periodontal chart, OPG and periapical radiographs, vitality tests, study models; relieve any pain; explain to the patient (informed consent) that crowns and bridges on teeth with active periodontal disease will fail, so disease control must come first.
2) Hygienic (phase I) therapy: oral hygiene instruction with modified Bass brushing and interdental aids, motivation; full-mouth scaling and root planing, especially 16, 26, 36 and 47 with deep pockets; treat caries; extract any hopeless teeth; diet and tobacco counselling. Re-evaluate after 4-6 weeks.
3) Corrective (surgical and endodontic) phase: periodontal flap surgery or regenerative procedures where pockets persist; check the root fillings of 11, 13 and 22 and retreat if periapical disease is present; internal bleaching of root-filled discoloured teeth and vital bleaching of 21 and 23 (after checking vitality); occlusal analysis of the wear facets on 23, 24, 34, 35 and an occlusal splint/night guard if bruxism.
4) Restorative/prosthetic phase: post-and-core and crowns for the weakened root-filled anterior teeth; replace 45 and 46 with implant-supported crowns (preferred) or an FPD if the abutments are periodontally sound; 18 and 28 need no replacement.
5) Maintenance phase: supportive periodontal therapy and recall every 3 months, reinforcement of oral hygiene, check restorations and occlusion.', null, '[{"point": "Systemic/urgent phase: history, investigations (OPG, IOPAs, vitality tests, periodontal charting), relief of pain, counselling about why FPD alone is not advisable yet", "marks": 1}, {"point": "Hygienic (disease control) phase: OHI and motivation, scaling and root planing (16, 26, 36, 47), caries control, extraction of hopeless teeth; re-evaluation after 4-6 weeks", "marks": 1.5}, {"point": "Corrective phase: periodontal surgery if pockets persist; re-evaluate RCT of 11, 13, 22 (retreat if needed); bleaching of discoloured 21, 23; occlusal analysis and night guard for wear facets", "marks": 1.5}, {"point": "Prosthetic phase: implants or FPD for 45, 46 (44-47 bridge only if abutments are sound), crowns/posts on root-filled teeth; 18, 28 not replaced; maintenance recall every 3 months", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case1', 8, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(i) How would you proceed to examine this patient before reaching a diagnosis? (3)
(ii) What is the differential diagnosis of such a case? (5) (8 marks)', '(i) Examination: take a full history - onset, duration and growth of the swelling, pain, bleeding, numbness, loose teeth, ill-fitting denture, nasal blockage or discharge, weight loss; habits (tobacco smoking or chewing, doma/betel quid, alcohol); medical history. Extra-oral examination: facial asymmetry, skin, eyes, cranial nerves (infraorbital paraesthesia) and palpation of the submandibular and cervical lymph nodes (size, consistency, fixity). Intra-oral examination: site, size, shape, colour, surface, margins (everted, rolled), base (indurated), fixity, bleeding on touch, mobility of adjacent teeth and extension to the vestibule and sinus. Investigations: incisional biopsy for histopathology; OPG, CT or MRI of the maxilla and neck; chest radiograph; blood tests (haemogram, sugar, viral markers before surgery).
(ii) Differential diagnosis: squamous cell carcinoma of the maxillary alveolus/palate (most likely); minor salivary gland malignancy (adenoid cystic carcinoma, mucoepidermoid carcinoma, polymorphous adenocarcinoma); verrucous carcinoma; non-Hodgkin lymphoma; mucosal malignant melanoma; carcinoma of the maxillary sinus extending into the mouth; deep fungal infection such as mucormycosis or aspergillosis; granulomatosis with polyangiitis; necrotising sialometaplasia; tuberculous ulcer.', null, '[{"point": "(i) History (onset, duration, habits - tobacco, doma/betel quid, alcohol, dentures, weight loss, systemic), extra-oral exam (face, lymph nodes, cranial nerves), intra-oral exam (site, size, margins, base, induration, bleeding, teeth mobility), investigations (biopsy, OPG/CT, blood tests)", "marks": 3}, {"point": "(ii) Squamous cell carcinoma; minor salivary gland malignancy (adenoid cystic, mucoepidermoid, polymorphous adenocarcinoma); verrucous carcinoma; lymphoma; malignant melanoma; maxillary sinus carcinoma; deep fungal infection (mucormycosis); granulomatosis with polyangiitis; necrotising sialometaplasia; tuberculous ulcer", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(iii) What is the clinical presentation of such a lesion? (5)
(iv) What is your final diagnosis of this lesion? (2) (7 marks)', '(iii) Oral squamous cell carcinoma usually presents in an older person as a painless (early) non-healing ulcer or an exophytic fungating, cauliflower-like or verrucous mass with red and white areas; the ulcer has raised, rolled and everted margins and an indurated base, bleeds easily and is fixed to the underlying bone. On the alveolus it causes loosening of teeth, non-healing sockets and an ill-fitting denture; spread to the maxilla and sinus causes nasal obstruction, bleeding or infraorbital numbness. Regional lymph nodes become hard, painless and later fixed. Late features are pain, trismus, difficulty in eating, foul smell and weight loss.
(iv) Final (provisional) diagnosis: squamous cell carcinoma of the left maxillary alveolus and palate - to be confirmed by incisional biopsy and histopathology (a minor salivary gland malignancy is the main alternative).', null, '[{"point": "(iii) Painless at first, non-healing ulcer or exophytic fungating/cauliflower mass, red-white areas, rolled everted margins, indurated base, bleeds on touch, fixed; loose teeth, ill-fitting denture, paraesthesia, nasal signs; enlarged hard fixed nodes; late pain, trismus, weight loss", "marks": 5}, {"point": "(iv) Squamous cell carcinoma of the left maxillary alveolus and palate (provisional, to be confirmed by biopsy)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["FLAGGED: provisional diagnosis (squamous cell carcinoma; minor salivary gland malignancy also possible) - dental expert to confirm the expected answer.", "Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(v) Which lymphatic drainage is affected by such a lesion? (2)
(vi) What are the implicated causative factors for such a fungating growth? (4)
(vii) Name the possible virus that could be linked to such a lesion. (2) (8 marks)', '(v) The upper alveolus and palate drain mainly to the submandibular lymph nodes (via facial/buccal nodes) and on to the upper deep cervical nodes (jugulodigastric); the posterior palate also drains to the retropharyngeal nodes. Bilateral spread is possible from midline palatal lesions.
(vi) Causative and risk factors: tobacco in any form (smoking, chewing, khaini); areca nut and betel quid (doma) chewing, especially with tobacco; alcohol (acts with tobacco); chronic mechanical irritation from sharp teeth or ill-fitting dentures; poor oral hygiene; nutritional deficiencies (iron, vitamins A, C, E); immunosuppression; human papillomavirus infection; potentially malignant disorders such as leukoplakia, erythroplakia and oral submucous fibrosis; advancing age.
(vii) Human papillomavirus, especially high-risk types HPV 16 and 18 (strongest link with oropharyngeal cancer); Epstein-Barr virus is linked with lymphomas and nasopharyngeal carcinoma that can present in the palate.', null, '[{"point": "(v) Submandibular nodes (and buccal/facial), upper deep cervical (jugulodigastric) nodes; retropharyngeal nodes from the posterior palate", "marks": 2}, {"point": "(vi) Tobacco (smoking and chewing), areca nut/betel quid (doma), alcohol (synergy), chronic irritation (sharp teeth, dentures), poor oral hygiene, nutritional deficiency (iron, vitamins A, C), immunosuppression, potentially malignant disorders (leukoplakia, erythroplakia, OSMF), HPV, ageing", "marks": 4}, {"point": "(vii) Human papillomavirus (HPV 16, 18); also Epstein-Barr virus (lymphoma, nasopharyngeal carcinoma)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(viii) Define biopsy. What are its types? (1+5) (6 marks)', 'Biopsy is the removal of a piece of living tissue from the body for microscopic (histopathological) examination to establish a diagnosis.
Types: incisional biopsy - a representative wedge from the edge of a large lesion including normal tissue (the choice for this suspected malignancy); excisional biopsy - removal of the whole small lesion with a margin; punch biopsy - a circular core with a punch; fine-needle aspiration cytology (FNAC) - for lymph nodes and deep swellings; core-needle (Tru-cut) biopsy - a cylinder of tissue from deep masses; brush (exfoliative) cytology - screening of surface cells; frozen section - rapid diagnosis during surgery to check margins; open (surgical) biopsy of deep lesions or nodes.', null, '[{"point": "Biopsy: removal of living tissue from the body for microscopic (histopathological) diagnosis", "marks": 1}, {"point": "Types: incisional, excisional, punch, aspiration (FNAC), core needle (Tru-cut), brush/exfoliative cytology, frozen section, open/surgical; with indications", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(ix) What is the difference between a lump and neoplasia? (6) (6 marks)', 'A lump is a clinical, descriptive term for any localised swelling or mass found on examination. It does not imply a cause: it may be inflammatory (abscess, granuloma), cystic (mucocele, odontogenic cyst), hyperplastic or reactive (fibrous epulis, pyogenic granuloma, denture hyperplasia), traumatic (haematoma), developmental (torus) or neoplastic. Many lumps regress when the cause is removed.
Neoplasia (a neoplasm, tumour) is a pathological term for an abnormal mass of tissue whose growth exceeds and is not coordinated with that of normal tissue and continues in the same excessive manner after the stimulus that caused it has stopped (Willis). It is autonomous and usually monoclonal, arising from genetic changes; it may be benign (slow, encapsulated, no spread - e.g. pleomorphic adenoma) or malignant (invasive, may metastasise - e.g. squamous cell carcinoma).
So every neoplasm presents as a lump, but not every lump is a neoplasm; the distinction is made by history, behaviour and, finally, histopathology (biopsy).', null, '[{"point": "Lump: a clinical, descriptive term for any localised swelling - inflammatory, cystic, hyperplastic, traumatic or neoplastic", "marks": 2}, {"point": "Neoplasia: abnormal mass of tissue whose growth is excessive, uncoordinated and persists after the stimulus stops (autonomous, monoclonal), benign or malignant", "marks": 2}, {"point": "Differences: cause, growth pattern, persistence, histology, behaviour (invasion/metastasis); every neoplasm is a lump but not every lump is a neoplasm; examples", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(x) What are the common sites for oral malignancy? (5) (5 marks)', 'Common sites of oral cancer: lateral border and ventral surface of the tongue (the commonest site in Western countries); floor of the mouth; buccal mucosa and gingivobuccal sulcus (the commonest site in South Asian populations who keep a tobacco or areca-nut quid in the cheek); lower lip vermilion (sun exposure, pipe smoking); gingiva and alveolar ridge (upper and lower); retromolar trigone; soft palate and the oropharynx (HPV-related). The dorsum of the tongue and hard palate are less common sites.', null, '[{"point": "Lateral border and ventral surface of the tongue (most common in the West), floor of the mouth", "marks": 2}, {"point": "Buccal mucosa and gingivobuccal sulcus (commonest where tobacco/areca quid is chewed), lower lip vermilion, alveolar ridge/gingiva, retromolar trigone, soft palate", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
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
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(xi) Define ulcer. What are the common recurrent ulcers of the mouth? (5) (5 marks)', 'An ulcer is a breach in the continuity of the epithelium (covering or lining) that exposes the underlying connective tissue, usually with inflammation; an erosion is a partial-thickness loss.
Common recurrent oral ulcers: recurrent aphthous stomatitis - minor aphthae (under 10 mm, heal in 1-2 weeks without scarring, non-keratinised mucosa), major aphthae (over 10 mm, deep, last weeks and scar) and herpetiform ulceration (crops of many 1-2 mm ulcers); recurrent herpes simplex infection (herpes labialis on the lip, intra-oral recurrent herpes on keratinised mucosa such as the palate and attached gingiva); Behçet''s disease (oral, genital and eye lesions); erythema multiforme; recurrent traumatic ulcers; and aphthous-like ulcers with systemic disease (iron, folate or B12 deficiency, coeliac disease, Crohn''s disease, HIV).', null, '[{"point": "Ulcer: a break in the continuity of the epithelium exposing the underlying connective tissue", "marks": 1}, {"point": "Recurrent aphthous stomatitis - minor, major, herpetiform (features)", "marks": 2}, {"point": "Recurrent herpes simplex (herpes labialis, intra-oral on keratinised mucosa), Behçet''s disease, erythema multiforme, recurrent traumatic ulcers, ulcers with systemic disease (Crohn''s, coeliac, haematinic deficiency)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 74-year-old woman has been directed by the receptionist to the oral surgery clinic for the diagnosis and treatment of an ulcerated, irregularly shaped fungating mass on the left palate and alveolar ridge involving the upper vestibule. The lesion has been mostly painless, has been present for the past several months and has been expanding slowly. Your oral surgeon is on leave and you must manage this case.

(xii) How would you manage/treat this case? (5) (5 marks)', '1) Explain the findings sensitively to the patient and family and obtain consent; do not delay.
2) Take an incisional biopsy under local anaesthesia from the margin of the lesion (avoiding the necrotic centre) and send it for histopathology; arrange FNAC of any palpable neck node.
3) Refer urgently to the oral and maxillofacial / head-and-neck oncology team; plan in a multidisciplinary meeting (surgeon, oncologist, radiologist, pathologist, prosthodontist).
4) Staging: CT or MRI of the maxilla, sinuses and neck, chest imaging, blood tests; TNM staging and assessment of fitness for surgery at age 74.
5) Treatment for squamous cell carcinoma: surgical resection with clear margins (partial or subtotal maxillectomy) with neck dissection when nodes are involved or at risk; rehabilitation with a surgical obturator or flap reconstruction; post-operative radiotherapy or chemoradiotherapy for advanced or high-risk disease. Before radiotherapy, extract teeth with poor prognosis and start fluoride care to prevent osteoradionecrosis and radiation caries.
6) Supportive care: stop tobacco, areca nut and alcohol; nutrition support; pain control; palliative care if the disease is not curable.
7) Follow-up: regular review (every 1-3 months in the first two years) for recurrence and new primary tumours.', null, '[{"point": "Explain and counsel; urgent incisional biopsy under LA; refer to oral and maxillofacial/head-and-neck oncology team (multidisciplinary)", "marks": 1.5}, {"point": "Staging: CT/MRI of maxilla and neck, chest imaging; TNM staging; fitness for surgery", "marks": 1}, {"point": "Treatment: surgical resection (partial/subtotal maxillectomy with clear margins) with neck dissection as indicated; obturator or reconstruction; adjuvant radiotherapy or chemoradiotherapy for advanced disease", "marks": 1.5}, {"point": "Supportive and follow-up: pre-radiotherapy dental care, stop tobacco/areca, nutrition, pain control, palliative care if inoperable, regular review for recurrence", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Dental Surgery", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2016-case2', 8, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The setting reaction of zinc phosphate cement is', null, 'Phosphoric acid reacts with zinc oxide (acid-base, exothermic) to form a zinc phosphate matrix.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a free-radical polymerisation', false, 1), ('B', 'an acid-base reaction', true, 2), ('C', 'a chelation reaction with eugenol', false, 3), ('D', 'an addition polymerisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with microfilled composites, hybrid composites have', null, 'Hybrids mix fine and microfine fillers, giving high filler loading and strength; microfills polish best but are weaker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'higher filler content and greater strength', true, 1), ('B', 'greater polymerisation shrinkage because of less filler', false, 2), ('C', 'lower filler content and lower strength', false, 3), ('D', 'no inorganic filler', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '5% sodium fluoride varnish contains fluoride at about', null, '5% NaF varnish = 2.26% fluoride = 22,600 ppm (1.23% APF gel is 12,300 ppm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22,600 ppm', true, 1), ('B', '12,300 ppm', false, 2), ('C', '5,000 ppm', false, 3), ('D', '1,000 ppm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the international (ISO 32) colour code for medical gas cylinders, nitrous oxide cylinders are coloured', null, 'Nitrous oxide is blue (oxygen white, medical air white/black, CO2 grey).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'white', false, 1), ('B', 'grey', false, 2), ('C', 'black', false, 3), ('D', 'blue', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The storage form of glucose in the liver and skeletal muscle is', null, 'Animals store glucose as glycogen; starch and cellulose are plant polysaccharides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'starch', false, 1), ('B', 'cellulose', false, 2), ('C', 'lactose', false, 3), ('D', 'glycogen', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Typhoid (enteric) fever is caused by', null, 'Salmonella enterica serovar Typhi causes typhoid fever.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella Typhi', true, 1), ('B', 'Vibrio cholerae', false, 2), ('C', 'Shigella dysenteriae', false, 3), ('D', 'Escherichia coli', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

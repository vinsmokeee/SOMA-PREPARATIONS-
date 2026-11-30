-- ME Paper III (Technical, Optometry): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'optometry', 'Optometry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'optometry') is null then raise exception 'unknown specialisation optometry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term "modulus of elasticity" is often used in relation to contact lenses. What does this term refer to?', null, 'Modulus = stiffness: how the lens flexes and drapes on the cornea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lens resistance to microbial growth', false, 1), ('B', 'Lens ability to correct astigmatism', false, 2), ('C', 'Lens flexibility and how it conforms to the eye', true, 3), ('D', 'Lens permeability to oxygen and moisture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which diagnostic technique is often used to visualize the retina and its detachment, using a colored dye injected into a vein in the arm?', null, 'Fluorescein angiography uses IV fluorescein dye.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electroretinography (ERG)', false, 1), ('B', 'Optical coherence tomography (OCT)', false, 2), ('C', 'B-scan ultrasound (USG)', false, 3), ('D', 'Fluorescein angiography (FFA)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What optical device used by individuals with low vision combines a telescope for distance viewing in the upper portion with a near-vision magnifier in the lower portion?', null, 'Bioptic telescope.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monocular telescope', false, 1), ('B', 'Perimeter', false, 2), ('C', 'Fresnel prism', false, 3), ('D', 'Bioptic telescope', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which retinal disease, often associated with aging, leads to central vision loss while peripheral vision remains intact, resulting in difficulty reading and recognizing faces?', null, 'Age-related macular degeneration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glaucoma', false, 1), ('B', 'Diabetic retinopathy', false, 2), ('C', 'Macular degeneration', true, 3), ('D', 'Retinitis pigmentosa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has a cylindrical prescription for astigmatism correction which reads -1.25 / -2.00 x 180. What do the numbers represent?', null, 'Sphere / cylinder × axis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cylinder, axis, sphere', false, 1), ('B', 'Cylinder, sphere, axis', false, 2), ('C', 'Axis, sphere, cylinder', false, 3), ('D', 'Sphere, cylinder, axis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements on ocular physiology is NOT TRUE?', null, 'Photoreceptors are in the outer retina, not the ganglion cell layer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The blind spot in the retina is associated with the optic disc', false, 1), ('B', 'The ganglion cell layer contains photoreceptor cells', true, 2), ('C', 'Rod cells are primarily responsible for scotopic vision', false, 3), ('D', 'The aqueous humor is produced by the ciliary body', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following systemic diseases and ocular manifestations do not match?', null, 'Keratitis is not a typical manifestation of anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uveitis : Sarcoidosis', false, 1), ('B', 'Keratitis: Anemia', true, 2), ('C', 'Scleritis : Arthritis', false, 3), ('D', 'Cataract : Diabetes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pemala, 55-year-old male presents to you with sudden, painless vision loss in one eye. Fundus examination reveals a cherry-red spot in the macula. Which condition is most likely?', null, 'CRAO: sudden painless loss with a cherry-red spot.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Central retinal artery occlusion', true, 1), ('B', 'Retinitis pigmentosa', false, 2), ('C', 'Glaucoma', false, 3), ('D', 'Retinal detachment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary goal of low vision rehabilitation is to', null, 'Maximise functional vision and independence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provide optical corrections for refractive errors', false, 1), ('B', 'Prevent the progression of visual impairment', false, 2), ('C', 'Maximize functional vision and enhance independence', true, 3), ('D', 'Completely restore normal vision', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has a visual acuity of 20/100. If the patient can read a letter at a distance of 20 feet that a person with normal vision can read at 100 feet, what is the patient''s visual acuity in decimal notation?', null, '20/100 = 0.20.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.50', false, 1), ('B', '1.00', false, 2), ('C', '2.00', false, 3), ('D', '0.20', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of cataract is characterized by white, wedge-shaped opacities that start from the periphery of the lens and progress toward the center?', null, 'Cortical cataract (spoke-like/ wedge opacities).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nuclear cataract', false, 1), ('B', 'Cortical cataract', true, 2), ('C', 'Lamellar cataract', false, 3), ('D', 'Zonular cataract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a Humphrey visual field test report, what does the term "Mean Deviation" represent?', null, 'Mean deviation: average departure from age-matched normal sensitivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The average difference between the patient''s visual field and a normal visual field.', true, 1), ('B', 'The mean duration of the visual field test.', false, 2), ('C', 'The average sensitivity of the central visual field.', false, 3), ('D', 'The overall field loss in decibels (dB) across the visual field.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Presbyopia is a common age-related vision condition. What is the primary cause of presbyopia?', null, 'Loss of lens flexibility (accommodation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Loss of lens flexibility', true, 1), ('B', 'Corneal irregularities', false, 2), ('C', 'Lens opacification', false, 3), ('D', 'Retinal degeneration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In ophthalmic dispensing, which of the following abbreviation is INCORRECT?', null, 'HVD is not a standard dispensing abbreviation (horizontal visible iris diameter is HVID).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ARC: Anti-reflective coating', false, 1), ('B', 'HVD: Horizontal visible distance', true, 2), ('C', 'PAL: Progressive addition lenses', false, 3), ('D', 'PD: Pupillary distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the SRK formula, which additional constant is used to fine-tune the IOL power calculation based on surgeon-specific outcomes and equipment?', null, 'A-constant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'L-constant', false, 1), ('B', 'B-constant', false, 2), ('C', 'A-constant', true, 3), ('D', 'K-constant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which assistive technology device is designed to convert printed text into synthesized speech for individuals with low vision?', null, 'OCR with speech output.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Screen magnifier', false, 1), ('B', 'Braille display', false, 2), ('C', 'Optical character recognition (OCR) system', true, 3), ('D', 'Tactile graphics embosser', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scleral contact lenses are effective for managing dry eye symptoms due to their ability to:', null, 'A saline reservoir bathes the cornea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cause further irritation to the ocular surface', false, 1), ('B', 'Trap a reservoir of saline against the cornea', true, 2), ('C', 'Increase corneal sensitivity', false, 3), ('D', 'Decrease tear production', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which factor is crucial when fitting progressive addition lenses to ensure optimal comfort and visual performance?', null, 'Frame size/ style and fitting height matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frame style and size', true, 1), ('B', 'Age of the patient only', false, 2), ('C', 'Pupil size only', false, 3), ('D', 'Prescription strength only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of lens aberration can cause blurriness and distortion in the peripheral areas of a progressive addition lens?', null, 'Unwanted peripheral astigmatism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oblique astigmatism', true, 1), ('B', 'Coma', false, 2), ('C', 'Chromatic aberration', false, 3), ('D', 'Spherical aberration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What percentage of congenital nasolacrimal duct obstruction typically resolve without intervention as the infant grows?', null, 'Over 75% (about 90%) resolve by 1 year.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Less than 10%', false, 1), ('B', 'Approximately 25%', false, 2), ('C', 'Approximately 50%', false, 3), ('D', 'More than 75%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the term for the phenomenon where a prism causes a shift in perceived object position due to the bending of light?', null, 'Prismatic effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prismatic aberration', false, 1), ('B', 'Prismatic effect', true, 2), ('C', 'Prismatic dispersion', false, 3), ('D', 'Prismatic shift', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which ophthalmic drug is often used to prevent infection in contact lens wearers and treat bacterial conjunctivitis?', null, 'Antibiotics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mast cell stabilizers', false, 1), ('B', 'Antiviral agents', false, 2), ('C', 'Antibiotics', true, 3), ('D', 'Steroids', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ishihara color blindness test is a widely used test that assesses a person''s ability to distinguish:', null, 'Red-green deficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Black and white colors', false, 1), ('B', 'Red and green colors', true, 2), ('C', 'Red and blue color', false, 3), ('D', 'Blue and yellow colors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the grades of binocular vision? Briefly describe them. (5 marks)', 'Worth''s three grades: Grade I - simultaneous macular perception: the ability to perceive two dissimilar images (e.g. a bird and a cage on the synoptophore) at the same time, one with each eye. Grade II - fusion: the ability to combine two similar images, each seen by one eye, into a single percept (sensory fusion), and to maintain it as the eyes move (motor fusion, measured as fusional range). Grade III - stereopsis: the highest grade, perceiving depth from the slight horizontal disparity of the images in the two eyes; tested with Titmus/ TNO tests (measured in seconds of arc).', null, '[{"point": "Worth''s grades: I simultaneous macular perception (seeing two dissimilar images at once)", "marks": 1.5}, {"point": "II fusion (combining similar images into one; motor and sensory fusion, fusional amplitude)", "marks": 1.5}, {"point": "III stereopsis (depth perception from retinal disparity); tests (synoptophore, Worth 4 dot, TNO/ Titmus)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
  values ('ME', 'short_answer', 'Perform the following calculations.

a) Convert the prescription to spherical equivalent: -2.00/-1.00 x 90. (1 mark)', 'a) Spherical equivalent = sphere + half the cylinder = -2.00 + (-1.00/2) = -2.50 DS.', null, '[{"point": "SE = sphere + cyl/2 = -2.00 + (-0.50) = -2.50 DS", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-s2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Perform the following calculations.

b) Transpose to minus cylinder: +1.50/+1.50 x 80. (1 mark)', 'b) New sphere = sum of sphere and cylinder = +3.00; change the cylinder sign = -1.50; rotate the axis by 90° = 170. Answer: +3.00/-1.50 x 170.', null, '[{"point": "+3.00/-1.50 x 170", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-s2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Perform the following calculations.

c) Calculate the contact lens prescription for -6.00/-3.00 x 180 assuming the vertex distance of 12 mm. (3 marks)', 'c) Principal meridians: -6.00 D along 180 and -9.00 D along 90. Effective power at the cornea Fc = F/(1 - dF) with d = 0.012 m: -6.00/(1 + 0.072) = -5.60 D; -9.00/(1 + 0.108) = -8.12 D. Contact lens prescription ≈ -5.60/-2.52 x 180, rounded to -5.50/-2.50 x 180 (a toric lens; a spherical lens of the spherical equivalent may be considered if acuity is acceptable).', null, '[{"point": "Meridians -6.00 (180) and -9.00 (90); Fc = F/(1 - dF): -6.00 → -5.60, -9.00 → -8.12; CL Rx ≈ -5.50/-2.50 x 180 (or -5.62/-2.50 x 180)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-s2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'With a help of diagram, briefly describe the boxing system in ophthalmic dispensing. (5 marks)', 'In the boxing system each lens shape is enclosed in a rectangle formed by horizontal and vertical tangents to its edges. Measurements: A - horizontal box length (lens width); B - vertical box depth; DBL - distance between lenses (bridge size) at the nasal box lines; the boxed (geometric) centre is where the diagonals of the box meet; the datum (horizontal centre) line passes through the midpoints; frame PD (distance between box centres) = A + DBL; ED - effective diameter, twice the longest radius from the boxed centre. Uses: frame marking (e.g. 52□18), calculating decentration (frame PD - patient''s PD)/2 and the minimum blank size. A labelled diagram shows two boxes, A, B, DBL, centres and datum line.', null, '[{"point": "Lens shape enclosed in a rectangle (box) with horizontal and vertical tangents", "marks": 1.5}, {"point": "Terms: horizontal box length (A), vertical depth (B), distance between lenses (DBL), boxed centre, frame PD = A + DBL, datum line, effective diameter", "marks": 2}, {"point": "Labelled diagram; use for centration/ decentration and lens size", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
  values ('ME', 'short_answer', 'Write a short note on signs and symptoms of anterior uveitis. (5 marks)', 'Anterior uveitis (iritis/ iridocyclitis) is inflammation of the iris and ciliary body. Symptoms: dull aching eye pain (worse on focusing), redness, photophobia, watering and blurred vision. Signs: circumcorneal (ciliary) congestion; keratic precipitates on the corneal endothelium (fine or ''mutton-fat'' in granulomatous types); cells and flare in the anterior chamber (graded on slit lamp), hypopyon in severe cases; small, sluggish pupil (miosis) and posterior synechiae giving an irregular pupil; iris nodules (Koeppe, Busacca) in granulomatous disease; intraocular pressure usually low but may rise.', null, '[{"point": "Symptoms: pain (ciliary), redness, photophobia, lacrimation, blurred vision", "marks": 2}, {"point": "Signs: circumcorneal (ciliary) flush, keratic precipitates, aqueous cells and flare, hypopyon, miosis/ sluggish pupil, posterior synechiae (irregular pupil), iris nodules, low or high IOP", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors.

(i) What is corneal dystrophy? What are the different types of corneal dystrophy? (3)
(ii) What is penetrating keratoplasty? List down three indications of penetrating keratoplasty. (3) (6 marks)', '(i) Corneal dystrophies are inherited, usually bilateral and symmetrical, non-inflammatory conditions in which abnormal material accumulates in the cornea, causing progressive opacity. Types by layer: epithelial and subepithelial (epithelial basement membrane/ map-dot-fingerprint, Meesmann), Bowman layer (Reis-Bücklers), stromal (granular, lattice, macular) and endothelial (Fuchs endothelial dystrophy, posterior polymorphous, congenital hereditary endothelial dystrophy). (ii) Penetrating keratoplasty is a full-thickness corneal transplant in which the patient''s diseased central cornea is replaced by a donor cornea. Indications: visually significant corneal scars and opacities (including dystrophies), advanced keratoconus, pseudophakic bullous keratopathy/ endothelial failure, failed previous graft, and therapeutic grafts for perforation or non-healing infective ulcers.', null, '[{"point": "(i) Inherited, bilateral, usually symmetric, non-inflammatory progressive corneal opacities; types by layer - epithelial/ subepithelial (Meesmann, map-dot-fingerprint), stromal (granular, lattice, macular), endothelial (Fuchs, PPCD, CHED)", "marks": 3}, {"point": "(ii) Full-thickness corneal transplant replacing diseased cornea with donor cornea; indications - corneal opacity/ scar, keratoconus, dystrophies, bullous keratopathy, failed graft, perforation/ non-healing ulcer (therapeutic)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors.

(iii) Write in detail regarding history taking and ophthalmic examination as follow-up for this patient. (8) (8 marks)', 'History: change in vision; symptoms of graft rejection - redness, sensitivity to light, pain and decreased vision (RSVP); use of and compliance with topical steroids and other drops; sutures and previous visits; occupational exposure (welding arc, sparks, metal dust) and use of protective eyewear; systemic diseases and medicines; family history of dystrophy. Examination: distance and near visual acuity with pinhole and best correction; refraction, keratometry and corneal topography (high post-graft astigmatism); slit lamp of the graft - clarity, edges, sutures (loose or broken), epithelial defects, endothelial rejection line, keratic precipitates, stromal oedema, vascularisation, recurrence of dystrophy; anterior chamber; IOP by applanation (steroid-induced or post-PKP glaucoma), optic disc assessment and OCT RNFL - the CDR of 0.7 makes him a glaucoma suspect, so perform visual fields; specular microscopy/ endothelial count if available; left eye: slit lamp grading of opacity and B-scan ultrasound since the fundus is not visible.', null, '[{"point": "History: visual symptoms, graft rejection signs (redness, pain, photophobia, decreased vision - RSVP), medication use (steroid drops) and compliance, work/ welding exposure and eye protection, systemic history, family history", "marks": 3}, {"point": "Examination: VA (distance/ near, pinhole), refraction/ keratometry/ topography, slit lamp - graft clarity, sutures, rejection lines, KPs, epithelial defects, neovascularisation; IOP (steroid glaucoma), fundus/ OCT disc (CDR 0.7 - glaucoma suspect), visual fields, left eye assessment/ B-scan", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors.

(iv) As an optometrist, what specialized services would you offer to help the patient? Describe in detail. (6)
(v) What is the type of astigmatism in the right eye? Draw a ray diagram to show the type of astigmatism. (4) (10 marks)', '(iv) Fit rigid gas-permeable or scleral contact lenses to neutralise the high, irregular post-keratoplasty astigmatism and improve vision beyond spectacles; provide the best spectacle correction (including a near addition); low-vision assessment and aids (magnifiers, good lighting) for the poorly seeing left eye and near work; prescribe occupational protective eyewear with welding filters and safety lenses; counsel about graft rejection signs and regular follow-up; coordinate with the ophthalmologist and eye bank for the left eye. (v) -1.50/-6.25 x 50 gives principal meridian powers of -1.50 D and -7.75 D - both myopic, so it is compound myopic astigmatism (oblique axis). Ray diagram: both focal lines (from the two principal meridians) fall in front of the retina, with the circle of least confusion also in front.', null, '[{"point": "(iv) Rigid gas-permeable/ scleral contact lenses for irregular post-PKP astigmatism; spectacle correction; low vision aids for near/ distance; protective eyewear for welding; counselling, follow-up, referral/ coordination with eye bank", "marks": 6}, {"point": "(v) -1.50/-6.25 x 50: both meridians myopic (-1.50 and -7.75) → compound myopic astigmatism, oblique; diagram - both focal lines in front of retina", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors.

(vi) List three causes of dull reflex during retinoscopy and possible ways to troubleshoot it. (6)
(vii) Does the patient fall under the low vision category? Define low vision. (3) (9 marks)', '(vi) Causes of a dull reflex: media opacities (corneal scarring or dystrophy, as in his left eye; cataract; vitreous haemorrhage), very high refractive error, and a small pupil. Troubleshooting: dilate the pupil; place high plus or minus trial lenses to find a brighter reflex and the neutral point; work closer to the eye (radical retinoscopy); use keratometry/ autorefractor; rely on subjective refraction, pinhole and potential acuity tests; refer for B-scan if the fundus is not visible. (vii) Low vision (WHO) is visual acuity in the better eye of less than 6/18 but equal to or better than 3/60, or a visual field of less than 10° from fixation, after best treatment and correction, with the potential to use vision for tasks. His better eye''s best-corrected acuity is 6/24, so yes, he falls in the low-vision (moderate visual impairment) category.', null, '[{"point": "(vi) Causes: media opacity (corneal scar/ dystrophy, cataract, vitreous haemorrhage), high refractive error, small pupil; troubleshooting - dilate pupil, use trial lenses to find neutral (high power), move closer/ radical retinoscopy, autorefractor/ keratometry, subjective refraction", "marks": 6}, {"point": "(vii) Low vision (WHO): BCVA in better eye <6/18 to ≥3/60 (or field <10°) despite treatment/ correction; patient''s better eye 6/24 → yes, moderate visual impairment/ low vision", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 39-year-old man working as a welder in a ferrosilicon industry in Pasakha presented to your eye outpatient department (OPD) for a routine follow-up. The patient had a history of being diagnosed with bilateral corneal dystrophy at the age of 25. He underwent penetrating keratoplasty in the right eye 5 years ago with no procedures done in the left eye.
Ophthalmic examination (OD / OS): uncorrected distance VA 6/60 / 2/60; retinoscopy -1.50/-6.25 x 50 / dull reflex; best corrected VA (pinhole) 6/24 / 5/60; VA at 40 cm N18 / N36; IOP (applanation) 18 mmHg / 16 mmHg; OCT: OD CDR 0.7, rest normal / OS not visible.
The patient wants PKP in the left eye but the eye bank has no cornea due to lack of donors.

(viii) Write down the working principle of applanation tonometry. (5)
(ix) What is OCT? What are the different types of OCT? (3)
(x) List the common ocular injuries among construction workers in Bhutan? (4)
(xi) What are the potential causes of poor harvest of cornea in Bhutan? How can we overcome it? (5) (17 marks)', '(viii) Goldmann applanation tonometry is based on the Imbert-Fick law (P = F/A): pressure inside a thin-walled sphere equals the force needed to flatten an area divided by that area. A flat-tipped probe flattens a 3.06 mm diameter area of the cornea, at which the corneal rigidity and the tear-film surface tension cancel each other; with fluorescein and cobalt-blue light two semicircles are seen and the dial is turned until their inner edges just touch; the force in grams × 10 gives IOP in mmHg (thick or thin corneas and post-PKP corneas affect accuracy). (ix) OCT is a non-invasive imaging method that produces high-resolution cross-sections of the retina, optic nerve and anterior segment using low-coherence light interferometry. Types: time-domain OCT, spectral-domain (Fourier-domain) OCT, swept-source OCT; also anterior-segment OCT and OCT angiography. (x) Construction workers: corneal and conjunctival foreign bodies (metal, stone, wood), chemical burns from cement and lime, welding arc eye (UV photokeratitis) and burns from sparks, blunt trauma (hyphaema, orbital fractures) and penetrating injuries/ lacerations. (xi) Poor cornea harvest in Bhutan: cultural and religious beliefs about keeping the body intact after death and the 49-day rites, low public awareness of eye donation, few trained eye bank staff and facilities, no systematic hospital cornea retrieval programme or clear legal framework. Solutions: awareness campaigns with religious leaders and media, pledge drives, hospital-based retrieval programmes with grief counselling, training of eye bank technicians, supportive legislation, and partnerships with foreign eye banks for imported tissue.', null, '[{"point": "(viii) Imbert-Fick law: P = F/A; Goldmann flattens 3.06 mm diameter area where corneal rigidity and tear surface tension cancel; force in grams × 10 = mmHg; fluorescein semicircles aligned (inner edges touch)", "marks": 5}, {"point": "(ix) Non-invasive cross-sectional imaging using low-coherence interferometry; types: time-domain, spectral/ Fourier-domain, swept-source; anterior segment OCT", "marks": 3}, {"point": "(x) Foreign bodies (corneal/ metal), chemical injuries (cement/ lime), welding arc/ UV keratitis (photokeratitis), blunt trauma, penetrating injuries, lacerations", "marks": 4}, {"point": "(xi) Causes: cultural/ religious beliefs about the body after death, low awareness, few eye bank facilities/ staff, lack of legal framework/ hospital retrieval programme; solutions - awareness with religious leaders, pledge campaigns, hospital cornea retrieval programme, training, legislation, import/ partnerships", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 17,
    1836, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 10.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS.

(i) What is the most probable diagnosis for the child complaint? (2)
(ii) What are the differential diagnosis of red eyes? How would you confirm your diagnosis in this case? (8) (10 marks)', '(i) Most probable: nodular episcleritis of the left eye (a localised, mildly painful red nodule at the temporal limbus without discharge or itching); phlyctenular conjunctivitis is the main alternative in a child. (ii) Differential diagnosis of red eye: conjunctivitis (bacterial, viral, allergic - discharge, itching), episcleritis, scleritis (severe boring pain, deep violaceous redness), phlyctenulosis, inflamed pinguecula, keratitis/ corneal ulcer, anterior uveitis, acute angle-closure glaucoma, subconjunctival haemorrhage and foreign body. Confirmation: slit-lamp examination (nodule is mobile over the sclera in episcleritis; check cornea with fluorescein, anterior chamber for cells); instil 2.5-10% phenylephrine - episcleral vessels blanch in episcleritis but not in scleritis; check tenderness; ask about atopy, systemic illness; for phlycten consider Mantoux test and chest X-ray for tuberculosis.', null, '[{"point": "(i) Nodular episcleritis (or phlyctenular keratoconjunctivitis) of the left eye", "marks": 2}, {"point": "(ii) Differentials: conjunctivitis, scleritis, phlycten, pinguecula (inflamed), keratitis, uveitis, acute glaucoma, subconjunctival haemorrhage, foreign body; confirmation - slit lamp, phenylephrine 2.5-10% blanching test (episcleritis blanches, scleritis does not), mobility of nodule, tenderness, fluorescein, history/ systemic workup, TB/ Mantoux if phlycten", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS.

(iii) Describe the management and follow-up plan for this child in detail. (10) (10 marks)', 'Red eye: reassure; lubricating drops and cold compresses; if symptomatic, a short course of a mild topical steroid or NSAID prescribed and monitored by the ophthalmologist (check IOP if steroids are used); review in 1-2 weeks and refer if it worsens or recurs. Refractive error: cycloplegic refraction (done - wet retinoscopy -8.00 DS in OS); because of high anisometropia (-0.75 vs -8.00) prescribe optical correction - ideally a contact lens for the left eye (or balanced spectacles) to reduce aniseikonia; treat anisometropic amblyopia (BCVA 20/80) with full-time correction then occlusion of the better right eye (2-6 hours/day) or atropine penalisation, with follow-up every 1-3 months; dilated fundus examination of the left eye for myopic degeneration and peripheral retinal lesions. Myopia control: low-dose atropine (0.01-0.05%), myopia-control spectacle or contact lenses, more outdoor time and less near work; educate parents and school; review at least every 6 months.', null, '[{"point": "Red eye: lubricants, cold compress, topical mild steroid/ NSAID under ophthalmologist supervision, review in 1-2 weeks, monitor IOP if steroids", "marks": 4}, {"point": "Refractive: cycloplegic refraction; full/ near-full correction OS (anisometropia -8.00 vs -0.75), consider contact lens for anisometropia, amblyopia therapy (patching OD/ penalisation), regular follow-up (every 1-3 months), fundus exam for myopic changes", "marks": 4}, {"point": "Myopia control and education: atropine 0.01-0.05%, outdoor time, near work breaks; school/ parent counselling, annual review", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS.

(iv) With the help of a diagram explain the working principle of a retinoscope. (4)
(v) Convert the uncorrected visual acuity in meter notation. (2) (6 marks)', '(iv) The retinoscope projects a beam of light (spot or streak) into the patient''s eye through the pupil; light reflected from the retina is seen by the examiner through the peephole as a red reflex. As the streak is moved across the pupil, the reflex moves with the streak if the patient''s far point is behind the examiner, against it if the far point lies between the examiner and the eye, and fills the pupil (neutral) when the far point coincides with the peephole. Lenses are added until neutrality; subtracting the working distance (e.g. 1.50 D at 67 cm) gives the refractive error. Diagram: light source, mirror, peephole, patient''s eye and reflected rays. (v) OD 20/30 = 6/9; OS 20/200 = 6/60.', null, '[{"point": "(iv) Light projected into eye, reflected from retina; observer watches reflex movement as streak moves - with/ against/ neutral; neutralise with lenses; far point principle; working distance correction; diagram", "marks": 4}, {"point": "(v) OD 20/30 = 6/9; OS 20/200 = 6/60", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS.

(vi) Draw a labeled diagram to show the potential changes visible in the fundus of the left eye. (5)
(vii) Would the child be able to wear the spectacle comfortably if you prescribed the full wet retinoscopy prescription? Why? (3)
(viii) Would you recommend LASIK for this patient? Why? (3) (11 marks)', '(vi) Labelled diagram of a highly myopic fundus: tessellated (tigroid) fundus, temporal myopic crescent and peripapillary atrophy, tilted/ oval disc, posterior staphyloma, lacquer cracks, Fuchs spot at the macula, patches of chorioretinal atrophy and peripheral lattice degeneration. (vii) Probably not: the difference between the eyes (about 7.25 D) causes aniseikonia - unequal image sizes of roughly 1-2% per dioptre in spectacles - and unequal prismatic effects when looking away from the optical centres, giving discomfort, headache and possibly diplopia; a contact lens for the left eye (or partial correction) is better tolerated. (viii) No: LASIK is not done in children - the refraction is still changing (progressing myopia), the eye is still growing, there is amblyopia to treat, and LASIK requires age 18 or older with stable refraction for at least a year.', null, '[{"point": "(vi) High myopia fundus: tessellated (tigroid) fundus, temporal crescent/ peripapillary atrophy, tilted disc, posterior staphyloma, lacquer cracks, Fuchs spot, chorioretinal atrophy, lattice degeneration", "marks": 5}, {"point": "(vii) No - anisometropia ~7.25 D causes aniseikonia (image size difference ~1.5-2% per dioptre), diplopia/ discomfort, prismatic imbalance; contact lens preferred", "marks": 3}, {"point": "(viii) No - age 10 (below 18), refraction not stable/ progressing myopia, amblyopia; LASIK for adults with stable refraction ≥1 year", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case2', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 10-year-old male child was brought to you with a complaint of redness and mild pain in the left eye with a small nodular growth on the temporal limbus for 2 weeks. She had no complaint of discharge or itching of her eyes. The child was not using any refractive correction. On examination (OD / OS): uncorrected distance VA 20/30 / 20/200; dry retinoscopy -0.75 DS / -8.50 DS; BCVA 20/20 / 20/80; wet retinoscopy -0.75 DS / -8.00 DS.

(ix) What advice would you give to the parents to halt/slow the progression of myopia? (5)
(x) List down cycloplegic drugs commonly used along with its tonus allowance deduction recommended for post-cycloplegic refraction. (3)
(xi) Recommend strategies for early detection of refractive error in children. (5) (13 marks)', '(ix) Spend at least 2 hours a day outdoors; limit screen time and continuous near work, with regular breaks (20-20-20 rule) and good lighting and posture; keep reading distance at least 30 cm; wear the prescribed correction; have eye examinations every 6 months; consider myopia-control treatments - low-dose atropine drops, myopia-control spectacle lenses or contact lenses, orthokeratology. (x) Atropine 1% (ointment, longest action) - deduct about 1.00 D; homatropine 2% - about 0.50 D; cyclopentolate 1% - about 0.50-0.75 D; tropicamide 1% - little or no allowance. (xi) Strategies: routine school vision screening (e.g. through school health programmes) with referral pathways; screening at preschool and immunisation/ child health visits; red reflex checks in infants; training teachers and health workers to detect signs (squinting, holding books close, poor performance); awareness campaigns for parents; extra checks for children with a family history of high refractive error, and affordable spectacles for those identified.', null, '[{"point": "(ix) Outdoor time ≥2 h/day, limit screens/ near work with breaks (20-20-20), good lighting and posture, regular eye checks, wear prescribed correction, myopia-control options (low-dose atropine, DIMS/ orthokeratology/ myopia-control contact lenses)", "marks": 5}, {"point": "(x) Atropine 1% - deduct about 1.00 D; cyclopentolate 1% - about 0.50-0.75 D; homatropine 2% - about 0.50 D; tropicamide - minimal (0-0.25 D)", "marks": 3}, {"point": "(xi) School vision screening, screening at preschool/ immunisation visits, training teachers/ health workers, red reflex testing in infants, awareness campaigns, referral pathways, regular check-ups for children with family history", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Optometry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2023-case2', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A complete third (oculomotor) nerve palsy typically causes', null, 'Unopposed lateral rectus and superior oblique pull the eye down and out; levator palsy causes ptosis, often with a dilated pupil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lid retraction', false, 1), ('B', 'ptosis with the eye turned ''down and out''', true, 2), ('C', 'inability to depress the adducted eye only', false, 3), ('D', 'inability to abduct the eye only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In rigid gas-permeable lens fitting, a lens fitted steeper than the flattest K produces', null, 'Steep fit: central pooling; flat fit: central touch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'apical clearance (central fluorescein pooling)', true, 1), ('B', 'a negative tear lens', false, 2), ('C', 'apical touch (central dark area)', false, 3), ('D', 'no tear lens', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a low-vision patient troubled by glare outdoors, the most useful simple aid is', null, 'Absorptive filters reduce glare and can improve contrast.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a hand magnifier', false, 1), ('B', 'a Fresnel prism', false, 2), ('C', 'a stronger reading addition', false, 3), ('D', 'filter/ tinted absorptive lenses', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In retinoscopy, ''with'' movement of the reflex indicates that the far point is', null, 'With movement: far point beyond the examiner; against: between examiner and eye.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'behind the examiner (hyperopia, emmetropia or low myopia)', true, 1), ('B', 'exactly at the peephole (neutral)', false, 2), ('C', 'inside the eye only in astigmatism', false, 3), ('D', 'between the examiner and the patient (higher myopia)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A significant difference in refractive error between the two eyes is called', null, 'Anisometropia (e.g. ≥1-2 D) can cause amblyopia; aniseikonia is unequal image size.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'aniseikonia', false, 1), ('B', 'presbyopia', false, 2), ('C', 'emmetropia', false, 3), ('D', 'anisometropia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sympathetic ophthalmia is a bilateral granulomatous uveitis that follows', null, 'Exposure of uveal antigens after penetrating trauma triggers autoimmune inflammation in both eyes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'penetrating injury or surgery to one eye', true, 1), ('B', 'bacterial conjunctivitis', false, 2), ('C', 'excessive UV exposure', false, 3), ('D', 'nasolacrimal duct obstruction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest cause of avoidable blindness worldwide (and in Bhutan) is', null, 'Cataract remains the leading cause of blindness; uncorrected refractive error is the leading cause of visual impairment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'diabetic retinopathy', false, 1), ('B', 'glaucoma', false, 2), ('C', 'cataract', true, 3), ('D', 'trachoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

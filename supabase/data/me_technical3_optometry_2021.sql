-- ME Paper III (Technical, Optometry): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'optometry', 'Optometry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'optometry') is null then raise exception 'unknown specialisation optometry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to pin-hole, which one of the following statements is FALSE?', null, 'Failure to improve with a pinhole can also be due to amblyopia, media opacity or optic nerve disease, not only macular disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The vision through the pinhole is usually worse in patients with macular disease.', false, 1), ('B', 'It may allow presbyopic patients to read comfortably without optical correction.', false, 2), ('C', 'Failure of the vision to improve to 6/6 with pinhole indicates the presence of macular disease.', true, 3), ('D', 'Too small a pinhole can affect vision through interference.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The contact lens seems loose and rides high while blinking on slit lamp examination. With the diameter constant, altering which of the following parameters would we obtain an optimal fit?', null, 'A loose, high-riding lens is too flat: steepen it by decreasing the back optic zone radius.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Peripheral optic zone decrease', false, 1), ('B', 'BOZR decrease', true, 2), ('C', 'Lens thickness increase', false, 3), ('D', 'Oxygen permeability increase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drugs acts by inhibiting protein synthesis of micro-organism?', null, 'Chloramphenicol binds the 50S ribosomal subunit and blocks bacterial protein synthesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ciprofloxacin', false, 1), ('B', 'Natamycin', false, 2), ('C', 'Chloramphenicol', true, 3), ('D', 'Acyclovir', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prism used in the slit lamp to make the inverted image erect is', null, 'A Porro (Porro-Abbe) prism system in the slit lamp microscope erects the inverted image.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Porro Abbe prism', true, 1), ('B', 'Integrated Fresnel Prism', false, 2), ('C', 'Reflective polyhedral prism', false, 3), ('D', 'Internal doubling prism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most important symptom differentiating orbital cellulitis from panophthalmitis is', null, 'Vision is lost early in panophthalmitis but is usually preserved in orbital cellulitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pain', false, 1), ('B', 'Swelling', false, 2), ('C', 'Vision', true, 3), ('D', 'Redness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Cotton wool spots” as seen in diabetic retinopathy lies in which layer of retina?', null, 'Cotton wool spots are microinfarcts of the retinal nerve fibre layer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pigment Epithelial layer', false, 1), ('B', 'Nerve fiber layer', true, 2), ('C', 'Outer Plexiform Layer', false, 3), ('D', 'Internal Limiting Membrane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 7-year-old boy presents to you with a complaint of intense itching and discomfort. On slit lamp examination, conjunctival congestion and mild chemosis was noted. The most probable diagnosis is', null, 'Intense itching in a young boy with conjunctival congestion and chemosis suggests vernal keratoconjunctivitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chlamydial conjunctivitis', false, 1), ('B', 'Vernal keratoconjunctivitis', true, 2), ('C', 'Adenoviral conjunctivitis', false, 3), ('D', 'Bacterial conjunctivitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The clinical presentation of BRVO is most often seen in ___________________ retina.', null, 'Branch retinal vein occlusion is most common in the supero-temporal quadrant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'supero-nasal', false, 1), ('B', 'infero-temporal', false, 2), ('C', 'infero-nasal', false, 3), ('D', 'supero-temporal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A one month old baby is diagnosed with a unilateral anterior polar cataract that is approximately 1.5 mm in diameter. The most appropriate initial management is', null, 'A small (under 3 mm) anterior polar cataract is usually not visually significant: observe and manage refraction/ amblyopia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Close observation', true, 1), ('B', 'Lensectomy', false, 2), ('C', 'Lensectomy with aphakic contact lens', false, 3), ('D', 'Lensectomy with intraocular implant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common type of astigmatism found in patients with oculocutaneous albinism is', null, 'High with-the-rule astigmatism is the most common type in albinism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mixed astigmatism.', false, 1), ('B', 'oblique astigmatism.', false, 2), ('C', 'against the rule astigmatism.', false, 3), ('D', 'with the rule astigmatism.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prescription of presbyopia glasses does not depend on', null, 'The near addition depends on age, refractive state and working distance (occupation), not on educational status.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'occupation of the patient.', false, 1), ('B', 'ocular refractive state of the patient.', false, 2), ('C', 'age of the patient.', false, 3), ('D', 'educational status of the patient.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bruckner test, the affected eye', null, 'In the Bruckner test the deviated or more ametropic eye shows the brighter red reflex.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shines with bright, red reflex.', true, 1), ('B', 'shines with dim, yellow reflex.', false, 2), ('C', 'shines with bright, yellow reflex.', false, 3), ('D', 'shines with dull, red reflex.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The new global targets for eye care by 2030 adopted by the 74 th World Health Assembly is to achieve', null, 'WHA74 (2021) targets for 2030: a 40% increase in effective refractive error coverage and a 30% increase in effective cataract surgical coverage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40 % increase in effective coverage of refractive errors and a 30% increase in effective coverage of cataract surgery.', true, 1), ('B', '30% increase for both effective coverage of refractive errors and effective coverage of cataract surgery.', false, 2), ('C', '25% increase for both effective coverage of refractive errors and effective coverage of cataract surgery.', false, 3), ('D', '30% increase in effective coverage of refractive errors and a 40% increase in effective coverage of cataract surgery.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In GAT, 4D of corneal astigmatism bring about the change in IOP error by', null, 'Goldmann tonometry reading is off by about 1 mmHg for every 4 D of corneal astigmatism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 mm of Hg', false, 1), ('B', '2 mm of Hg', false, 2), ('C', '4 mm of Hg', false, 3), ('D', '1 mm of Hg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Intraocular lens power is increased if', null, 'SRK: P = A - 2.5L - 0.9K, so a flatter cornea (lower K) and a shorter eye need a stronger IOL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'corneal curvature increases and axial length decreases.', false, 1), ('B', 'corneal curvature decreases and axial length increases.', false, 2), ('C', 'corneal curvature increases and axial length increases.', false, 3), ('D', 'corneal curvature decreases and axial length decreases.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prismatic effect when a +5Ds lens is decentered by 10mm is __________ prism dioptre.', null, 'Prentice''s rule: P = c (cm) x F = 1 x 5 = 5 prism dioptres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50', false, 1), ('B', '10', false, 2), ('C', '5', true, 3), ('D', '2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The illuminance of the room while using computer should be', null, 'About 300-500 lux is recommended for computer work - brighter rooms cause glare on the screen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500-700 lux', false, 1), ('B', '50-100 lux', false, 2), ('C', '100-200 lux', false, 3), ('D', '300-500 lux', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Age-related macular degeneration (ARMD) is responsible for which type of visual field defect?', null, 'AMD damages the macula, causing a central scotoma with preserved peripheral vision.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Binasal hemianopia', false, 1), ('B', 'Central', true, 2), ('C', 'Bitemporal hemianopia', false, 3), ('D', 'Peripheral', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following combinations of extraocular muscles and its function is correct?', null, 'Superior rectus elevates, intorts and adducts; superior oblique intorts and inferior oblique extorts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Superior oblique: extortion', false, 1), ('B', 'Inferior rectus: abduction', false, 2), ('C', 'Superior rectus: adduction', true, 3), ('D', 'Inferior oblique: intortion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to the contact lens, which of the following statements is NOT TRUE?', null, 'Fluorescein is absorbed by soft lenses, so it is not used to assess soft lens fit (it is used for RGP lenses).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluorescein stain is useful in assessing the fitting of soft contact lenses.', true, 1), ('B', 'Piggyback lenses are used to treat keratoconus.', false, 2), ('C', 'ACT technology is used in Rose K lenses.', false, 3), ('D', 'Prism ballast is the most common stabilization technique used in soft toric lenses.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A low vision child sitting in the front row requires a minimum visual acuity of 6/12 to see the blackboard. The child has a best corrected visual acuity of 6/60. What telescopic magnification is required for the child to be able to read on the blackboard?', null, 'Magnification = 60/12 = 5x.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5x', true, 1), ('B', '3x', false, 2), ('C', '4x', false, 3), ('D', '6x', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are risk factors for primary open-angle glaucoma, EXCEPT', null, 'POAG risk rises with age; young age is not a risk factor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypertension', false, 1), ('B', 'Young age', true, 2), ('C', 'High myopia', false, 3), ('D', 'Family history of glaucoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most visually disabling type of cataract is', null, 'Posterior subcapsular cataract lies on the visual axis and causes the most glare and near-vision disability.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Posterior sub capsular cataract', true, 1), ('B', 'Nuclear cataract', false, 2), ('C', 'Anterior capsular cataract', false, 3), ('D', 'Cortical cataract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Pie in the sky defect” in the visual field is seen when a lesion affects', null, 'A lesion of Meyer''s loop (temporal lobe) causes a contralateral superior homonymous quadrantanopia (''pie in the sky'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M31' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dorsolateral aspect of optic tract.', false, 1), ('B', 'Meyer''s loop.', true, 2), ('C', 'visuopsychic peristriate area 18.', false, 3), ('D', 'medullary optic lamina of optic radiation.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the parts of a spectacle with the help of a diagram.', 'A spectacle has two main parts: the lenses and the frame that holds them in front of the eyes. (Diagram: front view showing two rims joined by a bridge, with end-pieces and hinges on each side; side view showing a temple with its butt end, shank, bend and earpiece.)
Front: rims (eyewires) - hold the lenses (full-rim, semi-rimless/ supra with a nylon cord, or rimless with screws/ drilled lenses); bridge - joins the two rims and rests on the nose (keyhole, saddle or pad bridge); nose pads and pad arms - adjustable pads that spread the weight on the sides of the nose; end-pieces (lugs) - the outer parts of the front where the temples attach; hinges - joints that let the temples fold (screw or spring hinges).
Sides (temples): butt end (joined to the hinge), shank (body), bend (over the ear), and earpiece or tip; types - hockey-end (straight back), curl/ cable (wraps round the ear, for children and sports), library (straight).
Lenses: carry the prescription; the optical centre must sit in front of the pupil (centration with the PD and fitting height).
Measurements (boxing system): lens width (A), lens depth (B), distance between lenses (DBL, bridge size), and temple length - printed on the frame, e.g. 52□18-140.', null, '[{"point": "Labelled diagram of a spectacle frame (front and side view)", "marks": 1}, {"point": "Front: rims/ eyewires holding the lenses, bridge (with nose pads and pad arms), end-pieces/ lugs, hinges", "marks": 1.5}, {"point": "Sides/ temples: butt end, shank (body), bend, earpiece/ tip (types: hockey-end, curl/ cable, library)", "marks": 1}, {"point": "Lenses (optical centre, prescription) and frame measurements (boxing system: lens width A, depth B, distance between lenses/ bridge size DBL, temple length)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on ophthalmia neonatorum and its management.', 'Ophthalmia neonatorum is conjunctivitis occurring in the first 28 days (first month) of life, usually acquired from the mother''s birth canal. It can cause corneal ulceration, perforation and blindness.
Causes (with usual onset): chemical - silver nitrate prophylaxis, first 24-48 hours, mild and self-limiting; Neisseria gonorrhoeae - 2-5 days, hyperacute, copious purulent discharge, lid swelling, high risk of corneal ulcer and perforation; Chlamydia trachomatis - 5-14 days, the most common cause, mucopurulent discharge, may be associated with pneumonia; herpes simplex - 1-2 weeks, may cause keratitis and systemic infection; other bacteria (Staphylococcus, Streptococcus, Haemophilus).
Diagnosis: conjunctival swabs for Gram stain (Gram-negative intracellular diplococci in gonorrhoea), culture and sensitivity, and PCR or immunofluorescence for chlamydia.
Management: frequent irrigation with sterile saline to remove discharge; gonococcal - ceftriaxone 25-50 mg/kg IV or IM as a single dose (maximum 125 mg), with admission and corneal monitoring; chlamydial - oral erythromycin 50 mg/kg/day in 4 divided doses for 14 days (topical alone is not enough because of systemic spread); herpetic - IV acyclovir; non-specific bacterial - broad-spectrum topical antibiotic. Treat the mother and her partner, and refer to an ophthalmologist urgently.
Prevention: antenatal screening and treatment of sexually transmitted infections, clean delivery, and prophylaxis at birth - povidone-iodine 2.5%, erythromycin 0.5% or tetracycline 1% eye ointment.', null, '[{"point": "Definition: conjunctivitis in the first 28 days (month) of life; notifiable/ blinding (corneal ulcer, perforation)", "marks": 1}, {"point": "Causes and onset: chemical (silver nitrate, first 24-48 h); Neisseria gonorrhoeae (2-5 days, hyperacute purulent, corneal perforation risk); Chlamydia trachomatis (5-14 days, commonest); HSV (1-2 weeks); other bacteria", "marks": 1.5}, {"point": "Diagnosis: conjunctival swab - Gram stain, culture, PCR/ immunofluorescence for chlamydia", "marks": 0.5}, {"point": "Treatment: frequent saline irrigation; gonococcal - single dose ceftriaxone 25-50 mg/kg IV/IM (max 125 mg); chlamydial - oral erythromycin 50 mg/kg/day in 4 doses for 14 days; HSV - IV acyclovir; treat mother and partner", "marks": 1.5}, {"point": "Prevention: antenatal screening and treatment of STIs, clean delivery, prophylaxis at birth (povidone-iodine 2.5%, erythromycin 0.5% or tetracycline 1% ointment)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms in relation to visual science.

a) Avoidable blindness (2.5 marks)', 'a) Avoidable blindness is blindness that could have been prevented or cured with known, cost-effective interventions. It is either treatable (curable) - e.g. cataract and uncorrected refractive error - or preventable - e.g. trachoma, vitamin A deficiency (xerophthalmia), onchocerciasis, glaucoma, diabetic retinopathy and retinopathy of prematurity detected early. About three-quarters (75-80%) of the world''s blindness is avoidable, which is the basis of VISION 2020 and WHO eye health programmes.', null, '[{"point": "Blindness that could have been prevented or treated with known, affordable interventions (treatable: cataract, uncorrected refractive error; preventable: trachoma, vitamin A deficiency, onchocerciasis, glaucoma, diabetic retinopathy, ROP); about 75-80% of blindness", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-s4', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms in relation to visual science.

b) Interference (2.5 marks)', 'b) Interference is the phenomenon in which two or more coherent light waves (same wavelength, constant phase difference) overlap and combine, so that the resulting intensity depends on their phase difference. When the crests coincide (path difference a whole number of wavelengths) they reinforce each other - constructive interference (bright); when a crest meets a trough (path difference half a wavelength) they cancel - destructive interference (dark). Examples in visual science: anti-reflection lens coatings (a quarter-wavelength film), colours of soap films and oil, Young''s double-slit fringes, interferometric acuity testing, and optical coherence tomography (OCT).', null, '[{"point": "Interference: superposition of two or more coherent light waves giving a resultant intensity; in phase - constructive (bright), out of phase by half a wavelength - destructive (dark); examples - anti-reflection coatings, Young''s fringes, colours of thin films, interferometry/ OCT", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-s4', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

1. What are the probable causes of vision not improving even after refractive correction? (3 marks)', '1. Amblyopia - meridional (astigmatic) amblyopia from long-standing uncorrected high astigmatism (-5.50 D) in the right eye, and anisometropic amblyopia because the right eye has much more astigmatism than the left. 2. Corneal causes - keratoconus or other irregular astigmatism, which spectacles cannot fully correct; corneal scarring. 3. Other causes - an inaccurate or incomplete refraction (needs subjective refinement and cycloplegic refraction), media opacity (cataract), macular or optic nerve disease, or non-organic visual loss (malingering).', null, '[{"point": "Amblyopia: meridional (astigmatic) and anisometropic amblyopia in the right eye from uncorrected high astigmatism", "marks": 1}, {"point": "Corneal causes: keratoconus/ irregular astigmatism (irregular cylinder that spectacles cannot fully correct), corneal scar", "marks": 1}, {"point": "Others: inaccurate refraction (needs cycloplegic/ subjective refinement), media opacity, macular/ optic nerve disease, malingering", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

2. What other ophthalmic investigations would you perform for the patient and why? (5 marks)', '1. Keratometry and corneal topography or tomography (e.g. Pentacam) - to show whether the astigmatism is regular (with-the-rule) or irregular, and to detect keratoconus (inferior steepening, asymmetric bow-tie, thinning, posterior elevation). 2. Slit lamp examination and pachymetry - Vogt''s striae, Fleischer ring, corneal thinning or scarring, Munson''s sign. 3. Careful retinoscopy (scissors or oil-droplet reflex suggests keratoconus), cycloplegic refraction to remove accommodation, and subjective refinement with a pinhole test; a trial RGP lens over-refraction - if vision improves greatly with an RGP lens, the cause is corneal irregularity. 4. Amblyopia and binocular vision assessment - crowded acuity, cover test, stereopsis, Worth four-dot test. 5. Fundus examination and OCT of the macula and optic disc, pupil reactions (RAPD), colour vision, and visual fields if a posterior cause is suspected - to rule out retinal or optic nerve disease.', null, '[{"point": "Keratometry and corneal topography/ tomography (Pentacam): regular vs irregular astigmatism, inferior steepening, keratoconus indices", "marks": 1.5}, {"point": "Slit lamp: Vogt''s striae, Fleischer ring, corneal thinning/ scarring; retinoscopy reflex (scissors reflex, oil-droplet); pachymetry", "marks": 1}, {"point": "Cycloplegic and subjective refraction with pinhole; RGP over-refraction to see if vision improves", "marks": 1}, {"point": "Amblyopia/ binocular work-up: crowded acuity, cover test, stereopsis, Worth 4-dot; fundus examination/ OCT macula; pupils (RAPD), colour vision, visual fields if indicated", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

3. How would you check whether the patient is malingering? (4 marks)', 'Look for inconsistency between her claimed vision and her behaviour (moving about, reading signs), and test with methods that do not rely on her honesty: 1. Vary the test distance - halve the distance to the chart (vision should double) or use a mirror; malingerers often give the same line at all distances. 2. Fogging test - put a high plus lens or a high cylinder in front of the better eye while the trial frame appears to correct both; if she reads well, the reading came from the ''poor'' eye. 3. Binocular tests - stereoacuity (fine stereopsis needs good vision in both eyes), red-green duochrome or polarised charts (each eye sees different letters), base-out prism test, Worth four-dot. 4. Plano lens test - ''strong'' lenses that are actually plano improve her reading. 5. Objective tests - optokinetic nystagmus drum, mirror tracking, normal pupils and fundus, OCT, and visual evoked potentials. Results that are normal or inconsistent suggest non-organic visual loss; counsel gently, as there may be stress or a reason behind it.', null, '[{"point": "Look for inconsistencies: acuity at different distances (moving chart closer, mirror), behaviour/ navigation vs claimed vision", "marks": 1}, {"point": "Fogging test: plus lens/ high cylinder before the ''good'' eye or both - if she still reads lines, vision is better than claimed", "marks": 1}, {"point": "Binocular tests that need good vision: stereopsis (Titmus/ TNO), prism dissociation/ base-out prism test, duochrome with polarised/ red-green glasses, Worth 4-dot", "marks": 1}, {"point": "Objective tests: optokinetic drum/ OKN, mirror test, pupils (no RAPD), VEP/ electrophysiology, OCT normal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

4. What would be your diagnosis, management and follow-up if:
(i) the keratometric reading was between 43 D and 45 D in both eyes? (7 marks)
(ii) the keratometric reading was between 52 D and 57 D in both eyes? (8 marks) (15 marks)', '(i) K readings 43-45 D are normal, showing about 2 D of regular corneal astigmatism. Diagnosis: high regular with-the-rule astigmatism (compound hyperopic astigmatism) in the right eye, with the rest of the cylinder from the lens (lenticular), causing meridional and anisometropic amblyopia; the left eye has mild astigmatism. Management: give the full cylindrical correction after cycloplegic and subjective refinement, worn full time; explain that the new glasses may feel strange at first (adaptation); consider toric soft or RGP contact lenses if anisometropia causes discomfort or aniseikonia; start amblyopia treatment even at 17 years (some improvement is still possible) - part-time occlusion of the left eye for 2-6 hours a day with near tasks, or perceptual learning/ dichoptic (binocular) therapy; advise her to sit in the front of the class and inform the teacher. Follow-up: every 4-6 weeks while treating amblyopia (acuity and compliance), then every 6-12 months for refraction.
(ii) K readings 52-57 D are very steep. Diagnosis: bilateral keratoconus (moderate to advanced, Amsler-Krumeich stage 2-3), asymmetric and worse in the right eye; confirm with corneal topography or tomography, pachymetry (thinning) and slit lamp signs. Management: stop eye rubbing and treat any allergic eye disease; refer to a cornea specialist for corneal collagen cross-linking (riboflavin + UVA) to stop progression, because she is young and the disease is likely to progress; give visual rehabilitation with rigid gas-permeable lenses (keratoconic designs such as Rose K), piggyback, hybrid or scleral lenses, since spectacles cannot correct irregular astigmatism; intracorneal ring segments in selected cases; keratoplasty (DALK or penetrating keratoplasty) if she cannot tolerate contact lenses or has central scarring. Screen family members. Follow-up: topography and pachymetry every 3-6 months to detect progression (more often after cross-linking), regular contact lens checks, and urgent review for sudden pain and loss of vision (acute hydrops).', null, '[{"point": "(i) K normal (corneal astigmatism ~2 D OD): diagnosis - high with-the-rule (compound hyperopic) astigmatism OD with meridional/ anisometropic amblyopia; lenticular/ residual astigmatism contributes", "marks": 2}, {"point": "(i) Management: full cylindrical correction in spectacles (or toric soft/ RGP lenses - reduce aniseikonia), adaptation advice; amblyopia therapy even at 17 (occlusion/ patching 2-6 h, near tasks, perceptual learning/ dichoptic therapy); counselling on prognosis; seat in front of class", "marks": 3.5}, {"point": "(i) Follow-up: 4-6 weekly acuity checks during therapy, then 6-12 monthly refraction", "marks": 1.5}, {"point": "(ii) K 52-57 D: diagnosis - bilateral keratoconus (moderate/ severe, Amsler-Krumeich stage 2-3), asymmetric, worse OD; confirm with topography and pachymetry", "marks": 2}, {"point": "(ii) Management: stop eye rubbing, treat allergy; corneal collagen cross-linking to halt progression (young, progressive); visual rehabilitation with RGP/ Rose K/ hybrid/ scleral lenses; ICRS; keratoplasty (DALK/ PK) if CL intolerance or scarring", "marks": 4}, {"point": "(ii) Follow-up: topography/ pachymetry every 3-6 months to detect progression; CL fit reviews; watch for hydrops", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

5. List the pre-fitting assessment required for rigid gas-permeable contact lenses. (5 marks)', '1. History - reason for wanting lenses and motivation, occupation and environment (dust, screens), hobbies/ sports, previous contact lens experience, ocular and systemic history (allergy, dry eye, diabetes, thyroid disease, pregnancy), medications (antihistamines, contraceptives, isotretinoin) and ability to handle lenses and maintain hygiene.
2. Refraction and visual acuity (spectacle prescription, vertex distance for powers above 4 D).
3. Keratometry and corneal topography - corneal curvature, amount and type of astigmatism, keratoconus or other irregularity.
4. Measurements - horizontal visible iris diameter (HVID), pupil size in normal and dim light, palpebral aperture height, lid position relative to the limbus and lid tension.
5. Tear film assessment - tear break-up time, Schirmer test, tear meniscus height; blink rate and completeness.
6. Slit lamp examination - lids and lashes (blepharitis, meibomian gland dysfunction), conjunctiva (papillae, pinguecula), cornea (staining, scars, vascularisation), and corneal sensitivity.
7. Exclude contraindications - active infection or inflammation, severe dry eye, poor hygiene or compliance.', null, '[{"point": "History: reason/ motivation, occupation, hobbies, previous CL wear, allergies, systemic disease (diabetes, thyroid, pregnancy), medicines, hygiene", "marks": 1}, {"point": "Refraction and VA; keratometry/ topography (corneal shape, astigmatism, keratoconus)", "marks": 1}, {"point": "Measurements: HVID, pupil size in bright and dim light, palpebral aperture, lid position and tension", "marks": 1}, {"point": "Tear film: TBUT, Schirmer, tear meniscus; blink rate and completeness", "marks": 1}, {"point": "Slit lamp: lids/ lashes (blepharitis), conjunctiva (papillae), cornea (staining, scars, neovascularisation), corneal sensitivity; exclude contraindications", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

6. What is dry retinoscopy? How is it different from wet retinoscopy? (4 marks)', 'Dry retinoscopy (static retinoscopy without drugs) is objective refraction done without cycloplegic drops; the patient looks at a distant target (often with fogging) to relax accommodation.
Wet retinoscopy (cycloplegic retinoscopy) is done after instilling cycloplegic drops (cyclopentolate 1%, atropine 1%, homatropine) that paralyse accommodation.
Differences: (1) Accommodation - active (may be controlled only partly) in dry; paralysed in wet, so wet reveals latent hyperopia and the full refractive error; essential in children, accommodative esotropia, pseudomyopia and inconsistent results. (2) Allowance - after wet retinoscopy a tonus allowance is deducted (about 0.5-1 D for atropine) and a post-mydriatic test (PMT) is done before prescribing; dry needs only the working-distance allowance. (3) Pupil - normal size in dry; dilated in wet, which allows a view of the fundus but adds peripheral aberrations. (4) Practicality - dry is quick, with no side-effects; wet takes longer and causes blurred near vision and glare for hours (cyclopentolate) or days (atropine), with possible drug reactions.', null, '[{"point": "Dry (static) retinoscopy: objective refraction without cycloplegic drugs, accommodation relaxed by distance fixation/ fogging", "marks": 1}, {"point": "Wet (cycloplegic) retinoscopy: after cycloplegic drops (cyclopentolate, atropine) paralyse accommodation", "marks": 1}, {"point": "Differences: wet reveals latent hyperopia and true refraction in children/ accommodative esotropia; needs tonus allowance; pupil dilated (aberrations), blur and photophobia for hours/ days, takes longer; dry is quick, no drug side-effects, prescription closer to what the patient accepts", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

7. Convert the presenting visual acuity of the patient from feet to metre notation. (2 marks)', 'Metre notation = 6/(6 x denominator / 20). OD: 20/200 = 6/60. OS: 20/80 = 6/24.', null, '[{"point": "OD 20/200 = 6/60", "marks": 1}, {"point": "OS 20/80 = 6/24", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

8. Describe the different types of cycloplegics, their duration of action and their indications. (6 marks)', 'Cycloplegics are antimuscarinic drugs that paralyse the ciliary muscle (and dilate the pupil):
1. Atropine 1% (drops or ointment) - the strongest; maximum effect in 2-3 days of use; action lasts 7-14 days. Indications: cycloplegic refraction in young children (under about 5-6 years) and in accommodative esotropia/ high hyperopia; penalisation therapy for amblyopia; uveitis (relieves pain, prevents synechiae); low-dose atropine (0.01-0.05%) for myopia control.
2. Cyclopentolate 0.5-1% - onset 30-60 minutes, lasts 12-24 hours. Indication: routine cycloplegic refraction in children and young adults (the drug of choice).
3. Homatropine 2% - lasts 1-3 days. Indications: uveitis and iritis; refraction when atropine is not tolerated.
4. Tropicamide 0.5-1% - onset 20-30 minutes, lasts 4-6 hours; weak cycloplegia. Indications: dilating the pupil for fundus examination; cycloplegic refraction in adults.
5. Scopolamine (hyoscine) 0.25% - lasts 3-7 days. Indications: alternative when allergic to atropine; uveitis.', null, '[{"point": "Atropine 1% (ointment/ drops): action up to 7-14 days; young children (under 5-6 years), accommodative esotropia, amblyopia penalisation, uveitis", "marks": 1.5}, {"point": "Cyclopentolate 0.5-1%: 12-24 hours; drug of choice for routine cycloplegic refraction in children and young adults", "marks": 1.5}, {"point": "Homatropine 2%: 1-3 days; uveitis/ iritis, refraction if atropine not tolerated", "marks": 1}, {"point": "Tropicamide 0.5-1%: 4-6 hours; mainly mydriasis for fundus examination, weak cycloplegia in adults", "marks": 1}, {"point": "Scopolamine (hyoscine) 0.25%: 3-7 days; when allergic to atropine, uveitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
You are appointed as an optometrist at one of the regional referral hospitals. During your clinical practice, a 17-year-old girl studying in class 12 is referred to you from a district hospital with complaints of blurred vision not improving with refraction. Her class teacher had told the father that his daughter was having difficulty in copying words from the blackboard. On examination, the following was noted (OD / OS):
- PVA: 20/200 / 20/80
- Dry retinoscopy: +1.75/-5.50 x 180 / +1.00/-1.50 x 180
- BCVA at PMT: 6/18 / 6/9

9. What is the role of an optometrist in the school eye health programme? (6 marks)', '1. Planning and coordination - work with the health and education ministries, school health coordinators and the district hospital to plan screening every year (priority ages, e.g. new entrants and grade-wise rounds).
2. Training - train teachers and school health coordinators to do basic vision screening with a Snellen or E chart and to refer children with acuity worse than 6/9-6/12, squint, or other complaints.
3. Screening and examination - check visual acuity, do objective and subjective (cycloplegic where needed) refraction, binocular vision and squint tests, colour vision, and a basic anterior segment examination to detect conjunctivitis, allergy, trachoma, vitamin A deficiency and injuries.
4. Correction - prescribe and dispense affordable, well-fitted spectacles (polycarbonate), encourage wearing and check compliance; low vision assessment and aids for visually impaired children.
5. Referral - refer children with pathology, amblyopia or squint needing surgery, cataract or retinal disease to the ophthalmologist, and follow them up.
6. Health education - teach children, teachers and parents about eye care: outdoor time and limited screen time to slow myopia, proper reading distance and lighting, eye safety and prevention of injuries, hygiene, and diet.
7. School environment - advise on classroom lighting, board contrast and seating of children with low vision.
8. Records and research - keep data on screening, spectacle compliance and referrals for planning and reporting.', null, '[{"point": "Planning and training: work with Ministry of Health/ Education; train teachers and health coordinators to screen vision (Snellen/ E chart, 6/9 or 6/12 referral)", "marks": 1.5}, {"point": "Screening and examination: vision screening, refraction (cycloplegic where needed), detection of squint, amblyopia, colour vision defects, allergic/ infective eye disease, vitamin A deficiency", "marks": 1.5}, {"point": "Correction and referral: prescribe and dispense affordable spectacles, low vision aids; refer to ophthalmologist for pathology; follow-up and spectacle compliance", "marks": 1.5}, {"point": "Education and records: eye health education (outdoor time for myopia, screen time, injuries, hygiene), classroom lighting/ seating advice, data and reporting", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case1', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

1. What is the most probable reason for blurred vision in the right eye? (3 marks)', 'The most probable reason is posterior capsular opacification (PCO, ''after-cataract'') in the right eye: it had cataract surgery 8 years ago, and now the retinoscopy reflex is dull and the fundus cannot be seen clearly, which points to opacity of the posterior capsule behind the IOL. Diabetic retinopathy (possible diabetic macular oedema) and the uncorrected refractive error also contribute, which is why vision improves only to 6/24.', null, '[{"point": "Posterior capsular opacification (after-cataract) in the pseudophakic right eye: dull retinoscopy reflex and hazy fundus view 8 years after surgery", "marks": 2}, {"point": "Contributing: diabetic retinopathy/ diabetic macular oedema and refractive change (myopic shift)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

2. Briefly describe the grades and management of diabetic retinopathy. (10 marks)', 'Grades (International Clinical DR Severity Scale/ ETDRS) and management:
1. No apparent retinopathy - annual dilated fundus screening; good control of blood glucose (HbA1c below about 7%), blood pressure and lipids, stop smoking.
2. Mild non-proliferative DR (NPDR) - microaneurysms only; review every 9-12 months; systemic control.
3. Moderate NPDR - more than microaneurysms (dot and blot haemorrhages, hard exudates, cotton wool spots) but less than severe; review every 3-6 months.
4. Severe NPDR - the 4-2-1 rule: intraretinal haemorrhages in all 4 quadrants, venous beading in 2 or more quadrants, or IRMA in 1 or more quadrant; review every 2-4 months, consider early panretinal photocoagulation (PRP), especially if follow-up is uncertain or the patient has type 2 diabetes.
5. Proliferative DR (PDR) - new vessels on the disc (NVD) or elsewhere (NVE), preretinal or vitreous haemorrhage, fibrovascular proliferation and tractional retinal detachment; treat with PRP laser and/or anti-VEGF injections; vitrectomy for non-clearing vitreous haemorrhage or tractional detachment involving the macula.
6. Diabetic macular oedema (can occur at any stage) - centre-involving oedema: intravitreal anti-VEGF (bevacizumab, ranibizumab, aflibercept) first line, intravitreal steroids in selected cases; non-centre-involving clinically significant oedema: focal/ grid laser.
For all grades: patient education, systemic control with the physician, regular screening, and refraction and low vision rehabilitation for residual visual loss.', null, '[{"point": "No apparent DR: annual screening; control blood sugar (HbA1c < 7%), BP, lipids", "marks": 1}, {"point": "Mild NPDR (microaneurysms only): 9-12 monthly review; systemic control", "marks": 1.5}, {"point": "Moderate NPDR (more than microaneurysms - dot/ blot haemorrhages, hard exudates, cotton wool spots, less than severe): review 3-6 monthly", "marks": 1.5}, {"point": "Severe NPDR (4-2-1 rule: haemorrhages in 4 quadrants, venous beading in 2, IRMA in 1): 2-4 monthly review, consider early PRP", "marks": 2}, {"point": "PDR (NVD/ NVE, vitreous/ preretinal haemorrhage, tractional RD): PRP laser, anti-VEGF, vitrectomy for non-clearing haemorrhage/ tractional detachment", "marks": 2}, {"point": "Diabetic macular oedema (any stage): anti-VEGF injections (first line for centre-involving), focal/ grid laser, intravitreal steroids; low vision care", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

3. List the risk factors for diabetic retinopathy. (4 marks)', '1. Duration of diabetes - the most important factor (he has had diabetes for 16 years). 2. Poor glycaemic control - high HbA1c (his is 7.6%). 3. Hypertension. 4. Dyslipidaemia (high cholesterol and triglycerides - linked with hard exudates and macular oedema). 5. Diabetic nephropathy/ proteinuria. 6. Pregnancy and puberty. 7. Anaemia, smoking and obesity. 8. Cataract surgery and rapid tightening of glucose control can worsen existing retinopathy or macular oedema. 9. Type 1 diabetes and genetic factors.', null, '[{"point": "Long duration of diabetes (most important - he has 16 years) and poor glycaemic control (high HbA1c - 7.6%)", "marks": 1.5}, {"point": "Hypertension, dyslipidaemia, diabetic nephropathy/ proteinuria", "marks": 1.5}, {"point": "Others: pregnancy, puberty, anaemia, smoking, obesity, rapid tightening of glucose control, cataract surgery (can worsen DR/ DMO)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

4. Does the patient need laser treatment in the right eye? If yes, name the type of laser. (3 marks)', 'Yes. The right eye most probably has posterior capsular opacification, which is treated with a neodymium:YAG (Nd:YAG, 1064 nm) laser posterior capsulotomy - the laser makes an opening in the opacified capsule, which should improve vision and the view of the fundus. After capsulotomy, a dilated fundus examination is done to grade the retinopathy properly; panretinal (argon/ PASCAL) laser is not needed for grade II non-proliferative retinopathy unless it progresses to severe NPDR/ PDR, and macular oedema would be treated with anti-VEGF or focal laser.', null, '[{"point": "Yes - for posterior capsular opacification", "marks": 1}, {"point": "Nd:YAG laser posterior capsulotomy (1064 nm, photodisruption); PRP is not needed for grade II (non-proliferative) DR unless it progresses or macular oedema develops", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

5. What kind of cataract surgery would the patient have had in the right eye? What are the types of cataract surgery? (4 marks)', 'He would have had an extracapsular type of surgery with a posterior chamber intraocular lens - most probably manual small incision cataract surgery (MSICS) or phacoemulsification (or conventional ECCE) - because posterior capsular opacification can only develop when the posterior capsule is left in the eye. Types of cataract surgery: 1. Intracapsular cataract extraction (ICCE) - the whole lens with its capsule is removed (cryoextraction), leaving the eye aphakic (thick glasses or anterior chamber IOL); now rarely done. 2. Extracapsular cataract extraction (ECCE) - a large (10-12 mm) incision, the nucleus is expressed and the cortex aspirated, leaving the posterior capsule; sutures needed. 3. Manual small incision cataract surgery (MSICS) - a 6-7 mm self-sealing scleral tunnel, sutureless; widely used in Bhutan and South Asia. 4. Phacoemulsification - the nucleus is broken up with ultrasound through a 2-3 mm corneal incision and a foldable IOL inserted. 5. Femtosecond laser-assisted cataract surgery (FLACS).', null, '[{"point": "An extracapsular procedure with a posterior chamber IOL - MSICS or phacoemulsification (or ECCE) - because PCO can only form when the posterior capsule is left", "marks": 1.5}, {"point": "Types: ICCE (whole lens with capsule removed; aphakia), ECCE (large incision, nucleus expressed), MSICS (manual small incision, sutureless tunnel), phacoemulsification (ultrasound, 2-3 mm incision, foldable IOL), femtosecond laser-assisted (FLACS)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

6. ''The patient is a potential referral to the low vision clinic.'' Give justifications to support this statement. (6 marks)', '1. Visual acuity: his best corrected acuity is 6/24 in the right eye and 6/48 in the left. The better eye is worse than 6/18, which meets the WHO definition of low vision (moderate visual impairment: best corrected VA in the better eye worse than 6/18 down to 3/60, or a field of less than 10 degrees, after standard treatment). 2. Irreversible and progressive disease: the left eye has proliferative diabetic retinopathy already treated with laser, and the ophthalmologist says its prognosis is poor; the right eye also has diabetic retinopathy, which may progress (and laser itself can reduce fields and night vision). Refraction does not restore normal vision. 3. Function: his blurred distance vision (and probably reading and mobility in dim light) affects daily activities, reading, recognising faces and independence. A low vision clinic can assess his functional needs and give optical aids (magnifiers, telescopes, high adds), non-optical aids (lighting, contrast, large print), training and counselling, so he can make the best use of his remaining vision.', null, '[{"point": "Best corrected VA in the better eye is 6/24 (worse than 6/18) - meets the WHO definition of low vision/ moderate visual impairment (worse than 6/18 to 3/60 in the better eye)", "marks": 2}, {"point": "Irreversible/ progressive disease: PDR in the left eye with poor prognosis after laser; DR in the right eye; vision not improved to normal with refraction", "marks": 2}, {"point": "Functional needs: difficulty with distance tasks (and reading, mobility), retired teacher''s daily activities; can benefit from magnifiers, telescopes, lighting, contrast, training and counselling", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

7. Name the methods of objective refraction. Tabulate the differences between objective and subjective refraction. (6 marks)', 'Methods of objective refraction: retinoscopy (streak or spot; static, dynamic and cycloplegic retinoscopy), automated refraction (autorefractometer), photorefraction/ photoscreening, keratometry (corneal astigmatism only), and wavefront aberrometry.
Differences (objective | subjective):
Basis: examiner measures the eye''s refractive state from reflected light, no response needed | based on the patient''s responses to lenses ("which is clearer?")
Patients: suitable for infants, children, non-verbal, cognitively impaired or malingering patients | needs a cooperative, literate/ verbal patient
Role: gives the starting point | refines sphere, cylinder axis and power (Jackson cross cylinder), binocular balance; gives the final prescription
Information: refractive error only; no measure of acuity or comfort | measures visual acuity and what the patient accepts
Limits: affected by media opacity (dull reflex), small pupil, accommodation and alignment | affected by fatigue, attention and patient reliability; takes longer
Instruments: retinoscope, autorefractor, aberrometer | trial frame/ phoropter, charts, cross cylinder, duochrome', null, '[{"point": "Methods: retinoscopy (streak/ spot; static, dynamic, cycloplegic), autorefractometry, photorefraction/ photoscreening, keratometry (corneal), wavefront aberrometry", "marks": 2}, {"point": "Table: objective - done by the examiner without patient''s responses; subjective - based on patient''s responses", "marks": 1}, {"point": "Objective - useful for children, non-verbal, malingerers, starting point; subjective - refines sphere/ cylinder/ axis, binocular balance, final prescription", "marks": 1.5}, {"point": "Objective - quick, does not measure acuity or comfort; affected by media/ reflex; subjective - needs cooperation, time, gives VA and patient acceptance", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

8. What would be your advice to the patient if:
(i) the patient wants glasses for distance vision? (3 marks)
(ii) the patient wants cataract surgery for the left eye? (3 marks) (6 marks)', '(i) Glasses for distance: explain that the main cause of blur in the right eye is probably the opacified capsule, so he should first have a Nd:YAG capsulotomy; then a fresh refraction is done and glasses prescribed. A new prescription now may help only a little (right eye best 6/24) because of the capsule and the diabetic retinopathy. Vision should be stable before prescribing - glasses are best prescribed when blood sugar is well controlled, since swings in glucose change the refraction. He should know that glasses cannot fully restore vision; low vision aids can help further.
(ii) Cataract surgery for the left eye: explain honestly that the visual prognosis is guarded to poor because the left eye has proliferative diabetic retinopathy; surgery is worthwhile only if a significant cataract is limiting vision or the view of the retina needed for treatment. Before surgery the retinopathy should be stable (laser completed, any macular oedema treated - often anti-VEGF before or at the time of surgery), and diabetes, blood pressure and lipids well controlled. He must understand the risks (worsening of macular oedema and retinopathy, inflammation, vitreous haemorrhage) and attend close post-operative follow-up.', null, '[{"point": "(i) Treat PCO first (Nd:YAG capsulotomy), then refract again and prescribe; glasses will improve vision only partly because of DR; may give current correction meanwhile; review after blood sugar is stable", "marks": 3}, {"point": "(ii) Left eye prognosis is guarded/ poor because of PDR; surgery only if the cataract is significant; first stabilise DR (complete PRP, treat DMO/ anti-VEGF before surgery), good glycaemic control; realistic expectations; close post-operative follow-up (risk of DMO, progression)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
During your clinical practice, a 64-year-old retired teacher visits you with a complaint of blurring of distance vision. He has been under medication for type II diabetes for the past 16 years, and his present HbA1c is 7.6%. He had cataract surgery in the right eye 8 years ago. An ophthalmologist had treated the left eye with an ophthalmic laser and told him that the visual prognosis in the left eye is poor. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA: 6/48 / 5/60
- Objective refraction: -2.50/-0.75 x 90 (dull reflex) / -2.50/-0.75 x 90
- BCVA: 6/24 / 6/48
- Posterior segment (dilated): not visible clearly, grade II diabetic retinopathy noted / proliferative diabetic retinopathy noted

9. What are the pre-operative investigations for cataract surgery? (8 marks)', 'Ocular: 1. Visual acuity (UDVA, BCVA, pinhole) and refraction of both eyes. 2. Slit lamp examination - cornea (clarity, guttata), anterior chamber depth, type and grade of cataract, pupil size and dilation, pseudoexfoliation, phacodonesis. 3. IOP measurement (glaucoma). 4. Fundus examination; B-scan ultrasound if the fundus cannot be seen; tests of macular and retinal function in dense cataract - light perception and projection, Maddox rod, two-point discrimination; OCT of the macula when possible (diabetic patients). 5. Biometry - keratometry and axial length (A-scan or optical biometry) to calculate IOL power. 6. Specular microscopy (endothelial cell count) where available. 7. Lacrimal sac syringing or regurgitation test to exclude dacryocystitis; examination of lids and conjunctiva for infection.
Systemic: blood pressure; blood sugar/ HbA1c (diabetes control); urine examination; ECG and physician fitness for patients with heart disease; bleeding and clotting status and anticoagulant medicines; screening for HIV, hepatitis B and C as per hospital protocol; history of allergies and drugs such as tamsulosin (floppy iris).', null, '[{"point": "Ocular: VA (UDVA, BCVA, pinhole), refraction, slit lamp (cornea, AC depth, type/ grade of cataract, pupil dilation, pseudoexfoliation), IOP, fundus/ B-scan if no view, macular function (PL/ PR, Maddox rod, OCT)", "marks": 3}, {"point": "Biometry: keratometry and axial length (A-scan/ optical biometry) for IOL power; specular microscopy/ endothelial count", "marks": 2}, {"point": "Adnexa: sac syringing/ ROPLAS (exclude dacryocystitis), lids, conjunctival infection", "marks": 1}, {"point": "Systemic: blood pressure, blood sugar/ HbA1c, urine, ECG/ cardiac fitness, bleeding status/ anticoagulants, HIV/ HBsAg/ HCV as per protocol, allergies", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Optometry", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2021-case2', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Custom-made ocular prostheses (artificial eyes) are most commonly made of', null, 'Modern custom artificial eyes are made of PMMA acrylic; hydroxyapatite is used for the orbital implant, not the prosthesis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crown glass', false, 1), ('B', 'Hydroxyapatite', false, 2), ('C', 'Polymethyl methacrylate (PMMA)', true, 3), ('D', 'Silicone hydrogel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an emmetropic eye, the fundus image seen with a direct ophthalmoscope is magnified about', null, 'Direct ophthalmoscopy gives about 15x magnification (60 D / 4); indirect ophthalmoscopy gives only about 2-5x.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 times', false, 1), ('B', '2 times', false, 2), ('C', '5 times', false, 3), ('D', '15 times', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '3 and 9 o''clock corneal staining is a complication typically associated with', null, 'Peripheral 3 and 9 o''clock staining comes from drying at the edge of RGP lenses (poor blinking, edge lift).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Punctal plugs', false, 1), ('B', 'Spectacles with high-index lenses', false, 2), ('C', 'Rigid gas-permeable contact lenses', true, 3), ('D', 'Daily disposable soft lenses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the WHO (ICD-11) classification of visual impairment, presenting distance visual acuity worse than 3/60 in the better eye is', null, 'ICD-11: worse than 6/12 mild, worse than 6/18 moderate, worse than 6/60 severe, worse than 3/60 blindness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moderate visual impairment', false, 1), ('B', 'Blindness', true, 2), ('C', 'Severe visual impairment', false, 3), ('D', 'Mild visual impairment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In herpes zoster ophthalmicus, vesicles on the tip of the nose (Hutchinson''s sign) mean a high risk of eye involvement because they show involvement of the', null, 'The nasociliary nerve supplies both the tip of the nose and the eye (cornea, uvea).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frontal nerve', false, 1), ('B', 'Nasociliary nerve', true, 2), ('C', 'Lacrimal nerve', false, 3), ('D', 'Maxillary nerve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which technique gives the lowest recurrence rate after excision of a primary pterygium?', null, 'Conjunctival autografting markedly reduces recurrence compared with bare sclera excision.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Excision with conjunctival autograft', true, 1), ('B', 'Topical steroid drops without surgery', false, 2), ('C', 'Bare sclera excision alone', false, 3), ('D', 'Lubricant drops only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

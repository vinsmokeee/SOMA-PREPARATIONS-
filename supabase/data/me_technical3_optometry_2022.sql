-- ME Paper III (Technical, Optometry): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'optometry', 'Optometry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'optometry') is null then raise exception 'unknown specialisation optometry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An individual wearing aphakic glasses will mostly experience:', null, 'High plus (aphakic) lenses magnify more towards the edge, giving pin-cushion distortion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spherical aberration', false, 1), ('B', 'Pin-cushion distortion', true, 2), ('C', 'Chromatic aberration', false, 3), ('D', 'Barrel distortion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are risk factor for retinopathy of prematurity in newborn EXCEPT', null, 'Prematurity, low birth weight and oxygen therapy are ROP risk factors; a high APGAR score is not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High APGAR score', true, 1), ('B', 'Low gestational age', false, 2), ('C', 'Low birth weight', false, 3), ('D', 'O2 supplementation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is NOT TRUE regarding prescription for ametropia?', null, 'Under-correcting myopia does not slow progression (it may speed it up); full correction is advised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Small amount of astigmatism may not be prescribed if the sphere power is high.', false, 1), ('B', 'Hyperopia should be under-corrected in individuals with exophoria.', false, 2), ('C', 'Myopia should be under-corrected as a myopia control strategy.', true, 3), ('D', 'Pseudo myopia can be ruled out by cycloplegic refraction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spectacle temples vary significantly in their construction. Which of the following is NOT a category of a temple?', null, 'Temple types include skull, library, riding bow (curl), spring and convertible; ''saddle'' is a bridge type.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Library', false, 1), ('B', 'Riding bow', false, 2), ('C', 'Saddle', true, 3), ('D', 'Skull', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is CORRECT regarding biometry?', null, 'A longer eye needs a weaker IOL, so IOL power falls as axial length rises (SRK: P = A - 2.5L - 0.9K).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Curvature of the cornea will not interfere with the final IOL power.', false, 1), ('B', '‘A constant’ of an IOL does not influence the final IOL power.', false, 2), ('C', 'Standard SRK formula can be used for all eyes irrespective of axial length.', false, 3), ('D', 'Longer the axial length, the lower will be the IOL power.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Recurrent bilateral conjunctivitis occurring with the onset of hot weather in young boys with symptoms of burning, itching, and lacrimation with cobblestone papillae in the palpebral conjunctiva is:', null, 'Seasonal, bilateral, itchy disease of young boys with cobblestone papillae = vernal keratoconjunctivitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vernal keratoconjunctivitis', true, 1), ('B', 'Trachoma', false, 2), ('C', 'Mucopurulent conjunctivitis', false, 3), ('D', 'Phlyctenular conjunctivitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Effective treatment option for dendritic corneal ulcers is:', null, 'Dendritic ulcers are herpes simplex keratitis: treat with antiviral acyclovir ointment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ketorolac eye drop', false, 1), ('B', 'Moxifloxacine eye drop', false, 2), ('C', 'Chloramphenicol ointment', false, 3), ('D', 'Acyclovir ointment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to visual optics, which one of the following statements is FALSE?', null, 'There is no ''total internal refraction''; a mirage is explained by refraction in air layers (total internal reflection).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colours in a rainbow are formed by the phenomenon of dispersion.', false, 1), ('B', 'Mirage is an example of total internal refraction of light.', true, 2), ('C', 'Reddish appearance of the sun at sunrise is explained by Rayleigh’s law of scattering.', false, 3), ('D', 'Rearview mirror of a vehicle should produce a diminished and virtual image.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the velocity of light in a diamond if the refractive index of the diamond with respect to vacuum is 2.5?', null, 'v = c / n = 3.0 x 10^8 / 2.5 = 1.2 x 10^8 m/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.5 x 10^8 m/s', false, 1), ('B', '5.0 x 10^8 m/s', false, 2), ('C', '1.2 x 10^8 m/s', true, 3), ('D', '3.0 x 10^8 m/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Distometer is an ophthalmic instrument to measure:', null, 'A distometer measures the back vertex distance of spectacles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Facial wrap', false, 1), ('B', 'Pantoscopic tilt', false, 2), ('C', 'Vertex distance', true, 3), ('D', 'Interpupillary distance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 55-year-old bilateral pseudophakic man with a distance correction of +0.75 wants to wear only near correction. What would his glass prescription be for near work at 40 cm?', null, 'A pseudophake cannot accommodate: +0.75 distance + 2.50 D for 40 cm = +3.25 DS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '+2.50 DS', false, 1), ('B', '+3.00 DS', false, 2), ('C', '+3.75 DS', false, 3), ('D', '+3.25 DS', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient presents with severe eye pain four days following cataract surgery. On examination with a torch, the eye is red and inflamed with ciliary injection and a layer of pus in the anterior chamber. The most likely diagnosis is', null, 'Severe pain, ciliary injection and hypopyon days after cataract surgery = acute endophthalmitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Endophthalmitis', true, 1), ('B', 'HLA B27 associated uveitis', false, 2), ('C', 'Corneal ulcer', false, 3), ('D', 'Normal postoperative inflammation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During Humphrey Visual Field (HVF) testing, if an individual presses the button without seeing the light, there could be high:', null, 'Pressing without seeing a stimulus is a false-positive response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pattern losses', false, 1), ('B', 'Fixation losses', false, 2), ('C', 'False negative', false, 3), ('D', 'False positive', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most dangerous differential diagnosis to consider for leukocoria is:', null, 'Retinoblastoma is the life-threatening cause of leukocoria that must be ruled out.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corneal ulcer', false, 1), ('B', 'Retinoblastoma', true, 2), ('C', 'Congenital cataract', false, 3), ('D', 'Sarcoidosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most correct statement regarding ocular chemical injuries is:', null, 'Immediate, copious irrigation is the first and most important treatment of chemical injury.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copious and urgent irrigation is the best emergency treatment.', true, 1), ('B', 'Detailed history should be taken prior to starting the management.', false, 2), ('C', 'It is useful to neutralise acid injuries with an alkaline solution and vice versa.', false, 3), ('D', 'Acid splashes are more destructive than alkaline splashes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'FDA has classified soft contact lens material as Group I to Group IV. Which of the following classification sequence is CORRECT?', null, 'FDA groups: I non-ionic low water, II non-ionic high water, III ionic low water, IV ionic high water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ionic low WC, Ionic high WC, Non-Ionic low WC, Non-Ionic high WC', false, 1), ('B', 'Non-ionic high WC, Non-ionic low WC, Ionic high WC, Ionic low WC', false, 2), ('C', 'Ionic high WC, Ionic low WC, Non-Ionic high WC, Non-Ionic low WC', false, 3), ('D', 'Non-ionic low WC, Non-ionic high WC, Ionic low WC, Ionic high WC', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drugs is not used topically for the treatment of open-angle glaucoma?', null, 'Acetazolamide is a carbonic anhydrase inhibitor given orally or intravenously, not as a drop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dorzolamide', false, 1), ('B', 'Brimonidine', false, 2), ('C', 'Acetazolamide', true, 3), ('D', 'Latanoprost', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pachymetry is a measurement of __________ and is used as a test to determine___________.', null, 'Pachymetry measures corneal thickness; thinning helps diagnose and monitor keratoconus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corneal curvature; RGP fit', false, 1), ('B', 'Corneal thickness; keratoconus', true, 2), ('C', 'Corneal thickness; astigmatism', false, 3), ('D', 'Corneal curvature; glaucoma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following tests can be performed using an optical coherence tomography EXCEPT', null, 'OCT uses light, not ultrasound; ''OCT-ultrasonography'' is not an OCT test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'OCT-Nerve fibre layer', false, 1), ('B', 'OCT-Radial', false, 2), ('C', 'OCT-Angiography', false, 3), ('D', 'OCT-Ultrasonography', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ICD-10 code for ''disorders of refraction and accommodation'' is:', null, 'ICD-10 H52 = disorders of refraction and accommodation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H10', false, 1), ('B', 'H52', true, 2), ('C', 'H57', false, 3), ('D', 'H25', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following abbreviation is INCORRECT in ophthalmology?', null, 'VKC is vernal keratoconjunctivitis, not ''viral''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PKP: Penetrating keratoplasty', false, 1), ('B', 'VKC: Viral keratoconjuctivitis', true, 2), ('C', 'FTMH: Full thickness macular hole', false, 3), ('D', 'RAF Rule: Royal Air Force Rule', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child with oculocutaneous albinism usually complains of', null, 'Lack of iris and fundus pigment lets in excess light, so photophobia is the usual complaint.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Photophobia', true, 1), ('B', 'Near vision difficulty', false, 2), ('C', 'Colour blindness', false, 3), ('D', 'Night blindness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In dispensing optics, which of the following statement is FALSE?', null, 'Polycarbonate is very impact-resistant but its soft surface scratches easily unless hard-coated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'If the distance IPD of an individual is 60mm, the near IPD would be 56mm.', false, 1), ('B', 'Polycarbonate lenses are impact and scratch-resistant.', true, 2), ('C', 'Aspheric lenses are prescribed in cases of high powers.', false, 3), ('D', 'A +3.00 spectacle designed for near should not be given for +3.00 distance correction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Tabulate the causes of central and peripheral vision loss.', 'Central vision loss (affects reading, faces, colour, fine detail) | Peripheral vision loss (affects mobility, night vision, bumping into things)
Age-related macular degeneration (dry and wet) | Glaucoma (arcuate defects, tunnel vision)
Macular hole and epiretinal membrane | Retinitis pigmentosa and other rod-cone dystrophies (ring scotoma, tunnel vision)
Diabetic macular oedema; central serous chorioretinopathy | Retinal detachment (field loss on the opposite side)
Stargardt disease and other macular dystrophies | Stroke and other brain lesions (homonymous hemianopia)
Myopic maculopathy, macular scars (e.g. toxoplasmosis) | Pituitary tumour (bitemporal hemianopia)
Optic neuritis and toxic/ nutritional optic neuropathy (central or centrocaecal scotoma) | Extensive panretinal laser, peripheral retinal vein or artery occlusion, chronic papilloedema
In a table, give the cause in one column and a short note (field defect or typical patient) in the next.', null, '[{"point": "Central vision loss causes (at least 4): AMD, macular hole, diabetic macular oedema, central serous chorioretinopathy, macular dystrophies (Stargardt), toxic/ nutritional and optic neuritis (central scotoma), myopic maculopathy, macular scar", "marks": 2.5}, {"point": "Peripheral vision loss causes (at least 4): glaucoma, retinitis pigmentosa, retinal detachment, stroke/ hemianopia, pituitary tumour (bitemporal), panretinal photocoagulation, vascular occlusion of the peripheral retina, papilloedema (enlarged blind spot, constriction)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on monocular telescope.', 'A monocular telescope is an afocal optical system used by low vision patients mainly for seeing distant objects. Types: Galilean (plus objective and minus eyepiece; upright image, short and light but low power, up to about 4x, and small field) and Keplerian (two plus lenses with a prism to erect the image; brighter, larger field and higher powers, but longer and heavier). Magnification = -Fe/Fo (eyepiece power over objective power); the power needed is estimated from the acuity ratio (present acuity / target acuity, e.g. 6/36 to 6/6 needs 6x).
Forms: hand-held (most common, cheap, for brief ''spotting'' tasks such as reading the board, signs, bus numbers or recognising faces), clip-on, spectacle-mounted or bioptic (mounted high in the spectacle lens so the wearer looks through it briefly). Many are focusable for intermediate or near tasks, and a reading cap can be added for near.
Limitations: the field of view becomes smaller as power increases, movement is magnified, depth judgement is poor, and it must not be used while walking; good illumination and steady hands help. Training is essential: locating the target with the naked eye first, focusing, scanning, tracking and steadying the telescope against the face or a surface.', null, '[{"point": "Definition/ optics: afocal Galilean (plus objective, minus eyepiece; upright, short, light, low power, small field) or Keplerian (two plus lenses with prism; brighter, larger field, higher power) system; magnification M = -Fe/Fo or by acuity ratio", "marks": 2}, {"point": "Uses and types: distance spotting (board, signs, bus numbers, TV, faces), hand-held, clip-on, spectacle-mounted, bioptic; focusable for intermediate/ near", "marks": 1.5}, {"point": "Limitations and training: reduced field, magnified motion, depth judgement, not for walking; training in localising, focusing, scanning and tracking", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Label the major reference points (A-E) of a progressive addition lens in the diagram shown below.', 'A - fitting cross: the point placed in front of the centre of the pupil (in primary gaze) when fitting; set using the monocular PD and fitting height.
B - prism reference point: the point (usually about 2-4 mm below the fitting cross, midway between the two engraved circles) where the prescribed prism and thinning prism are checked.
C - near verification circle: the area where the near power (distance power plus the addition) is measured with the focimeter.
D - permanent (hidden, engraved) alignment mark: a small circle, one each side 17 mm from the centre (34 mm apart), etched into the lens so the temporary ink markings can be restored; the addition power (ADD) and the manufacturer''s logo are engraved beneath them.
E - distance verification (reference) circle: the area above the fitting cross where the distance prescription is checked.
The blue lines mark the edges of the progressive corridor and the peripheral zones of unwanted astigmatism.', null, '[{"point": "A: fitting cross (fitting point, placed in front of the pupil centre)", "marks": 1}, {"point": "B: prism reference point (where prism is checked; usually 4 mm below the fitting cross, midway between the hidden circles)", "marks": 1}, {"point": "C: near verification (reading) circle - where the near power (distance + add) is checked", "marks": 1}, {"point": "D: permanent (hidden, engraved) alignment mark/ circle, 34 mm apart, used to re-mark the lens; add power and logo engraved below them", "marks": 1}, {"point": "E: distance verification (reference) circle - where the distance power is checked with the focimeter", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2022-pal.png')
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 1. What is the most probable diagnosis and what additional test would you perform to confirm it? (5 marks)', 'The most probable diagnosis is accommodative esotropia: high hyperopia (+6.00 D) forces the child to accommodate, and accommodative convergence makes the eyes turn in (refractive accommodative esotropia); the high AC/A ratio adds a non-refractive (convergence excess) element, so the deviation is likely larger at near - a mixed accommodative esotropia. The reduced acuity (6/18, N12) suggests bilateral ametropic (refractive) amblyopia. To confirm: cycloplegic refraction (atropine or cyclopentolate) to reveal the full hyperopia; prism cover test at distance and near, first without and then with the full cycloplegic correction - if the eyes straighten fully it is fully accommodative, a residual deviation at near confirms a high AC/A component; measure AC/A by the gradient method; check ocular motility, fundus and binocular vision.', null, '[{"point": "Diagnosis: accommodative esotropia - refractive (high hyperopia +6.00) with a non-refractive/ convergence excess component (high AC/A), i.e. mixed (partially) accommodative esotropia; possible bilateral ametropic amblyopia", "marks": 2.5}, {"point": "Confirm: cycloplegic refraction (atropine/ cyclopentolate); prism cover test at distance and near with and without full correction; AC/A by gradient method; ocular motility, fundus, binocular vision tests", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 2. Would you prescribe a bifocal glass for the child? Why? (3 marks)', 'Not straight away. First give the full cycloplegic hyperopic correction for constant wear and review after 4-6 weeks. If the eyes are straight for distance but a significant esotropia remains at near (because of the high AC/A ratio), then yes - prescribe bifocals (an executive or flat-top segment, add about +2.50 to +3.00 D, with the segment top at or just below the lower pupil margin so the child reads through it). The add reduces accommodation at near and with it the excess accommodative convergence, helping to keep the eyes aligned and supporting binocular vision.', null, '[{"point": "First prescribe full cycloplegic hyperopic correction worn full time and review", "marks": 1}, {"point": "Bifocal (executive/ flat-top, add about +2.50 to +3.00, segment top at the lower pupil margin) only if a significant esotropia remains at near with full correction (high AC/A) - relaxes accommodation and accommodative convergence at near", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 3. Expand the abbreviations ET, AC/A and UDVA. (3 marks)', 'ET = esotropia (a manifest inward deviation of the eye). AC/A = accommodative convergence / accommodation ratio (prism dioptres of convergence produced per dioptre of accommodation). UDVA = uncorrected distance visual acuity.', null, '[{"point": "ET: esotropia", "marks": 1}, {"point": "AC/A: accommodative convergence to accommodation ratio", "marks": 1}, {"point": "UDVA: uncorrected distance visual acuity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 4. Draw a diagram to illustrate the ametropia revealed on dry refraction. (4 marks)', 'Dry retinoscopy +6.00 D shows hyperopia. Diagram: parallel rays from a distant object pass through the cornea and crystalline lens and would focus at a point behind the retina, because the eyeball is short or the refractive power too weak; a blur circle falls on the retina (the child can partly clear it by accommodating). A second diagram shows a convex (plus) lens in front of the eye converging the rays so that they focus on the retina. Label the incident rays, cornea, lens, retina, the focal point behind the retina and the correcting plus lens.', null, '[{"point": "Hyperopia: parallel rays from a distant object focus behind the retina (short eyeball/ weak power); blur circle on the retina", "marks": 2}, {"point": "Correction with a convex (plus) lens bringing the focus onto the retina; labels (rays, cornea, lens, retina, focal point)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 5. Explain how you would perform the Hirschberg corneal reflex test and interpret the findings. (5 marks)', 'Method: in dim light, hold a penlight at about 33-40 cm directly in front of the child at eye level and ask (or attract) the child to look at the light. Observe where the corneal light reflex falls in each eye relative to the centre of the pupil. Interpretation: normally the reflexes are symmetrical and slightly nasal to the pupil centre (positive angle kappa). In the deviating eye, a temporally displaced reflex means esotropia, a nasally displaced reflex exotropia, and an inferior or superior displacement hyper- or hypotropia. Each 1 mm of displacement is about 7 degrees (about 15 prism dioptres): reflex at the pupil margin is about 15 degrees, mid-iris about 30 degrees and at the limbus about 45 degrees. In this child, 30 degrees ET means the reflex lies at the mid-iris on the temporal side of the deviating eye - about 60 prism dioptres. It is a quick, rough test; measure accurately with the prism cover test or Krimsky test.', null, '[{"point": "Method: penlight held at about 33-40 cm in front of the child''s eyes, child fixates the light, observe the corneal reflex position in each eye relative to the pupil centre", "marks": 2}, {"point": "Interpretation: reflex slightly nasal (angle kappa) normal; displacement temporal = esotropia, nasal = exotropia, inferior = hypertropia; 1 mm about 7 degrees (about 15 PD); pupil margin about 15 degrees, mid-iris about 30 degrees, limbus about 45 degrees", "marks": 2}, {"point": "This child: 30 degrees ET - reflex at mid-iris on the temporal side of the deviating eye, about 60 PD", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part A 6. ''School eye health programme is an important component of community ophthalmology.'' Elaborate. (5 marks)', 'Children make up a large part of the population and are easily reached in schools. Many eye problems in children - refractive error (especially myopia), amblyopia, squint, allergic eye disease and vitamin A deficiency - are common, often unnoticed by the child or parents, and treatable; untreated, they harm learning and can cause permanent visual loss (amblyopia). School eye health programmes therefore screen children (by trained teachers, nurses or vision technicians), refer those who fail, provide refraction and low-cost spectacles, and follow up to make sure glasses are worn. They also teach eye health (outdoor time and screen use to prevent myopia, avoiding eye injuries, hygiene to prevent conjunctivitis), identify children like this boy with squint and amblyopia early enough for treatment, collect data for planning, and are among the most cost-effective eye care interventions, helping meet national and WHO targets for effective refractive error coverage.', null, '[{"point": "Children are a large, reachable group; refractive error, amblyopia and squint are common, often unnoticed and treatable; early detection prevents lifelong visual impairment", "marks": 1.5}, {"point": "Activities: vision screening by trained teachers/ vision technicians, referral pathways, refraction and affordable spectacles, follow-up and spectacle compliance", "marks": 1.5}, {"point": "Wider benefits: education outcomes, health education (myopia prevention, eye injuries, hygiene), data for planning, links to SDGs/ eREC targets, cost-effective", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 1. Write down the most probable diagnosis in the right and left eyes. (2 marks)', 'Right eye: posterior subcapsular cataract together with dry (non-neovascular, atrophic) age-related macular degeneration (drusen and RPE atrophy) - both contributing to the gradual central blur; smoking is a risk factor for both. Left eye: a blind eye from old blunt trauma, probably phthisis bulbi (shrunken, disorganised globe), now covered with a cosmetic prosthetic shell.', null, '[{"point": "Right eye: posterior subcapsular cataract with dry (non-neovascular, atrophic) age-related macular degeneration", "marks": 1}, {"point": "Left eye: blind, phthisical/ disorganised eye after old blunt trauma (traumatic loss of vision), fitted with a prosthetic shell", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 2. Differentiate between a readymade and a customised prosthetic shell. (5 marks)', 'Readymade (stock) shell: mass-produced in a range of standard sizes, shapes and iris colours; chosen from a fitting set; cheap and available at once; but the fit is approximate, so it may leave gaps where discharge collects, rub the tissues, move poorly and look less natural. Customised shell: made by an ocularist from an impression (mould) of the patient''s socket or phthisical eye, with the iris and sclera hand-painted to match the fellow eye; it fits closely, so it is more comfortable, moves better, distributes pressure evenly, causes less discharge and irritation and looks natural; but it costs more, needs a skilled ocularist and several visits, and takes longer to make. Both need regular cleaning, polishing and review.', null, '[{"point": "Readymade (stock): mass-produced in standard sizes/ colours, chosen from a set, cheap, immediately available, poor fit (gaps, discomfort, discharge, poor motility), cosmetic match approximate", "marks": 2.5}, {"point": "Customised: made from an impression of the socket/ phthisical eye, iris and sclera painted to match the fellow eye, good fit and comfort, better motility and cosmesis, fewer complications, but costly, needs skilled ocularist and time", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 3. If the patient was referred to your low vision clinic, what management would you advise? (5 marks)', 'First, take a full history of his visual tasks and goals, refract carefully, and measure distance and near acuity, contrast sensitivity, glare sensitivity and the central field (Amsler grid). Refer to the ophthalmologist for cataract surgery assessment - removing the posterior subcapsular cataract may improve vision, though the AMD limits the result; as he is functionally one-eyed, counsel carefully. Meanwhile and afterwards: illuminated stand or hand-held magnifiers or high-plus reading spectacles for near; a hand-held telescope for distance spotting (TV, signs, faces); strong task lighting and absorptive filters or a cap for glare; large print, high-contrast markings and electronic magnifiers or phone apps; eccentric viewing training if a central scotoma develops. Advise stopping smoking, a diet rich in green vegetables and fish, AREDS2 supplements, home Amsler grid monitoring, polycarbonate safety spectacles to protect his only seeing eye, and refer to rehabilitation and support services.', null, '[{"point": "Assessment: history and goals, best refraction, near acuity, contrast, visual field/ central scotoma, glare", "marks": 1}, {"point": "Refer for cataract surgery assessment (PSC is treatable) with guarded prognosis due to AMD; monocular patient - counsel", "marks": 1}, {"point": "Aids: magnifiers (illuminated stand/ hand-held), high-add reading glasses, telescope for distance, good lighting, filters for glare, large print, high contrast, electronic aids", "marks": 2}, {"point": "Advice: stop smoking, AREDS2 supplements, Amsler grid monitoring, protective spectacles for the only eye, rehabilitation and support", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 4. Calculate the magnification of the monocular telescope you would advise to obtain 6/6 vision. (3 marks)', 'Magnification needed = denominator of present acuity / denominator of target acuity = 36 / 6 = 6. A 6x monocular telescope should give him about 6/6 for distance spotting tasks (in practice a slightly lower power may be chosen for a wider field).', null, '[{"point": "Magnification = present acuity / target acuity (denominators) = 36/6", "marks": 1.5}, {"point": "= 6x telescope", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 10, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 5. Write down the classification of ocular trauma. (5 marks)', 'Ocular trauma is classified as mechanical or non-mechanical. Non-mechanical injuries: chemical (alkali, acid), thermal, radiation (UV, infrared, ionising) and electrical. Mechanical injuries follow the Birmingham Eye Trauma Terminology (BETT): (1) closed-globe injury - no full-thickness wound of the eye wall: contusion (blunt injury, e.g. hyphaema, angle recession, commotio retinae, as in this patient''s bamboo stick injury) and lamellar laceration (partial-thickness wound), plus superficial foreign body; (2) open-globe injury - full-thickness wound: rupture (from blunt force, inside-out) and laceration (from a sharp object, outside-in), which is subdivided into penetrating injury (entry wound only), perforating injury (entry and exit wounds) and intraocular foreign body. The Ocular Trauma Classification Group also grades injuries by type, grade (visual acuity), pupil (relative afferent pupillary defect) and zone (I-III). Adnexal and orbital injuries (lid lacerations, orbital fractures) are recorded separately.', null, '[{"point": "Mechanical vs non-mechanical (chemical - acid/ alkali, thermal, radiation, electrical)", "marks": 1}, {"point": "BETT: closed globe - contusion, lamellar laceration (partial thickness), superficial foreign body", "marks": 1.5}, {"point": "Open globe - rupture (blunt) and laceration: penetrating (entry only), perforating (entry and exit), intraocular foreign body", "marks": 1.5}, {"point": "Grading: type, grade (VA), pupil (RAPD), zone I-III (Ocular Trauma Classification Group); also adnexal/ orbital injuries", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 11, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Part A
A four-year-old boy was screened during the school eye health programme and referred to you for a squint evaluation. On examination, the UDVA was 6/18 and near visual acuity was N12 at 40 cm in both eyes, and dry retinoscopy was +6.00 in both eyes. Squint evaluation showed 30 degrees ET on the Hirschberg test at 40 cm, and the AC/A ratio was high.
Part B
A 65-year-old presented with gradual, painless blurring of central vision and difficulty in low illumination in the right eye for the past one year. He lost the vision of his left eye after blunt ocular trauma with a bamboo stick at the age of 35 years. He is a social drinker and has smoked for the past 25 years. His best corrected visual acuity in the right eye was 6/36, and he wears a prosthetic shell on the left eye. Slit lamp examination showed a posterior subcapsular cataract, and fundoscopy showed RPE atrophy and drusen in the right eye.

Part B 6. Draw a labelled diagram to show the anatomy of a crystalline lens with posterior subcapsular cataract. (5 marks)', 'Draw a biconvex lens (anterior surface flatter than posterior). Label: the anterior capsule (thickest basement membrane), the single layer of anterior lens epithelium beneath it, the equator with the germinative zone where new fibres form and the zonules attached, the cortex (younger fibres), the nucleus (embryonic, fetal, infantile and adult layers from the centre outwards), the posterior capsule (thin, with no epithelium), the anterior and posterior poles and the Y-sutures. Show the posterior subcapsular cataract as a granular, plaque-like opacity lying just in front of the posterior capsule at the posterior pole, on the visual axis. Note: it forms from epithelial cells migrating to the posterior pole and swelling (Wedl or bladder cells); it is linked to steroids, diabetes, radiation, trauma, smoking and age, and causes glare and reduced vision in bright light and at near, as the pupil constricts over the central opacity.', null, '[{"point": "Lens anatomy labelled: anterior capsule, anterior epithelium (single layer under anterior capsule), equator with germinative zone and zonules, cortex, nucleus (embryonic, fetal, adult), posterior capsule (no epithelium), anterior and posterior poles", "marks": 3}, {"point": "Posterior subcapsular opacity drawn as a plaque just in front of the posterior capsule at the posterior pole (axial), with note: aberrant epithelial (Wedl/ bladder) cells; causes glare, near and bright-light blur", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case1', 12, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 1. What is the most probable diagnosis? Briefly describe the treatment and management plan for the case. (5 marks)', 'The most probable diagnosis is congenital nasolacrimal duct obstruction, usually due to a membrane at the lower end of the duct (valve of Hasner) that has not opened. Management: reassure the parents that most cases (about 90%) clear by 12 months. Teach lacrimal sac (Crigler) massage - firm downward pressure over the sac several times a day - and keep the lids clean with boiled cooled water; give topical antibiotic drops only when the discharge is purulent. Review regularly. If watering persists beyond about 12 months, refer for probing and syringing under anaesthesia; if probing fails, repeat probing, silicone tube intubation or balloon dacryoplasty, and dacryocystorhinostomy later if needed. Refer urgently for acute dacryocystitis, a mucocele, or any signs of congenital glaucoma (large hazy cornea, photophobia), which must always be ruled out in a watery eye.', null, '[{"point": "Congenital nasolacrimal duct obstruction (CNLDO) - imperforate membrane at the valve of Hasner", "marks": 1.5}, {"point": "Conservative until about 12 months: reassurance, lacrimal sac (Crigler) massage several times a day, lid hygiene, topical antibiotic only for purulent discharge; most resolve spontaneously", "marks": 2}, {"point": "If persisting beyond about 12 months: probing and syringing; repeat probing/ silicone intubation/ balloon dacryoplasty, DCR if still failing; urgent referral for dacryocystitis/ mucocele; rule out congenital glaucoma", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 2. What would be the refractive status of a normal child at 3 months of age? Why? (3 marks)', 'A normal 3-month-old is usually mildly hyperopic (on average about +2.00 D on cycloplegic refraction), often with some astigmatism. This is because the infant eye is short (about 17-18 mm at birth compared with about 23-24 mm in adults); although the cornea is steeper and the lens rounder, they do not fully compensate for the short length. As the eye grows during infancy and early childhood, emmetropisation reduces the hyperopia and astigmatism towards emmetropia.', null, '[{"point": "Mild hyperopia (about +2.00 D), often with some astigmatism", "marks": 1.5}, {"point": "Because the eye is short (axial length about 17-18 mm at birth); the steep cornea and round lens do not fully compensate; emmetropisation reduces it as the eye grows", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 3. If you were asked to assess the visual acuity of the child, how would you assess it? (5 marks)', 'At 3 months, acuity is assessed by objective and behavioural methods: (1) fixation and following - whether the infant fixes on and follows a light or a bright face-like toy, recorded as central, steady and maintained (CSM) for each eye, and whether the infant objects to covering one eye (showing a difference between eyes); blink to a bright light and pupil reactions; (2) preferential looking tests - Teller acuity cards or Lea gratings (or Cardiff cards in older infants): the infant prefers to look at a striped pattern rather than a plain grey area, and the finest grating that draws the gaze gives the acuity in cycles per degree, convertible to Snellen; (3) optokinetic nystagmus (OKN) drum - nystagmus in response to moving stripes shows the pathway is working; (4) visual evoked potentials (VEP) for an objective measure. Also check the red reflex for media opacities.', null, '[{"point": "Behavioural: fixation and following a light/ toy, CSM (central, steady, maintained), fixation preference, blink to light, reaction to covering each eye", "marks": 1.5}, {"point": "Preferential looking: Teller acuity cards, Cardiff cards, Lea gratings - acuity in cycles/degree, converted to Snellen", "marks": 2}, {"point": "Optokinetic nystagmus drum; visual evoked potential (VEP) for objective acuity; pupillary responses and red reflex", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 4. If the cornea was hazy and its diameter was 12 mm, what would be the probable diagnosis? (2 marks)', 'Primary congenital glaucoma (buphthalmos). A normal newborn cornea is about 10 mm across; a diameter of 12 mm or more in the first year with a hazy (oedematous) cornea, often with breaks in Descemet''s membrane (Haab''s striae), watering, photophobia and blepharospasm, indicates raised intraocular pressure stretching the immature eye. It needs urgent referral for examination under anaesthesia and surgery.', null, '[{"point": "Primary congenital glaucoma (buphthalmos): raised IOP stretches the infant cornea (diameter above 12 mm in the first year abnormal) with oedema/ Haab''s striae; also watering, photophobia, blepharospasm - urgent referral", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 5. Expand FDDT. Describe the procedure and interpretation of the FDDT. (5 marks)', 'FDDT = fluorescein dye disappearance test. Procedure: without topical anaesthetic, instil one drop of 2% fluorescein (or touch a moistened strip) into the lower conjunctival fornix of both eyes; do not wipe the eyes. After 5 minutes, examine the tear meniscus of each eye with a cobalt blue light (slit lamp, or a blue-filtered torch in infants). Interpretation: normally almost all the dye has drained through the lacrimal system and only a thin faint line remains (grade 0-1). Persistence of a lot of dye (grade 2-4), especially when one eye retains much more than the other, is a positive (abnormal) test, indicating obstruction or delayed drainage of the lacrimal passages - as in this child with congenital nasolacrimal duct obstruction. It is simple, physiological and needs little cooperation, so it is ideal for infants.', null, '[{"point": "FDDT: fluorescein dye disappearance test", "marks": 1}, {"point": "Procedure: one drop of 2% fluorescein (or strip) into the lower fornix of each eye, no anaesthetic, no wiping; after 5 minutes observe the tear meniscus with a cobalt blue light (slit lamp or torch)", "marks": 2}, {"point": "Interpretation: normal - little or no dye left (cleared through the duct); positive/ abnormal - persistent or more dye in one eye (graded 0-4), asymmetry - indicates obstruction or delayed drainage; useful in infants as it needs no cooperation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part A 6. Justify the statement: ''A child''s eye is not a small adult eye.'' (5 marks)', 'A child''s eye differs from an adult''s in structure, function and care. Structure: it is short (about 17 mm at birth), with a steeper cornea and a rounder, more powerful lens; it is usually hyperopic and grows rapidly, so refraction changes (emmetropisation, onset of myopia). The sclera is thin and elastic, so raised pressure enlarges the eye (buphthalmos), and the tissues react more to inflammation and surgery. Function: the visual system is still developing; during the critical period blur, squint or a blocked visual axis (cataract, ptosis) causes amblyopia, which becomes permanent if not treated early; acuity and binocular vision mature over the first years. Assessment and treatment: acuity needs age-appropriate tests (preferential looking, picture charts); accommodation is strong, so cycloplegic refraction is needed; prescribing rules differ; drug doses and side effects differ (e.g. atropine toxicity); diseases differ (retinopathy of prematurity, retinoblastoma, congenital cataract and glaucoma, CNLDO); IOL power after cataract surgery must allow for future growth; and treatment depends on parents'' cooperation.', null, '[{"point": "Anatomy/ growth: short axial length, steep cornea, large lens power, hyperopia, rapid growth, emmetropisation; thin, elastic sclera (stretches with raised IOP - buphthalmos)", "marks": 1.5}, {"point": "Visual development: critical period, risk of amblyopia from blur/ squint/ occlusion; acuity develops over years; binocular vision develops early", "marks": 1.5}, {"point": "Examination and management differ: cycloplegic refraction (strong accommodation), special acuity tests, different prescribing, drug dosing/ toxicity, different diseases (ROP, retinoblastoma, congenital cataract/ glaucoma, CNLDO), surgery outcomes differ (IOL power shift, inflammation)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part B 1. What are the clinical features of keratoconus? (8 marks)', 'Keratoconus is a bilateral but asymmetric, progressive, non-inflammatory thinning of the cornea that makes it bulge into a cone. It usually begins around puberty and progresses into the 30s. Symptoms: gradually blurred and distorted vision, frequent changes of spectacles, increasing myopia and irregular astigmatism that spectacles cannot correct well, glare and haloes, monocular diplopia (ghost images) and photophobia. Signs: scissors reflex and an ''oil-droplet'' reflex on retinoscopy (often a dull reflex in advanced cases, as in this patient''s left eye); distorted, irregular keratometry mires and high readings; on slit lamp - central or inferior paracentral stromal thinning, Vogt''s striae (fine vertical lines in deep stroma that disappear on pressure), Fleischer ring (iron line at the base of the cone), prominent corneal nerves and apical scarring; external signs - Munson''s sign (V-shaped bulge of the lower lid on downgaze) and Rizzuti''s sign (conical light reflex on the nasal limbus). Acute hydrops - a break in Descemet''s membrane causing sudden corneal oedema and pain - leaves a scar, as in this left eye. Topography or tomography shows inferior steepening and thinning (pachymetry). Associations: atopy and eye rubbing, Down syndrome, connective tissue disorders (Marfan, Ehlers-Danlos).', null, '[{"point": "Definition and symptoms: bilateral, asymmetric, progressive non-inflammatory corneal thinning and conical protrusion; onset at puberty; progressive blurred/ distorted vision, frequent spectacle changes, increasing myopia and irregular astigmatism, glare, haloes, monocular diplopia, photophobia", "marks": 2.5}, {"point": "Signs: scissors reflex and oil-droplet reflex on retinoscopy, irregular mires on keratometry, Munson''s sign, Rizzuti''s sign, Vogt''s striae, Fleischer ring, central/ paracentral stromal thinning, apical scarring, prominent corneal nerves", "marks": 3}, {"point": "Acute hydrops (Descemet break, sudden oedema); topography/ tomography: inferior steepening, thinning on pachymetry; associations - atopy, eye rubbing, Down syndrome, connective tissue disorders", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part B 2. What are the treatment options for keratoconus? (8 marks)', '1. Optical correction: spectacles in early stages; contact lenses are the mainstay once astigmatism becomes irregular - rigid gas-permeable lenses (including special keratoconus designs such as Rose K), piggyback (RGP on a soft lens) or hybrid lenses for comfort, and mini-scleral or scleral lenses for advanced cones or RGP intolerance; they can give much better acuity than spectacles. 2. Stopping progression: corneal collagen cross-linking (riboflavin drops activated by UVA light) strengthens the stroma and is used when progression is documented (corneal thickness usually at least 400 microns); stop eye rubbing and treat allergy. 3. Surgery: intracorneal ring segments to flatten the cone; topography-guided PRK combined with cross-linking in selected cases; corneal transplantation - deep anterior lamellar keratoplasty (DALK) or penetrating keratoplasty - for central scarring (such as this patient''s left eye) or contact lens failure. 4. Acute hydrops: hypertonic saline, cycloplegics, patching or intracameral gas. 5. Low vision aids if vision remains poor despite the above.', null, '[{"point": "Optical: spectacles in early cases; contact lenses - RGP (mainstay), piggyback, hybrid, mini-scleral/ scleral, Rose K designs", "marks": 2.5}, {"point": "Halt progression: corneal collagen cross-linking (riboflavin + UVA); stop eye rubbing, treat allergy", "marks": 2}, {"point": "Surgical: intracorneal ring segments, topography-guided PRK with CXL, deep anterior lamellar keratoplasty (DALK) or penetrating keratoplasty for scarring/ intolerance (left eye with central opacity)", "marks": 2.5}, {"point": "Acute hydrops management; low vision aids if others fail", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part B 3. If the patient refuses any surgical intervention, would you first refer him to a low vision clinic or a contact lens clinic? Why? (6 marks)', 'I would refer him to the contact lens clinic first. His poor vision in the right eye (6/24 with spectacles) is mainly due to irregular astigmatism from the cone, which spectacles cannot correct. A rigid gas-permeable, hybrid or scleral lens replaces the irregular front surface of the cornea with a smooth spherical optical surface (the tear lens fills the irregularities) and often improves acuity to around 6/9 or better - this is non-surgical and matches his wishes. The pinhole improvement in the left eye also suggests some benefit from a rigid or scleral lens, though the central opacity will limit it. Low vision services are for vision that cannot be improved by optical correction; they would come later if contact lenses fail or are not tolerated, or for the scarred left eye. He should also be advised about cross-linking to stop progression, not rubbing his eyes, and lens hygiene and eye protection in the dusty hydropower work environment.', null, '[{"point": "Contact lens clinic first", "marks": 2}, {"point": "Reason: spectacles give only 6/24 because of irregular astigmatism; RGP/ scleral lenses create a smooth optical surface with a tear lens and can improve vision greatly (often 6/9-6/6) in the right eye; also non-surgical", "marks": 2.5}, {"point": "Low vision clinic later if contact lenses fail or are not tolerated, or for the left eye with central scar; also cross-linking to halt progression; occupational needs (hydropower site: dust - eye protection, lens hygiene)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Part A
A 3-month-old child was brought to you with constant watering from the eye with occasional discharge. On external examination the conjunctiva, cornea and crystalline lens were clear. However, the FDDT was positive.
Part B
A 35-year-old man was diagnosed with bilateral advanced keratoconus with a large central corneal opacity in the left eye. Uncorrected visual acuity in the right eye was 6/60, improving to 6/24 with -6.00/-9.00 x 180 on a trial frame. In the left eye the unaided visual acuity was HM and the retinal reflex was very dull on retinoscopy; however, visual acuity in the left eye improved to 3/60 with a pinhole. The patient works in a hydropower project and seeks options for treatment.

Part B 4. Calculate the monocular telescope magnification needed to improve visual acuity in the patient''s right eye to 6/12. (3 marks)', 'Using the best corrected acuity of the right eye: magnification = 24 / 12 = 2. A 2x monocular telescope (used over his best correction) would be expected to bring the right eye to about 6/12 for distance spotting.', null, '[{"point": "Magnification = present acuity denominator / target acuity denominator = 24/12", "marks": 1.5}, {"point": "= 2x telescope (with best correction in place)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Optometry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2022-case2', 10, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements about contact lens materials is INCORRECT?', null, 'PMMA is a hard, rigid material; soft lenses are hydrogel (HEMA-based) or silicone hydrogel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Soft contact lenses are made of polymethyl methacrylate (PMMA).', true, 1), ('B', 'Conventional soft lenses are made mainly of HEMA-based hydrogel polymers.', false, 2), ('C', 'PMMA rigid lenses have almost no oxygen permeability.', false, 3), ('D', 'Silicone hydrogel lenses have a higher oxygen permeability than conventional hydrogel lenses.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding community eye health, which of the following statements is FALSE?', null, 'eREC counts only people whose correction gives good vision (e.g. 6/12 or better); owning spectacles is not enough.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Effective refractive error coverage (eREC) counts everyone who owns spectacles, whatever vision they achieve with them.', true, 1), ('B', 'RARE is a survey protocol for assessing refractive error in a population.', false, 2), ('C', 'RAAB is a rapid population survey of blindness and cataract services in people aged 50 years and above.', false, 3), ('D', 'Cataract is the leading cause of blindness worldwide.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rigid gas-permeable lens corrects corneal astigmatism mainly because', null, 'The tear film fills the space under a spherical rigid lens, so the front of the eye becomes spherical; lenticular astigmatism is not corrected.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it moulds the crystalline lens', false, 1), ('B', 'it reduces the axial length of the eye', false, 2), ('C', 'the tear lens between the spherical lens and the toric cornea neutralises the corneal toricity', true, 3), ('D', 'the lens is made of toric material', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following combinations of eye condition and low vision aid is INCORRECT?', null, 'A magnifier narrows the field further and does not help mobility; tunnel vision needs field awareness aids and orientation and mobility training.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Albinism with photophobia: absorptive tinted filters', false, 1), ('B', 'Age-related macular degeneration: magnifier with eccentric viewing training', false, 2), ('C', 'Advanced glaucoma with tunnel vision: reverse telescope or field expander', false, 3), ('D', 'Retinitis pigmentosa with tunnel vision: a high-power hand magnifier as the main aid for walking outdoors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which international organisation launched ''VISION 2020: The Right to Sight'' together with the World Health Organization in 1999?', null, 'WHO and IAPB jointly launched VISION 2020: The Right to Sight in 1999.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'International Agency for the Prevention of Blindness (IAPB)', true, 1), ('B', 'Himalayan Cataract Project', false, 2), ('C', 'Essilor International', false, 3), ('D', 'Mission for Vision', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has just been told that his vision loss cannot be treated. The most appropriate first step in counselling is to', null, 'Empathetic listening and honest, paced information come first; rehabilitation follows when the patient is ready.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'give him every low vision device at the first visit', false, 1), ('B', 'tell him that his vision will probably improve with time', false, 2), ('C', 'listen, acknowledge his feelings and give information at a pace he can take in', true, 3), ('D', 'avoid talking about his prognosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does NOT usually cause a dull retinoscopy reflex?', null, 'A small refractive error gives a bright, fast reflex; high ametropia and media opacities give a dull reflex.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitreous haemorrhage', false, 1), ('B', 'Low myopia of -0.50 D', true, 2), ('C', 'High refractive error', false, 3), ('D', 'Dense nuclear cataract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

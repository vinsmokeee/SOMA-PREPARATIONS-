-- ME Paper III (Technical, Optometry): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'optometry', 'Optometry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'optometry') is null then raise exception 'unknown specialisation optometry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In keratoconus, dark fine iron deposit at the base of the cone is termed as', null, 'Fleischer''s ring is an iron (haemosiderin) line at the base of the cone in keratoconus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rizzuti’s sign', false, 1), ('B', 'Munson’s sign', false, 2), ('C', 'Fleischer’s ring', true, 3), ('D', 'Vogt’s striae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 64-year-old man complains of horizontal diplopia which is worse on right gaze. Which of the following is NOT TRUE if he had a sixth nerve palsy?', null, 'In a right sixth nerve palsy the face turns to the RIGHT (towards the palsy) to keep the eyes away from the weak lateral rectus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A right esotropia which is worse for distance than near.', false, 1), ('B', 'Improved right eye movement when the left eye is closed.', false, 2), ('C', 'V pattern on upgaze.', false, 3), ('D', 'A face turns to the left.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The generic name of the drug ‘Avastin’ is', null, 'Avastin is bevacizumab, an anti-VEGF monoclonal antibody (ranibizumab is Lucentis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cetuximab', false, 1), ('B', 'Bevacizumab', true, 2), ('C', 'Ranibizumab', false, 3), ('D', 'Atizolizumab', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Preservatives found in topical ophthalmic agents include all of the following EXCEPT', null, 'Nystatin is an antifungal drug, not a preservative; benzalkonium chloride, chlorhexidine and chlorbutol are preservatives.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nystatin', true, 1), ('B', 'Chlorhexidine', false, 2), ('C', 'Chlorbutol', false, 3), ('D', 'Benzalkonium chloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A recently discovered treatment for retinoblastoma significantly extends the lifespan of the patient, but does not prevent the disease or lead to its cure. Given this scenario, which of the following statements about retinoblastoma is TRUE?', null, 'Prevalence = incidence x duration: longer survival without cure raises prevalence; incidence is unchanged.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Its prevalence will decrease', false, 1), ('B', 'Its incidence will decrease', false, 2), ('C', 'Its prevalence will increase', true, 3), ('D', 'Its incidence will increase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are measuring the deviation in a child with strabismus. The corneal light reflex is 2mm temporal to the pupil in the right eye. How much deviation would you estimate?', null, 'Hirschberg: about 7-8 degrees (about 15 prism dioptres) per mm; a temporal reflex means the eye is turned in - about 30 PD esotropia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 diopters exotropia', false, 1), ('B', '20 diopters esotropia', false, 2), ('C', '30 diopters esotropia', true, 3), ('D', '20 diopters exotropia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient complains of flare at night when driving with her RGPs. Her -5.00 lenses are positioned 2.5mm superior temporal in both eyes. Which of the following combinations will best alleviate her symptoms?', null, 'Flare comes from the optic zone edge over a dilated pupil; steepening the base curve centres the high-riding lens and a larger optic zone covers the pupil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'flatten BC and decrease OZD', false, 1), ('B', 'flatten BC and increase TD', false, 2), ('C', 'steepen BC and decrease TD', false, 3), ('D', 'steepen BC and increase OZD', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following combination of ocular disease and clinical appearance of retina is NOT correct?', null, '''Salt and pepper'' fundus belongs to rubella/ syphilis/ some dystrophies, not AMD (drusen, geographic atrophy, CNV).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypertensive retinopathy: ‘Copper wiring’', false, 1), ('B', 'Stargardt’s Disease: Beaten-bronze’ appearance', false, 2), ('C', 'Central Retinal Artery Occlusion: ‘Cherry red spot’', false, 3), ('D', 'Age-related macular degeneration: ‘salt and pepper’ appearance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In regard to the clinical refraction, which of the following statement is NOT true?', null, 'Occluding one eye makes (latent) nystagmus worse; in nystagmus the other eye is fogged with a plus lens instead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Visual acuity should be measured uniocularly for distance and near.', false, 1), ('B', 'Occlusion is recommended for patient with nystagmus to reduce the ocular movement.', true, 2), ('C', 'Accommodation during refraction results in a more myopic prescription.', false, 3), ('D', 'Recent wearing of RGP contact lens may give false refractive status.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What telescopic magnification is required for a patient whose best corrected visual acuity is 10/120 for reading a sign board, where the estimated visual acuity required is 20/40?', null, '10/120 = 20/240; magnification = 240/40 = 6x.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8x', false, 1), ('B', '4x', false, 2), ('C', '6x', true, 3), ('D', '3x', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'LASIK is superior to photorefractive keratectomy for all of the following reasons EXCEPT', null, 'LASIK has flap-related complications (flap striae, buttonhole, epithelial ingrowth, ectasia); it is not lower in complications.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'LASIK is a less painful procedure', false, 1), ('B', 'LASIK has less complication', true, 2), ('C', 'LASIK can treat a higher myopia', false, 3), ('D', 'LASIK gives a faster visual rehabilitation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a distance correction of -2.50/-1.00 x 180 and near correction of +0.50/-1.00 x180, what is the near addition power?', null, 'Near addition = near Rx - distance Rx = +0.50 - (-2.50) = +3.00 D.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '+3.00', true, 1), ('B', '+3.50', false, 2), ('C', '+2.50', false, 3), ('D', '+2.00', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a function of the superior rectus muscle?', null, 'The superior rectus elevates, intorts and adducts the globe; it does not abduct it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intortion of the globe', false, 1), ('B', 'Elevation of the globe', false, 2), ('C', 'Retraction of the globe', false, 3), ('D', 'Abduction of the globe', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is TRUE about a contact lens with the following numbers 8.5/14.0/4.00?', null, 'Contact lens notation BOZR/ total diameter/ power: base curve 8.5 mm, diameter 14.0 mm, power 4.00 D.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The contact lens has a diameter of 8.5 mm.', false, 1), ('B', 'The contact lens has a power of 8.5 D.', false, 2), ('C', 'The contact lens has a base curve of 14 mm.', false, 3), ('D', 'The contact lens has a base curve of 8.5 mm.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In regard to glaucoma medication, which of the following combination is NOT CORRECT?', null, 'Brimonidine is an alpha-2 adrenergic agonist; acetazolamide/ dorzolamide/ brinzolamide are carbonic anhydrase inhibitors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mannitol: Hyperosmotic agent', false, 1), ('B', 'Brimonidine: Carbonic anhydrase inhibitors', true, 2), ('C', 'Timolol: Beta blockers', false, 3), ('D', 'Latanoprost: Prostaglandin analogs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After cataract surgery with posterior chamber intraocular lens (PCIOL) implantation, the residual refractive error of a patient was -3.00 DS. What could be the possible cause?', null, 'Too strong an IOL (over-corrected power) leaves the eye myopic; a weaker IOL or IOL dislocation leaves it hypermetropic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dislocation of IOL into the vitreous', false, 1), ('B', 'Undercorrection of IOL power', false, 2), ('C', 'Flattening of the cornea', false, 3), ('D', 'Overcorrection of IOL power', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to eye donation, which of the following statement is TRUE?', null, 'Donor corneas are stored in McCarey-Kaufman (M-K) medium (or Optisol); HIV is a contraindication and only the cornea is transplanted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eye should be removed within four hours of death.', false, 1), ('B', 'Donated eyes are preserved in M-K media.', true, 2), ('C', 'Individuals with HIV can donate eyes.', false, 3), ('D', 'The eyeball including crystalline lens can be transplanted.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The frame material which is extremely light weight, can be made thin and will not rust is', null, 'Titanium frames are very light, strong, thin, corrosion-free and hypoallergenic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Titanium', true, 1), ('B', 'German silver', false, 2), ('C', 'Monel', false, 3), ('D', 'Stainless steel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following set of investigation is LEAST recommended for patient undergoing cataract surgery?', null, 'A lipid profile and fundus photograph are not routine pre-cataract tests; BP, viral markers, IOP, PAM, B-scan and endothelial count are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'B-Scan, endothelial cell count', false, 1), ('B', 'PAM and intraocular pressure', false, 2), ('C', 'Fundus photo and lipid profile', true, 3), ('D', 'Blood pressure and viral markers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chalazion is', null, 'A chalazion is a chronic lipogranulomatous (granulomatous) inflammation of a Meibomian gland.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'neoplasm of the Meibomian glands.', false, 1), ('B', 'chronic granulomatous inflammation of Meibomian glands.', true, 2), ('C', 'acute suppurative inflammation of Meibomian glands.', false, 3), ('D', 'retention cyst of the Meibomian glands.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A one-month-old baby is brought with complaints of photophobia and watering. Clinical examination shows an enlarged eyeball with corneal haze. The most likely diagnosis is', null, 'Photophobia, watering, an enlarged globe and corneal haze in an infant are the triad of congenital glaucoma (buphthalmos).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buphthalmos', true, 1), ('B', 'Keratoconus', false, 2), ('C', 'Interstitial keratitis', false, 3), ('D', 'Congenital dacryocystitis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average distance of the fovea from the temporal margin of the optic disc is', null, 'The fovea lies about 2 disc diameters (about 3-4 mm) temporal to the temporal margin of the optic disc.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 disc diameter', true, 1), ('B', '3 disc diameter', false, 2), ('C', '4 disc diameter', false, 3), ('D', '1 disc diameter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following abbreviation used in ophthalmology is NOT CORRECT?', null, 'OCT is optical coherence TOMOGRAPHY, not topography.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ETDRS: Early Treatment Diabetic Retinopathy Study', false, 1), ('B', 'OCT: Optical Coherence Topography', true, 2), ('C', 'CLARE: Contact lens-induced acute red eye', false, 3), ('D', 'PXF:Pseudoexfoliation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is diabetic retinopathy? List down its risk factors and briefly explain its pathogenesis.', 'Diabetic retinopathy is a chronic, progressive microvascular complication of diabetes mellitus in which damage to the retinal capillaries causes leakage and closure of the vessels. It shows as microaneurysms, dot and blot haemorrhages, hard exudates, cotton wool spots, venous beading and IRMA (non-proliferative DR), and later new vessels, vitreous haemorrhage and tractional detachment (proliferative DR); diabetic macular oedema can occur at any stage. It is a leading cause of preventable blindness in working-age adults.
Risk factors: duration of diabetes (the most important); poor glycaemic control (high HbA1c); hypertension; dyslipidaemia; diabetic nephropathy (proteinuria); pregnancy and puberty; anaemia; smoking; obesity; type 1 diabetes; rapid tightening of glucose control and cataract surgery can worsen existing retinopathy.
Pathogenesis: long-term hyperglycaemia damages the capillary wall through the polyol (aldose reductase - sorbitol) pathway, advanced glycation end-products, protein kinase C activation and oxidative stress. This causes loss of pericytes, thickening of the basement membrane and endothelial damage. (1) Weakened capillary walls bulge as microaneurysms and break down the blood-retinal barrier, so plasma leaks into the retina - retinal oedema, hard exudates (lipid) and haemorrhages. (2) Platelet and red cell clumping and leucocyte adhesion close the capillaries - retinal ischaemia, seen as cotton wool spots, venous beading and IRMA. (3) The ischaemic retina releases vascular endothelial growth factor (VEGF), which drives new vessels on the disc and elsewhere; these fragile vessels bleed (vitreous haemorrhage) and grow fibrous tissue that contracts (tractional retinal detachment), and VEGF also increases leakage at the macula.', null, '[{"point": "Definition: microvascular complication of diabetes damaging retinal capillaries - microaneurysms, haemorrhages, exudates, ischaemia, new vessels; non-proliferative and proliferative, with or without macular oedema", "marks": 1}, {"point": "Risk factors: duration of diabetes, poor glycaemic control (HbA1c), hypertension, dyslipidaemia, nephropathy, pregnancy, puberty, anaemia, smoking, cataract surgery", "marks": 2}, {"point": "Pathogenesis: hyperglycaemia - polyol (sorbitol) pathway, AGEs, PKC, oxidative stress; pericyte loss and basement membrane thickening - microaneurysms, leakage (oedema, hard exudates); capillary closure - ischaemia - VEGF - neovascularisation, haemorrhage, tractional RD", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on accommodative esotropia.', 'Accommodative esotropia is a convergent squint caused by excessive accommodative convergence. It usually starts between 1 and 4 years of age (average about 2.5 years), often intermittent at first and noticed when the child looks at near objects or is tired; there may be a family history. It can cause amblyopia and loss of binocular vision if not treated early.
Types: (1) Refractive (fully accommodative) - due to uncorrected hypermetropia (usually +2.00 to +6.00 D) with a normal AC/A ratio; the deviation is about the same for distance and near and is fully corrected by glasses. (2) Non-refractive (high AC/A ratio, convergence excess) - refraction may be low; the eyes are straight or nearly straight for distance but esotropic at near. (3) Partially accommodative (mixed) - glasses reduce but do not eliminate the deviation.
Assessment: visual acuity and amblyopia check; cycloplegic refraction (atropine or cyclopentolate) to find the full hypermetropia; cover and prism cover tests at distance and near with and without glasses; AC/A ratio (heterophoria or gradient method); binocular single vision and stereopsis; fundus examination.
Management: (1) Prescribe the full cycloplegic hypermetropic correction to be worn all the time. (2) For high AC/A, executive bifocals with a near add of about +2.50 to +3.00 D (segment top at the lower pupil margin). (3) Treat amblyopia with occlusion or atropine penalisation. (4) Orthoptic exercises are of limited use. (5) Surgery is done only for the non-accommodative part of a partially accommodative esotropia. (6) Review every 3-6 months; recheck the refraction and reduce the plus or bifocal gradually as the deviation is controlled, and explain to parents that the eyes will turn in again without the glasses.', null, '[{"point": "Definition: convergent squint caused by accommodative convergence; onset usually 1-4 years (average 2.5), often intermittent at first, family history; risk of amblyopia and loss of binocularity", "marks": 1}, {"point": "Types: refractive (fully accommodative) - uncorrected hypermetropia (+2 to +6 D), normal AC/A, same deviation for distance and near; non-refractive (high AC/A) - near deviation larger than distance; partially accommodative/ mixed - residual ET with full correction", "marks": 1.5}, {"point": "Assessment: cycloplegic refraction (atropine/ cyclopentolate), cover test/ PCT at distance and near, AC/A ratio, amblyopia check, fundus", "marks": 1}, {"point": "Management: full cycloplegic hypermetropic correction worn full time; executive bifocals (+2.50 to +3.00 add) for high AC/A; amblyopia treatment (occlusion); surgery only for the non-accommodative residual deviation; regular review and gradual reduction of plus as the child grows", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is ocular prosthesis? Write down the indications of ocular prosthesis.', 'An ocular prosthesis (artificial eye) is a thin, curved shell, usually made of polymethyl methacrylate (PMMA) acrylic, painted to match the fellow eye (iris, pupil, sclera and vessels), that is worn in the eye socket or over a blind, shrunken eye to restore a natural appearance. It may be stock (readymade) or custom-made from an impression of the socket; a scleral (cosmetic) shell is a thinner shell worn over a disfigured eye.
Indications: (1) After enucleation - removal of the eye for severe trauma, intraocular tumours (retinoblastoma, choroidal melanoma) or a painful blind eye. (2) After evisceration - for endophthalmitis or panophthalmitis, or a painful blind eye. (3) Congenital anophthalmia or microphthalmia - conformers and prostheses also stimulate the growth of the orbit and lids in children. (4) Phthisis bulbi, a disfigured blind eye, or a cosmetically unacceptable scar - a scleral/ cosmetic shell over the eye. (5) After exenteration (orbital prosthesis). Other purposes: keeps the shape of the socket and fornices, supports the lids and prevents socket contracture, protects the socket, and helps psychological and social rehabilitation and confidence.', null, '[{"point": "Definition: an artificial eye/ shell (usually PMMA acrylic, custom-made or stock/ readymade) worn in the socket or over a blind eye to restore cosmetic appearance; may be a full prosthesis or a scleral/ cosmetic shell", "marks": 1.5}, {"point": "Indications: after enucleation (trauma, retinoblastoma/ melanoma, painful blind eye) or evisceration (endophthalmitis, panophthalmitis); anophthalmia/ microphthalmia (also stimulates orbit growth); phthisis bulbi/ disfigured blind eye (cosmetic shell)", "marks": 2.5}, {"point": "Also: to maintain the socket/ fornices and lid position, support the lids, prevent contracture, and give psychological and social rehabilitation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is reflection? Explain the laws of reflection with the help of a diagram.', 'Reflection is the phenomenon in which light falling on a surface (an interface between two media) is turned back into the same medium from which it came. Smooth, polished surfaces give regular (specular) reflection, forming images, e.g. mirrors and the cornea; rough surfaces give diffuse reflection, which lets us see objects.
Laws of reflection: (1) The incident ray, the reflected ray and the normal to the surface at the point of incidence all lie in the same plane. (2) The angle of incidence (i, between the incident ray and the normal) is equal to the angle of reflection (r, between the reflected ray and the normal): i = r.
Diagram: a plane mirror drawn as a line; a normal (dotted, perpendicular) at the point of incidence O; the incident ray AO and the reflected ray OB on opposite sides of the normal, with the equal angles i and r marked.
Uses in optometry: the corneal reflex (Hirschberg test), Purkinje-Sanson images, keratometry (the anterior cornea acting as a convex mirror), mirrors to double the test distance in small rooms, and reflections from spectacle lenses (reduced by anti-reflection coatings).', null, '[{"point": "Definition: the return (bouncing back) of light into the same medium when it strikes a surface/ interface; regular (specular) from smooth surfaces and diffuse from rough surfaces", "marks": 1}, {"point": "Law 1: the incident ray, the reflected ray and the normal at the point of incidence all lie in the same plane", "marks": 1.5}, {"point": "Law 2: the angle of incidence equals the angle of reflection (i = r), measured from the normal", "marks": 1.5}, {"point": "Diagram: plane mirror, normal at point of incidence, incident and reflected rays with angles i and r marked; ophthalmic examples (Purkinje images, keratometry, mirror in VA testing)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

1. What are the probable causes of decreased vision in the left eye even after refractive correction? (4 marks)', '1. Anisometropic (refractive) amblyopia of the left eye - it is about 3.50 D more myopic (and 1 D more astigmatic) than the right eye, so in childhood the left eye probably had a blurred image and did not develop normal acuity. 2. Pathological (degenerative) myopia - a high myope with a long eye may have myopic maculopathy: chorioretinal atrophy, lacquer cracks, a myopic choroidal neovascular membrane (Foster-Fuchs spot), posterior staphyloma, macular hole or foveoschisis. 3. Other causes: keratoconus or irregular astigmatism (her myopia is progressing), early cataract, retinal detachment, glaucoma or other optic nerve disease (more common in high myopia), image minification by a high minus spectacle lens, and an inaccurate refraction.', null, '[{"point": "Anisometropic (refractive) amblyopia of the more myopic left eye (about 3.5-4.5 D more myopia; uncorrected or under-corrected in childhood)", "marks": 1.5}, {"point": "Pathological (degenerative) myopia: myopic maculopathy - chorioretinal atrophy, lacquer cracks, myopic CNV/ Foster-Fuchs spot, posterior staphyloma, macular hole/ schisis", "marks": 1.5}, {"point": "Others: keratoconus/ irregular astigmatism, early cataract, retinal detachment, glaucoma/ optic nerve disease, minification by high minus lenses, inaccurate refraction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

2. What other ophthalmic investigations would you perform for the patient and why? Describe in detail. (10 marks)', '1. Cycloplegic refraction and careful subjective refinement with a pinhole test - to confirm the true refraction (avoid over-minus from accommodation) and to see whether the poor acuity of the left eye is optical or not. Her myopia has increased by 1.00 D in the right eye and 0.50 D in the left, so it is still progressing.
2. Keratometry and corneal topography/ tomography (e.g. Pentacam) with pachymetry - to tell corneal from lenticular astigmatism, to exclude keratoconus or other irregular astigmatism (progressive myopia and astigmatism in a young person), and because these values are needed to fit contact lenses or plan refractive surgery.
3. Axial length measurement (optical biometry or A-scan) - to confirm that the myopia is axial, to quantify the anisometropia, and as a baseline for monitoring progression.
4. Dilated fundus examination with indirect ophthalmoscopy (with scleral indentation) and slit lamp biomicroscopy with a +90 D lens - to look for myopic fundus changes (tessellation, temporal crescent, tilted disc, staphyloma, lacquer cracks, chorioretinal atrophy) and peripheral degenerations (lattice, holes, tears) that may need prophylactic laser.
5. Optical coherence tomography of the macula - myopic CNV, foveoschisis, macular hole, atrophy; fundus fluorescein angiography or OCT angiography if a CNV is suspected.
6. IOP, optic disc assessment, OCT of the retinal nerve fibre layer and visual fields - high myopia increases the risk of glaucoma, and myopic discs are hard to judge.
7. Amblyopia and binocular vision assessment - crowded acuity, cover test, stereopsis, Worth four-dot test, to see whether anisometropic amblyopia explains the 6/18.
8. Pupil reactions (RAPD), colour vision, contrast sensitivity and Amsler grid - to detect macular or optic nerve disease.
9. Slit lamp examination of the cornea and lens - corneal signs of keratoconus, early (posterior subcapsular or nuclear) cataract.', null, '[{"point": "Cycloplegic refraction and careful subjective refinement/ pinhole; refraction is still changing (OD -1.00 D more) - progression", "marks": 1.5}, {"point": "Keratometry and corneal topography/ tomography, pachymetry - exclude keratoconus/ irregular astigmatism, corneal vs lenticular astigmatism, needed for CL/ refractive surgery", "marks": 1.5}, {"point": "Axial length (optical biometry/ A-scan) - axial vs refractive myopia, monitor progression, anisometropia", "marks": 1.5}, {"point": "Dilated fundus examination (indirect ophthalmoscopy with indentation, +90 D) - myopic fundus changes, peripheral degenerations (lattice), holes, RD; OCT macula - CNV, schisis, macular hole, atrophy; FFA/ OCT-A if CNV", "marks": 2}, {"point": "IOP, disc assessment, OCT RNFL and visual fields - glaucoma risk in high myopia", "marks": 1}, {"point": "Amblyopia/ binocular work-up: crowded acuity, cover test, stereopsis, Worth 4-dot; pupils (RAPD), colour vision, contrast sensitivity, Amsler grid; slit lamp (lens)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

3. If the axial length was 26.0 mm and 28.5 mm in the OD and OS, respectively:
(i) List down five possible findings in the retina. (2.5 marks)
(ii) Will the spectacle cause diplopia? Why? (2.5 marks) (5 marks)', '(i) Five possible retinal findings in high axial myopia: tessellated (tigroid) fundus; temporal crescent or peripapillary atrophy with a tilted disc; posterior staphyloma; lacquer cracks; Foster-Fuchs spot or myopic choroidal neovascularisation; patchy or diffuse chorioretinal atrophy; lattice degeneration, retinal holes, tears and rhegmatogenous retinal detachment; macular hole or myopic foveoschisis.
(ii) In the primary position the spectacles are not likely to cause diplopia. The anisometropia is axial (the left eye is 2.5 mm longer), and by Knapp''s law a correcting lens placed at the anterior focal point of the eye (about the usual spectacle position) gives nearly equal retinal image sizes, so aniseikonia is small; also the amblyopic left eye (6/18) may suppress. However, when she looks through points away from the optical centres - especially down to read, about 1 cm below the centres - the two lenses produce unequal prism (Prentice''s rule: vertical meridians -8.00 D and -12.50 D, a difference of about 4.5 prism dioptres at 1 cm), which can cause vertical diplopia or eye strain. This is reduced with contact lenses, a slab-off prism, or by lowering the optical centres and asking her to lower her head rather than her eyes.', null, '[{"point": "(i) Any five (0.5 each): tessellated/ tigroid fundus, temporal crescent/ peripapillary atrophy, tilted disc, posterior staphyloma, lacquer cracks, Foster-Fuchs spot/ myopic CNV, chorioretinal atrophy, lattice degeneration, retinal holes/ tears/ detachment, macular hole/ foveoschisis", "marks": 2.5}, {"point": "(ii) Usually no diplopia in the primary position: the anisometropia is axial, so by Knapp''s law spectacles at the anterior focal point give nearly equal retinal image sizes; the amblyopic left eye may also suppress", "marks": 1.5}, {"point": "(ii) But looking away from the optical centres (e.g. reading, about 1 cm below) the different powers induce unequal (vertical) prism - about 4.5 prism dioptres - which can cause diplopia/ asthenopia; managed with contact lenses, slab-off prism, or lowering the optical centres", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

4. If the patient wants to wear contact lens in her new prescription:
(i) Calculate the contact lens power you would prescribe (vertex distance 12 mm). (5 marks)
(ii) What type of contact lens would you prescribe? (2 marks) (7 marks)', '(i) Contact lens power at the cornea Fc = F / (1 - dF), with the vertex distance d = 12 mm = 0.012 m. Each principal meridian is converted separately.
OD -6.00/-2.00 x 180: 180 meridian -6.00 D gives -6.00 / (1 + 0.072) = -5.60 D; 90 meridian -8.00 D gives -8.00 / (1 + 0.096) = -7.30 D. Contact lens prescription about -5.60/-1.70 x 180, i.e. -5.50/-1.75 x 180 in 0.25 D steps.
OS -9.50/-3.00 x 180: 180 meridian -9.50 D gives -9.50 / (1 + 0.114) = -8.53 D; 90 meridian -12.50 D gives -12.50 / (1 + 0.150) = -10.87 D. Contact lens prescription about -8.53/-2.34 x 180, i.e. -8.50/-2.25 x 180 (or -2.50 depending on rounding).
(ii) Type: she has moderate to high myopia with 2-3 D of with-the-rule astigmatism, so toric lenses are needed - toric soft lenses in a silicone hydrogel material (high oxygen permeability for high minus lenses) for comfort, or rigid gas-permeable lenses (spherical RGP if the astigmatism is mainly corneal, otherwise toric RGP), which give the sharpest vision and correct corneal astigmatism. The final choice depends on keratometry/ topography (exclude keratoconus), comfort, lifestyle and handling.', null, '[{"point": "(i) Formula Fc = F / (1 - dF), d = 0.012 m; work each principal meridian separately", "marks": 1}, {"point": "(i) OD: -6.00 gives -5.60 (-5.50); -8.00 gives -7.30 (-7.25); CL Rx about -5.50/-1.75 x 180", "marks": 2}, {"point": "(i) OS: -9.50 gives -8.53 (-8.50); -12.50 gives -10.87 (-10.75/-11.00); CL Rx about -8.50/-2.25 x 180", "marks": 2}, {"point": "(ii) Toric soft (silicone hydrogel) lenses or, for high myopia and astigmatism with better optics, toric/ spherical RGP lenses (RGP corrects corneal astigmatism and gives the sharpest vision); choice depends on topography, comfort and lifestyle", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

5. If the patient wants to undergo refractive surgery:
(i) What additional ophthalmic test will you perform before you advise refractive surgery? (5 marks)
(ii) If indicated, what type of refractive surgery would you advise? (2 marks) (7 marks)', '(i) Additional tests: (1) Stability of refraction - the prescription should not have changed by more than 0.50 D over 12 months; hers is still changing, so surgery should be deferred. Cycloplegic refraction to confirm the full correction. (2) Corneal topography/ tomography - to exclude keratoconus or forme fruste keratoconus (a contraindication to LASIK). (3) Pachymetry - central corneal thickness, to make sure a residual stromal bed of at least 250-300 microns remains after ablation. (4) Scotopic pupil size (large pupils - haloes and glare at night) and wavefront aberrometry. (5) Tear film tests - tear break-up time and Schirmer test (dry eye worsens after LASIK). (6) Dilated fundus examination of the peripheral retina - lattice degeneration, holes and tears must be treated first in a high myope. (7) IOP and optic disc. (8) Specular microscopy (endothelial cell count), anterior chamber depth and white-to-white diameter if a phakic IOL is considered. (9) Ocular dominance and general health (autoimmune disease, pregnancy).
(ii) Only once the refraction has been stable for at least a year and the cornea is normal: for the right eye (-6.00/-2.00, spherical equivalent -7.00 D), LASIK or SMILE if the cornea is thick enough (PRK if it is thin); for the left eye (-9.50/-3.00, spherical equivalent -11.00 D), a phakic intraocular lens (implantable collamer lens, ICL) is safer, because excimer laser for this much myopia removes too much tissue and gives poorer quality of vision. Refer to the refractive surgeon and explain that the amblyopic left eye will not see better than its best-corrected 6/18.', null, '[{"point": "(i) Stability of refraction (change under 0.50 D in 12 months - hers is still changing), cycloplegic refraction, age 18+ - she must wait", "marks": 1}, {"point": "(i) Corneal topography/ tomography (exclude keratoconus/ forme fruste) and pachymetry (residual stromal bed at least 250-300 microns)", "marks": 1.5}, {"point": "(i) Scotopic pupil size, wavefront aberrometry, tear film (TBUT, Schirmer), ocular dominance", "marks": 1}, {"point": "(i) Dilated peripheral retina (treat lattice/ holes), IOP, endothelial cell count and anterior chamber depth (for phakic IOL), white-to-white", "marks": 1.5}, {"point": "(ii) Only when stable: OD (-6/-2) LASIK/ SMILE if the cornea is thick and regular; OS (about -11 D SE) better a phakic IOL (ICL) - too much tissue to ablate; PRK for thin corneas; refer to the refractive surgeon", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

6. Using Hofstetter''s formula, calculate the minimum, average and maximum amplitude of accommodation of the patient. (4 marks)', 'Age 20 years. Hofstetter''s formulas: minimum amplitude = 15 - 0.25 x age = 15 - 5 = 10.0 D; average amplitude = 18.5 - 0.3 x age = 18.5 - 6 = 12.5 D; maximum amplitude = 25 - 0.4 x age = 25 - 8 = 17.0 D.', null, '[{"point": "Minimum = 15 - 0.25 x age = 15 - 5 = 10.0 D", "marks": 1.5}, {"point": "Average = 18.5 - 0.3 x age = 18.5 - 6 = 12.5 D", "marks": 1.5}, {"point": "Maximum = 25 - 0.4 x age = 25 - 8 = 17.0 D", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

7. How is previous glass prescription checked? Briefly describe any one of the procedures. (6 marks)', 'Previous glasses are checked by focimetry (lensometry) with a manual or automated focimeter, or by hand (manual) neutralisation with trial lenses. Besides the power, the optical centres (and so the PD), any prism, the near addition, the lens type and the lens condition are checked.
Procedure with a manual focimeter: 1. Focus the eyepiece for your own eye (turn it fully anticlockwise, then clockwise until the graticule is just sharp). 2. Set the power wheel to zero and check the target is sharp. 3. Place the spectacles with the back surface of the right lens against the lens stop, the frame resting level on the table. 4. Centre the lens so the target lies in the centre of the graticule. 5. Turn the power wheel until one set of lines (the sphere lines) is sharp and unbroken; rotate the axis wheel until they are continuous; note this power (sphere) and axis. 6. Turn the power wheel further until the perpendicular set of lines (the cylinder lines) is sharp; the difference between the two readings is the cylinder power, with the axis read in step 5 (minus cylinder form if you turned in the minus direction). 7. Mark the optical centre with the inking device; any displacement of the target from the centre shows prism (read in prism dioptres and base direction). 8. Repeat for the left lens and measure the distance between the optical centres. 9. For bifocals or progressives, read the near addition (front vertex power of the segment minus distance power). Record the result and compare it with the new refraction.', null, '[{"point": "Methods: focimetry/ lensometry (manual or automated focimeter) and hand (manual) neutralisation with trial lenses; also check optical centres, PD, prism, add, lens type", "marks": 2}, {"point": "Focimeter procedure: focus eyepiece; set power wheel to zero; place lens back surface against the lens stop, centre it; turn wheel until one set of lines is sharp - read sphere and axis; turn until the perpendicular lines are sharp - the difference is the cylinder; mark optical centre; read prism from the target position", "marks": 3}, {"point": "Record for each lens; for bifocals/ PALs read the add (front vertex) and compare with the new refraction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

8. Expand the abbreviations OD, OS, PVA and BCVA used in ophthalmology. (3 marks)', 'OD - oculus dexter (right eye). OS - oculus sinister (left eye). PVA - presenting visual acuity (vision with the person''s current correction, if any). BCVA - best corrected visual acuity (vision with the best refractive correction).', null, '[{"point": "OD - oculus dexter (right eye); OS - oculus sinister (left eye)", "marks": 1.5}, {"point": "PVA - presenting visual acuity; BCVA - best corrected visual acuity", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 20-year-old girl presents to you for a routine follow up. On examination, the following was noted (OD / OS):
- PVA: 6/12 / 6/18
- Previous glass prescription: -5.00/-2.00 x 180 / -9.00/-3.00 x 180
- Subjective refraction: -6.00/-2.00 x 180 / -9.50/-3.00 x 180
- BCVA: 6/6 / 6/18

9. List down the uses of prism in ophthalmology. (4 marks)', 'Diagnostic uses: measuring the angle of strabismus (prism cover test, Krimsky test, prism bars); measuring fusional vergence reserves; the 4 prism dioptre base-out test for microtropia; tests for malingering (base-out prism, vertical prism to cause diplopia); with the Maddox rod or wing to measure phorias.
Therapeutic uses: relieving diplopia in nerve palsies or decompensated phorias (incorporated in spectacles or Fresnel press-on prisms); base-in prisms for near in convergence insufficiency; yoked prisms to move the null point in nystagmus or for abnormal head posture; field expansion in hemianopia (Peli prisms); prism adaptation before squint surgery; base-in prism in reading glasses for low vision patients using high adds.
In instruments and dispensing: doubling prisms in the keratometer and Goldmann applanation tonometer, prisms in the slit lamp and indirect ophthalmoscope, gonioscopy mirrors/ prisms, synoptophore and binocular instruments; prism by decentration of lenses and slab-off prism for anisometropia.', null, '[{"point": "Diagnostic: measure deviation (prism cover test, Krimsky, prism bar), fusional vergence reserves, 4 prism dioptre base-out test (microtropia), detection of malingering, Maddox rod/ wing with prism", "marks": 1.5}, {"point": "Therapeutic: relieve diplopia (Fresnel press-on prisms in nerve palsies, decompensated phorias), convergence insufficiency (base-in for near), nystagmus (yoked prisms to null point), field expansion in hemianopia (Peli prisms), prism adaptation before squint surgery", "marks": 1.5}, {"point": "In instruments and lenses: slit lamp, keratometer and applanation tonometer (doubling prisms), gonioscope, indirect ophthalmoscope, binocular instruments; decentration-induced prism, slab-off", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case1', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

1. What is the most probable diagnosis for the condition? (3 marks)', 'Bilateral retinitis pigmentosa (a rod-cone dystrophy). It fits because of the night blindness (difficulty seeing in low light), gradual painless bilateral loss of vision in a young person, the classic fundus triad - waxy pallor of the optic disc, attenuated arterioles and retinal (bone-spicule) pigmentation - the constricted visual field with peripheral (ring) loss, and the associated myopia.', null, '[{"point": "Retinitis pigmentosa (rod-cone dystrophy), bilateral", "marks": 1.5}, {"point": "Justification: night blindness, gradual painless loss, classic triad - waxy disc pallor, arteriolar attenuation, bone-spicule pigmentation; constricted/ ring scotoma field; myopia, young age", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 1, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

2. How would you manage the condition? Describe in detail. (12 marks)', '1. Confirm the diagnosis and its type: detailed history (night blindness onset, progression, hearing loss, systemic symptoms) and family pedigree to find the inheritance (autosomal dominant, recessive or X-linked); electroretinography (reduced or extinguished rod, then cone responses - the key test); visual fields (Goldmann or automated) to document constriction/ ring scotoma; OCT of the macula (cystoid macular oedema, loss of the ellipsoid zone); fundus autofluorescence; colour vision and dark adaptometry; genetic testing where available.
2. Look for syndromic and treatable forms with the physician/ ENT: Usher syndrome (deafness), Bardet-Biedl syndrome (obesity, polydactyly, renal disease), Refsum disease (high phytanic acid - dietary restriction), abetalipoproteinaemia (vitamin A and E supplements), Kearns-Sayre syndrome (heart block).
3. Treat ocular complications: best refractive correction; cystoid macular oedema with oral acetazolamide or topical dorzolamide; posterior subcapsular cataract (common in RP) with cataract surgery when it limits vision; watch for glaucoma and keratoconus.
4. Low vision rehabilitation: assessment of functional needs; magnifiers and telescopes for distance and near (as a student he needs the blackboard and books); field expansion (reverse telescope, prisms) for the constricted field; filter/ tinted lenses (amber, yellow, CPF filters) for glare and photophobia and slow dark adaptation; good, even lighting, high contrast and large print; assistive technology (screen magnifiers, text-to-speech); night vision devices; orientation and mobility training with a long cane if fields are very narrow.
5. Education, career and counselling: inform the school (front seating, large print, extra time in exams, support for studies); career guidance towards jobs that do not need good fields or night vision; avoid night driving and driving with constricted fields; genetic counselling for the family; psychological support and counselling - a progressive, so far incurable disease; link with support groups.
6. General measures: UV-protective sunglasses, a balanced diet rich in vegetables and fish (omega-3), no smoking; vitamin A palmitate supplementation is controversial and needs liver monitoring; avoid high-dose vitamin E.
7. Newer treatments: gene therapy (voretigene neparvovec for RPE65 mutations), retinal prostheses and clinical trials in selected patients.
8. Follow-up every 6-12 months: visual acuity, refraction, fields and OCT to monitor progression and complications, and update low vision aids.', null, '[{"point": "Confirm and document: detailed history and pedigree (inheritance AD/ AR/ X-linked), ERG (reduced/ extinguished rod then cone responses), visual fields (Goldmann/ HFA), OCT (CME, EZ loss), fundus autofluorescence, colour vision, dark adaptation; genetic testing", "marks": 2.5}, {"point": "Look for systemic/ syndromic and treatable forms: Usher (hearing), Bardet-Biedl, Refsum (phytanic acid - diet), abetalipoproteinaemia (vitamin A/ E), Kearns-Sayre; refer to physician/ ENT", "marks": 1.5}, {"point": "Treat ocular complications: refraction and best correction; cystoid macular oedema (oral acetazolamide/ topical dorzolamide); posterior subcapsular cataract (surgery); glaucoma/ keratoconus if present", "marks": 2}, {"point": "Low vision rehabilitation: magnifiers, telescopes, field expansion (reverse telescope, prisms), filter/ tinted lenses (glare, photophobia), night vision devices, lighting, large print, assistive technology; orientation and mobility training (long cane)", "marks": 2.5}, {"point": "Education/ career and counselling: inform school (seating, large print, exam support), career guidance, avoid night driving; genetic counselling; psychological support; UV protection, healthy diet, no smoking; avoid high-dose vitamin E", "marks": 2}, {"point": "Newer options and follow-up: gene therapy (voretigene neparvovec for RPE65), retinal prosthesis, trials; review 6-12 monthly (VA, fields, OCT)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 2, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

3. Does the patient require referral to low vision clinic? Define low vision. (4 marks)', 'Yes. His best corrected visual acuity is 6/48 in each eye, so the better eye is worse than 6/18, and he has a constricted visual field from a progressive disease; as a class XI student he needs help with distance (blackboard) and near (N18-N24) tasks, glare and night vision. Low vision (WHO): a person with low vision has impairment of visual functioning even after treatment and/ or standard refractive correction, and has a visual acuity of less than 6/18 to light perception, or a visual field of less than 10 degrees from the point of fixation, but who uses, or is potentially able to use, vision for the planning and/ or execution of a task.', null, '[{"point": "Yes: best corrected VA 6/48 in the better eye (worse than 6/18) and a constricted field; progressive disease; needs aids for school", "marks": 2}, {"point": "WHO definition: impairment of visual functioning even after treatment and/ or standard refractive correction, with VA less than 6/18 to light perception, or a visual field less than 10 degrees from fixation, but who uses or is potentially able to use vision for planning/ executing a task", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 3, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

4. If the target distance visual acuity for the student in the right eye is 6/12, calculate the telescopic magnification power required. (4 marks)', 'Telescopic magnification = target acuity / present best corrected acuity = (6/12) / (6/48) = 48/12 = 4x. A 4x telescope (for example a hand-held or spectacle-mounted monocular telescope for the right eye) is needed for the student to read the blackboard at 6/12.', null, '[{"point": "Magnification = present (best corrected) acuity / target acuity = (6/12) / (6/48) = 48/12", "marks": 2}, {"point": "= 4x telescope (Galilean/ Keplerian; e.g. 4x monocular telescope for the board)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 4, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

5. In regard to the visual field (see the figure):
(i) What type of visual field test was performed? (3 marks)
(ii) Is it the visual field analysis of the right eye or left eye? Justify your answer. (3 marks)
(iii) What indicators would you check to see if the test results are reliable or not? (4 marks) (10 marks)', '(i) Automated static threshold perimetry - a Humphrey field analyser central 30-2 test (the horizontal axis is marked to 30 degrees), shown as a greyscale printout in which darker areas mean lower sensitivity. It shows marked peripheral constriction with dense peripheral loss, sparing the central field - typical of retinitis pigmentosa.
(ii) Right eye. Visual fields are plotted as the patient sees them, and the physiological blind spot lies about 15 degrees temporal to fixation, just below the horizontal meridian. In this printout the dense dark patch at about 15 degrees lies to the right of fixation, which is the temporal field of the right eye.
(iii) Reliability indices: fixation losses (checked by presenting stimuli in the blind spot or by a gaze tracker - acceptable under about 20%); false positive errors (pressing the button when no stimulus is shown - a ''trigger-happy'' patient; acceptable under about 15%); false negative errors (not responding to a brighter stimulus at a point already seen - inattention or fatigue; acceptable under about 33%); the gaze-tracking record. Also check the test duration, the correct near correction and pupil size, artefacts from the lens rim or ptosis, and the learning effect (repeat the test if unreliable).', null, '[{"point": "(i) Automated static threshold perimetry - Humphrey field analyser, central 30-2 programme (30 degrees marked on the axis), greyscale printout (darker = less sensitive)", "marks": 3}, {"point": "(ii) Right eye: the blind spot (dense dark patch) lies about 15 degrees to the right of fixation, i.e. in the temporal field; fields are plotted as the patient sees them", "marks": 3}, {"point": "(iii) Fixation losses (blind spot monitoring, acceptable under 20%), false positives (under 15%, trigger-happy), false negatives (under 33%), gaze tracking; also test duration, correct near lens/ pupil size, ptosis/ lens rim artefact, learning effect", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 5, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

6. Tabulate the differences between LogMAR and Snellen visual acuity charts. (6 marks)', 'LogMAR chart | Snellen chart
Letters per line: 5 letters on every line, so each line is an equal task | 1 letter at the top, more letters on lower lines
Size progression: regular geometric steps of 0.1 log unit (each line 1.26 times larger) | irregular steps between lines
Spacing: letter and row spacing proportional to letter size (equal crowding on every line) | spacing not proportional; crowding differs
Scoring: letter by letter (each letter 0.02 log units) - precise and repeatable | by the last line read (fraction such as 6/12, sometimes with +/-)
Notation: logarithm of the minimum angle of resolution - 0.0 = 6/6, 0.3 = 6/12, 1.0 = 6/60 | fraction: test distance / distance at which the letter subtends 5 minutes of arc
Distance: usually 4 m (ETDRS) or 3 m, easy to change with correction | 6 m (20 feet)
Use: research, clinical trials, low vision and monitoring small changes; better for statistics | quick routine clinical and screening use; cheap and familiar
Low acuity: can measure below 6/60 by moving closer and scoring letters | few large letters, poor measurement of low vision', null, '[{"point": "LogMAR: 5 letters per row on every line (equal task); Snellen: fewer letters at the top, more at the bottom", "marks": 1}, {"point": "LogMAR: letter size progresses geometrically (0.1 log unit, 1.2589x per line); Snellen: irregular steps", "marks": 1}, {"point": "LogMAR: spacing between letters and rows proportional to letter size (crowding equal); Snellen: not proportional", "marks": 1}, {"point": "LogMAR: letter-by-letter scoring (0.02 per letter), more accurate, repeatable - research/ trials (ETDRS); Snellen: line scoring, fraction notation", "marks": 1.5}, {"point": "LogMAR: test at 4 m (or 3 m), notation 0.0 = 6/6, 1.0 = 6/60; Snellen: 6 m (20 ft), quick, cheap, familiar - routine clinics", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 6, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

7. List down four causes of gradual painless decrease of vision. Explain any one of them briefly. (2+4 marks) (6 marks)', 'Causes: refractive error and presbyopia; cataract; primary open-angle glaucoma; dry age-related macular degeneration; diabetic retinopathy and maculopathy; retinitis pigmentosa and other retinal dystrophies; optic atrophy; corneal dystrophies and keratoconus.
Cataract (explained): a cataract is any opacity of the crystalline lens. Age-related (senile) cataract is the commonest cause of blindness in the world; other causes are diabetes, steroids, trauma, uveitis, radiation and congenital causes. Types: nuclear (sclerosis - brown lens, myopic shift and ''second sight'' for near), cortical (spokes from the periphery - glare) and posterior subcapsular (on the visual axis - glare and poor near vision, early disability). Symptoms: gradual painless blurring of vision, glare and haloes in bright light, reduced contrast and colour, frequent change of glasses, monocular diplopia. Signs: reduced acuity not improving fully with pinhole, a dull or black-against-red reflex on distant direct ophthalmoscopy/ retinoscopy, lens opacity on slit lamp. Management: early - updated glasses, good lighting, anti-glare; when vision limits daily life - surgery (MSICS or phacoemulsification with a posterior chamber IOL), with biometry beforehand and refraction after surgery.', null, '[{"point": "Any four: refractive error/ presbyopia, cataract, primary open-angle glaucoma, dry AMD, diabetic retinopathy/ maculopathy, retinitis pigmentosa, optic atrophy, corneal dystrophy, keratoconus", "marks": 2}, {"point": "One explained (e.g. senile cataract): definition (opacity of the lens), types (nuclear, cortical, PSC), symptoms (glare, myopic shift, monocular diplopia), signs, management (refraction, MSICS/ phaco with IOL) - or similar depth for another cause", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 7, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
An 18-year-old boy studying in class XI presents to the Department of Ophthalmology, JDW National Referral Hospital with gradual painless loss of vision and difficulty to see in relatively low light. Ophthalmic examination revealed the following (right eye / left eye):
- UDVA (on LogMAR): 1.0 (6/60) / 0.9 (6/48)
- Subjective refraction: -2.50 DS / -1.00 DS/-1.00 DC x 180
- BCVA (on LogMAR): 0.9 (6/48) / 0.9 (6/48)
- Near vision at 40 cm: N24 / N18
- Anterior segment: normal / normal
- Posterior segment: waxy disc pallor, arteriolar attenuation, retinal pigmentary changes (both eyes)
The visual field analysis showed the following (see the figure).

8. What is the type of refractive error present in the left eye? With the help of a ray diagram, explain how the image is formed on the retina in the left eye. (1+4 marks) (5 marks)', 'The left eye has compound myopic astigmatism, with-the-rule: -1.00 DS/-1.00 DC x 180 means the horizontal meridian needs -1.00 D and the vertical meridian -2.00 D, so both meridians are myopic and the vertical meridian is the stronger.
Image formation (ray diagram - Sturm''s conoid): parallel rays from a distant point enter the eye. The vertical meridian (2 D more myopic than emmetropia) brings its rays to a focus first, well in front of the retina, forming a horizontal focal line. The horizontal meridian (1 D myopic) focuses later, but still in front of the retina, forming a vertical focal line. Between the two lines lies the circle of least confusion. Because the retina lies behind both focal lines, the image on it is a blurred, elliptical patch rather than a point, so vision is blurred and distorted at all distances. A -1.00 DS/-1.00 DC x 180 lens moves both focal lines back onto the retina.', null, '[{"point": "Compound myopic astigmatism, with-the-rule (left eye -1.00 DS/-1.00 DC x 180: horizontal meridian -1.00 D, vertical meridian -2.00 D)", "marks": 1}, {"point": "Diagram: parallel rays, Sturm''s conoid; both focal lines in front of the retina", "marks": 1.5}, {"point": "Vertical meridian (more powerful, -2.00) focuses first as a horizontal line; horizontal meridian (-1.00) focuses next as a vertical line; circle of least confusion between them", "marks": 1.5}, {"point": "Retina lies behind both focal lines - a blurred, distorted (elliptical) image; corrected by -1.00 DS/-1.00 DC x 180", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Optometry", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2020-case2', 8, null, null, (select id from public.specialisations where code = 'optometry'), '/papers/me/tech3-optom-2020-visual-field.png')
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many movable coloured caps does the Farnsworth-Munsell 100 hue test contain?', null, 'Despite its name, the FM 100 hue test has 85 movable caps in 4 trays; the D-15 test has 15.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100', false, 1), ('B', '40', false, 2), ('C', '85', true, 3), ('D', '15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Symptoms of presbyopia usually start at a younger age in', null, 'An uncorrected hypermetrope uses part of the amplitude of accommodation for distance, so near symptoms start earlier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'People who live in cold climates', false, 1), ('B', 'Uncorrected hypermetropes', true, 2), ('C', 'Uncorrected low myopes', false, 3), ('D', 'People who mostly do distance work', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A myope who changes from spectacles to contact lenses of the correct power will, for near work, need', null, 'Minus spectacles reduce the accommodative demand at near; contact lenses remove this effect, so myopes accommodate (and converge) more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No accommodation at all', false, 1), ('B', 'Exactly the same accommodation', false, 2), ('C', 'More accommodation than with the spectacles', true, 3), ('D', 'Less accommodation than with the spectacles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When white light passes through a prism, which colour is deviated the MOST?', null, 'Refractive index is higher for shorter wavelengths, so violet is deviated most (dispersion); light is deviated towards the base.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Violet', true, 1), ('B', 'Yellow', false, 2), ('C', 'Green', false, 3), ('D', 'Red', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If A-scan biometry of a silicone-oil-filled eye is done with the normal vitreous sound velocity, the measured axial length will be', null, 'Sound travels more slowly in silicone oil (about 980 m/s vs 1532 m/s), so the echo takes longer and the eye seems longer unless the velocity is corrected.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Falsely long', true, 1), ('B', 'Falsely short', false, 2), ('C', 'Accurate', false, 3), ('D', 'Impossible to measure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The human retina contains approximately', null, 'There are about 120 million rods and 6-7 million cones, roughly 20 rods for every cone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12 million rods and 12 million cones', false, 1), ('B', '6 million rods and 120 million cones', false, 2), ('C', '1 million rods and 1 million cones', false, 3), ('D', '120 million rods and 6 million cones', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Rapid Assessment of Avoidable Blindness (RAAB) survey examines people in which age group?', null, 'RAAB samples people aged 50 years and above, the group in which most blindness (mainly cataract) occurs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 years and above', true, 1), ('B', '40 years and above', false, 2), ('C', '15-49 years', false, 3), ('D', '0-15 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

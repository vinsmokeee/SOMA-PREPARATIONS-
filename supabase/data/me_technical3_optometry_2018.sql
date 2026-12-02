-- ME Paper III (Technical, Optometry): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'optometry', 'Optometry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'optometry') is null then raise exception 'unknown specialisation optometry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Retinal change specific in proliferative diabetic retinopathy is', null, 'New vessels (neovascularisation of the disc or elsewhere) define proliferative diabetic retinopathy; microaneurysms and cotton wool spots occur in non-proliferative disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'microaneurysm.', false, 1), ('B', 'soft cotton wool exudates.', false, 2), ('C', 'neovascularization.', true, 3), ('D', 'A-V shunt.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A person wears a distance correction of +3.00 DS with IPD of 66mm. What amount of prismatic effect will be induced by the distance correction at the near IPD of 62 mm?', null, 'Each eye converges 2 mm inside the optical centre (66 - 62 = 4 mm in all): Prentice''s rule P = 0.2 cm x 3.00 D = 0.6 prism dioptre per eye; for a plus lens the base is towards the optical centre, i.e. base out.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.6 pd BI', false, 1), ('B', '0.4 pd BI', false, 2), ('C', '0.4 pd BO', false, 3), ('D', '0.6 pd BO', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following chemical substances can penetrate deep into the ocular tissues?', null, 'Alkalis such as calcium oxide (lime) saponify cell-membrane lipids and penetrate deep into the eye; acids coagulate surface proteins, forming a barrier that limits penetration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acetic acid', false, 1), ('B', 'Sulphuric acid', false, 2), ('C', 'Hydrochloric acid', false, 3), ('D', 'Calcium oxide', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ms. Yangdon was diagnosed with progressive keratoconus and was interested to wear scleral lenses. What procedure would you advise before you prescribe scleral lenses?', null, 'Corneal collagen cross-linking (riboflavin + UVA) stiffens the cornea and halts progression of keratoconus; it is done first, then the eye is fitted with scleral lenses for vision.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corneal collagen crosslinking', true, 1), ('B', 'Intacs implantation', false, 2), ('C', 'Penetrating keratoplasty', false, 3), ('D', 'Argon laser', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most common organism isolated from corneal ulcers in patients of chronic dacryocystitis is', null, 'Streptococcus pneumoniae (pneumococcus) from an infected lacrimal sac is the classic cause of hypopyon corneal ulcer (ulcus serpens) in chronic dacryocystitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Escherichia coli.', false, 1), ('B', 'Staphylococcus epidermidis.', false, 2), ('C', 'Streptococcus pneumoniae.', true, 3), ('D', 'Pseudomonas aeruginosa.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ophthalmia neonatorum can be prevented by the use of', null, 'Crede''s prophylaxis with 1% silver nitrate at birth prevents gonococcal ophthalmia neonatorum (erythromycin ointment or povidone-iodine are used now); penicillin drops, saline and eye washes do not reliably prevent it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'frequent eye washes.', false, 1), ('B', 'Penicillin drops.', false, 2), ('C', '1% Silver nitrate.', true, 3), ('D', 'normal saline drops.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Universal Eye Health: a Global Action Plan 2014–2019 mandates the WHO member states to decrease the prevalence of visual impairment by', null, 'The WHO Global Action Plan 2014-2019 set a global target to reduce the prevalence of avoidable visual impairment by 25% by 2019 from the 2010 baseline.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25% from 2010 to 2019.', true, 1), ('B', '15% from 2010 to 2019.', false, 2), ('C', '15% from 2014 to 2019.', false, 3), ('D', '25% from 2014 to 2019.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is true about anti-reflective coatings (ARC)?', null, 'Anti-reflection coatings are thin layers about a quarter-wavelength thick: light reflected from the two surfaces cancels by destructive interference; they do not absorb UV or darken, and are used on glass and plastic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ARC cause the lenses to grow dark in bright light.', false, 1), ('B', 'ARC can only be used on plastic lenses.', false, 2), ('C', 'ARC is based on the principle of destructive interference.', true, 3), ('D', 'ARC absorbs ultraviolet light.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the average amplitude of accommodation as per Hofstetter’s formula for a 15 year old?', null, 'Hofstetter''s average amplitude = 18.5 - 0.3 x age = 18.5 - 4.5 = 14 D.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '14 D', true, 1), ('B', '12 D', false, 2), ('C', '16 D', false, 3), ('D', '10 D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ideal cycloplegic for children below 5 years for retinoscopy is', null, 'Atropine 1% eye ointment (three times a day for three days) is the textbook cycloplegic of choice under 5 years (strong ciliary muscle tone, esotropia); homatropine is weaker and phenylephrine is a mydriatic only.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'homatropine 2% every 10 minutes for three times.', false, 1), ('B', 'atropine 1% ointment three times for three days.', true, 2), ('C', 'phenylephrine 10% every 5 minutes for three times.', false, 3), ('D', 'cyclopentolate 1% every 15 minutes for three times.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Asymmetric Corneal Technology is incorporated by', null, 'Asymmetric Corneal Technology (ACT) is a peripheral-curve design feature of Rose K2 lenses (Rose K2 IC/ post-graft) that lets the lens edge follow an asymmetric cornea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ortho-K lenses.', false, 1), ('B', 'Piggy bag lenses.', false, 2), ('C', 'Scleral lenses.', false, 3), ('D', 'Rose K lenses.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During accommodation all the following changes occur EXCEPT:', null, 'During accommodation the lens becomes thicker and more convex (especially the anterior surface), the pupil constricts and the anterior chamber becomes shallower.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anterior chamber shallows', false, 1), ('B', 'Pupil contracts', false, 2), ('C', 'Anterior and posterior surface of the lens become convex', false, 3), ('D', 'Lens becomes thinner', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient was hit by a tennis ball on his eye, which used to have 6/6 vision. External eye examination showed no abnormalities. Vision dropped to hand movement, but red reflex was normal. Possible diagnosis is', null, 'Blunt trauma with sudden loss of vision but a clear media (normal red reflex) and no external injury suggests commotio retinae (Berlin''s oedema); vitreous haemorrhage and cataract would dull the red reflex.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vitreous hemorrhage.', false, 1), ('B', 'commotio retinae.', true, 2), ('C', 'traumatic cataract.', false, 3), ('D', 'traumatic uveitis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The impact resistance of a lens material can be determined by', null, 'The drop ball test (FDA: a 5/8-inch steel ball dropped from 50 inches onto the lens) tests impact resistance of spectacle lenses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drop ball test.', true, 1), ('B', 'Bayer’s test.', false, 2), ('C', 'Tabor test.', false, 3), ('D', 'Caliber’s test.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A four year old child presents with alternate esotropia dating for one year. The first step management is', null, 'Childhood esotropia is first managed by full cycloplegic refraction and correction of the refractive error (accommodative component), with amblyopia treatment, before considering prisms or surgery.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'exercise on synoptophore.', false, 1), ('B', 'prism prescription.', false, 2), ('C', 'surgical correction.', false, 3), ('D', 'proper refraction.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Red-green glasses are used in all of the following tests EXCEPT:', null, 'The Maddox wing uses a septum to dissociate the eyes, not red-green glasses; TNO (red-green anaglyph), Hess/ Lees screen and diplopia charting use red-green or red-free goggles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diplopia charting', false, 1), ('B', 'Hess screen', false, 2), ('C', 'TNO test', false, 3), ('D', 'Maddox wing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an indication for ocular prosthesis?', null, 'Phthisis bulbi, microphthalmos and an anophthalmic socket are indications for an ocular prosthesis or scleral shell; adherent leucoma is managed by keratoplasty, optical iridectomy or a cosmetic contact lens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phthisis bulbi', false, 1), ('B', 'Adherent leucoma', true, 2), ('C', 'Microphthalmos', false, 3), ('D', 'Anophthalmic socket', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Granulomatous uveitis occurs in all of the following EXCEPT', null, 'Behcet''s disease causes non-granulomatous uveitis (with hypopyon and vasculitis); tuberculosis, VKH syndrome and sarcoidosis cause granulomatous uveitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Behcet’s disease', true, 1), ('B', 'VKH syndrome', false, 2), ('C', 'Sarcoidosis', false, 3), ('D', 'Tuberculosis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a stimulus related factor affecting visual acuity?', null, 'Retinal locus (where the image falls - fovea or periphery) is a factor of the observer''s eye; contrast, luminance and the configuration of the test object are stimulus factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contrast of the stimulus', false, 1), ('B', 'Luminance of test object', false, 2), ('C', 'Retinal locus of stimulus', true, 3), ('D', 'Geometrical configuration of stimulus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are reliability indices in Humphrey Visual Field analysis EXCEPT:', null, 'Fixation losses, false positives and false negatives are reliability indices; pattern standard deviation is a global index of field loss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'false negative errors.', false, 1), ('B', 'pattern standard deviation.', true, 2), ('C', 'false positive errors.', false, 3), ('D', 'fixation loss.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

a) Low vision (1 mark)', 'a) Low vision: a person with low vision has impairment of visual function even after treatment and/ or standard refractive correction, with a visual acuity of less than 6/18 down to light perception, or a visual field of less than 10 degrees from the point of fixation, but who uses, or is potentially able to use, vision for planning or doing a task (WHO).', null, '[{"point": "Low vision (WHO): impairment of visual function even after treatment and/ or standard refractive correction, with visual acuity less than 6/18 to light perception, or visual field less than 10 degrees from fixation, but who uses or can potentially use vision for planning or executing a task", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

b) Keratoconus (1 mark)', 'b) Keratoconus: a bilateral but usually asymmetric, non-inflammatory, progressive thinning (ectasia) of the cornea in which the central or paracentral cornea protrudes forward into a cone shape, causing progressive myopia and irregular astigmatism; it usually starts at puberty.', null, '[{"point": "Keratoconus: a bilateral, asymmetric, non-inflammatory progressive corneal ectasia in which the central/ paracentral cornea thins and protrudes into a cone, causing irregular astigmatism and myopia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

c) Sports vision (1 mark)', 'c) Sports vision: the area of optometry that deals with vision in sport - correcting refractive errors for sport, prescribing protective eyewear, and assessing and training visual skills such as dynamic visual acuity, depth perception, eye-hand coordination, visual reaction time and peripheral awareness to improve performance and safety.', null, '[{"point": "Sports vision: the branch of optometry concerned with the visual needs of sport - correcting and protecting vision (eye protection) and assessing and training visual skills (dynamic acuity, depth perception, eye-hand coordination, reaction time, peripheral awareness) to improve performance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

d) Vision therapy (1 mark)', 'd) Vision therapy: a supervised, individually planned programme of eye and visual exercises using lenses, prisms, filters, instruments and computer procedures to improve binocular, accommodative and eye-movement skills - used for convergence insufficiency, accommodative problems and amblyopia.', null, '[{"point": "Vision therapy: an individualised, supervised programme of eye exercises and activities (lenses, prisms, filters, computer/ instrument procedures) to treat binocular vision, accommodative, eye movement and some perceptual disorders, e.g. convergence insufficiency, amblyopia", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

e) Convergence insufficiency (1 mark)', 'e) Convergence insufficiency: a common binocular vision disorder in which the eyes cannot converge well enough or keep converged for near work; there is exophoria greater at near than at distance, a receded near point of convergence and reduced positive fusional vergence, causing eyestrain, headaches, blur and double vision when reading.', null, '[{"point": "Convergence insufficiency: a binocular vision disorder with difficulty converging and keeping the eyes converged at near - exophoria greater at near than distance, remote near point of convergence, reduced positive fusional vergence; symptoms of eyestrain, headache, diplopia and blur on reading", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Elaborate the following abbreviations used in ophthalmology and optometry.

a) OU and ROP (1 mark)', 'a) OU - oculus uterque (both eyes); ROP - retinopathy of prematurity.', null, '[{"point": "OU - oculus uterque (both eyes); ROP - retinopathy of prematurity (0.5 each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Elaborate the following abbreviations used in ophthalmology and optometry.

b) OCT and DVD (1 mark)', 'b) OCT - optical coherence tomography; DVD - dissociated vertical deviation.', null, '[{"point": "OCT - optical coherence tomography; DVD - dissociated vertical deviation (0.5 each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Elaborate the following abbreviations used in ophthalmology and optometry.

c) VKC and ARMD (1 mark)', 'c) VKC - vernal keratoconjunctivitis; ARMD - age-related macular degeneration.', null, '[{"point": "VKC - vernal keratoconjunctivitis; ARMD - age-related macular degeneration (0.5 each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Elaborate the following abbreviations used in ophthalmology and optometry.

d) FDDT and OSSN (1 mark)', 'd) FDDT - fluorescein dye disappearance test; OSSN - ocular surface squamous neoplasia.', null, '[{"point": "FDDT - fluorescein dye disappearance test; OSSN - ocular surface squamous neoplasia (0.5 each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s2', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Elaborate the following abbreviations used in ophthalmology and optometry.

e) RAAB and PERRLA (1 mark)', 'e) RAAB - rapid assessment of avoidable blindness; PERRLA - pupils equal, round, reactive to light and accommodation.', null, '[{"point": "RAAB - rapid assessment of avoidable blindness; PERRLA - pupils equal, round, reactive to light and accommodation (0.5 each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-s2', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on management of anisometropic amblyopia.', 'Anisometropic amblyopia is reduced best-corrected vision in one eye caused by a difference in refractive error between the eyes (for example 1 D or more of hyperopia, 1.5 D of astigmatism or 3 D of myopia), with no structural cause. Management:
1. Diagnosis: accurate visual acuity for age, cycloplegic refraction, and examination of the media and fundus to exclude organic disease; check binocular status and fixation.
2. Optical correction: prescribe the full cycloplegic correction for both eyes, worn full time. Refractive correction alone (refractive adaptation over about 12-18 weeks) improves vision substantially in many children. Contact lenses are useful when the anisometropia is high and causes aniseikonia, or in unilateral aphakia.
3. If vision is still reduced: occlude the better eye (patching 2 hours a day for moderate and about 6 hours a day for severe amblyopia, per PEDIG trials) or use atropine 1% penalisation of the better eye; binocular (dichoptic) games and near activities during patching can be added.
4. Follow-up every 4-8 weeks to check acuity, compliance and the better eye (reverse amblyopia); when vision stabilises, taper treatment gradually to reduce recurrence and keep the glasses.
5. Results are best when treatment starts early (before about 7-8 years), but older children and teenagers may still improve. Explain the treatment to parents and teachers to improve compliance.', null, '[{"point": "Definition/ diagnosis: unilateral reduced BCVA due to unequal refractive error (e.g. ≥1 D hyperopic, ≥1.5 D astigmatic, ≥3 D myopic anisometropia) with no organic cause; cycloplegic refraction, fundus check to exclude pathology (1)", "marks": 1}, {"point": "Full optical correction of both eyes from cycloplegic refraction worn full time (refractive adaptation), 12-18 weeks - alone improves many cases; contact lenses for high anisometropia/ aniseikonia (1.5)", "marks": 1.5}, {"point": "Occlusion (patching the better eye 2-6 h/day by severity, PEDIG) or atropine penalisation of the better eye; binocular/ dichoptic therapy and near activities as adjunct (1.5)", "marks": 1.5}, {"point": "Follow-up every 4-8 weeks (VA, compliance, reverse amblyopia), taper therapy to prevent recurrence; best results before 7-8 years but older children can respond; education of parents/ school; refractive surgery rarely (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
  values ('ME', 'short_answer', 'What is allergic conjunctivitis? Briefly describe its clinical features and management.', 'Allergic conjunctivitis is inflammation of the conjunctiva caused by a hypersensitivity reaction - mainly an IgE-mediated (type I) reaction with mast-cell degranulation and histamine release - to allergens such as pollen, house dust mite and animal dander. Forms include seasonal and perennial allergic conjunctivitis, vernal keratoconjunctivitis, atopic keratoconjunctivitis and giant papillary conjunctivitis.
Clinical features: bilateral itching (the key symptom), redness, watering with a stringy mucoid discharge, burning and mild photophobia; on examination conjunctival hyperaemia, chemosis, lid swelling and papillae on the tarsal conjunctiva, often with allergic rhinitis or other atopy. In VKC there are giant cobblestone papillae, Horner-Trantas dots at the limbus and sometimes a shield ulcer.
Management: identify and avoid the allergen; cold compresses and preservative-free artificial tears to dilute allergens; topical dual-action antihistamine/ mast-cell stabilisers (olopatadine, ketotifen) or mast-cell stabilisers (sodium cromoglycate) for prevention; oral antihistamines for associated symptoms; a short course of a mild topical steroid for severe flares only under supervision with IOP monitoring; topical cyclosporine or tacrolimus for VKC and AKC; avoid rubbing the eyes and stop contact lens wear during flares.', null, '[{"point": "Definition: inflammation of the conjunctiva due to a hypersensitivity (mainly IgE-mediated type I) reaction to allergens (pollen, dust mite, animal dander); types - seasonal and perennial allergic, VKC, AKC, GPC (1)", "marks": 1}, {"point": "Clinical features: bilateral itching (hallmark), redness, watery/ stringy mucoid discharge, chemosis, lid swelling, papillae on the tarsal conjunctiva, associated rhinitis/ atopy; VKC - cobblestone papillae, Horner-Trantas dots, shield ulcer (2)", "marks": 2}, {"point": "Management: avoid allergen, cold compresses, preservative-free lubricants; topical antihistamine/ mast-cell stabiliser (olopatadine, ketotifen, sodium cromoglycate); short course of mild topical steroid under supervision (IOP monitoring) for severe cases; cyclosporine/ tacrolimus for VKC/ AKC; oral antihistamine; stop contact lenses during flare (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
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
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

1. What could be the most probable reason for referral of the patient to JDWNRH? (2 marks)', 'The patient is a glaucoma suspect - most probably primary open-angle glaucoma: the IOP is raised in both eyes (25 and 27 mmHg, above 21 mmHg), the cup-disc ratio is large in the left eye (0.7) with an asymmetry of 0.2 between the eyes, he is over 40 and the anterior segment is normal (suggesting an open angle). He was referred so that the diagnosis can be confirmed with specialist tests (applanation tonometry, gonioscopy, visual fields, OCT) and treatment started by an ophthalmologist.', null, '[{"point": "Suspected primary open-angle glaucoma (glaucoma suspect/ ocular hypertension): raised IOP 25 and 27 mmHg (> 21), enlarged and asymmetric cup-disc ratio (0.5 v 0.7, asymmetry ≥ 0.2), age 55, open angle/ normal anterior segment (1.5)", "marks": 1.5}, {"point": "Needs confirmation with specialist tests (Goldmann tonometry, gonioscopy, perimetry, OCT) and glaucoma management by an ophthalmologist (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

2. What further investigations would you advise to confirm your diagnosis? Describe all the available diagnostic procedures briefly. (10 marks)', '1. Tonometry: repeat IOP with the Goldmann applanation tonometer (gold standard) and, if possible, diurnal IOP phasing to see the peak and fluctuation; central corneal thickness by ultrasound or optical pachymetry, because a thick or thin cornea makes the reading falsely high or low.
2. Gonioscopy: with a Goldmann or Zeiss four-mirror lens to grade the angle (Shaffer) and confirm that it is open, excluding angle closure and secondary causes (pigment dispersion, pseudoexfoliation, angle recession).
3. Optic disc and RNFL examination: dilated stereoscopic examination with the slit lamp and a 78 D or 90 D lens - vertical cup-disc ratio, neuroretinal rim (ISNT rule), notching, disc haemorrhages, peripapillary atrophy, nerve fibre layer defects - and disc photographs as a baseline.
4. Perimetry: standard automated perimetry (Humphrey 24-2 or 30-2 SITA) to look for glaucomatous defects (nasal step, paracentral scotoma, arcuate/ Bjerrum defect), checking reliability indices and global indices (MD, PSD, GHT); a defect is confirmed on repeat testing.
5. Imaging: optical coherence tomography of the retinal nerve fibre layer, optic nerve head and macular ganglion cell complex (or HRT/ GDx) to detect and monitor structural loss.
Also: best-corrected visual acuity, pupil examination for RAPD, family history of glaucoma and systemic history (diabetes, hypertension, steroid use, migraine).', null, '[{"point": "Tonometry: Goldmann applanation (gold standard), repeat/ diurnal IOP phasing; central corneal thickness by pachymetry to interpret IOP (2)", "marks": 2}, {"point": "Gonioscopy (Goldmann/ Zeiss lens; Shaffer grading) to confirm an open angle and exclude angle closure/ secondary causes (2)", "marks": 2}, {"point": "Optic disc evaluation: dilated stereoscopic slit lamp biomicroscopy (78/90 D), ISNT rule, rim notching, disc haemorrhage, peripapillary atrophy, RNFL defects; disc photographs for record (2)", "marks": 2}, {"point": "Perimetry: standard automated perimetry (Humphrey 24-2/ 30-2 SITA) - nasal step, paracentral, arcuate (Bjerrum) defects; reliability and global indices (MD, PSD); repeat to confirm (2)", "marks": 2}, {"point": "Imaging: OCT of RNFL and ganglion cell complex (or HRT/ GDx); plus best-corrected VA, pupils/ RAPD, family and systemic history (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

3. How would you manage the condition if the suspected diagnosis is confirmed? (6 marks)', '1. Set a target IOP - usually at least 20-30% below the untreated level (lower for more advanced damage) - and record baseline discs, OCT and fields.
2. Medical treatment: start a topical prostaglandin analogue (e.g. latanoprost 0.005% once at night) as first line; alternatives or additions are a beta blocker (timolol 0.5% twice daily, if no asthma or heart block), an alpha-2 agonist (brimonidine) or a carbonic anhydrase inhibitor (dorzolamide); fixed combinations improve adherence.
3. Laser: selective laser trabeculoplasty as first-line or added treatment.
4. Surgery if the target is not reached or the disease progresses: trabeculectomy with mitomycin C, glaucoma drainage devices or minimally invasive glaucoma surgery.
5. Follow-up every 3-6 months (IOP, disc, OCT and visual fields), adjusting treatment to keep IOP at target.
6. Counselling: glaucoma is lifelong and painless; teach correct drop instillation and punctal occlusion, stress adherence and regular follow-up, warn about side effects, and advise screening of first-degree relatives. His presbyopia is corrected with near glasses.', null, '[{"point": "Set a target IOP (about 20-30% or more below baseline, by severity) and monitor (1)", "marks": 1}, {"point": "Medical: topical first line - prostaglandin analogue (latanoprost) once at night; or beta blocker (timolol), alpha-2 agonist, CAI; add/ combine if target not met; check contraindications (1.5)", "marks": 1.5}, {"point": "Laser: selective laser trabeculoplasty (first-line or adjunct); surgery - trabeculectomy with antimetabolites, drainage devices, MIGS if uncontrolled/ progressing (1.5)", "marks": 1.5}, {"point": "Follow-up: IOP, disc/ OCT and fields every 3-6 months, adjust; education on adherence and eye-drop technique, lifelong nature; screen first-degree relatives; correct presbyopia (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

4. List all the ocular structures in the anterior segment sequentially. (5 marks)', 'From front to back: tear film → cornea (epithelium, Bowman''s layer, stroma, Descemet''s membrane, endothelium), surrounded by the limbus, conjunctiva and anterior sclera → anterior chamber filled with aqueous humour → anterior chamber angle (Schwalbe''s line, trabecular meshwork, Schlemm''s canal, scleral spur, ciliary body band) → iris with the pupil → posterior chamber (aqueous) → ciliary body and ciliary processes → zonules (suspensory ligaments) → crystalline lens (capsule, epithelium, cortex, nucleus), which marks the back of the anterior segment (in front of the anterior vitreous face).', null, '[{"point": "From front to back (any ten in order, 0.5 each): tear film; cornea (epithelium, Bowman''s layer, stroma, Descemet''s membrane, endothelium); conjunctiva/ limbus and anterior sclera; anterior chamber with aqueous humour; anterior chamber angle (trabecular meshwork, Schlemm''s canal, scleral spur); iris and pupil; posterior chamber; ciliary body (with processes); zonules; crystalline lens (capsule, cortex, nucleus) up to the anterior vitreous face", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

5. What is presbyopia? What would be the approximate near correction for the patient? (3 marks)', 'Presbyopia is the age-related, physiological loss of accommodation - the crystalline lens hardens and loses elasticity and the ciliary muscle becomes less effective - so the near point recedes and near work becomes difficult, usually from about 40 years. This 55-year-old sees 6/6 at distance without glasses (emmetropic), so his near correction would be a reading add of about +2.00 to +2.50 DS (typically +2.00 to +2.25 for 40 cm), refined by testing at his preferred working distance and leaving some accommodation in reserve.', null, '[{"point": "Presbyopia: age-related, physiological gradual loss of accommodation (lens hardening/ loss of elasticity, ciliary changes) so that near vision becomes difficult, usually from about 40 years (1.5)", "marks": 1.5}, {"point": "Near correction: he is emmetropic (6/6 unaided), age 55 - add about +2.00 to +2.50 DS (e.g. +2.00 to +2.25 for 40 cm), confirmed by subjective near testing and working distance (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

6. If the patient wanted to wear progressive addition lenses (PAL), what additional measurements would you perform? (3 marks)', 'For progressive lenses I would first choose and adjust the frame (with enough vertical depth for the progression corridor), then measure: the monocular interpupillary distance for each eye (with a pupillometer or the corneal reflex), because faces are often asymmetric; the fitting height - from the centre of each pupil to the lowest point of the lens aperture in the adjusted frame; and the position-of-wear parameters - vertex distance, pantoscopic tilt and face-form (wrap) angle - for personalised designs. Near working distance and the patient''s tasks help select the design.', null, '[{"point": "Monocular PD (pupillometer/ corneal reflex) for distance (and near) (1)", "marks": 1}, {"point": "Fitting height - pupil centre to the lowest point of the lens in the chosen, adjusted frame (minimum B depth for the corridor) (1)", "marks": 1}, {"point": "Frame/ position of wear measurements: vertex distance, pantoscopic tilt, face-form (wrap) angle; frame selection and adjustment before measuring (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

7. What is intraocular pressure (IOP)? Which is the gold standard instrument for measurement of IOP? What is the normal range of IOP? (3 marks)', 'Intraocular pressure is the pressure exerted by the contents of the eye - mainly the aqueous humour - on the coats of the eyeball; it depends on the balance between aqueous production by the ciliary body and its outflow through the trabecular meshwork and uveoscleral routes. The gold standard instrument is the Goldmann applanation tonometer. The normal range is about 10-21 mmHg (mean about 15-16 mmHg), with a diurnal variation of a few mmHg.', null, '[{"point": "IOP: the pressure exerted by the intraocular contents (mainly aqueous humour) on the coats of the eye, set by the balance between aqueous production and outflow (1)", "marks": 1}, {"point": "Gold standard: Goldmann applanation tonometer (1)", "marks": 1}, {"point": "Normal range about 10-21 mmHg (mean about 15-16 mmHg), with diurnal variation of 2-6 mmHg (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

8. What does vision of 6/6 mean in ophthalmology? (2 marks)', 'Visual acuity is written as a Snellen fraction: the numerator is the testing distance (6 metres) and the denominator is the distance at which a person with normal vision can read that line (where each letter subtends 5 minutes of arc and each of its details 1 minute). 6/6 means the patient reads at 6 metres the letters that a normal eye reads at 6 metres - normal visual acuity (minimum angle of resolution 1 minute of arc; 20/20 in feet, decimal 1.0, logMAR 0.0).', null, '[{"point": "Snellen fraction: numerator = testing distance (6 m), denominator = distance at which a normal eye can read that line (the letter subtends 5 minutes of arc, each detail 1 minute) (1)", "marks": 1}, {"point": "6/6 = the patient reads at 6 m the line a normal eye reads at 6 m - normal visual acuity (minimum angle of resolution 1 minute; equivalent 20/20, decimal 1.0, logMAR 0.0) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

9. Draw a diagram of the left fundus showing the cup disc ratio of 0.7:1, normal foveal reflex and normal retinal vessels. (5 marks)', 'The drawing shows a circular fundus field of the left eye. The optic disc lies on the nasal side - on the left of the picture for a left eye. The disc is round or slightly vertically oval with an orange-pink neuroretinal rim and a large pale central cup whose vertical diameter is about 0.7 of the disc diameter, so the rim is thin. Retinal vessels emerge from the centre of the cup and divide into superior and inferior temporal and nasal branches; arteries are narrower and brighter red than the veins (ratio about 2:3), with no nipping or haemorrhages; the temporal arcades curve around the macula. The macula lies about 2.5 disc diameters temporal to the disc (on the right of the picture), slightly below the disc level, as a darker avascular area with a small bright foveal reflex at its centre. Labels: optic disc, cup (CDR 0.7), neuroretinal rim, arteries, veins, macula, fovea/ foveal reflex.', null, '[{"point": "Optic disc drawn on the nasal side (left of the picture for a left eye), round/ vertically oval, pinkish-orange rim (1)", "marks": 1}, {"point": "Cup about 0.7 of the disc diameter vertically, thin neuroretinal rim, labelled cup and disc (1.5)", "marks": 1.5}, {"point": "Normal vessels: superior and inferior temporal and nasal arcades from the centre of the disc, arteries thinner and brighter than veins (A:V about 2:3), arching round the macula (1.5)", "marks": 1.5}, {"point": "Macula about 2.5 disc diameters temporal to the disc, avascular, with a bright foveal reflex; labels (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

10. Briefly describe the procedure to perform direct ophthalmoscopy. (5 marks)', '1. Explain the procedure; darken the room; the patient sits and looks at a distant target (dilate the pupils with a short-acting mydriatic if needed, after checking the angle). Check the ophthalmoscope light and set the lens wheel to zero (or to correct the examiner''s and patient''s refractive error).
2. Examine the patient''s right eye with your right hand and right eye, and the left eye with your left hand and left eye.
3. From about 30-50 cm, with a +ve lens, look at the red reflex to detect media opacities (distant direct ophthalmoscopy).
4. Move in along a line about 15 degrees temporal to the patient''s line of sight until you are 2-3 cm from the eye, resting a hand on the patient''s forehead; focus on a retinal vessel by turning the lens wheel.
5. Follow the vessel to the optic disc and assess its colour, margins, cup-disc ratio and rim; then follow the vessels outwards in all four quadrants, asking the patient to look in different directions to see the periphery; examine the macula last by asking the patient to look at the light (it is bright and uncomfortable), noting the foveal reflex. A red-free filter helps to see vessels and haemorrhages.
6. Record the findings with a labelled drawing. The view is erect, magnified about 15 times with a small field (about 6-7 degrees).', null, '[{"point": "Preparation: explain, darkened room, patient seated, fixes a distant target; dilate if needed (check angle, consent); examiner removes own glasses or sets lens; check instrument light (1)", "marks": 1}, {"point": "Technique: right eye with examiner''s right hand and right eye, left with left; start at about 30-50 cm with +ve lens to see red reflex and media opacities (distant direct) (1)", "marks": 1}, {"point": "Move close (2-3 cm), about 15° temporally to the patient''s line of sight to find the disc; adjust lens wheel to focus (1)", "marks": 1}, {"point": "Systematic examination: disc (colour, margins, CDR), follow vessels in four quadrants, periphery as far as possible, macula last (ask patient to look at the light); use red-free filter if needed (1.5)", "marks": 1.5}, {"point": "Record findings with a drawing; magnification about 15x, field about 6.5°, image erect; note limitations (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 10, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 55 years old male teacher presented to the eye out-patient department (OPD) of the Phuentsholing General Hospital with a history of headache and difficulty in near vision. Distance visual acuity was 6/6 and near visual acuity was N12 at 40 cm.
On slit lamp examination, anterior segment was normal. Intraocular pressure with iCare tonometer was 25mmHg and 27mmHg on the right and left eye, respectively. On fundoscopy with direct ophthalmoscopy, the cup to disc ratio was 0.5:1 in the right eye and 0.7:1 in the left eye. The patient was corrected for presbyopia and referred on OPD basis to JDW National Referral Hospital (JDWNRH) for further investigations and management.
Based on the above information, answer the following questions.

11. Name any three drugs used to reduce intraocular pressure and explain how it works. (6 marks)', '1. Prostaglandin analogues - latanoprost 0.005% (also travoprost, bimatoprost), once at night: they relax the ciliary muscle and remodel its extracellular matrix, increasing uveoscleral (unconventional) outflow of aqueous; they are the most effective first-line drops.
2. Beta blockers - timolol 0.5% twice daily: they block beta receptors on the ciliary epithelium and reduce aqueous humour production (avoid in asthma, COPD, bradycardia and heart block).
3. Carbonic anhydrase inhibitors - dorzolamide 2% eye drops or oral acetazolamide: they inhibit carbonic anhydrase in the ciliary epithelium, reducing bicarbonate formation and so aqueous production.
Other groups: alpha-2 agonists (brimonidine) reduce aqueous production and increase uveoscleral outflow; miotics (pilocarpine) contract the ciliary muscle, pulling on the scleral spur and opening the trabecular meshwork to increase conventional outflow; hyperosmotic agents (mannitol, glycerol) draw fluid out of the vitreous in acute high IOP; rho-kinase inhibitors (netarsudil) increase trabecular outflow.', null, '[{"point": "Any three drugs, each named with its mechanism (2 each): prostaglandin analogues (latanoprost, travoprost, bimatoprost) - increase uveoscleral outflow; beta blockers (timolol) - reduce aqueous production by the ciliary epithelium; alpha-2 agonists (brimonidine) - reduce production and increase uveoscleral outflow; carbonic anhydrase inhibitors (dorzolamide topical, acetazolamide oral) - reduce aqueous production; miotics (pilocarpine) - contract ciliary muscle and open trabecular meshwork, increasing conventional outflow; hyperosmotic agents (mannitol, glycerol) - draw fluid from the vitreous in acute attacks; rho-kinase inhibitors (netarsudil) - increase trabecular outflow", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case1', 11, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

1. What is the most probable diagnosis for her complaint? (2 marks)', 'The most probable diagnosis is dry eye disease (keratoconjunctivitis sicca) of both eyes: six months of dryness, grittiness and burning with conjunctival redness and early keratinisation of the conjunctiva. As an accountant she probably spends long hours at a computer, with reduced and incomplete blinking, which favours an evaporative or mixed type. The recorded tear meniscus height (0.5 mm) is not reduced, so tear film tests are needed to confirm and grade it.', null, '[{"point": "Dry eye disease (keratoconjunctivitis sicca/ ocular surface disease) - bilateral, chronic (6 months) (1)", "marks": 1}, {"point": "Supported by symptoms (dryness, grittiness, burning) and signs (conjunctival redness, keratinisation); likely evaporative/ mixed type linked to prolonged computer work (reduced blinking), possibly contact lens/ environment; tear tests needed (meniscus 0.5 mm is not low) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 1, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

2. What investigations would you advise to confirm and quantify the diagnosis? (8 marks)', '1. Symptom score: the Ocular Surface Disease Index (OSDI) or DEQ-5 questionnaire.
2. Tear film stability: fluorescein tear break-up time (abnormal below 10 seconds) or non-invasive break-up time.
3. Tear volume: Schirmer I test without anaesthesia (less than 10 mm in 5 minutes is abnormal, less than 5 mm severe), Schirmer with anaesthesia for basal secretion, or the phenol red thread test.
4. Tear meniscus height measured at the slit lamp or with anterior segment OCT.
5. Ocular surface staining: fluorescein for the cornea and lissamine green (or rose bengal) for the conjunctiva, graded with the Oxford or NEI scale.
6. Tear osmolarity (above about 308 mOsm/L or a difference of more than 8 between the eyes suggests dry eye).
7. Lid margin and meibomian gland examination: gland expression, meibography, blink rate and completeness, lid position.
8. Further tests where indicated: conjunctival impression cytology (goblet cell loss, keratinisation), MMP-9 point-of-care test, and blood tests for Sjogren''s syndrome (anti-Ro/ La antibodies) or other systemic disease. These confirm the diagnosis (TFOS DEWS II criteria) and grade its severity and type (aqueous-deficient or evaporative).', null, '[{"point": "Symptom questionnaire - OSDI or DEQ-5 (1)", "marks": 1}, {"point": "Tear break-up time with fluorescein (< 10 s abnormal) and/ or non-invasive TBUT (1)", "marks": 1}, {"point": "Schirmer test - I without anaesthesia (< 10 mm/ 5 min, < 5 severe) or basal with anaesthesia; or phenol red thread (1)", "marks": 1}, {"point": "Tear meniscus height (slit lamp/ OCT) (1)", "marks": 1}, {"point": "Ocular surface staining - fluorescein (cornea), lissamine green/ rose bengal (conjunctiva), graded (Oxford/ NEI) (1)", "marks": 1}, {"point": "Tear osmolarity (> 308 mOsm/L or inter-eye difference > 8) (1)", "marks": 1}, {"point": "Lid margin and meibomian gland assessment - expression, meibography, blink rate/ completeness (1)", "marks": 1}, {"point": "Others: conjunctival impression cytology (goblet cells, keratinisation), MMP-9 test, serology for Sjogren''s (anti-Ro/ La), lysozyme/ tear lactoferrin (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 2, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

3. How would you manage and treat the condition? Describe in detail. (8 marks)', 'Management follows a stepwise approach (TFOS DEWS II):
1. Education and environment: explain that dry eye is chronic and can be controlled; for computer work follow the 20-20-20 rule, blink fully and often, place the screen slightly below eye level, avoid fans or air conditioning blowing on the face, use a humidifier, drink enough water, avoid smoke and review drugs that dry the eyes (antihistamines, isotretinoin).
2. Tear supplements: preservative-free artificial tears (carboxymethylcellulose, hyaluronic acid) four or more times a day, lipid-containing drops for evaporative dry eye, and a gel or ointment at night.
3. Lid treatment: warm compresses and lid massage with lid hygiene for meibomian gland dysfunction; omega-3 fatty acid supplements; in-office options such as thermal pulsation or intense pulsed light; oral doxycycline or azithromycin for persistent MGD.
4. Anti-inflammatory treatment if signs persist: topical cyclosporine (or lifitegrast), and a short course of a soft topical steroid (e.g. loteprednol or fluorometholone) with IOP monitoring.
5. Further steps for severe disease: punctal plugs or cautery, moisture chamber spectacles, autologous serum drops, bandage or scleral contact lenses; investigate and treat a systemic cause such as Sjogren''s syndrome together with a physician.
6. Review after 4-6 weeks and adjust treatment according to symptoms and test results.', null, '[{"point": "Education and environment: chronic nature; screen habits - 20-20-20 rule, conscious full blinking, screen below eye level, reduce air flow/ air conditioning, humidifier, adequate hydration, stop smoking (2)", "marks": 2}, {"point": "Tear supplements: preservative-free lubricants (carboxymethylcellulose, hyaluronate) frequently, gels/ ointment at night; lipid-containing drops if evaporative (1.5)", "marks": 1.5}, {"point": "Lid therapy: warm compresses, lid massage and lid hygiene for meibomian gland dysfunction; omega-3 supplements; oral doxycycline/ azithromycin for MGD; IPL/ thermal pulsation (1.5)", "marks": 1.5}, {"point": "Anti-inflammatory: topical cyclosporine (or lifitegrast), short course of soft steroid with IOP monitoring (1.5)", "marks": 1.5}, {"point": "Advanced/ step-up: punctal plugs, moisture chamber goggles, autologous serum, therapeutic/ scleral contact lenses, treat systemic cause (Sjogren''s); follow-up and review; stepwise TFOS DEWS II approach (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 3, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

4. Would you use fluorescein stain for the diagnosis of the case? List five uses of fluorescein in ophthalmology. (6 marks)', 'Yes. Fluorescein is used to measure the tear break-up time and to show and grade punctate staining of the cornea (and conjunctiva) in dry eye; lissamine green is added for the conjunctiva.
Uses of fluorescein: (1) tear film assessment - tear break-up time and tear meniscus; (2) detecting corneal abrasions, ulcers, foreign body tracks and epithelial defects; (3) Goldmann applanation tonometry (to see the mires); (4) the Seidel test for a wound leak or corneal perforation; (5) lacrimal drainage tests - the fluorescein dye disappearance test and Jones dye tests; (6) assessing the fit of rigid gas-permeable contact lenses; (7) fundus fluorescein angiography (given intravenously) to study the retinal and choroidal circulation.', null, '[{"point": "Yes - to measure tear break-up time and to grade corneal (and conjunctival) epithelial staining in dry eye (1)", "marks": 1}, {"point": "Five uses (1 each): TBUT/ tear film assessment; detecting corneal abrasions, ulcers and epithelial defects; Goldmann applanation tonometry; Seidel test for wound leak/ perforation; fluorescein dye disappearance test/ Jones test for lacrimal drainage; RGP contact lens fitting assessment; fundus fluorescein angiography (intravenous)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 4, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

5. If the patient wants to wear contact lens as professional demand, what contact lens power, design, material and wearing modality would you advise in each eye? (8 marks)', 'Power: at a vertex distance of 12 mm, right eye -3.00/-0.50 x 90 has a spherical equivalent of -3.25 D, which becomes about -3.13 D at the cornea, so a -3.00 DS (or -3.25 DS) spherical lens; left eye -3.00/-1.50 x 90 has principal meridians of -3.00 and -4.50 D, which become about -2.90 and -4.27 D at the cornea, so a toric lens of about -3.00/-1.25 x 90 (a cylinder step that is available).
Design: right eye - spherical soft lens (the 0.50 D cylinder is small and can be left uncorrected); left eye - soft toric lens with prism-ballast or dynamic (accelerated) stabilisation, checking the rotation marks at fitting.
Material: because she has dry eye, a silicone hydrogel (high oxygen permeability, lower water content and less dehydration) or a daily lens with wetting/ moisture agents; avoid high-water ionic (FDA group IV) materials, which dehydrate and deposit more.
Wearing modality: daily disposable, daily wear only (no overnight or extended wear), with limited wearing time, preservative-free rewetting drops, treatment of the dry eye before and during lens wear, and regular follow-up.', null, '[{"point": "Power (vertex-corrected at 12 mm): RE -3.00/-0.50 x 90 - spherical equivalent -3.25, vertex -3.13 - about -3.00 DS (or -3.25); LE -3.00/-1.50 x 90 - meridians -2.90 and -4.27 - about -3.00/-1.25 x 90 (2)", "marks": 2}, {"point": "Design: RE spherical soft lens (low cylinder masked/ acceptable); LE soft toric lens with stabilisation (prism ballast or dynamic/ accelerated stabilisation), check rotation (2)", "marks": 2}, {"point": "Material: for dry eye - silicone hydrogel (high Dk, less dehydration) or low-water/ biomimetic daily lens with wetting agents; avoid high-water ionic (group IV) materials (2)", "marks": 2}, {"point": "Modality: daily disposable, daily wear (not extended/ overnight wear); limited wearing time, preservative-free rewetting drops, treat dry eye first, regular follow-up (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 5, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

6. She was fitted with a lens -2.50/-1.25 x 90 in the left eye and the lens rotated 20 degrees to the left. What is her final prescription? (3 marks)', 'Using the LARS rule (Left Add, Right Subtract): the lens rotates 20 degrees to the left (clockwise as the examiner views it), so 20 degrees is added to the axis of the trial lens: 90 + 20 = 110. The final contact lens order for the left eye is -2.50/-1.25 x 110 (sphere and cylinder unchanged, assuming a sphero-cylindrical over-refraction does not show further error).', null, '[{"point": "LARS rule (Left Add, Right Subtract) - rotation to the left (clockwise as seen by the examiner): add 20 degrees to the axis (1.5)", "marks": 1.5}, {"point": "Final lens: -2.50/-1.25 x 110 (sphere and cylinder unchanged unless an over-refraction shows otherwise) (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 6, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

7. What type of astigmatism is present in the left eye? Draw a ray diagram to illustrate it. (3 marks)', 'The left eye (-3.00/-1.50 x 90) has compound myopic astigmatism: both principal meridians are myopic (-3.00 D in the vertical meridian and -4.50 D in the horizontal meridian). It is regular astigmatism, and against-the-rule, because with a minus cylinder at axis 90 the horizontal meridian is the more powerful one. Ray diagram: parallel rays from a distant object enter the eye; rays in the horizontal meridian (more powerful) come to a focal line furthest in front of the retina, rays in the vertical meridian come to a second focal line closer to, but still in front of, the retina; the circle of least confusion lies between the two focal lines, and the retina receives a blurred image. Labels: cornea, lens, the two focal lines, circle of least confusion (conoid of Sturm), retina.', null, '[{"point": "Compound myopic astigmatism (both meridians myopic: -3.00 at 90 and -4.50 at 180); regular, against-the-rule (minus cylinder axis 90 - horizontal meridian more powerful) (1)", "marks": 1}, {"point": "Ray diagram: parallel rays, two focal lines both in front of the retina - horizontal meridian (more myopic) focuses further forward, vertical meridian nearer the retina; circle of least confusion between them; labels (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 7, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

8. She wants to know if she could undergo LASIK for her refractive error. What would you recommend? (2 marks)', 'Her refractive error (about -3 D with moderate astigmatism) and age are within the range for laser refractive surgery, but I would not recommend LASIK now: she has symptomatic dry eye, and LASIK cuts the corneal nerves and often makes dry eye worse. Her ocular surface should first be treated and stabilised. She can then be referred for a full assessment - refraction stable for at least a year, corneal topography/ tomography to exclude keratoconus, pachymetry, pupil size and tear tests - and, if suitable, surface ablation (PRK) or SMILE, which cause less dry eye than LASIK, may be preferred.', null, '[{"point": "Not now: active dry eye is a relative contraindication - LASIK cuts corneal nerves and worsens dry eye; treat and stabilise the ocular surface first (1)", "marks": 1}, {"point": "Then full refractive surgery work-up (stable refraction 1-2 years, topography/ tomography, pachymetry, pupil size, tear tests); age and power suitable; surface ablation (PRK) or SMILE may be preferred; refer to refractive surgeon with realistic counselling (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 8, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

9. Write a short note on Lasers in Ophthalmology. (5 marks)', 'LASER stands for Light Amplification by Stimulated Emission of Radiation; laser light is monochromatic, coherent and collimated, so it can be focused precisely on eye tissues. Its effects depend on wavelength and pulse:
1. Photocoagulation (heat): argon, frequency-doubled Nd:YAG (532 nm) and diode lasers - panretinal photocoagulation for proliferative diabetic retinopathy, focal/ grid laser for macular oedema, sealing retinal tears, and laser trabeculoplasty (argon or selective - SLT) for open-angle glaucoma.
2. Photodisruption (plasma formation): Nd:YAG 1064 nm - posterior capsulotomy for posterior capsule opacification and peripheral iridotomy for angle closure; femtosecond lasers - LASIK flaps, SMILE, laser-assisted cataract surgery and keratoplasty incisions.
3. Photoablation: excimer laser (193 nm, argon fluoride) - removes corneal tissue precisely in PRK, LASIK and phototherapeutic keratectomy.
4. Others: diode cyclophotocoagulation for refractory glaucoma, photodynamic therapy with verteporfin for some choroidal neovascularisation, and micropulse lasers.
Precautions: laser safety (protective eyewear, warning signs), and complications such as IOP spikes, inflammation, accidental foveal burns and visual field loss after PRP.', null, '[{"point": "LASER = light amplification by stimulated emission of radiation - monochromatic, coherent, collimated; tissue effects: photocoagulation, photodisruption, photoablation, photodynamic (1)", "marks": 1}, {"point": "Photocoagulation: argon/ frequency-doubled Nd:YAG 532 nm, diode - panretinal photocoagulation (PDR), focal/ grid macular laser, retinal tears, laser trabeculoplasty (ALT/ SLT) (1)", "marks": 1}, {"point": "Photodisruption: Nd:YAG 1064 nm - posterior capsulotomy, peripheral iridotomy; femtosecond laser - LASIK flaps, SMILE, laser-assisted cataract surgery (1)", "marks": 1}, {"point": "Photoablation: excimer 193 nm - PRK, LASIK, PTK (1)", "marks": 1}, {"point": "Others: diode cyclophotocoagulation, photodynamic therapy (verteporfin), micropulse; safety - eye protection, classes, complications (IOP spike, inflammation) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 9, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Miss Eden, 32 years old accountant working in a private firm presents to Ophthalmology Department, JDW National Referral Hospital with complaint of dryness, grittiness and burning sensation of both eyes for past 6 months. Her best corrected visual acuity was 6/6 in both the eyes with -3.00/-0.50 x 90 in the right eye and -3.00/-1.50 x 90 in the left eye. On slit lamp examination, mild conjunctival keratinization and redness was noted. The marginal tear meniscus height was 0.5mm.
Based on the above information, answer the following questions:

10. List down all the slit lamp illumination techniques. (5 marks)', '1. Diffuse illumination (with a diffuser, wide beam, low magnification) - general view of lids, conjunctiva, cornea and iris.
2. Direct focal illumination - optic section (very thin beam), parallelepiped (1-2 mm beam) and conical beam (small circular beam, for cells and flare in the anterior chamber).
3. Specular reflection - for the corneal endothelium and tear film.
4. Retro-illumination - direct and indirect, using light reflected from the iris or fundus (red reflex) to show corneal oedema, vessels, iris transillumination defects and lens opacities.
5. Indirect (proximal) illumination - viewing tissue next to the lit area.
6. Sclerotic scatter - light at the limbus spreads through the cornea to show subtle corneal opacities and oedema.
7. Tangential (oblique) illumination - for surface elevations of the iris and lens.
Filters are also used: cobalt blue (with fluorescein), red-free (green) for vessels and nerve fibres, and transillumination of the iris.', null, '[{"point": "Diffuse illumination (0.5)", "marks": 0.5}, {"point": "Direct focal illumination - optic section, parallelepiped, conical beam (1)", "marks": 1}, {"point": "Specular reflection (0.5)", "marks": 0.5}, {"point": "Retro-illumination - direct and indirect (from iris or fundus) (1)", "marks": 1}, {"point": "Indirect (proximal) illumination (0.5)", "marks": 0.5}, {"point": "Sclerotic scatter (0.5)", "marks": 0.5}, {"point": "Tangential (oblique) illumination; filters - cobalt blue, red-free (green), diffuser; transillumination (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Optometry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-optom2018-case2', 10, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A relative afferent pupillary defect (Marcus Gunn pupil) is best detected by', null, 'Swinging a light between the eyes: when the light moves to the eye with optic nerve or extensive retinal disease both pupils dilate, because its afferent input is weaker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Applanation tonometry', false, 1), ('B', 'The swinging flashlight test', true, 2), ('C', 'Cover-uncover test', false, 3), ('D', 'The near reflex test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By Kestenbaum''s rule, the starting reading add for a low vision patient with distance visual acuity of 6/60 is about', null, 'Kestenbaum''s rule: the add (in dioptres) is the reciprocal of the Snellen fraction - 60/6 = +10.00 D (to read about 1M print); it is then adjusted for the print size needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '+10.00 D', true, 1), ('B', '+20.00 D', false, 2), ('C', '+2.50 D', false, 3), ('D', '+6.00 D', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After instilling fluorescein and viewing with the cobalt blue filter, an area of corneal epithelial loss appears', null, 'Fluorescein fills epithelial defects and fluoresces bright green under cobalt blue light; intact epithelium does not take up the dye.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Black', false, 1), ('B', 'Dark blue', false, 2), ('C', 'Red', false, 3), ('D', 'Bright green', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Retinoscopy at a working distance of 67 cm is neutralised with a +3.00 DS lens. The patient''s refractive error is', null, 'Subtract the working-distance lens (1/0.67 m = 1.50 D): +3.00 - 1.50 = +1.50 DS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '+4.50 DS', false, 1), ('B', '-1.50 DS', false, 2), ('C', '+1.50 DS', true, 3), ('D', '+3.00 DS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Distance visual acuity is tested at 6 metres mainly because at this distance', null, 'Rays from 6 m reach the eye nearly parallel (vergence about 0.17 D), so little or no accommodation is used and the true distance refractive status is measured.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The letters look largest', false, 1), ('B', 'Rays from the chart are practically parallel, so accommodation is relaxed', true, 2), ('C', 'The pupil dilates fully', false, 3), ('D', 'Colour vision is at its best', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the SRK formula (P = A - 2.5L - 0.9K), if the measured axial length is 1 mm longer than the true value, the calculated IOL power will be about', null, 'Each 1 mm of axial length changes the IOL power by about 2.5 D; an over-long reading gives a lens about 2.5 D too weak, leaving the patient hyperopic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.9 D too low', false, 1), ('B', '2.5 D too low', true, 2), ('C', '2.5 D too high', false, 3), ('D', 'Unchanged', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Keith-Wagener-Barker classification, hypertensive retinopathy with swelling of the optic disc (papilloedema) is grade', null, 'KWB grade 4 = grade 3 changes (haemorrhages, cotton wool spots, exudates) plus papilloedema (malignant hypertension).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', true, 1), ('B', '3', false, 2), ('C', '2', false, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sensitivity of a vision screening test is the proportion of', null, 'Sensitivity = true positives / all with the disease; specificity = true negatives / all without the disease; positive predictive value = true positives / all positive tests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Positive tests that are true cases', false, 1), ('B', 'People without the disease who test negative', false, 2), ('C', 'People with the disease who test positive', true, 3), ('D', 'All people tested who have the disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a spectacle frame has pantoscopic tilt, the optical centre of the lens should be lowered by about', null, 'The optical axis should pass through the eye''s centre of rotation: lower the optical centre about 1 mm below the pupil for every 2 degrees of pantoscopic tilt.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 mm for every 1 degree of tilt', false, 1), ('B', '1 mm for every 2 degrees of tilt', true, 2), ('C', '4 mm whatever the tilt', false, 3), ('D', '0.5 mm for every 2 degrees of tilt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glare that causes annoyance or discomfort without measurably reducing visual performance is called', null, 'Discomfort glare is unpleasant but does not reduce acuity or contrast; disability glare (from scattered, veiling light) reduces retinal image contrast and visual performance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'optometry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Optometry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'optometry'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Discomfort glare', true, 1), ('B', 'Disability glare', false, 2), ('C', 'Specular reflection', false, 3), ('D', 'Veiling glare', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
commit;

-- ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'veterinary-science', 'Veterinary Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'veterinary-science') is null then raise exception 'unknown specialisation veterinary-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most likely intermediate host for Dipylidium caninum in dogs and cats?', null, 'Dog and cat fleas (Ctenocephalides) swallow the eggs; the animal is infected by swallowing an infected flea while grooming (the chewing louse Trichodectes is a less common host).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fleas', true, 1), ('B', 'Lice', false, 2), ('C', 'Flies', false, 3), ('D', 'Rodents', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diseases of sheep is caused by Corynebacterium pseudotuberculosis?', null, 'Corynebacterium pseudotuberculosis causes caseous lymphadenitis - abscesses with cheesy pus in the lymph nodes of sheep and goats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tuberculosis', false, 1), ('B', 'Caseous lymphadenitis', true, 2), ('C', 'Ulcerative dermatosis', false, 3), ('D', 'Bluetongue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is normally present in samples of plasma but not in serum from a healthy domestic animal?', null, 'Fibrinogen is used up when blood clots, so it is present in plasma (anticoagulated blood) but not in serum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Creatinine', false, 1), ('B', 'Fibrinogen', true, 2), ('C', 'Sodium', false, 3), ('D', 'Albumin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following inflammatory cells is most predominant in purulent inflammation?', null, 'Pus is made mainly of living and dead neutrophils; purulent (suppurative) inflammation is neutrophil-rich.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eosinophil', false, 1), ('B', 'Lymphocyte', false, 2), ('C', 'Neutrophil', true, 3), ('D', 'Monocyte', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At which of the following times are heifers most likely to ovulate?', null, 'The cow is the exception among domestic animals: she ovulates after standing heat ends, about 10-12 hours after the end of oestrus (in metoestrus).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'During the middle of estrus', false, 1), ('B', 'Approximately 12 hours after the end of estrus', true, 2), ('C', 'During the middle of metestrus', false, 3), ('D', 'At the beginning of estrus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following animal diseases is notifiable in Bhutan?', null, 'FMD is endemic in Bhutan and is a notifiable disease; the other three are exotic diseases not on the animal disease list.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eastern equine encephalitis', false, 1), ('B', 'Foot and Mouth disease', true, 2), ('C', 'Crimean-Congo hemorrhagic fever', false, 3), ('D', 'Marburg hemorrhagic fever', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most appropriate preservative for Avian Influenza samples for reverse transcriptase polymerase chain reaction diagnosis?', null, 'RT-PCR needs intact viral RNA: swabs go in viral transport medium with antibiotics, kept cold; formalin damages the RNA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10% Formaldehyde', false, 1), ('B', '20% Citrate-phosphate-dextrose', false, 2), ('C', '50% saline buffer', false, 3), ('D', 'Viral transport medium containing antibiotics', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What would be the most appropriate treatment for organophosphorus toxicity in a calf?', null, 'Atropine sulphate blocks the muscarinic effects of the excess acetylcholine caused by organophosphate inhibition of cholinesterase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin D', false, 1), ('B', 'Atropine sulfate', true, 2), ('C', 'Aluminum sulfate', false, 3), ('D', 'Copper sulfate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following bird flu strains emerged in China in 2013, killing over 40 people?', null, 'Influenza A(H7N9) first infected people in China in early 2013; by October 2013 WHO had reported about 45 deaths.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H7N9', true, 1), ('B', 'H5N9', false, 2), ('C', 'H7N1', false, 3), ('D', 'H5N1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Variant Creutzfeldt-Jakob disease in humans has been associated with which of the following diseases in animals?', null, 'Variant CJD is the human prion disease linked to eating products from cattle with bovine spongiform encephalopathy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eastern equine encephalomyelitis', false, 1), ('B', 'Rabies encephalitis', false, 2), ('C', 'West Nile viral encephalitis', false, 3), ('D', 'Bovine spongiform encephalopathy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mature dog has loss of innervation to the right limb after being hit by a car. Which of the following changes is most likely to occur in the muscle mass of this limb?', null, 'Loss of nerve supply causes denervation atrophy - shrinking of muscle fibres that had grown normally (hypoplasia/ aplasia are developmental).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypoplasia', false, 1), ('B', 'Aplasia', false, 2), ('C', 'Atrophy', true, 3), ('D', 'Dysplasia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A cat develops a large palpable mass at the site of a subcutaneous vaccine injection administered one year ago. Which of the following is the most likely diagnosis?', null, 'Feline injection-site sarcoma, most often a fibrosarcoma, can develop months to years after a subcutaneous vaccine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lymphoma', false, 1), ('B', 'Melanoma', false, 2), ('C', 'Hemangiopericytoma', false, 3), ('D', 'Fibrosarcoma', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'About a fourth of a herd of 500 cattle have an ocular discharge and are bellowing as if they are in pain. Physical examination of one of the affected animals shows inflammation of the conjunctivae and an opaque ocular discharge. Blepharospasm occurs during examination. Bacterial culture indicates a short, gram-negative organism. Which is the most likely causal organism?', null, 'Infectious bovine keratoconjunctivitis (pinkeye) is caused by Moraxella bovis, a short Gram-negative rod; signs are tearing, blepharospasm and corneal opacity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Escherichia coli', false, 1), ('B', 'Klebsiella pneumoniae', false, 2), ('C', 'Moraxella bovis', true, 3), ('D', 'Pasteurella multocida', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following terms most appropriately describes the effects of saprophytic bacteria on necrotic tissue?', null, 'Gangrene is necrotic tissue invaded by saprophytic (putrefactive) bacteria - wet gangrene.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gangrene', true, 1), ('B', 'Fibrosis', false, 2), ('C', 'Infarcts', false, 3), ('D', 'Abscesses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the causative agent of strangles in horses?', null, 'Strangles is caused by Streptococcus equi subsp. equi; Burkholderia mallei causes glanders.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Burkholderia mallei', false, 1), ('B', 'Streptococcus equi', true, 2), ('C', 'Pasteurella caballi', false, 3), ('D', 'Fusobacterium necrophorum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an adsorbent commonly given orally as an antidote in the treatment of a wide variety of poisonings in animals?', null, 'Activated charcoal adsorbs many poisons in the gut and stops their absorption; it is the standard non-specific oral antidote.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zinc oxide', false, 1), ('B', 'Copper sulfate', false, 2), ('C', 'Activated charcoal', true, 3), ('D', 'Poloxalene', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hematemesis refers to:', null, 'Haematemesis is vomiting of blood; black tarry faeces is melaena.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Black "tarry" faeces', false, 1), ('B', 'Pale mucous membranes', false, 2), ('C', 'Muscle wasting', false, 3), ('D', 'Vomiting of blood', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drug such as vincristine sulfate is commonly used in dogs to treat:', null, 'Vincristine is an antineoplastic (vinca alkaloid) drug; in dogs it is mainly used for tumours such as transmissible venereal tumour and lymphoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tumours', true, 1), ('B', 'Seizures', false, 2), ('C', 'Skin disease', false, 3), ('D', 'Lameness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following features characterizes the kidneys of an adult cow?', null, 'The left kidney of the cow is pushed by the rumen to the right of the midline and lies more caudally (lumbar 2-5) than the right (last rib to L2-3); it is the one usually felt per rectum, and bovine kidneys are lobulated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The left kidney is attached to the liver', false, 1), ('B', 'They have smooth surfaces', false, 2), ('C', 'The left kidney is more caudally located than the right kidney', true, 3), ('D', 'The right kidney can be palpated rectally', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Orientia tsutsugamushi is a Gram-negative intracellular parasite of family Rickettsiaceae that causes:', null, 'Orientia tsutsugamushi causes scrub typhus, spread by larval trombiculid mites (chiggers); heartwater is Ehrlichia ruminantium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marburg hemorrhagic fever', false, 1), ('B', 'Sinus bradycardia', false, 2), ('C', 'Heart water', false, 3), ('D', 'Scrub typhus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.

a) What is your tentative diagnosis at this stage? (1 mark)', 'a) Anthrax, caused by Bacillus anthracis. The peracute course (sudden death with no earlier signs), rapid bloating, and dark tarry blood that does not clot oozing from the nose, mouth, anus and vulva are typical; rigor mortis is often absent.', null, '[{"point": "Anthrax (Bacillus anthracis): sudden death, rapid bloating, dark unclotted blood from natural orifices, no rigor mortis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.

b) Would you recommend post-mortem examination and why? (1.5 marks)', 'b) No. A carcass suspected of anthrax must not be opened. When the carcass is opened and the bacilli meet air they form spores that can survive in the soil for decades and start new outbreaks, and the person doing the post-mortem may get anthrax. Instead, collect blood aseptically from a peripheral vein (ear tip or tail) on a swab and make thin smears; staining with polychrome methylene blue shows square-ended bacilli with a pink capsule (M''Fadyean reaction). Culture or PCR at the laboratory confirms the diagnosis.', null, '[{"point": "No - do not open the carcass: air makes the bacilli form spores that survive in soil for decades, and there is a high risk of human infection; instead take a peripheral blood smear/ swab (ear tip or tail vein) aseptically for polychrome methylene blue (M''Fadyean) staining, culture or PCR", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.

c) What is your recommendation on disposal of carcass? (1 mark)', 'c) Do not open, skin or move the carcass, and do not let anyone sell or eat the meat or use the hide. Plug the natural openings with cotton wool soaked in disinfectant and cover the carcass. Burn it on the spot or bury it at least 2 m deep, covered with quicklime, away from water sources. Disinfect the place where the animal died, the soil surface, bedding, dung and equipment (10% formalin or 5% sodium hydroxide) and fence off the area.', null, '[{"point": "Do not open, skin, sell or eat; plug the orifices with cotton soaked in disinfectant; burn on the spot or bury at least 2 m deep with quicklime, away from water; disinfect the site, soil, bedding and equipment (10% formalin, 5% caustic soda); restrict access", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s1', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.

d) What would be your recommendation to protect the exposed animals in the herd? (1.5 marks)', 'd) Separate the herd from the site, take the temperature of every animal daily and treat any feverish animal at once with penicillin or oxytetracycline. Vaccinate all in-contact animals with the live spore (Sterne strain) vaccine; because antibiotics kill the vaccine strain, vaccinate about a week after antibiotic treatment ends. Quarantine the farm - no movement or sale of animals, milk or meat - until about 20 days after the last case, and notify the livestock authorities, as anthrax is a notifiable zoonosis.', null, '[{"point": "Isolate and watch the herd (daily temperature); treat febrile animals with penicillin or oxytetracycline; vaccinate all in-contact animals with live spore (Sterne) vaccine, not within about a week of antibiotics; quarantine the farm (about 20 days after the last case), no movement, sale of milk or meat; notify the authorities", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s1', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'You receive a call from a farmer who owns a herd of 15 dairy cows and 10 male and female calves. On arrival, you find one of the adult cows had died. On closer examination, you find the carcass is bloated and there is oozing of blood from the natural orifices. You ask the history of the onset of the disease and the farmer tells you that the cow died suddenly. You examine the remaining herd for clues and you do not find any clinical symptoms.

e) What would be your recommendation to protect animals in the neighbouring herd? (1 mark)', 'e) Carry out ring vaccination of cattle and other livestock in the neighbouring herds and villages, followed by yearly vaccination in the area. Control animal movement, ask farmers to report any sudden death at once, keep animals off the contaminated area, and teach the community never to open, skin or eat animals that die suddenly and to seek medical help if they were exposed.', null, '[{"point": "Ring vaccination of animals in the surrounding villages and then yearly vaccination in the area; movement control, report sudden deaths, do not graze the contaminated area, farmer awareness (do not open or eat dead animals; zoonosis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s1', 5, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.

a) What is your tentative diagnosis at this stage? (1 mark)', 'a) Canine parvovirus enteritis (canine parvovirus type 2). A young, unvaccinated puppy with loss of appetite, vomiting and foul-smelling bloody diarrhoea, weakness and dehydration fits parvovirus, which destroys the dividing cells of the intestinal crypts and bone marrow.', null, '[{"point": "Canine parvovirus (CPV-2) haemorrhagic gastroenteritis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.

b) What sample would you refer to laboratory to confirm your diagnosis? (1 mark)', 'b) A fresh faecal sample (or rectal swab) for detection of parvovirus antigen by a rapid immunochromatographic or ELISA test, or PCR at the laboratory. A blood sample in EDTA for a complete blood count is useful: a low white cell count (leucopenia) supports the diagnosis.', null, '[{"point": "Fresh faeces or a rectal swab for CPV antigen test (rapid immunochromatographic/ ELISA) or PCR; blood (EDTA) for a blood count - leucopenia supports the diagnosis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.

c) Describe your treatment regime for this sick pup. (1.5 marks)', 'c) Treatment is supportive, as there is no specific antiviral drug: correct dehydration with intravenous fluids (Ringer''s lactate with added potassium and dextrose); stop vomiting with an antiemetic (maropitant 1 mg/kg SC once daily, or metoclopramide or ondansetron); give broad-spectrum injectable antibiotics against bacteria crossing the damaged gut (ampicillin or amoxicillin-clavulanate, with metronidazole if needed); give small, easily digested meals as soon as vomiting stops; keep the pup warm and monitor blood glucose, electrolytes and hydration; plasma may be given in severe cases.', null, '[{"point": "Supportive: IV fluids (Ringer''s lactate with potassium and dextrose), antiemetic (maropitant/ metoclopramide/ ondansetron), broad-spectrum IV antibiotics (e.g. ampicillin or amoxicillin-clavulanate +/- metronidazole), early small feeds once vomiting stops, warmth, monitoring of glucose, electrolytes and hydration", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.

d) How would you advise the owner on caring for the sick pup as well as the other two healthy pups? (1.5 marks)', 'd) Keep the sick pup isolated in a warm place with its own bowls, bedding and handler, and finish the full course of treatment. The virus survives for months in the environment and resists many disinfectants, so clean floors, bowls and bedding with diluted household bleach (sodium hypochlorite) and wash hands and change clothes after handling the sick pup. Keep the two healthy pups apart, feed them well, watch their appetite, vomiting, stool and temperature, and bring them at once if any sign appears; vaccinate them when the veterinarian advises.', null, '[{"point": "Isolate the sick pup with its own bowls and bedding; disinfect with sodium hypochlorite (bleach) - the virus survives months; wash hands and change clothes; keep the healthy pups apart, watch appetite, vomiting, diarrhoea and temperature and bring them early; complete the sick pup''s treatment", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s2', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A two months old Apso puppy is presented to you with a history of inappetence, vomiting and diarrhoea. On physical examination, you notice that the pup has a blood-stained perineum and foul smell. The pup appears very weak and dehydrated. The owner also has two other pups that have shown no sign of illness yet.

e) How would you prevent such incidences in young puppies? (1 mark)', 'e) Vaccinate the mother before breeding so that the pups get antibodies through colostrum; vaccinate puppies with a modified live parvovirus vaccine (usually combined DHPP) at 6-8 weeks, then every 3-4 weeks until about 16 weeks of age, with a booster at one year; keep puppies away from unvaccinated dogs, dog faeces and public places until fully vaccinated; keep kennels clean; and deworm and feed pups well.', null, '[{"point": "Vaccinate the bitch before breeding; puppy vaccination (CPV in DHPP) from 6-8 weeks every 3-4 weeks until 16 weeks, booster at 1 year; keep pups away from unvaccinated dogs and public places until vaccinated; hygiene; deworming and good nutrition", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s2', 5, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of retention of placenta in a first lactation cow has been presented to you. On inquiring the history of the animal, you are informed that the cow has delivered two days before. You notice the placenta is rotten and smells awful.

a) What is your first line of action in an attempt to cure the animal? (2 marks)', 'a) First examine the cow: temperature, pulse, appetite, rumen movement and signs of toxaemia, and the vaginal discharge. Tie the tail and wash the perineum. Forceful manual removal is not recommended because it tears the caruncles, pushes infection deeper and lowers fertility; remove the membranes only if they are already loose and come away with gentle traction, otherwise cut off the hanging part. Because the membranes are rotten and putrid, start systemic antibiotics (for example oxytetracycline 10 mg/kg IV or IM daily, penicillin-streptomycin, or ceftiofur) for 3-5 days, give an anti-inflammatory such as flunixin meglumine or meloxicam, fluids and calcium if the cow is weak or hypocalcaemic, and oxytocin or PGF2alpha to help the uterus contract. Follow up daily until the membranes are expelled and observe withdrawal periods for milk.', null, '[{"point": "Examine the cow (temperature, toxaemia, appetite); hygiene (tie tail, wash perineum); no forceful manual removal - only gentle traction if loose, cut hanging parts; systemic antibiotic (oxytetracycline, penicillin-streptomycin or ceftiofur) because the membranes are putrid; NSAID (flunixin/ meloxicam), fluids, calcium if needed; oxytocin/ PGF2alpha to help uterine contraction; monitor", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) The traditional Bhutanese method could not be confirmed from a Bhutan source: an expert should check or add the practices used in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of retention of placenta in a first lactation cow has been presented to you. On inquiring the history of the animal, you are informed that the cow has delivered two days before. You notice the placenta is rotten and smells awful.

b) What would be the consequence of not treating this animal? (1.5 marks)', 'b) Without treatment the putrefying membranes cause acute puerperal metritis with toxaemia and septicaemia, which can kill the cow. Cows that survive have delayed uterine involution, chronic endometritis or pyometra, repeat breeding and longer calving intervals or infertility, together with low milk yield and loss of body condition, so the farmer suffers economic loss.', null, '[{"point": "Acute (puerperal) metritis, toxaemia/ septicaemia and possible death; delayed uterine involution, chronic endometritis/ pyometra, repeat breeding/ infertility, low milk yield, weight loss, economic loss", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) The traditional Bhutanese method could not be confirmed from a Bhutan source: an expert should check or add the practices used in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of retention of placenta in a first lactation cow has been presented to you. On inquiring the history of the animal, you are informed that the cow has delivered two days before. You notice the placenta is rotten and smells awful.

c) How would you prevent retention of placenta in dairy cattle? (1.5 marks)', 'c) Feed a balanced diet in the dry and transition period with enough selenium, vitamin E and vitamin A, and correct calcium and phosphorus balance to prevent milk fever; keep the cow at the right body condition; provide a clean, dry calving area and correct, hygienic assistance at calving; reduce stress and allow exercise; control brucellosis and other causes of abortion; and keep calving records.', null, '[{"point": "Balanced transition diet with selenium, vitamin E and vitamin A; prevent milk fever (calcium balance); correct body condition; clean, dry calving area, correct help at calving, avoid stress; control brucellosis and other abortion diseases; exercise; records", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) The traditional Bhutanese method could not be confirmed from a Bhutan source: an expert should check or add the practices used in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s3', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of retention of placenta in a first lactation cow has been presented to you. On inquiring the history of the animal, you are informed that the cow has delivered two days before. You notice the placenta is rotten and smells awful.

d) Mention at least one traditional method of removing retained placenta practised by Bhutanese farmers. (1 mark)', 'd) Bhutanese farmers have used traditional methods such as tying a small weight (a stone or an old shoe) to the hanging membranes so that they pull away slowly, and feeding local herbal or plant preparations to help expulsion. (Any reasonable traditional practice should be accepted.)', null, '[{"point": "Practices reported by farmers include tying a small weight (e.g. a stone or old shoe) to the hanging membranes and feeding local herbal/ plant preparations; accept any reasonable practice described (FLAGGED: no Bhutan source found)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["d) The traditional Bhutanese method could not be confirmed from a Bhutan source: an expert should check or add the practices used in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s3', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A caretaker presents you with a sick dog which has drooling saliva, a tucked tail and shows abnormal behaviour. A rapid test conducted using an immunochromatographic test card on saliva gives a positive result for rabies.

a) How will you deal with the sick animal? (2 marks)', 'a) The dog must be treated as rabid; there is no treatment. Handle it only with thick gloves, protective clothing and a catching pole, avoiding bites and contact with saliva. Confine it securely in an isolation cage with food and water, where no person or animal can reach it, and keep it under observation until it dies (or euthanase it humanely, as the rapid test is positive). After death, send the head or brain to the laboratory for confirmation, then burn or deeply bury the carcass and disinfect the cage. Report the case to the livestock authority and trace other dogs and livestock the dog may have bitten, so that they can be vaccinated and confined or observed.', null, '[{"point": "Treat as rabid: no treatment; handle only with gloves and protective clothing, avoid bites and saliva; confine securely in an isolation cage (or humane euthanasia); keep until death, then send the head/ brain for confirmation; burn or deep-bury the carcass; disinfect; notify the livestock authority; trace and deal with in-contact animals (vaccinate/ quarantine/ observe)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should check the schedule against Bhutan''s current national rabies prevention and control guideline."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A caretaker presents you with a sick dog which has drooling saliva, a tucked tail and shows abnormal behaviour. A rapid test conducted using an immunochromatographic test card on saliva gives a positive result for rabies.

b) What will you advise the caretaker of the sick animal? (2 marks)', 'b) Advise the caretaker that rabies kills people once signs appear but is preventable. If he or anyone else has been bitten or scratched, or saliva has touched a wound or the eyes or mouth, they must wash the area at once with soap and running water for 15 minutes, apply an antiseptic and go to the nearest hospital the same day for post-exposure vaccination (with immunoglobulin for severe exposures). He should not handle the dog any more, should list all people and animals that had contact with it, keep other pets confined and vaccinated, and report any animal that later shows signs. People who handle dogs often should receive pre-exposure vaccination.', null, '[{"point": "Any bite, scratch or saliva on wounds or mucosa: wash with soap and running water for 15 minutes, antiseptic, go to the hospital at once for post-exposure prophylaxis (vaccine +/- immunoglobulin); do not handle the dog; list other people and animals exposed; other pets to be vaccinated/ observed; do not eat products of in-contact animals that fall ill; pre-exposure vaccination for caretakers", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should check the schedule against Bhutan''s current national rabies prevention and control guideline."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A caretaker presents you with a sick dog which has drooling saliva, a tucked tail and shows abnormal behaviour. A rapid test conducted using an immunochromatographic test card on saliva gives a positive result for rabies.

c) What is the vaccination schedule for rabies in dogs? (2 marks)', 'c) Dogs are vaccinated with an inactivated rabies vaccine (usually 1 ml SC or IM, as on the label): the first dose at about 3 months of age (pups vaccinated earlier in high-risk areas get a repeat dose at 3 months), a booster one year later, and then a booster every year (or every three years for vaccines licensed for that, as the national programme allows). Mass vaccination of owned and stray dogs every year is the basis of rabies control.', null, '[{"point": "Inactivated vaccine (1 ml SC/ IM): first dose at about 3 months of age (repeat at 3 months if given earlier), booster 1 year later, then yearly (or every 3 years as the label and national programme allow); vaccinate before 3 months in high-risk areas with a repeat dose", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["c) An expert should check the schedule against Bhutan''s current national rabies prevention and control guideline."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-s4', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Foot and mouth disease in Bhutan (transmission and outbreak control)
About 90% of the Bhutanese population own livestock, which is the primary source of livelihood. According to the most recent livestock census, Bhutan''s livestock population is composed of cattle (342,927 heads), sheep (12,202 heads), swine (19,191 heads) and goats (48,019 heads). FMD is endemic in Bhutan and known to cause economic losses in terms of decreased milk production, loss in draught power and calf and piglet mortalities. Records indicate that from 1997 to 2007, an average of 13-14 outbreaks occurred every year.

1. What are the common modes of transmission of FMD viruses relevant for Bhutan? (10 marks)', 'FMD virus is shed in large amounts in vesicle fluid, saliva, breath, milk, urine and dung, starting a day or more before clinical signs appear, so it spreads easily. The common modes of transmission relevant for Bhutan are:
1. Direct contact between infected and susceptible animals - the main route. In Bhutan cattle, yaks, pigs, sheep and goats of different households graze together on community pastures and forests, share water points, are paired for draught work and are brought together at markets and festivals.
2. Movement of animals: uncontrolled and illegal movement of cattle across the long, porous southern border with India, where FMD is also endemic; seasonal migration (transhumance) of cattle and yaks between summer and winter pastures, which mixes herds from different areas; purchase of new animals without quarantine; and mixing with stray cattle.
3. Indirect spread by fomites: people (herders, traders, animal health staff) on their clothes, hands and boots; vehicles transporting animals, fodder or milk; contaminated feed, fodder, bedding, equipment and milk cans; and contaminated pasture and water.
4. Animal products: meat, offal, bones, milk and milk products and hides from infected animals, and feeding of kitchen waste (swill) containing infected meat to pigs.
5. Airborne spread over short distances, especially from pigs, which excrete very large amounts of aerosol virus, and in cold, humid conditions.
6. Carrier animals: recovered cattle and yaks can carry the virus in the pharynx for months and may start new outbreaks.
These are made worse by low or uneven vaccination coverage, weak biosecurity on small farms and possible contact with wild cloven-hoofed animals.', null, '[{"point": "Direct contact between infected and susceptible animals (shared grazing, water points, community pastures, markets, draught pairs); virus in vesicle fluid, saliva, milk, dung, breath before signs appear", "marks": 2.5}, {"point": "Movement of animals: illegal/ uncontrolled cross-border movement and trade from India, migratory (transhumant) herds, yaks and cattle moving between summer and winter pastures, purchase of animals, mixing with stray cattle", "marks": 2.5}, {"point": "Indirect: fomites - people, vehicles, feed, fodder, bedding, equipment, footwear; milk collection and dairy; contaminated pasture and water", "marks": 2}, {"point": "Animal products: meat, offal, milk and products from infected animals, swill feeding of pigs, hides; airborne spread over short distances; carrier animals (cattle, yaks) and pigs as amplifiers", "marks": 2}, {"point": "Factors in Bhutan: endemic status, low or uneven vaccine coverage, porous southern border, poor biosecurity, wildlife-livestock contact", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-case1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Foot and mouth disease in Bhutan (transmission and outbreak control)
About 90% of the Bhutanese population own livestock, which is the primary source of livelihood. According to the most recent livestock census, Bhutan''s livestock population is composed of cattle (342,927 heads), sheep (12,202 heads), swine (19,191 heads) and goats (48,019 heads). FMD is endemic in Bhutan and known to cause economic losses in terms of decreased milk production, loss in draught power and calf and piglet mortalities. Records indicate that from 1997 to 2007, an average of 13-14 outbreaks occurred every year.

2. What control measures would you institute in a farm that had an outbreak of FMD? (10 marks)', '1. Report and confirm: report the outbreak at once to the Dzongkhag livestock office and the National Centre for Animal Health, and send suitable samples (vesicle epithelium and fluid) to confirm FMD and identify the serotype.
2. Quarantine and movement control: declare the farm (and the surrounding area as an infected zone) under quarantine; stop all movement of animals, animal products (milk, meat, hides), fodder, people and vehicles in and out; set up check posts; isolate sick animals from healthy ones within the farm; stop sale of animals and milk from the farm.
3. Biosecurity and disinfection: put footbaths and wheel dips at the entrance; staff use protective clothing and boots kept on the farm; clean and disinfect sheds, equipment, vehicles and milk cans with effective disinfectants (2% sodium hydroxide, 4% sodium carbonate, 0.2% citric acid or other acid disinfectants); dispose of dead animals, dung, bedding and leftover feed safely by burial or burning; control dogs, birds and visitors.
4. Vaccination: carry out emergency ring vaccination of all susceptible animals around the farm, starting from the outside and working inwards, and vaccinate healthy animals on the farm; step up surveillance of neighbouring herds and trace animals that recently moved in or out.
5. Treatment of sick animals (supportive, as there is no specific drug): soft, palatable feed and clean water; wash mouth and foot lesions with mild antiseptics (1-2% potassium permanganate or alum solution, boric acid and glycerine on mouth ulcers); fly repellents on foot lesions; antibiotics against secondary bacterial infection; anti-inflammatory drugs; special care of calves and piglets, which may die of myocarditis - feed them milk from healthy cows or milk replacer.
6. Ending the outbreak: lift quarantine only when no new case has occurred for the period set by the authorities after the last recovery, and after final cleaning and disinfection; keep records, inform farmers about the disease and plan regular vaccination of the herd.', null, '[{"point": "Report/ notify the Dzongkhag livestock office and NCAH; confirm diagnosis (samples of vesicle epithelium/ fluid to the laboratory)", "marks": 1.5}, {"point": "Quarantine of the farm and infected area: no movement of animals, products, people and vehicles; isolate sick animals; stop sale of milk and animals; check posts", "marks": 2}, {"point": "Biosecurity and disinfection: footbaths, disinfect premises, vehicles and equipment (2% caustic soda, 4% sodium carbonate, citric acid); safe disposal of carcasses (burial/ burning), dung, bedding and feed; restrict visitors; protective clothing", "marks": 2}, {"point": "Ring/ emergency vaccination of in-contact and surrounding animals (from outside in), vaccinate healthy animals on the farm; surveillance of nearby herds", "marks": 2}, {"point": "Treatment and care of sick animals: soft feed, clean water, wash lesions with mild antiseptics (potassium permanganate, boric acid glycerine), fly repellent, antibiotics for secondary infection, care of calves (milk replacer), NSAIDs", "marks": 1.5}, {"point": "Lift quarantine only after the last case has recovered plus a set period and final disinfection; awareness, records, follow-up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-case1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Dystocia in a Jersey heifer (causes, delivery options and fetotomy)
A farmer approached you regarding a case of delivery in a pregnant Jersey heifer. On examination, you find that the calf''s legs are out but the heifer is unable to deliver. The owner informs you that the cow had been in prolonged labour for over 18 hours. Given the situation above, please answer the following questions.

1. What are the causes of dystocia in a cow? (8 marks)', 'Dystocia (difficult birth) results from maternal causes, fetal causes or both.
Maternal causes:
- Small or narrow birth canal: heifers bred too young or underweight, small breed bred to a large breed, pelvic fractures or deformity, excess fat in the pelvis.
- Uterine inertia: primary inertia from hypocalcaemia (milk fever), old age, over-stretching of the uterus or fatigue; secondary inertia after prolonged, unproductive straining.
- Failure of the cervix to dilate fully, and uterine torsion.
- Obstruction of the soft birth canal: vaginal or vulval stenosis (more in heifers), cystocele, tumours.
Fetal causes:
- Fetopelvic disproportion - a calf too large for the dam''s pelvis (large sire or breed, male calf, prolonged gestation); this is the commonest cause in heifers.
- Faulty presentation, position or posture: posterior or breech presentation, dorso-pubic position, lateral head deviation, downward head (head between the legs), carpal or shoulder flexion, hip or hock flexion.
- Twins presented together; fetal monsters (schistosomus reflexus, hydrocephalus, conjoined twins); fetal ascites or anasarca; dead and emphysematous fetus; ankylosed joints.
In this Jersey heifer the legs are out but she has not delivered after more than 18 hours of labour, so the most likely causes are fetopelvic disproportion (an oversized calf in a first-calving heifer) or a posture fault such as lateral deviation of the head, with secondary uterine inertia from exhaustion; the calf is probably dead.', null, '[{"point": "Maternal: narrow or small pelvis (heifer bred too young/ small), pelvic deformity or fracture; uterine inertia (primary - hypocalcaemia, fatigue, old age; secondary - exhaustion after prolonged labour); incomplete cervical dilatation; uterine torsion; vaginal or vulval stenosis, tumours, obesity", "marks": 3.5}, {"point": "Fetal: fetal oversize (large sire/ breed, prolonged gestation, male calf) - fetopelvic disproportion; abnormal presentation, position or posture (e.g. carpal or hip flexion, head deviation, breech, posterior presentation); twins; fetal monsters (schistosomus reflexus, hydrocephalus, conjoined twins); fetal death and emphysema; ankylosis", "marks": 3.5}, {"point": "For this case: heifer with legs out but no progress after 18 hours - most likely fetopelvic disproportion (oversized calf) or a posture fault such as head deviation, with uterine exhaustion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-case2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Dystocia in a Jersey heifer (causes, delivery options and fetotomy)
A farmer approached you regarding a case of delivery in a pregnant Jersey heifer. On examination, you find that the calf''s legs are out but the heifer is unable to deliver. The owner informs you that the cow had been in prolonged labour for over 18 hours. Given the situation above, please answer the following questions.

2. List all possible non-surgical and surgical procedures to deal with the case. (4 marks)', 'Non-surgical (obstetrical) procedures: careful vaginal examination with plenty of lubricant to find the presentation, position and posture and whether the calf is alive; caudal epidural anaesthesia (2% lidocaine) to stop straining; mutation - repulsion of the calf back into the uterus, rotation, version and correction of the faulty posture (e.g. bringing the head into the birth canal); and forced (controlled) extraction with obstetric chains or ropes, a head snare and, if needed, a calf puller, pulling with the dam''s straining and alternately on each leg. An episiotomy may be needed if the vulva is too tight.
Surgical procedures: fetotomy (partial or total), when the calf is dead and cannot be delivered by traction; caesarean section through the left flank (or ventral midline), when the calf is alive and too big, the birth canal is too narrow, or fetotomy is not possible or would injure the heifer. Slaughter for salvage is the last option if the heifer is not worth treating.', null, '[{"point": "Non-surgical: obstetric examination with lubrication and epidural anaesthesia; mutation - repulsion, rotation, version, correction of posture (e.g. head); controlled traction with obstetric chains/ ropes and a calf puller; episiotomy if the vulva is tight (minor)", "marks": 2}, {"point": "Surgical: fetotomy (partial or total) if the calf is dead; caesarean section (left flank laparotomy) if the calf is alive and too large, or fetotomy is not possible; slaughter for salvage if the dam is not worth treating", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-case2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Dystocia in a Jersey heifer (causes, delivery options and fetotomy)
A farmer approached you regarding a case of delivery in a pregnant Jersey heifer. On examination, you find that the calf''s legs are out but the heifer is unable to deliver. The owner informs you that the cow had been in prolonged labour for over 18 hours. Given the situation above, please answer the following questions.

3. Describe indications and detailed procedures for fetotomy in a cow. (8 marks)', 'Fetotomy (embryotomy) is cutting the dead fetus into pieces inside the uterus so that it can be removed through the birth canal.
Indications: a dead fetus that cannot be delivered by mutation and traction, for example slight or moderate fetal oversize, a malposture that cannot be corrected (lateral head deviation, carpal, shoulder or hip flexion), a fetal monster (schistosomus reflexus, hydrocephalus, conjoined twins), or an emphysematous (putrefied) fetus; the dam should be in fair condition with a fully dilated cervix and enough room to work. It is not used when the calf is alive, the fetus is grossly oversized or the pelvis very narrow, the uterus is torn, or the cervix is not dilated - then a caesarean section is preferred. Done well, it avoids abdominal surgery and the heifer usually recovers fast.
Preparation: restrain the cow standing (or in sternal recumbency) in a clean place, give caudal epidural anaesthesia (5-7 ml of 2% lidocaine), tie the tail, wash and disinfect the perineum and use plenty of obstetric lubricant. Equipment: a Thygesen-type tube fetotome, fetotomy wire saw with handles, a wire introducer and threader, obstetric chains or ropes and handles, eye or Krey hooks, and a finger knife. The operator works with one hand guiding the wire and an assistant sawing with long, steady strokes.
Procedure (percutaneous method, keeping the skin over each cut to protect the birth canal): plan as few cuts as possible. In anterior presentation with head deviation or oversize, the head and neck are removed first, then one forelimb is removed through the shoulder (the wire is placed over the shoulder between the scapula and the chest wall), which reduces the width of the chest; if needed the thorax is cut transversely behind the shoulders and the abdomen is eviscerated, and the hindquarters are split through the pelvis. In posterior presentation (breech) the hind limbs are removed through the hip joint, or the pelvis is split. After each cut the part is extracted with chains or hooks while the operator''s hand covers sharp bone ends.
After fetotomy: check the uterus and birth canal for tears and for a twin; remove the membranes if they are loose; give oxytocin to help uterine involution, systemic antibiotics and an anti-inflammatory drug, fluids and calcium if needed; and watch the heifer for metritis, peritonitis and nerve injury in the next few days.', null, '[{"point": "Indications: dead fetus that cannot be delivered by mutation and traction - mild/ moderate fetopelvic disproportion, uncorrectable malposture (head deviation, carpal/ hip flexion), fetal monsters, emphysematous fetus, hydrocephalus; dam in good condition with a well-dilated cervix and enough space", "marks": 2}, {"point": "Not indicated: live calf, severe oversize or very narrow pelvis, uterine rupture, incomplete cervical dilatation, very poor condition (choose caesarean)", "marks": 1}, {"point": "Preparation: restraint, epidural anaesthesia, hygiene, plenty of lubrication; equipment - Thygesen tube fetotome, wire saw (embryotomy wire) with handles, wire introducer, threader, obstetric chains, hooks, knives; one assistant", "marks": 2}, {"point": "Procedure: percutaneous cuts through the tube fetotome - e.g. head/ neck removal, removal of a forelimb (shoulder), transverse cut through the thorax/ abdomen, splitting the pelvis in posterior presentation; protect the birth canal; each part extracted with traction; use as few cuts as possible", "marks": 2}, {"point": "After: check the uterus and birth canal for injuries and a twin; remove membranes if loose; oxytocin, antibiotics, NSAIDs, fluids/ calcium as needed; monitor for metritis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drug doses and disinfectant strengths are standard textbook values: an expert should check them against Bhutan''s formulary and guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Veterinary Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2013-case2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average length of the oestrous cycle in the cow is about', null, 'The bovine oestrous cycle averages 21 days (range 18-24); a cow not conceiving returns to heat about three weeks after service.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21 days', true, 1), ('B', '35 days', false, 2), ('C', '14 days', false, 3), ('D', '7 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a leguminous fodder crop?', null, 'Lucerne (alfalfa) is a perennial legume rich in protein that fixes nitrogen; oats, maize and Napier are grasses (cereals).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lucerne (Medicago sativa)', true, 1), ('B', 'Napier grass (Pennisetum purpureum)', false, 2), ('C', 'Oats (Avena sativa)', false, 3), ('D', 'Maize (Zea mays)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ketosis (acetonaemia) in dairy cows is most common', null, 'In early lactation milk yield rises faster than feed intake, so the cow is in negative energy balance and mobilises fat, producing ketone bodies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in calves before weaning', false, 1), ('B', 'in late pregnancy only', false, 2), ('C', 'in the dry period', false, 3), ('D', 'in the first weeks of lactation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In manual processing of an X-ray film, the step that removes the unexposed silver halide crystals and makes the image permanent is', null, 'The developer turns exposed silver halide into black metallic silver; the fixer (sodium or ammonium thiosulphate) dissolves the unexposed silver halide and hardens the emulsion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rinsing', false, 1), ('B', 'Drying', false, 2), ('C', 'Fixing', true, 3), ('D', 'Developing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease is a viral disease of cattle.

a) Name the causative virus and explain how the disease spreads. (2 marks)', 'a) Lumpy skin disease is caused by lumpy skin disease virus, a capripoxvirus of the family Poxviridae, closely related to sheep pox and goat pox viruses. It spreads mainly mechanically by blood-feeding insects - mosquitoes, stable flies (Stomoxys), biting midges and ticks - so outbreaks peak in warm, wet seasons. It can also spread by direct contact, contaminated feed and water, shared needles, infected semen, and above all by moving infected cattle to new areas.', null, '[{"point": "Lumpy skin disease virus, a capripoxvirus (family Poxviridae; related to sheep pox and goat pox); spread mainly by biting insects - mosquitoes, stable flies, biting midges and ticks; also by direct contact, contaminated feed/ water, needles, semen, and movement of infected cattle", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s5', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease is a viral disease of cattle.

b) Describe its main clinical signs. (2 marks)', 'b) After an incubation of 1-4 weeks there is fever, loss of appetite and a sharp drop in milk yield, then firm, round, raised nodules 2-5 cm across in the skin of the head, neck, body, udder and limbs, sometimes covering the whole body. The superficial lymph nodes enlarge; there is nasal and eye discharge and salivation, and oedema of the legs and brisket causing lameness. Nodules become necrotic and leave deep scars (''sit-fasts''); pregnant cows may abort and bulls become temporarily infertile. Mortality is usually low but loss of milk, draught power and hide value is high.', null, '[{"point": "Fever, firm round skin nodules (2-5 cm) over the body, enlarged superficial lymph nodes, nasal and eye discharge, salivation, oedema of the legs and brisket, sharp fall in milk yield, lameness, abortion, infertility; nodules become necrotic ''sit-fasts''; low mortality but high economic loss (hides, milk)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s5', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease is a viral disease of cattle.

c) How is it diagnosed and controlled? (2 marks)', 'c) Diagnosis: the typical skin nodules, confirmed by PCR on a skin nodule biopsy, scab or blood sample, with virus isolation, histopathology and serology as supporting tests. Control: vaccinate cattle (homologous live attenuated Neethling-strain LSD vaccine, or a sheep or goat pox vaccine where approved); isolate sick animals and stop cattle movement and markets in the affected area; control insect vectors with insecticides and removal of breeding sites; quarantine and disinfection; and report the disease to the authorities. Sick animals get supportive care - antibiotics against secondary infection, anti-inflammatory drugs, wound care and good feeding.', null, '[{"point": "Diagnosis: signs, PCR on skin nodule biopsy/ scab or blood, virus isolation, histopathology, serology; control: vaccination (homologous Neethling LSD vaccine or sheep/ goat pox vaccine), isolation and movement control, vector control (insecticides, clear breeding sites), quarantine, hygiene, supportive treatment (antibiotics for secondary infection, NSAIDs, wound care), notify", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s5', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Diarrhoea (calf scours) is a major cause of death in calves in the first weeks of life.

a) List the main infectious causes and the predisposing factors. (2 marks)', 'a) Infectious causes: enterotoxigenic Escherichia coli (K99/ F5) in calves under about a week old; rotavirus and coronavirus; Cryptosporidium parvum; Salmonella; Clostridium perfringens; and coccidia in older calves - often several agents together. Predisposing factors: failure of passive transfer (too little colostrum or given too late), dirty, wet, crowded and cold calf housing, a high load of infection in calving areas, poor nutrition of the dam, difficult calving, incorrect milk feeding (overfeeding, poor milk replacer, dirty buckets) and stress.', null, '[{"point": "Infectious: enterotoxigenic E. coli (K99/ F5, first days), rotavirus, coronavirus, Cryptosporidium parvum, Salmonella, Clostridium perfringens, later coccidia; predisposing: little or late colostrum (failure of passive transfer), dirty, wet, crowded calf pens, cold, poor dam nutrition, overfeeding or poor milk replacer, dystocia, stress", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s6', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Diarrhoea (calf scours) is a major cause of death in calves in the first weeks of life.

b) How would you treat a calf with scours that is weak and dehydrated? (2 marks)', 'b) Assess the degree of dehydration (skin tent, sunken eyes, cold mouth and legs, weak suckle reflex). A calf that can still suck gets an oral electrolyte solution containing glucose and a bicarbonate or acetate buffer, about 2-4 litres a day in several feeds between milk feeds; milk should continue in smaller, frequent amounts to keep up energy. A weak calf that cannot stand or suck needs intravenous fluids (isotonic saline or Ringer''s solution with sodium bicarbonate and glucose) to correct dehydration and acidosis. Give antibiotics (e.g. amoxicillin or ceftiofur) only to calves with fever or signs of septicaemia, an anti-inflammatory drug (meloxicam), keep the calf warm and dry, and isolate it from other calves.', null, '[{"point": "Assess dehydration (skin tent, sunken eyes, suckle reflex); oral electrolyte solution (with glucose and bicarbonate/ acetate) 2-4 L/day in several feeds; IV fluids (isotonic saline/ Ringer''s with bicarbonate and glucose) for weak calves that cannot suck; keep feeding milk in small amounts; antibiotics only if systemically ill/ fever (e.g. amoxicillin, ceftiofur); NSAID; warmth; isolate", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s6', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Diarrhoea (calf scours) is a major cause of death in calves in the first weeks of life.

c) How can calf scours be prevented on a dairy farm? (2 marks)', 'c) Make sure every calf gets good-quality colostrum - about 10% of its body weight (3-4 litres) within the first 2-6 hours after birth; vaccinate cows against E. coli, rotavirus and coronavirus before calving so that colostrum carries antibodies; keep calving pens and calf pens clean, dry and well bedded, with individual pens and regular disinfection; dip the navel; use clean feeding equipment and correct amounts of milk at regular times; feed the dam well in late pregnancy; and isolate and treat sick calves early.', null, '[{"point": "Colostrum: 10% of body weight (3-4 L) within 2-6 hours of birth; vaccinate dams (E. coli, rota-, coronavirus) before calving; clean, dry calving and calf pens, separate pens, disinfection; navel dipping; feeding hygiene and correct milk amounts; good dam nutrition; isolate sick calves; records", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-vet2013-s6', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
commit;

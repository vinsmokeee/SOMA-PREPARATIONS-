-- ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'fishery-science', 'Fishery Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'fishery') is null then raise exception 'unknown specialisation fishery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an Indian Major Carp?', null, 'Common carp is an exotic (Chinese/ Eurasian) carp; catla, rohu and mrigal are the Indian major carps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mrigal', false, 1), ('B', 'Catla', false, 2), ('C', 'Rohu', false, 3), ('D', 'Common Carp', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose one of the following fish where whirling disease is common:', null, 'Whirling disease (Myxobolus cerebralis) affects salmonids, especially young rainbow trout.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carp', false, 1), ('B', 'Giant freshwater prawn', false, 2), ('C', 'Trout', true, 3), ('D', 'Sea bass', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose one of the following countries where the 1st International Mahseer Conference was held:', null, 'The International Mahseer Conference (the first of the series) was held in Paro, Bhutan, in December 2018.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nepal', false, 1), ('B', 'Thailand', false, 2), ('C', 'Bhutan', true, 3), ('D', 'India', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scientific name of walking cat fish or Magur is', null, 'Magur, the walking catfish, is Clarias batrachus; C. gariepinus is the African catfish.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'clarias batrachus.', true, 1), ('B', 'clarias garapinues.', false, 2), ('C', 'clarias dussumieri.', false, 3), ('D', 'clarias macrocephalus.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An Eutrophic lake is a lake with', null, 'Eutrophic lakes are nutrient-rich with high biological productivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'high biological productivity.', true, 1), ('B', 'None of the above.', false, 2), ('C', 'intermediate level of productivity.', false, 3), ('D', 'low primary productivity.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following fish is a prolific breeder?', null, 'Tilapia matures early and breeds repeatedly, leading to overpopulation in ponds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rohu', false, 1), ('B', 'Rainbow trout', false, 2), ('C', 'Golden Mahseer', false, 3), ('D', 'Tilapia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Green mussel or Perna veridis is', null, 'The green mussel Perna viridis is a bivalve mollusc.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crustacean', false, 1), ('B', 'Mollusca', true, 2), ('C', 'Amphibian', false, 3), ('D', 'Reptiles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cast net is an example of:', null, 'A cast net is thrown and falls over the fish - a falling gear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Falling gears', true, 1), ('B', 'Grappling gears', false, 2), ('C', 'Entangling nets', false, 3), ('D', 'Surrounding nets', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fish that migrate from salt/sea water to fresh water is', null, 'Anadromous fish (e.g. salmon, hilsa) live in the sea and migrate into fresh water to spawn.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potamodromous', false, 1), ('B', 'Anadromous', true, 2), ('C', 'Diadromous', false, 3), ('D', 'Catadromous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose one of the following fishes where Kakabans are used for breeding:', null, 'Kakabans (mats of fibre or grass) collect the sticky eggs of common carp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rainbow Trout', false, 1), ('B', 'Cat fish', false, 2), ('C', 'Indian Major Carps', false, 3), ('D', 'Common Carps', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following fish species can be used for composite fish farming EXCEPT', null, 'Salmon is a cold-water carnivore; rohu, mrigal and silver carp are used in composite carp culture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver carp', false, 1), ('B', 'Salmon', true, 2), ('C', 'Mrigal', false, 3), ('D', 'Rohu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In aquaculture, liming is done to', null, 'Lime mainly corrects acidity of soil and water (it also helps disinfect and release nutrients).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'correct the ph of water and soil.', true, 1), ('B', 'eradicate aquatic weeds.', false, 2), ('C', 'increase the dissolved oxygen content of a fish pond.', false, 3), ('D', 'enhance the water retention capacity of a fish pond.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Infectious abdominal dropsy of carp” is a', null, 'Infectious abdominal dropsy of carp is a bacterial disease caused by Aeromonas (A. hydrophila/ punctata).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fungal disease.', false, 1), ('B', 'bacterial disease.', true, 2), ('C', 'parasitic disease.', false, 3), ('D', 'viral disease.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Parthenogenesis,', null, 'In parthenogenesis eggs develop without fertilisation, so the offspring are of one sex (female).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'produce offspring of one sex only.', true, 1), ('B', 'both male and female sex organ are present in the same individual fish.', false, 2), ('C', 'sexes of fish are separate.', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The study of natural water body is', null, 'Limnology is the study of inland waters such as lakes, ponds and rivers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ichthyology', false, 1), ('B', 'Biotechnology', false, 2), ('C', 'Oceanography', false, 3), ('D', 'Limnology', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following factors can be manipulated to enhance fishpond’s primary productivity?', null, 'Adding nutrients (fertilising) is the practical way to raise pond primary productivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Light', false, 1), ('B', 'Carbon dioxide', false, 2), ('C', 'Nutrients', true, 3), ('D', 'Temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nye Dotshem - in fish product development - is an example of', null, 'Nye-Dotshem (Nya Dosem) is a traditional smoked snow trout product of the Harachhu community.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Curing', false, 1), ('B', 'Fermentation', false, 2), ('C', 'Fish smoking', true, 3), ('D', 'Salting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An enclosure with bottom and sides of netting or bamboo etc. whether floating or totally submerged is', null, 'A cage is enclosed on all sides including the bottom; a pen uses the natural bottom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cage culture', true, 1), ('B', 'Pen culture', false, 2), ('C', 'Integrated culture', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT the function of secondary sexual characters in fish?', null, 'Secondary sexual characters help mating and parental care, not buoyancy/ position (the swim bladder does that).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Recognition of opposite sex.', false, 1), ('B', 'Helping in the act of copulation.', false, 2), ('C', 'Maintain its position in water.', true, 3), ('D', 'Facilitate parental care.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose one of the following cultures where raceway is commonly used:', null, 'Raceways with flowing cold water are typical of trout culture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prawn culture', false, 1), ('B', 'Carp culture', false, 2), ('C', 'Catfish culture', false, 3), ('D', 'Trout culture', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Inland fisheries are', null, 'Inland fisheries are fish capture and culture in fresh (inland) waters.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tuna cage culture.', false, 1), ('B', 'deep sea fishing.', false, 2), ('C', 'capturing fishes from sea coast.', false, 3), ('D', 'raising and capturing fishes in fresh water.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Placoid scales are present in', null, 'Sharks have placoid scales (dermal denticles); salmon have cycloid scales, hagfish and lampreys none.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sharks.', true, 1), ('B', 'Hag fishes.', false, 2), ('C', 'Lamprey.', false, 3), ('D', 'Salmons.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

a) Aquaculture (1.5 marks)', 'a) Aquaculture: the farming of aquatic organisms - fish, crustaceans, molluscs and aquatic plants - in which people intervene in the rearing process (stocking, feeding, protecting from predators and disease) to increase production, and own the stock.', null, '[{"point": "Farming of aquatic organisms (fish, crustaceans, molluscs, plants) with intervention in rearing (stocking, feeding, protection) and ownership of the stock", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-s3', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

b) Hypophysation (1.5 marks)', 'b) Hypophysation: the technique of inducing fish to breed by injecting an extract of the pituitary gland (hypophysis) taken from a mature donor fish; the gonadotropins in it bring about final maturation, ovulation and spawning. It is widely used for carps that do not breed in ponds.', null, '[{"point": "Induced breeding by injecting pituitary gland extract (gonadotropins) from donor fish to bring about final maturation, ovulation and spawning", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-s3', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain the following: (5 marks)

c) Modified atmosphere packaging (2 marks)', 'c) Modified atmosphere packaging (MAP): fish is packed in a gas-tight container in which the air is replaced by a chosen gas mixture, usually carbon dioxide (which slows bacterial growth), nitrogen (an inert filler that prevents pack collapse) and sometimes a little oxygen. Combined with chilling, it slows spoilage and fat oxidation and extends shelf life of fresh fish.', null, '[{"point": "Packing fish in a sealed pack in which air is replaced by a gas mixture (CO2, N2, O2) to slow bacteria and oxidation", "marks": 1}, {"point": "Used with chilling; extends shelf life; CO2 inhibits bacteria, N2 filler, O2 limits anaerobes/ keeps colour", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-s3', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) Mention any method for controlling the aquatic weeds in fishpond. (2.5 marks)', 'a) Aquatic weeds can be controlled by: manual or mechanical removal (pulling by hand, dragging nets, cutters, or draining and drying the pond); biological control - stocking grass carp, which eats soft submerged weeds; chemical control with approved herbicides used carefully (e.g. 2,4-D for floating weeds) so as not to harm fish or cause oxygen depletion; and prevention - deepening shallow margins, keeping nutrient levels moderate and avoiding seed of weeds entering the pond. For example, grass carp stocked at a suitable rate keeps a pond free of submerged weeds while producing a marketable crop.', null, '[{"point": "Methods: manual/ mechanical removal (hand, nets, cutters, dewatering), biological (grass carp), chemical (approved herbicides), preventive (deepen margins, shade, nutrient control); explanation of one", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-s4', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) List out some of the prophylaxis, hygiene and disinfection measures in fish culture? (2.5 marks)', 'b) Prophylaxis, hygiene and disinfection measures: dry the pond bottom and apply lime (quick lime or bleaching powder) before stocking; buy healthy, certified seed and quarantine new fish; give a prophylactic dip (e.g. common salt or potassium permanganate) to fish before stocking; disinfect nets, buckets, tools and vehicles and use footbaths; keep good water quality, avoid overcrowding and overfeeding; remove and bury dead fish; control predators and wild fish; keep records and inspect fish regularly.', null, '[{"point": "Pond drying and liming/ disinfection before stocking; quarantine and disease-free seed; disinfect nets, tools, vehicles; footbaths", "marks": 1.5}, {"point": "Good water quality and feeding, remove dead fish, prophylactic salt/ potassium permanganate dips, control predators, avoid overcrowding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-s4', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE (BCSE 2019: the Case I and Case II questions not asked again in later papers, combined into one case)

Case I, 1. You are employed in a trout hatchery and your main responsibilities are fish breeding and seed production.
b) As part of your answer, illustrate and discuss a typical trout breeding protocol. (12 marks)', 'Illustration: a flow diagram - broodstock selection -> checking ripeness -> anaesthesia -> stripping of eggs and milt -> dry fertilisation -> water hardening -> incubation (trays/ troughs) -> eyed eggs (shocking and picking dead eggs) -> hatching -> alevins (yolk-sac) -> swim-up fry and first feeding -> fingerlings.
Protocol: (1) Broodstock of rainbow (or brown) trout, 2-4 years old, are kept in cold, clean, well-oxygenated water and fed a good broodstock diet; trout spawn naturally in the cooler months (autumn to winter, depending on strain). (2) Ripeness is checked every week: ripe females have a soft belly and eggs flow freely on gentle pressure; males release milt. (3) Fish are anaesthetised (e.g. clove oil or MS-222) to reduce stress and injury. (4) Stripping and fertilisation (dry method): eggs are stripped by gentle pressure from head to vent into a dry bowl, milt from 1-2 males is added and mixed with a feather, then a little water is added to activate the sperm; after a few minutes the eggs are rinsed and left to water-harden (swell) for about an hour. (5) Incubation: eggs are placed in hatching trays or troughs, or vertical incubators, with a steady flow of clean water at about 8-12 °C in darkness; dead (white) eggs are removed daily and fungus is controlled (e.g. formalin baths). At the eyed stage the eggs are shocked to show up infertile eggs, which are removed. (6) Hatching takes roughly 300-350 degree-days for rainbow trout (about a month at 10 °C); the alevins live on the yolk sac for 2-3 weeks and are kept in low light. (7) At swim-up, fry are moved to nursery tanks and given fine starter feed several times a day, then graded and reared to fingerlings for stocking. Records of fecundity, fertilisation and hatching rates are kept.', null, '[{"point": "Broodstock: selection and maintenance of 2-4-year-old trout in cold, clean water; checking ripeness (soft belly/ eggs flowing in females, milt in males) in the autumn-winter season", "marks": 2.5}, {"point": "Anaesthesia and stripping: anaesthetise, strip eggs into a dry bowl, add milt (dry method), mix, add water to activate, water-harden", "marks": 3}, {"point": "Incubation: trays/ troughs or vertical incubators with flowing water 8-12 °C, darkness; remove dead eggs, fungus control; eyed stage, shocking", "marks": 2.5}, {"point": "Hatching and alevins: hatching after ~300-350 degree-days; yolk-sac absorption; swim-up and first feeding with starter feed", "marks": 2}, {"point": "Labelled flow diagram/ illustration of the protocol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-case1', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE (BCSE 2019: the Case I and Case II questions not asked again in later papers, combined into one case)

Case I, 2. Construction of dams for hydropower project is affecting our fishery resources. One view is that hatchery restocking should be considered to rectify the situation.
a) Discuss the above statement and the proposed management response. (12 marks)
b) In your opinion, what alternative management responses should be considered? (6 marks) (18 marks)', 'a) Hydropower dams harm fish by fragmenting rivers and blocking migrations of species such as golden and chocolate mahseer and snow trout, flooding upstream habitat into reservoirs, drying stretches below diversion points, changing flow, temperature and sediment patterns, and cutting off spawning and nursery grounds. The view that hatchery restocking can fix this has some merit: hatcheries can produce large numbers of juveniles of native species, help maintain or rebuild depleted stocks, support conservation of threatened species and keep fisheries going for communities. To work, it needs native broodstock from the same river, careful genetic management, disease-free seed, release of suitable sizes at the right sites, and monitoring of survival. However, restocking alone does not solve the cause: if fish cannot reach spawning grounds or the habitat is degraded, released fish will not form self-sustaining populations. Hatchery fish may be less fit (domestication), may reduce genetic diversity or bring disease, and may compete with remaining wild fish; it is costly and must continue indefinitely. So restocking should be only one part of an integrated management response based on the mitigation hierarchy (avoid, minimise, restore, offset), with monitoring.
b) Alternative responses: careful siting of dams (avoid key mahseer rivers) and strong EIA; fish passes (ladders, lifts, nature-like bypass channels) and maintaining environmental flows below dams; protection and restoration of free-flowing tributaries, spawning and nursery habitats; fish sanctuaries and closed seasons; control of illegal fishing; developers funding conservation and research; long-term monitoring of fish populations; community-based fisheries and public awareness.', null, '[{"point": "a) Impacts of dams: river fragmentation and blocked migration (mahseer, snow trout), changed flow/ temperature/ sediment, loss of spawning habitat below dams, dewatered stretches, reservoir changes", "marks": 4}, {"point": "a) Hatchery restocking - merits: supplements depleted stocks, conserves threatened species, can maintain fisheries; requires native broodstock, genetics, health control", "marks": 4}, {"point": "a) Limitations: does not fix the cause (habitat/ connectivity), genetic dilution and domestication, disease transfer, competition with wild fish, high cost, poor survival; should be part of an integrated plan with monitoring", "marks": 4}, {"point": "b) Alternatives: fish passes/ ladders, environmental flows, protect/ restore spawning and nursery habitats and tributaries, sanctuaries/ no-fishing zones, EIA and mitigation by developers, monitoring and research, community fisheries and awareness, careful dam siting", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-case1', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE (BCSE 2019: the Case I and Case II questions not asked again in later papers, combined into one case)

Case II, 1. Ecosystem Based Fisheries Management (EBFM) is now being implemented around the world.
a) What are the key components and elements of EBFM and what indicators are used to evaluate them? (5 marks)
b) How does this approach differ from more traditional approaches? (5 marks) (10 marks)', 'a) EBFM manages fisheries as part of the whole ecosystem. Key elements: (1) considering all species affected - targets, bycatch and protected species - and their food-web links (predators and prey); (2) protecting habitats essential for spawning and nursery; (3) accounting for environmental change, including climate; (4) including the human dimension - livelihoods, culture and economics - and involving stakeholders; (5) precautionary and adaptive management based on monitoring; (6) coordination with other sectors such as hydropower, agriculture and forestry. Indicators: stock biomass, abundance and size/ age structure of key species; catch and CPUE; bycatch and discard levels; species diversity and mean trophic level of catches; habitat extent and quality (e.g. spawning grounds, water quality, river connectivity); and socio-economic indicators such as income, employment and food security.
b) Traditional management focuses on one target species at a time: it assesses that stock and sets catch or effort limits (e.g. at MSY), largely ignoring interactions with other species, bycatch, habitat damage, environmental change and social goals, and is usually top-down. EBFM is multi-species and ecosystem-wide, aims to keep the ecosystem healthy as well as obtain sustainable yields, explicitly manages bycatch and habitats, uses precaution under uncertainty, adapts as new information comes in, and involves fishers, communities and other sectors in decision-making.', null, '[{"point": "a) Components: whole ecosystem approach - target and non-target species, food web interactions, habitats, environmental/ climate factors, human dimensions (social, economic), precautionary and adaptive management, stakeholder participation", "marks": 3}, {"point": "a) Indicators: biomass/ abundance and size structure, catch and CPUE, bycatch levels, trophic level/ diversity indices, habitat condition, water quality, socio-economic indicators", "marks": 2}, {"point": "b) Traditional: single-species stock assessment, MSY/ quota for one target species, ignores ecosystem interactions, bycatch, habitat and people", "marks": 2.5}, {"point": "b) EBFM: multi-species, ecosystem goals, habitat protection, considers bycatch, climate and human well-being, precautionary, adaptive and participatory, integrates other sectors", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-case1', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'passage', 'CASE (BCSE 2019: the Case I and Case II questions not asked again in later papers, combined into one case)

Case II, 3. Explain the importance of fish culture as a means to ensure food security and to generate both household and commercial revenue. (10 marks)', 'Food security: fish is a rich source of high-quality, easily digested protein, essential omega-3 fatty acids, vitamins (A, D, B12) and minerals (calcium, iron, zinc, iodine), which are important for child growth and preventing malnutrition. With wild catches stagnating, fish culture is the main way to meet rising demand, and it gives a steady, local supply of affordable animal protein; backyard ponds give households fish for their own table. Household revenue: farmers can sell table fish and seed, use land and water that is unsuitable for other crops, and integrate ponds with livestock and crops to recycle wastes, raising total farm income; fish farming provides jobs for women and youth and diversifies income, reducing risk. Commercial revenue: larger farms, hatcheries, feed mills, processing, transport and marketing create businesses and jobs along the value chain, earn foreign exchange through exports or save it by import substitution, and support recreational fisheries and tourism. In Bhutan, where much of the fish eaten is imported, expanding carp and trout culture supports the national goal of food self-sufficiency and rural livelihoods, if seed, feed, credit, cold chain and market support are provided.', null, '[{"point": "Food and nutrition security: high-quality protein, omega-3, vitamins and minerals; affordable animal protein; reduces pressure on wild stocks; steady supply", "marks": 3}, {"point": "Household revenue: income from sale of fish and seed, use of marginal land/ water, integration with crops/ livestock, employment for women and youth, diversification and resilience", "marks": 3}, {"point": "Commercial revenue: commercial farms, feed/ seed/ processing businesses, value chains, trade and import substitution (Bhutan imports much of its fish), tourism/ recreational fisheries", "marks": 3}, {"point": "Bhutan context/ conclusion: national self-sufficiency goals, rural development, need for support (seed, feed, markets)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Fishery Science", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2019-case1', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'mcq', 'A fish ladder (fish pass) is built at a dam or weir mainly to', null, 'Fish passes restore river connectivity so species such as mahseer can reach spawning grounds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'generate electricity', false, 1), ('B', 'allow migratory fish to move upstream past the barrier', true, 2), ('C', 'increase oxygen in the reservoir', false, 3), ('D', 'trap fish for harvesting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the IUCN Red List, the golden mahseer (Tor putitora) is classified as', null, 'Tor putitora is listed as Endangered by IUCN because of dams, overfishing and habitat loss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: National Geographic, ''How this rare, good-luck fish is thriving in Bhutan'' https://www.nationalgeographic.com/animals/article/golden-mahseer-conservation-bhutan"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Not Evaluated', false, 1), ('B', 'Endangered', true, 2), ('C', 'Least Concern', false, 3), ('D', 'Extinct in the Wild', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fishes whose swim bladder remains connected to the gut by a pneumatic duct (e.g. carps and trout) are called', null, 'Physostomes can gulp or release air through the duct; physoclists (e.g. perch) have a closed bladder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'stenohaline', false, 1), ('B', 'ovoviviparous', false, 2), ('C', 'physostomous', true, 3), ('D', 'physoclistous', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The incubation period of trout eggs is commonly expressed in', null, 'Degree-days = water temperature (°C) x days; rainbow trout eggs hatch after roughly 300-350 degree-days.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'parts per thousand', false, 1), ('B', 'kilograms per hectare', false, 2), ('C', 'degree-days', true, 3), ('D', 'hours of daylight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sudden die-off (crash) of a dense algal bloom in a fish pond is most dangerous because it causes', null, 'Decomposing algae consume oxygen and photosynthesis stops, which can lead to fish kills.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a sharp rise in pH', false, 1), ('B', 'severe oxygen depletion as the dead algae decompose', true, 2), ('C', 'an increase in water transparency only', false, 3), ('D', 'a fall in water temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The correct order of the seed stages of carp from hatching is', null, 'Spawn (hatchlings, ~6-8 mm) grow to fry (~20-25 mm) and then fingerlings (~100 mm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'spawn - fry - fingerling', true, 1), ('B', 'fingerling - fry - spawn', false, 2), ('C', 'fry - spawn - fingerling', false, 3), ('D', 'spawn - fingerling - fry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The age of a bony fish is most commonly estimated by counting annual growth rings (annuli) on its', null, 'Slow winter growth leaves annual marks on scales, otoliths and some bones.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'liver and kidney', false, 1), ('B', 'eyes and lens', false, 2), ('C', 'fins and gill rakers', false, 3), ('D', 'scales and otoliths', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glazing of frozen fish (coating with a thin layer of ice) is done to', null, 'The ice glaze protects the surface from drying and rancidity during frozen storage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'add flavour', false, 1), ('B', 'prevent dehydration (freezer burn) and oxidation of fat', true, 2), ('C', 'kill bacteria completely', false, 3), ('D', 'speed up thawing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the common name of Schizothorax sps?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the process of initiating breeding in fish through the administration of pituitary extracts') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 9)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Which of the following is typically NOT considered a food fish?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 14)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Which factor does NOT affect the degree of fish spoilage?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 15)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the primary purpose of reducing water temperature during live fish transport?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 MCQ 24)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the top aquaculture producer in the world?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 short answer 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Explain the factors that affect live fish transport') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 short answer 2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Explain the principle of aquaculture') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 short answer 3c)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Integrated fish farming') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 short answer 3e)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Sexual dimorphism') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 Case I Q1a)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Describe your daily routine to ensure that your fish seeds/larvae are healthy') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 Case I Q3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'The government wants to set up a fish pond (carp). As a fishery expert') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 Case II Q2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Describe hatchery culture of Indian Major Carps') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 Case II Q4a)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'National Research and Development Centre for Riverine and Lake Fisheries') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2019, 'Also asked in BCSE 2019 Main Examination, Technical Paper III, Fishery Science (2019 Case II Q4b)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'National Development Centre for Aquaculture') > 0 on conflict do nothing;
commit;

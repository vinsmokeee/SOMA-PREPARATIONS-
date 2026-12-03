-- ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'veterinary-science', 'Veterinary Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'veterinary-science') is null then raise exception 'unknown specialisation veterinary-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The act of parturition in cats is called as', null, 'A female cat giving birth is queening (bitch = whelping, ewe/ goat = lambing/ kidding).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'littering', false, 1), ('B', 'Whelping', false, 2), ('C', 'kidding', false, 3), ('D', 'queening', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term "Measly Beef" refers to the presence of:', null, '''Measly beef'' is beef containing the cysticerci (metacestodes) of Taenia saginata.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tissue cysts of Toxoplasma gondii in muscle tissue', false, 1), ('B', 'metacestodes of Taenia saginatta in muscle tissue', true, 2), ('C', 'eggs of Taenia saginatta in muscle tissue', false, 3), ('D', 'metacestodes of Taenia solium in muscle tissue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following plants is associated with Chronic Obstructive Pulmonary Disease in horses in Bhutan commonly called as Adha Rukha Horse Disease:', null, 'Eupatorium adenophorum (Ageratina adenophora, crofton weed) causes a chronic lung disease (pneumotoxicity) in horses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eupatorium Adenophorum (Ageratina Adenophora)', true, 1), ('B', 'Lantana Camara', false, 2), ('C', 'Salix Babylonica', false, 3), ('D', 'Quercus Griffithi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the classical features seen in the urine of a cow affected with Brackern fern (Pteridium aquilinum) poisoning is:', null, 'Bracken fern (ptaquiloside) causes enzootic haematuria in cattle - blood in the urine from bladder lesions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haematuria', true, 1), ('B', 'Anuria', false, 2), ('C', 'Haemoglobinuria', false, 3), ('D', 'Oliguria', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the following poultry diseases has never been reported in Bhutan:', null, 'H7N9 avian influenza has never been reported in Bhutan; H5N1, IBD and lymphoid leukosis have been.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infectious Bursal Disease', false, 1), ('B', 'Highly Pathogenic Avian Influenza H5N1', false, 2), ('C', 'Avian Influenza H7N9', true, 3), ('D', 'Lymphoid Leukosis (Avian Leucosis Complex)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drug of choice to treat a case of acid indigestion (acidosis) in cattle would be:', null, 'Sodium bicarbonate (an alkalinising agent) neutralises rumen and systemic acidosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sodium acid phosphate', false, 1), ('B', 'Sodium bicarbonate', true, 2), ('C', 'Sodium chloride', false, 3), ('D', 'Sodium citrate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'GID or Coenurosis is a common parasitic disease of Yaks in Bhutan caused due to the larval stage (Coenuros cerebralis) of which dog tapeworm:', null, 'Coenurus cerebralis is the larva of Multiceps multiceps (Taenia multiceps) of dogs; it causes gid (coenurosis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dipillydium Caninum', false, 1), ('B', 'Multiceps Multiceps', true, 2), ('C', 'Taenia Taeniformis', false, 3), ('D', 'Echinococcus Granulosus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Over the years, prevention and control of zoonotic diseases are increasingly being considered under the umbrella of a new concept termed as:', null, '''One World, One Health'' is the concept that links human, animal and environmental health for zoonoses control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wildlife and Human Health', false, 1), ('B', 'Public and Animal Health', false, 2), ('C', 'One World One Health', true, 3), ('D', 'One World One Ecosystem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the CORRECT statement below for Avian Influenza H5N1 and Avian Influenza H7N9 virus:', null, 'H5N1 is highly pathogenic in poultry (clinical disease, high mortality) while H7N9 is low pathogenic in poultry and largely silent; both are influenza type A and H5N1 kills humans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'H5N1 do not cause mortality in humans whereas H7N9 does', false, 1), ('B', 'H5N1 produces clinical signs in poultry whereas infection with H7N9 is largely asymptomatic in poultry', true, 2), ('C', 'H5N1 is Influenza type A whereas H7N9 is type B', false, 3), ('D', 'Both H5N1 and H7N9 can be diagnosed at field level using rapid tests', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Stacking of red blood cells, a phenomenon termed as Rouleaux is observed in the blood of which species:', null, 'Rouleaux (stacking of red cells) is marked in horse blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avian', false, 1), ('B', 'Bovine', false, 2), ('C', 'Porcine', false, 3), ('D', 'Equine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following best describes a "clutch" in poultry husbandry?', null, 'A clutch is a series of eggs laid by a hen on consecutive days before a pause day.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A group of eggs laid by a hen on consecutive days', true, 1), ('B', 'A group of eggs laid by hen during her life time', false, 2), ('C', 'A group of eggs laid by hen in a single season', false, 3), ('D', 'A group of eggs laid by hen in a year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For diagnosis of Anthrax disease in the laboratory, the encapsulated bacilli, usually in large numbers, can be visualised in a blood smear (M’Fadyean reaction) stained with the following chemical reagant:', null, 'M''Fadyean''s reaction: polychrome methylene blue shows blue bacilli with a pink capsular material in blood smears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gram''s stain', false, 1), ('B', 'Methylene blue', false, 2), ('C', 'Polychrome methylene blue', true, 3), ('D', 'Giemsa stain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fenbendazole is available as 25% w/w powder and is used @ 5mg per kg body weight for deworming of animals. If a cow weighing 250 Kg needs to be dewormed once, calculate the total dose of fenbendazole in grams to be dispensed for that animal:', null, '5 mg/kg x 250 kg = 1250 mg of fenbendazole; a 25% powder holds 250 mg per g, so 1250/250 = 5 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 grams', false, 1), ('B', '5 grams', true, 2), ('C', '8 grams', false, 3), ('D', '6 grams', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Veterinary drugs such as Buparvaquone, Quinapyramine salts and Diminazine aceturate are classed as:', null, 'Buparvaquone, quinapyramine and diminazene are antiprotozoal drugs (theileriosis, trypanosomosis, babesiosis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Analgesics', false, 1), ('B', 'Anthelmintics', false, 2), ('C', 'Antibiotics', false, 3), ('D', 'Antiprotozoals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The vitamin that is closely associated with infertility in animals is:', null, 'Vitamin A deficiency is closely linked with infertility, abortion and retained placenta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin B12', false, 1), ('B', 'Vitamin C', false, 2), ('C', 'Vitamin D', false, 3), ('D', 'Vitamin A', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farmer reports to you that his cow has been bellowing repeatedly in spite of recent artificial insemination. The cow is reportedly displaying signs of nymphomania with frequent attempts to mount on other animals. On rectal palpation, a thumb-sized cyst could be felt on the right ovary. What would be your choice of drug to treat such case:', null, 'Nymphomania with a follicular cyst is treated with GnRH (buserelin) which causes luteinisation/ ovulation; PGF2alpha is for luteal cysts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxytocin', false, 1), ('B', 'Estrogen', false, 2), ('C', 'Buserelin acetate (Receptal)', true, 3), ('D', 'Prostaglandin (PGF2α)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following fish species were introduced into Bhutan except:', null, 'Golden mahseer (Tor putitora) is native to Bhutan''s rivers; carp and trout were introduced.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Golden Mahaseer', true, 1), ('B', 'Common Carp', false, 2), ('C', 'Brown Trout', false, 3), ('D', 'Rainbow Trout', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For treatment of Bovine Enzootic Haematuria (Brackern fern poisoning) in cattle, we normally first dose the cattle with sodium acid phosphate at least 4 hours before giving hexamine as urinary antiseptic.This is done to:', null, 'Sodium acid phosphate acidifies the urine, because hexamine releases formaldehyde (the urinary antiseptic) only in acid urine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To acidify the urine', true, 1), ('B', 'To alkalise the urine', false, 2), ('C', 'No specific action as such ---------------------------------------------------------------------------------------------------------------------', false, 3), ('D', 'To kill the microbes in the urinary tract', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A jersey cross cow at Rama village, Chang geog, shows diarrhoea, off-feed, weakness and bottle-jaw (oedema in the inter-mandibular region). Faecal samples tested at the NCAH laboratory showed 900 eggs per gram (EPG) of Fasciola.

a) Diagnose the condition shown by the animal. (1 mark)', 'a) The signs (diarrhoea, loss of appetite, weakness, bottle jaw) with 900 eggs per gram of Fasciola in the faeces indicate chronic fascioliasis (liver fluke disease). The adult flukes in the bile ducts cause anaemia and low blood protein (hypoproteinaemia), which produces the bottle-jaw oedema.', null, '[{"point": "Chronic fascioliasis (liver fluke disease) with hypoproteinaemia causing bottle jaw", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A jersey cross cow at Rama village, Chang geog, shows diarrhoea, off-feed, weakness and bottle-jaw (oedema in the inter-mandibular region). Faecal samples tested at the NCAH laboratory showed 900 eggs per gram (EPG) of Fasciola.

b) What will be your line of treatment, including the drug(s) and dose(s)? (2.5 marks)', 'b) Treatment: give a flukicide - triclabendazole at 10-12 mg/kg body weight orally, which acts on both immature and adult flukes; alternatives against adult flukes are oxyclozanide (15 mg/kg), closantel (10 mg/kg) or albendazole (10 mg/kg). Support the cow with good-quality feed, minerals, haematinics (iron, vitamin B12) and fluids if she is dehydrated. Repeat the faecal examination after 3-4 weeks.', null, '[{"point": "Flukicide: triclabendazole 10-12 mg/kg orally (kills immature and adult flukes) or oxyclozanide 15 mg/kg/ closantel 10 mg/kg/ albendazole 10 mg/kg (adults); supportive: good feed, iron/ vitamin B12 and minerals, treat anaemia", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A jersey cross cow at Rama village, Chang geog, shows diarrhoea, off-feed, weakness and bottle-jaw (oedema in the inter-mandibular region). Faecal samples tested at the NCAH laboratory showed 900 eggs per gram (EPG) of Fasciola.

c) What advice would you give the farmer to prevent and control the disease in the other animals in the herd? (2.5 marks)', 'c) Advice to the farmer: treat all animals in the herd and repeat treatment as advised; deworm strategically (for example before and after the rainy season); do not graze animals on marshy, waterlogged pastures and fence off or drain such areas; control the lymnaeid snail intermediate host; give clean drinking water from troughs, not ponds; feed hay or fodder harvested from fluke-free land; keep new animals separate and treat them before mixing; and have the farm''s faecal egg counts checked regularly.', null, '[{"point": "Treat all in-contact animals and repeat dosing; strategic deworming (spring and autumn); fence off/ drain marshy pastures, snail control; avoid grazing wet land; clean water, stall-feed harvested and dried fodder; manure management; faecal egg counts", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s1', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Several stray dogs of various ages in Mongar town are off-feed and show muco-purulent oculo-nasal discharges and bi-phasic fever. Three pups have pustules on the inner abdomen and one pup shows fits and muscle twitching (chorea).

a) What is your tentative diagnosis? (1.5 marks)', 'a) Tentative diagnosis: canine distemper. The bi-phasic fever, oculo-nasal discharge, pustules on the abdomen of pups and later nervous signs (chorea, fits) are characteristic of canine distemper virus infection.', null, '[{"point": "Canine distemper (canine distemper virus; respiratory, skin pustules and nervous forms)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Several stray dogs of various ages in Mongar town are off-feed and show muco-purulent oculo-nasal discharges and bi-phasic fever. Three pups have pustules on the inner abdomen and one pup shows fits and muscle twitching (chorea).

b) Outline the line of treatment, including the drug(s) and dosage. (2 marks)', 'b) There is no specific antiviral drug, so treatment is supportive and symptomatic: a broad-spectrum antibiotic to control secondary bacterial infection (amoxicillin-clavulanate 12.5-20 mg/kg twice daily, or enrofloxacin 5 mg/kg daily); intravenous or subcutaneous fluids for dehydration; vitamins B-complex and C and good nursing; cleaning of eyes and nose; anticonvulsant for fits (diazepam 0.5 mg/kg, or phenobarbital 2-3 mg/kg); and an antipyretic if needed. Prognosis is poor once nervous signs appear.', null, '[{"point": "No specific antiviral: supportive and symptomatic - broad-spectrum antibiotic for secondary infection (e.g. amoxicillin-clavulanate 12.5-20 mg/kg twice daily or enrofloxacin), fluids, vitamins, anticonvulsant (diazepam 0.5 mg/kg/ phenobarbital 2-3 mg/kg) for fits, clean eyes and nose", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Several stray dogs of various ages in Mongar town are off-feed and show muco-purulent oculo-nasal discharges and bi-phasic fever. Three pups have pustules on the inner abdomen and one pup shows fits and muscle twitching (chorea).

c) How would you ensure that the disease does not spread to other dogs, including pets, in the town? (1.5 marks)', 'c) Isolate sick dogs and keep them away from healthy ones; disinfect premises (the virus is easily killed by common disinfectants); restrict movement and mixing of dogs; vaccinate all in-contact and healthy pet dogs; manage the stray dog population (catch, vaccinate); and inform the municipal authority and dog owners about hygiene and the need for vaccination.', null, '[{"point": "Isolate sick dogs, disinfect, restrict movement of dogs, vaccinate in-contact and pet dogs, stray dog management, avoid contact with sick dogs, report to authorities", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s2', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Several stray dogs of various ages in Mongar town are off-feed and show muco-purulent oculo-nasal discharges and bi-phasic fever. Three pups have pustules on the inner abdomen and one pup shows fits and muscle twitching (chorea).

d) Comment on the type of vaccine and the vaccination schedule to prevent this disease in pet dogs of Mongar. (1 mark)', 'd) Use a modified live canine distemper vaccine, usually in a combined vaccine (distemper, hepatitis, parvovirus, parainfluenza). Puppies are vaccinated at 6-8 weeks with boosters every 3-4 weeks until 16 weeks of age, a booster at one year and then every one to three years.', null, '[{"point": "Modified live canine distemper vaccine (usually combined DHPP): puppies at 6-8 weeks, boosters every 3-4 weeks until 16 weeks, booster at 1 year, then every 1-3 years", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s2', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the National Jersey Breeding Centre, Samtse, where cows are machine-milked twice a day, the incidence of clinical and sub-clinical mastitis is above 25%.

a) How do you differentiate clinical mastitis from sub-clinical mastitis clinically? (1 mark)', 'a) In clinical mastitis the milk is visibly abnormal (clots, flakes, watery or blood-stained) and the udder may be hot, swollen, painful and hard, sometimes with fever and loss of appetite. In sub-clinical mastitis both the udder and the milk look normal, so it is recognised only by tests such as the California Mastitis Test, somatic cell count or milk culture, but milk yield and quality fall.', null, '[{"point": "Clinical: visible abnormal milk (clots, flakes, blood, watery) and/ or signs in the udder (heat, swelling, pain, hardness) +/- fever; sub-clinical: udder and milk look normal, detected only by tests (CMT, somatic cell count, culture)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the National Jersey Breeding Centre, Samtse, where cows are machine-milked twice a day, the incidence of clinical and sub-clinical mastitis is above 25%.

b) List the possible factors and aetiological agents that could contribute to mastitis in such organised farms. (2.5 marks)', 'b) Causes: contagious pathogens (Staphylococcus aureus, Streptococcus agalactiae, Mycoplasma, Corynebacterium bovis) and environmental pathogens (Streptococcus uberis and dysgalactiae, Escherichia coli, Klebsiella, fungi and yeasts). Contributing factors on an organised farm: faulty milking machines (wrong vacuum level, worn liners, pulsation faults), poor milking routine and hygiene of milkers, no teat dipping, over-milking, dirty, wet or crowded housing and bedding, teat injuries, dry-period infections, high-yielding cows and stress, poor nutrition (vitamin E, selenium), infected cows acting as a reservoir, and poor record keeping.', null, '[{"point": "Agents: Staphylococcus aureus, Streptococcus agalactiae/ uberis/ dysgalactiae, E. coli, Klebsiella, Mycoplasma, Corynebacterium, fungi. Factors: faulty milking machine (vacuum, liners), poor milking hygiene, no teat dipping, dirty/ wet housing and bedding, teat injuries, high yielding cows, dry-period infections, stress, poor nutrition, infected cows as reservoir, poor milker hygiene", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At the National Jersey Breeding Centre, Samtse, where cows are machine-milked twice a day, the incidence of clinical and sub-clinical mastitis is above 25%.

c) List the general preventive measures the farm management could use to prevent such high incidence of mastitis in future. (2.5 marks)', 'c) Prevention: regular servicing and checking of milking machines; strict milking hygiene - washing hands and udders, pre- and post-milking teat dipping, individual towels; milking infected cows last; regular California Mastitis Test or somatic cell counts and culture, with early treatment of clinical cases; dry-cow therapy; culling chronic cases; clean, dry bedding and well-drained housing; balanced feeding; isolation of infected animals and new arrivals; training of milkers and keeping records of cases.', null, '[{"point": "Regular maintenance and testing of milking machine, pre- and post-milking teat dipping, wash hands, milk infected cows last, dry-cow therapy, regular CMT screening, culture and treatment, cull chronic cases, clean dry housing, balanced diet (vitamin E, selenium), record keeping, training of milkers, isolate infected cows", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s3', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At a layer farm at Samtenling, Sarpang, birds aged 5 weeks show droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and off-feed. Post-mortem shows petechial haemorrhages on the breast and thigh muscles and a swollen, haemorrhagic bursa of Fabricius. The farmer bought new drinkers from a local supplier four days before the first sick bird.

a) What is your tentative diagnosis? (1.5 marks)', 'a) Tentative diagnosis: infectious bursal disease (IBD, Gumboro disease). The age (3-6 weeks), whitish diarrhoea, haemorrhages in the thigh and breast muscles and an enlarged, haemorrhagic bursa of Fabricius are typical. The virus is very stable and was probably brought in on the newly bought drinkers (fomite).', null, '[{"point": "Infectious bursal disease (Gumboro disease); virus brought in with contaminated drinkers/ fomites", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At a layer farm at Samtenling, Sarpang, birds aged 5 weeks show droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and off-feed. Post-mortem shows petechial haemorrhages on the breast and thigh muscles and a swollen, haemorrhagic bursa of Fabricius. The farmer bought new drinkers from a local supplier four days before the first sick bird.

b) What samples and tests would be most appropriate to confirm the disease? (2 marks)', 'b) Samples: bursa of Fabricius (fresh and in 10% formalin), spleen, and paired blood serum samples; whole dead birds can be sent to the National Centre for Animal Health. Tests: histopathology of the bursa (necrosis and loss of lymphoid cells), antigen detection by agar gel immunodiffusion or ELISA, RT-PCR for the virus genome, virus isolation if facilities exist, and serology (ELISA) for antibodies.', null, '[{"point": "Samples: bursa of Fabricius, spleen, (cloacal swab), paired sera; tests: histopathology (bursal necrosis/ lymphoid depletion; 10% formalin), antigen detection (AGID, ELISA), RT-PCR, virus isolation, serology (ELISA/ AGID)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At a layer farm at Samtenling, Sarpang, birds aged 5 weeks show droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and off-feed. Post-mortem shows petechial haemorrhages on the breast and thigh muscles and a swollen, haemorrhagic bursa of Fabricius. The farmer bought new drinkers from a local supplier four days before the first sick bird.

c) What immediate control measures would you advise the farmer? (1.5 marks)', 'c) Control: stop movement of birds, people and equipment; remove and burn or deep-bury dead birds; clean and disinfect the house, drinkers and equipment (formalin, iodophors, hypochlorite); do not use the contaminated drinkers; give supportive treatment (electrolytes, vitamins, soluble feed, antipyretic) and antibiotics for secondary infection; and report to the livestock office. There is no specific antiviral drug.', null, '[{"point": "Isolate and cull/ dispose dead birds (burn/ bury), stop movement of birds, people and equipment, disinfect (formalin, iodophor) the drinkers and house, supportive care (electrolytes, vitamins, good feed), antibiotics for secondary infection, report to livestock office", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s4', 3, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'At a layer farm at Samtenling, Sarpang, birds aged 5 weeks show droopiness, ruffled feathers, whitish diarrhoea (soiled vents) and off-feed. Post-mortem shows petechial haemorrhages on the breast and thigh muscles and a swollen, haemorrhagic bursa of Fabricius. The farmer bought new drinkers from a local supplier four days before the first sick bird.

d) Comment on the vaccination schedule for this disease in a layer farm. (1 mark)', 'd) Vaccination: live (intermediate) IBD vaccine in drinking water at about 10-14 days of age, with a booster 2-3 weeks later, the date depending on the level of maternal antibodies; layer and breeder flocks also receive an inactivated oil-emulsion vaccine before the start of lay (about 16-18 weeks) so that the chicks are protected by maternal antibodies.', null, '[{"point": "Live intermediate vaccine in drinking water at about 10-14 days, repeat/ booster at 21-28 days (timed by maternal antibody level); for layers, an inactivated oil-emulsion booster before lay (about 16-18 weeks) to protect chicks via maternal antibody", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-s4', 4, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Setting up a poultry layer farm (location and housing)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

1. Describe the factors to be considered in determining the location of a poultry farm. (10 marks)', 'The factors to consider when choosing the location for a layer farm in Lhuentse are:
1. Land and site: a well-drained, raised or gently sloping site that does not flood or get waterlogged; firm soil; sufficient area for the planned houses with space for later expansion, a store, feed room, egg room, manure pit and staff quarters. Avoid marshy land, steep unstable slopes and landslide-prone areas.
2. Isolation and biosecurity: the farm should be away from other poultry farms, hatcheries, slaughter places, markets, garbage dumps, wetlands and migratory bird or wild bird habitats, and away from residential areas and roads with heavy poultry traffic - at least about 500 m to 1 km - and downwind of settlements so that smell and flies do not annoy neighbours.
3. Access: close to a motorable road for feed, chicks, eggs and manure transport, but not directly on a main road; near the egg market and the veterinary and extension services; and with available labour.
4. Water and power: a reliable supply of clean water of suitable quality (about 250-300 ml per bird per day or more in hot weather); electricity for lighting and pumps with a back-up plan.
5. Climate and orientation: moderate temperature, good natural ventilation and protection from strong winds, hail and heavy rain; houses oriented east-west so that sun does not enter the sides.
6. Environment and legal: drainage and manure/ waste disposal without polluting streams; clearance from the Dzongkhag, agriculture/ livestock and environment authorities.', null, '[{"point": "Site and land: well-drained, gently sloping, slightly raised, non-flood, enough area with room to expand, soil type, not near marshy land", "marks": 2}, {"point": "Isolation and biosecurity: away from other poultry farms, hatcheries, slaughter houses, markets, wildlife/ migratory bird areas and residential areas (at least 500 m-1 km), downwind of settlements", "marks": 3}, {"point": "Access: motorable road for feed, eggs and inputs, closeness to market, veterinary services, labour", "marks": 2}, {"point": "Services: reliable water (quality, quantity), electricity, drainage and waste disposal, climate (temperature, wind, rain), orientation of houses east-west, environmental clearance", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case1', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 1: Setting up a poultry layer farm (location and housing)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

2. Describe the critical factors to be considered in building a deep litter system of housing, including floor space, design of house, ventilation, insulation and lighting. (10 marks)', 'A deep litter house for layers should be built as follows:
Floor space: about 1.5-2 square feet (0.14-0.18 m2) per layer, i.e. about 5-6 birds per square metre; for 500-1000 birds a house of about 75-180 m2 is needed. Over-crowding causes stress, cannibalism and disease.
Design: the long axis east-west; width not more than 9-10 m for good natural ventilation, length as required; height of about 2.5-3 m at the eaves; a low side wall (30-45 cm) with wire mesh above up to the roof; a raised, rat-proof concrete floor that is easy to clean; a gable roof with a good overhang to keep out rain (GCI sheet or other material); a covered verandah/ foot bath at the entrance; a litter depth of 8-10 cm (rice husk, wood shavings or saw dust) which is turned and kept dry.
Ventilation: open wire-mesh sides with adjustable curtains and a ridge opening so that hot air and ammonia escape without draughts.
Insulation: Lhuentse is cold in winter, so use roof insulation (false ceiling, thatch, straw or bamboo mats), side curtains and the sun-facing sides open in the day, to keep the temperature of about 18-24 C.
Lighting: layers need 14-16 hours of light a day (natural plus artificial); give about 10 lux (a 15-40 W bulb for every 10-12 m2, hung about 2-2.5 m above the floor); increase day length gradually and never reduce it during lay; use a timer.', null, '[{"point": "Floor space: layers about 1.5-2 sq ft (0.14-0.18 sq m) per bird in deep litter (about 5-6 birds per sq m); 500-1000 birds needs about 75-180 sq m; stocking density not too high", "marks": 2}, {"point": "Design: long axis east-west, width 7-9 m (max 10 m), length as needed, height 2.5-3 m at the eaves, 3.5-4 m ridge, low walls 0.3-0.5 m with wire mesh to the roof, concrete/ rat-proof floor raised 30-45 cm, litter 8-10 cm (rice husk, saw dust, wood shavings), roof with overhang", "marks": 3}, {"point": "Ventilation and insulation: open sides with wire mesh and curtains to adjust, ridge ventilation, roof insulated (thatch, bamboo, false ceiling) in cold Lhuentse winter, curtains, avoid draughts; ammonia low", "marks": 3}, {"point": "Lighting: 14-16 hours of light a day for layers (natural + artificial), about 1 W per sq ft/ 10 lux; gradual increase, no decrease; bulbs 2.5 m high", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case1', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Setting up a poultry layer farm (inputs, biosecurity and vaccination)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

3. Describe the various inputs required, including equipment, for setting up a layer farm and their dimensions/ specifications/ spacing. (10 marks)', 'Inputs for a 500-1000 bird layer farm:
- Birds: day-old chicks or point-of-lay pullets from a reliable, disease-free source (about 10% extra for mortality).
- Feed: chick starter (0-8 weeks), grower (8-18 weeks) and layer mash with 16-18% protein and calcium; feed store; about 100-120 g per bird per day for layers.
- Water: clean drinking water, about 250 ml/ bird/ day; water tank.
- Health inputs: vaccines, dewormers, antibiotics, vitamins, disinfectants; litter material; records and egg trays.
Equipment and spacing: feeders - about 10 cm of linear feeder space per adult bird (or one hanging tube feeder of 30-40 cm diameter for 20-25 birds); drinkers - about 2.5 cm of linear trough space or one bell drinker for every 50-60 birds or one nipple for 8-10 birds, at back height of the birds; nest boxes - one for every four to five hens, about 30 cm x 30 cm x 30 cm, placed along the wall; perches optional; brooder - a hover or infrared lamp (about 1 W per chick, or 250 W lamp for 50-100 chicks), a brooder guard (cardboard or wire 45 cm high) with about 1.2-1.5 m diameter for 300 chicks; thermometer, curtains, foot bath at the door, weighing scale, egg trays and a clean egg storage room.', null, '[{"point": "Inputs: day-old/ point-of-lay pullets from good source, feed (chick, grower, layer), water, medicines/ vaccines, litter, disinfectants, labour, electricity, records", "marks": 3}, {"point": "Equipment (feeders): tube/ trough feeders about 10 cm (4 in) of feeder space per bird (1 hanging tube feeder of 25 cm diameter per 20-25 birds); drinkers: 2.5 cm per bird, 1 bell drinker per 50-60 birds or nipple 1 per 8-10 birds; nest boxes 1 per 5 hens, about 30 x 30 x 30 cm", "marks": 4}, {"point": "Brooder: brooder/ heater, hover or infrared bulb (about 1 W per chick), brooder guard 45 cm high 1.2-1.5 m diameter for 300 chicks, thermometer, curtains; others: egg trays, weighing scale, perches, foot bath, feed store, egg storage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case2', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 2: Setting up a poultry layer farm (inputs, biosecurity and vaccination)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

4. What biosecurity and sanitary measures would you recommend to prevent occurrence of diseases in the farm? Also comment on the vaccination schedule you would recommend for a layer farm. (10 marks)', 'Biosecurity and sanitary measures: put the farm behind a fence with a single entrance and a foot bath or disinfectant mat; allow only essential visitors and vehicles, who must change clothes and boots; do not allow staff to keep other birds; make houses bird-, rodent- and wild-animal-proof and control flies, dogs and cats; follow the all-in-all-out system and keep chicks, growers and layers separate; quarantine and examine any new birds; do not share equipment with other farms; provide clean, chlorinated water and feed free of mould and storage pests; collect and dispose of dead birds by burning or deep burial, compost manure properly; clean and disinfect houses and equipment between flocks and leave the house empty for at least 2 weeks; manage litter to keep it dry; keep records of mortality, feed and production; monitor the flock and report unusual deaths early to the veterinary office.
Vaccination schedule (to be confirmed with the local veterinary office): Marek''s disease vaccine at day one (hatchery); Newcastle disease (F1/ Lasota) at day 5-7, a second dose at 3-4 weeks and a booster at 8-10 weeks, with a killed oil-emulsion vaccine before the start of lay (16-18 weeks) and boosters every 3-4 months; infectious bursal disease at day 10-14 with a booster at 21-28 days; fowl pox at 8-10 weeks; and deworming and coccidiosis control as needed.', null, '[{"point": "Biosecurity: restrict visitors and vehicles, foot bath, change clothes, fenced farm, bird/ rodent/ wild bird proof, all-in-all-out, separate age groups, quarantine of new birds, no sharing of equipment, clean feed and water, proper disposal of dead birds and manure, dog/ cat control", "marks": 4}, {"point": "Sanitation: cleaning and disinfection between batches (formalin, iodophor), litter management, fumigation, vermin control, record keeping, regular health monitoring, early reporting", "marks": 2}, {"point": "Vaccination: Marek''s day 1 (hatchery); Newcastle disease (Lasota/ B1) day 5-7, 3-4 weeks, then booster at 8-10 weeks and killed vaccine before lay at 16-18 weeks and every 3 months; IBD at day 10-14 and 21-28; fowl pox 8-10 weeks; (infectious bronchitis); deworming", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case2', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Setting up a poultry layer farm (brooding and common diseases)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

5. Artificial brooding is a vital component of any organised poultry farm. Describe how you will prepare the brooder house before the arrival of the day-old chicks. (10 marks)', 'Preparing the brooder house: (1) Remove all old litter and dust, scrub the floor, walls, roof and equipment with detergent, wash and let dry, then disinfect with a suitable disinfectant (formalin, iodophor or quaternary ammonium); fumigate if possible and leave the house empty for about two weeks; control rats and insects; repair broken wire, doors and curtains. (2) Spread 5-8 cm of clean, dry litter (rice husk or wood shavings) and cover it with paper for the first days. (3) Put up the brooder guard (about 45 cm high, a circle of 1.2-1.5 m for 300 chicks) and curtains to prevent draughts. (4) Install the heater/ hover or infrared lamps 48 hours before arrival and pre-heat the house so that the temperature at chick level is 32-35 C on day one (reduced by about 3 C a week), with about 60-70% humidity; place thermometers. (5) Place chick feeders (trays, newspaper) and small drinkers with clean water (add glucose and vitamins), enough space for each chick; give 23 hours of light for the first days. (6) Set up the foot bath, keep vaccines, medicines and record sheets ready. After placing the chicks, watch their distribution: huddling means cold, scattering to the edge means hot.', null, '[{"point": "Clean and disinfect: remove old litter, wash, scrub and disinfect (e.g. formalin/ iodophor), repair, fumigate, leave empty for 2 weeks, control rodents and insects", "marks": 3}, {"point": "Prepare litter 5-8 cm deep of dry husk/ shavings, brooder guard, curtains, spread paper", "marks": 2}, {"point": "Equipment: place brooder/ heater 2 days before, check temperature (about 32-35 C at chick level on day 1, reduce 3 C per week), feeders (chick trays) and drinkers with warm water, light, thermometer, foot bath", "marks": 3}, {"point": "Pre-heat house for 24-48 hours, get vaccines and medicines ready, records; chicks placed and observed (spread of chicks shows comfort)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case3', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 3: Setting up a poultry layer farm (brooding and common diseases)
To reduce the negative trade balance, the government launched the economic stimulus plan (ESP) with about Nu 5 billion to be injected into the economy. The Department of Livestock facilitates the setting up of livestock farms under the ESP, so as to contribute to self-sufficiency in livestock products and alleviate poverty, especially in rural areas. Farmers can get funds through the Business Opportunity and Information Centre (BOIC) at very low interest. As the newly appointed Veterinary Officer at Lhuentse Dzongkhag you are approached by farmers who want technical advice on their proposals to set up poultry layer farms (500-1000 bird capacity). You have to review and analyse all technical requirements for setting up and operating a poultry layer farm so the farmers understand them before they decide to venture into the business. In this context answer the following questions.

6. Describe the clinical signs, post mortem lesions and prevention measures for coccidiosis and Newcastle disease. (10 marks)', 'Coccidiosis (caused by Eimeria species) - clinical signs: mainly in chicks 3-8 weeks old - droopiness, ruffled feathers, huddling, loss of appetite and poor growth, blood-stained or brown watery diarrhoea (soiled vents), pale comb from anaemia, and deaths. Post-mortem lesions: in caecal coccidiosis (E. tenella) the caeca are swollen, filled with blood and later with a cheesy core; in the small intestine (E. necatrix, E. maxima) there is thickening, ballooning, petechial haemorrhages and white spots, with mucus and blood in the intestinal content. Prevention: keep litter dry and clean, avoid overcrowding and wet drinkers, all-in-all-out management, give a coccidiostat in feed or water (e.g. amprolium, toltrazuril as per label), use coccidiosis vaccines where available, good nutrition and treat early with anticoccidials.
Newcastle disease (a paramyxovirus) - clinical signs: sudden deaths, greenish-white watery diarrhoea, gasping, coughing and nasal discharge, drowsiness, swollen eyelids, nervous signs (twisting of the neck, paralysis, circling), and a sharp drop in egg production with soft-shelled eggs. Post-mortem lesions: haemorrhages at the tips of proventricular glands, haemorrhagic and necrotic ulcers in the intestine and caecal tonsils, tracheal haemorrhages and congestion. Prevention: regular vaccination (Lasota/ B1 live vaccines and killed oil-emulsion booster), strict biosecurity and quarantine, no contact with wild or backyard birds, and prompt reporting of outbreaks with disposal of dead birds.', null, '[{"point": "Coccidiosis (Eimeria): clinical - bloody or brown diarrhoea (caecal), droopiness, ruffled feathers, poor growth, high mortality in 3-8-week-old chicks; PM: thickened caeca filled with blood/ cheesy core (E. tenella), thickened ballooned intestine with petechiae/ pale areas; prevention: dry litter, good hygiene, coccidiostats (amprolium/ toltrazuril) in feed or water, vaccines, avoid overcrowding", "marks": 5}, {"point": "Newcastle disease: clinical - sudden death, greenish watery diarrhoea, respiratory distress (gasping, cough), nervous signs (twisting of neck, paralysis), drop in egg production; PM: haemorrhagic lesions at the proventriculus tips and intestinal (caecal tonsil) lesions, tracheal haemorrhages; prevention: vaccination (Lasota/ B1, killed vaccine), biosecurity, quarantine, report outbreaks", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case3', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C3Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C3Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 4: Foot and mouth disease (vaccination and border control)
Foot and Mouth Disease (FMD) is one of the most economically important diseases in Bhutan; it affects cloven-footed domestic animals and has serious socio-economic implications. About 90% of Bhutanese livestock farmers rear cattle for their sustenance and income, so the government gives high importance to its prevention and control. As a veterinarian in the district veterinary hospital, you are required to lead the FMD prevention and control programme in the district in accordance with the National FMD control plan developed by the Department. In this context answer the following questions.

1. Recommend a vaccination schedule for the prevention of FMD in cattle at the National Jersey Breeding Centre, Samtse, using the oil-adjuvant trivalent FMD vaccine (Raksha Ovac) produced by Indian Immunologicals. (10 marks)', 'I would use the oil-adjuvant inactivated trivalent vaccine (types O, A and Asia 1; Raksha Ovac) according to the manufacturer''s label and the National FMD control plan: dose about 2 ml per animal by deep intramuscular injection (check the label for the volume for cattle), kept at 2-8 C and never frozen, shaken before use, one sterile needle for each animal.
Schedule: vaccinate the whole herd at the same time - calves for the first time at about 3-4 months of age (earlier if maternal antibody is low), with a booster 3-4 weeks after the first dose, then revaccinate every six months (as recommended for oil-adjuvant vaccine in endemic areas) so that antibody titres stay protective; adult cows, heifers and bulls are vaccinated twice a year; time one round before the high-risk season. All animals must be identified and the dates recorded; only healthy animals are vaccinated; new arrivals are quarantined and vaccinated; the cold chain must be kept; and antibody response can be checked by serology (SPCE) a month after vaccination. Biosecurity (restricting visitors, disinfecting vehicles) should continue alongside vaccination.', null, '[{"point": "Vaccine: inactivated trivalent (O, A, Asia 1) oil adjuvant; dose 2 ml (check label) deep intramuscular, store 2-8 C, do not freeze", "marks": 3}, {"point": "Schedule: calves primary at 3-4 months (or about 4 months), booster 3-4 weeks later, then six-monthly boosters (or per label) to all animals (cows, bulls, heifers); whole herd vaccinated at the same time; pregnant animals can be vaccinated", "marks": 4}, {"point": "Good practice: cold chain, one needle per animal, records and tags, healthy animals only, serological check of response (NSP/ SPCE), vaccination before the high-risk season, biosecurity at farm", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case4', 1, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C4Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Question 4: Foot and mouth disease (vaccination and border control)
Foot and Mouth Disease (FMD) is one of the most economically important diseases in Bhutan; it affects cloven-footed domestic animals and has serious socio-economic implications. About 90% of Bhutanese livestock farmers rear cattle for their sustenance and income, so the government gives high importance to its prevention and control. As a veterinarian in the district veterinary hospital, you are required to lead the FMD prevention and control programme in the district in accordance with the National FMD control plan developed by the Department. In this context answer the following questions.

2. As per research by NCAH Serbithang, FMD is more prevalent in sub-districts bordering India and in districts where cattle migration is very active. What could be the possible reasons for this, and what preventive measures do you recommend to mitigate this issue? (10 marks)', 'Possible reasons: Bhutan''s southern border with India is long and porous, and FMD is endemic in the neighbouring Indian states, so infected cattle and their products can cross by natural or illegal movement; stray and village cattle from India mix with Bhutanese cattle at common grazing and watering points; in districts with cattle migration (transhumance - herds moved seasonally between high and low altitude pastures and in the southern foothills in winter) animals from many herds mix, share pasture, water and shelters, and carry the virus from one place to another; vaccination coverage and herd immunity may be low in migratory and border herds; markets and trade, vehicles and people also carry the virus; and quarantine and surveillance at border points is limited.
Recommended measures: strengthen vaccination of border-area and migratory herds (including ring vaccination and vaccinating before the animals move); control of animal movement with check posts, movement permits and health certificates and quarantine of imported or returning animals; stricter control of illegal import and of animal products from infected areas; active surveillance and quick reporting and response to outbreaks; farmer awareness about reporting and keeping sick animals separate; coordination with Indian veterinary authorities on joint vaccination and information sharing; controlled grazing and separate camps for migratory herds; and disinfection of vehicles and premises.', null, '[{"point": "Reasons: porous border and illegal/ uncontrolled movement of cattle and animal products from India (where FMD is endemic), migratory herds (transhumance, winter grazing in southern foothills, mixing of herds with Indian stray cattle), common grazing and water points, low immunity/ poor vaccine coverage, trade and markets, contact with infected animals/ vehicles, limited quarantine", "marks": 5}, {"point": "Preventive measures: vaccination of border and migratory herds (ring vaccination), vaccination before migration, check posts and quarantine, movement permit and health certificate, surveillance and early reporting, awareness, cross-border coordination with Indian authorities, controlled grazing, disinfection, ban on import of animals from infected areas, fencing", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Veterinary Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-vet2015-case4', 2, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'C4Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C4Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the causative agent of bovine mastitis that is typically contagious and spreads at milking?', null, 'Streptococcus agalactiae (like Staphylococcus aureus) lives in the udder and spreads from cow to cow during milking; E. coli is an environmental pathogen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella gallinarum', false, 1), ('B', 'Clostridium tetani', false, 2), ('C', 'Streptococcus agalactiae', true, 3), ('D', 'Escherichia coli', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The virus that causes foot and mouth disease belongs to the family', null, 'FMD virus is an Aphthovirus in the family Picornaviridae; rabies is a Rhabdovirus and Newcastle disease a Paramyxovirus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Picornaviridae', true, 1), ('B', 'Rhabdoviridae', false, 2), ('C', 'Herpesviridae', false, 3), ('D', 'Paramyxoviridae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cattle become infected with liver fluke when they swallow the infective stage of Fasciola, called the', null, 'Fasciola eggs hatch to miracidia, develop in Lymnaea snails and leave as cercariae that encyst as metacercariae on grass; the metacercaria is the infective stage for cattle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Egg', false, 1), ('B', 'Redia', false, 2), ('C', 'Miracidium', false, 3), ('D', 'Metacercaria', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rabies vaccines used for dogs in routine control programmes are mainly', null, 'Modern animal rabies vaccines are inactivated tissue (cell) culture vaccines; they are safe and give protection for a defined period after a booster schedule.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Toxoids', false, 1), ('B', 'Autogenous vaccines', false, 2), ('C', 'Inactivated cell-culture vaccines', true, 3), ('D', 'Live bacterial vaccines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Poisoning of cattle by Lantana camara mainly causes', null, 'Lantana toxins (lantadenes) damage the liver and block bile flow, causing jaundice and photosensitisation of unpigmented skin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haematuria', false, 1), ('B', 'Liver damage with photosensitisation and jaundice', true, 2), ('C', 'Acute respiratory failure', false, 3), ('D', 'Bone fractures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In acute rumen acidosis (grain overload) the rumen pH falls mainly because of accumulation of', null, 'Rapid fermentation of starch by Streptococcus bovis and lactobacilli produces large amounts of lactic acid, so pH falls below 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methane', false, 1), ('B', 'Ammonia', false, 2), ('C', 'Bicarbonate', false, 3), ('D', 'Lactic acid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an anthelmintic of the benzimidazole group?', null, 'Albendazole, fenbendazole and oxfendazole are benzimidazoles; ivermectin is a macrocyclic lactone, levamisole an imidazothiazole and diminazene an antiprotozoal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'veterinary-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Veterinary Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'veterinary-science'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Albendazole', true, 1), ('B', 'Diminazene', false, 2), ('C', 'Levamisole', false, 3), ('D', 'Ivermectin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

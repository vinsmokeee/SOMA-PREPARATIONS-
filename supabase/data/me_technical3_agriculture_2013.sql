-- ME Paper III (Technical, Agriculture): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'agriculture', 'Agriculture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'agriculture') is null then raise exception 'unknown specialisation agriculture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the energy in a food chain originates from', null, 'Green plants capture the sun''s energy by photosynthesis; every other level of the food chain gets its energy from them, so all energy originates from the sun.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The farmer', false, 1), ('B', 'The sea', false, 2), ('C', 'The sun', true, 3), ('D', 'The plant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Weeds compete with crops for resources. They can be controlled by using', null, 'Herbicides kill weeds; insecticides, rodenticides and fungicides act on insects, rodents and fungi.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Herbicide', true, 1), ('B', 'Insecticide', false, 2), ('C', 'Rodenticide', false, 3), ('D', 'Fungicide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a pesticide got into a lake which organism would have the highest residue level?', null, 'Biomagnification: persistent pesticide residues concentrate at each step of the food chain, so the top predator (the fish-eating osprey) has the highest level.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Microscopic animals', false, 1), ('B', 'Osprey', true, 2), ('C', 'Microscopic plants', false, 3), ('D', 'Fish', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fertilisers can get washed into water bodies such as rivers and lakes. This can cause', null, 'Nitrogen and phosphorus washed into water cause algal blooms and oxygen depletion: eutrophication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Eutrophication', true, 1), ('B', 'Bioaccumulation', false, 2), ('C', 'None of above', false, 3), ('D', 'Biodegradation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Normal application rate of sulphur for most crops is', null, 'Typical sulphur applications for most crops are about 10-50 kg S per ha per year (higher only for very demanding crops such as oilseed rape).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0-9 kg/ha/yr', false, 1), ('B', '60-100 kg/ha/yr', false, 2), ('C', '100-150 kg/ha/yr', false, 3), ('D', '10-50 kg/ha/yr', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gypsum is a good source of', null, 'Gypsum is calcium sulphate (CaSO4.2H2O): a source of calcium (and sulphur).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ca', true, 1), ('B', 'K', false, 2), ('C', 'P', false, 3), ('D', 'N', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chemical formula for urea is', null, 'Urea is CO(NH2)2 (46% N); NH4NO3 is ammonium nitrate, (NH4)2SO4 ammonium sulphate and NH3 ammonia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(NH4)2SO4', false, 1), ('B', 'NH3', false, 2), ('C', 'NH4NO3', false, 3), ('D', 'CO(NH2)2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Swede is a kind of', null, 'Swede (rutabaga, Brassica napus var. napobrassica) is a Brassica grown both as a vegetable and as a fodder (root) crop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of above', true, 1), ('B', 'Vegetable crop', false, 2), ('C', 'Fodder crop', false, 3), ('D', 'Brassica species', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lucerne, a fodder legume is also known as', null, 'Lucerne (Medicago sativa) is called alfalfa in North America; triticale is a wheat x rye cereal and leek/ Allium are onion relatives.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'leek', false, 1), ('B', 'allium', false, 2), ('C', 'alfalfa', true, 3), ('D', 'triticale', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hemp (Cannabis sativa) can be grown to produce', null, 'Hemp gives fibre, the plant contains the drug THC, and in Bhutan wild cannabis is traditionally fed to pigs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pig fodder', false, 1), ('B', 'all of above', true, 2), ('C', 'drugs', false, 3), ('D', 'fibre', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Standard error is the standard deviation of', null, 'The standard error is the standard deviation of the sampling distribution of a statistic (e.g. of the sample mean, SE = s/ sqrt n).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The sample', false, 1), ('B', 'None of above', false, 2), ('C', 'The population', false, 3), ('D', 'The sampling distribution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Jatropha is found aplenty in Bhutan’s sub-tropical areas. It is very good for', null, 'Jatropha seeds contain about 30-40% non-edible oil used for biodiesel; the plant is toxic, so not a fodder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Medicinal properties', false, 1), ('B', 'Biofuel production', true, 2), ('C', 'Fodder production', false, 3), ('D', 'Making furniture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A flail is used in the villages for', null, 'A flail (a hinged pair of sticks) is beaten on harvested grain to thresh it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Threshing', true, 1), ('B', 'Sieving flour from coarse grains', false, 2), ('C', 'Drying grains', false, 3), ('D', 'Weeding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The metabolizable energy content of maize grain is in the range', null, 'Maize grain has a metabolisable energy of about 13-14 MJ/kg DM for ruminants, one of the highest of the cereals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12-14 MJ/kg DM', true, 1), ('B', '18-20 MJ/kg DM', false, 2), ('C', '2-4 MJ/kg DM', false, 3), ('D', '6-8 MJ/kg DM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mushrooms are', null, 'Mushrooms are the fruiting bodies of fungi; they have no chlorophyll.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Animals', false, 1), ('B', 'Protozoa', false, 2), ('C', 'Fungi', true, 3), ('D', 'Plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Legumes prefer', null, 'Most legumes and their Rhizobium bacteria do best in near-neutral soil (pH about 6-7); acidity reduces nodulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alkaline soil', false, 1), ('B', 'All of above', false, 2), ('C', 'Acidic soil', false, 3), ('D', 'Neutral soil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The wettest place (receiving highest average rainfall) on Earth is', null, 'Mawsynram in Meghalaya, India holds the official record for the highest average annual rainfall (about 11 870 mm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cherapunji, India', false, 1), ('B', 'Mawsynram, India', true, 2), ('C', 'Emai Shan, China', false, 3), ('D', 'Tutunendo, Colombia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following term is used by opponents of GM food?', null, '''Frankenfood'' (from Frankenstein) is the critical term used by opponents of GM food.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Genetically modified food', false, 1), ('B', 'Nanotechnology food', false, 2), ('C', 'Frankenfood', true, 3), ('D', 'Bioengineered food', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dolly the sheep was the first cloned animal. In which country did this take place?', null, 'Dolly was cloned at the Roslin Institute, Scotland, UK and born in 1996.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Germany', false, 1), ('B', 'UK', true, 2), ('C', 'Japan', false, 3), ('D', 'USA', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Crop harvest index is defined as', null, 'Harvest index = economic (grain) yield / total above-ground biomass.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(Total biomass X grain yield) ÷ harvested area', false, 1), ('B', 'Economic yield ÷ Total biomass', true, 2), ('C', '√Grain yield ÷ (Vegetative yield)2', false, 3), ('D', 'Grain yield per unit area', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write five important features of organic fertilizers.', '1. Natural origin: they come from plant and animal materials - farmyard manure, compost, green manure, crop residues, oil cakes, bone meal.
2. Low and variable nutrient content: they are bulky (e.g. FYM about 0.5% N, 0.2% P2O5, 0.5% K2O), so large quantities are needed and the content varies with the source.
3. Slow release: nutrients become available gradually as micro-organisms decompose them, so the effect lasts longer, with less loss by leaching and a residual benefit for following crops.
4. Balanced supply: they provide N, P, K together with secondary and micronutrients.
5. Soil improvement: the organic matter (humus) improves soil structure, aggregation, aeration, water-holding capacity and cation exchange capacity, buffers soil pH and reduces erosion, and feeds soil micro-organisms and earthworms.
(Also: cheap and available on the farm, recycle wastes, suitable for organic farming; if not well composted they may carry weed seeds and pathogens.)', null, '[{"point": "Any five, 1 mark each: derived from plant/ animal matter (FYM, compost, green manure, oil cakes); low and variable nutrient content (bulky); release nutrients slowly as they decompose (mineralisation), so less leaching and longer effect; supply several macro- and micronutrients together; add organic matter/ humus that improves soil structure, water-holding capacity, aeration and CEC; feed soil micro-organisms and earthworms; buffer soil pH and reduce erosion; cheap/ available on farm and recycle wastes; safe for organic farming; may carry weed seeds/ pathogens if not composted", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In Bhutan farmyard manure (FYM) is an important source of crop nutrients.

a) Mention two factors that determine the nutrient value of FYM. (2 marks)', 'a) The nutrient value of FYM depends on (1) the kind, age and feeding of the animals - well-fed animals given concentrates produce richer dung; (2) the bedding used and whether urine is collected - urine holds much of the N and K; (3) how the manure is stored and handled - in open heaps exposed to sun and rain much N is lost by volatilisation and leaching, while covered pits and good composting conserve nutrients.', null, '[{"point": "Any two, 1 each: kind and age of animal; feed/ diet quality; type and amount of bedding/ litter; whether urine is collected; method and length of storage/ handling (losses by leaching and volatilisation, degree of decomposition)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["2 c): N is given as the key (typical FYM about 0.5% N, 0.2% P2O5, 0.5% K2O; K can be close) - an agriculture officer should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In Bhutan farmyard manure (FYM) is an important source of crop nutrients.

b) Give two methods to reduce the risk of Salmonella infection due to FYM application on pasture or crops. (2 marks)', 'b) (1) Compost or store the FYM properly for several months before use: the heat of a well-made compost heap (above about 55 C) and time kill Salmonella. (2) Leave a long interval between spreading and grazing or harvest, and incorporate the manure into the soil instead of leaving it on the surface; do not use fresh manure on vegetables eaten raw or near harvest.', null, '[{"point": "Any two, 1 each: compost/ store FYM well before use (heat of composting, several months'' storage kills Salmonella); leave a long interval between application and grazing/ harvest; incorporate into the soil rather than spread on top; do not apply fresh manure to crops eaten raw or close to harvest; apply in dry, sunny weather", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["2 c): N is given as the key (typical FYM about 0.5% N, 0.2% P2O5, 0.5% K2O; K can be close) - an agriculture officer should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In Bhutan farmyard manure (FYM) is an important source of crop nutrients.

c) Which element would be found most in cattle manure - N, P or K? (1 mark)', 'c) Nitrogen. Cattle manure contains roughly 0.5% N, 0.2% P2O5 and 0.5% K2O, so N is the largest; phosphorus is the lowest.', null, '[{"point": "Nitrogen (N)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["2 c): N is given as the key (typical FYM about 0.5% N, 0.2% P2O5, 0.5% K2O; K can be close) - an agriculture officer should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s2', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In agriculture, the term cover crop is quite common. Many farmers employ cover crops in their farming system.

a) What is a cover crop? (1 mark)', 'a) A cover crop is a crop grown mainly to cover the soil - between main crops or under them - in order to protect and improve the soil, rather than to be harvested for sale.', null, '[{"point": "A crop grown mainly to cover and protect/ improve the soil (between main crops or under them), not for harvest", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s3', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In agriculture, the term cover crop is quite common. Many farmers employ cover crops in their farming system.

b) Give three functions of a cover crop. (3 marks)', 'b) (1) It protects the soil from erosion by rain and wind; (2) it adds organic matter and improves soil structure, and legume cover crops fix nitrogen while others take up leftover nutrients and stop them leaching; (3) it smothers weeds and conserves soil moisture. (Also: breaks pest and disease cycles and supports soil life.)', null, '[{"point": "Any three, 1 each: protects soil from erosion by rain and wind; adds organic matter and improves soil structure; fixes nitrogen (legumes)/ catches and recycles nutrients, reducing leaching; suppresses weeds; conserves moisture; breaks pest/ disease cycles; supports soil life and biodiversity", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s3', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In agriculture, the term cover crop is quite common. Many farmers employ cover crops in their farming system.

c) Give an example of a suitable cover crop. (1 mark)', 'c) A legume such as cowpea, horse gram, clover, vetch or sunn hemp (or buckwheat, oats or mustard).', null, '[{"point": "Any suitable example: cowpea, soybean, horse gram, clovers, vetch, sunn hemp, Sesbania/ dhaincha, buckwheat, oats, rye, mustard", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s3', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.

a) Soil texture relates to the organic component of the soil. (1 mark)', 'a) False. Soil texture is the relative proportion of the mineral particles - sand, silt and clay - not the organic matter.', null, '[{"point": "False: texture is the proportion of the mineral particles sand, silt and clay", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["4 e) as printed (''Clayey soils are good for crops during drought'') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s4', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.

b) Soil texture can be rapidly determined in the field by hand. (1 mark)', 'b) True. The feel (hand) method - moistening a sample and rubbing it or forming a ribbon between thumb and finger - lets a trained person judge the texture class in a few minutes.', null, '[{"point": "True: the feel (hand/ ribbon) method gives the texture class quickly", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["4 e) as printed (''Clayey soils are good for crops during drought'') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s4', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.

c) Applying lime to soil decreases soil pH. (1 mark)', 'c) False. Lime (calcium carbonate) neutralises soil acidity and raises the pH.', null, '[{"point": "False: lime (CaCO3) neutralises acidity and raises pH", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["4 e) as printed (''Clayey soils are good for crops during drought'') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s4', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.

d) Most soils of Bhutanese farms are deficient in phosphorus. (1 mark)', 'd) True. Most Bhutanese farm soils are acidic and low in available phosphorus (P is also fixed by iron and aluminium in acid soils), so P is a common limiting nutrient.', null, '[{"point": "True: Bhutan soils are mostly acidic and low in available phosphorus", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["4 e) as printed (''Clayey soils are good for crops during drought'') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s4', 4, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The knowledge of soil is of primary importance to farmers and agriculture development workers. Write True or False against each of the following statements.

e) Sandy soils hold more plant-available water than loamy soils. (1 mark)', 'e) False. Sandy soils have large pores and drain quickly, so they hold little water; loamy soils hold the most water available to plants.', null, '[{"point": "False: sandy soils have large pores and hold little water; loams hold the most plant-available water", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["4 e) as printed (''Clayey soils are good for crops during drought'') had no clear answer and was replaced by a new statement of the same kind (marked new); 4 d) based on Bhutan soil surveys (low P in most soils) - check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-s4', 5, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan is currently on the fence with regard to joining WTO or not. If you were an advisor to the current government of Bhutan, what will be your recommendation, particularly in the context of agricultural goods? Give justifications for your recommendation.

1. If you were an advisor to the current government of Bhutan, what will be your recommendation on joining the WTO, particularly in the context of agricultural goods? (20 marks)', 'The World Trade Organization (1995) sets binding rules for trade among about 165 members: most-favoured-nation treatment, national treatment, bound (maximum) tariffs and, for farm products, the Agreement on Agriculture (market access, limits on trade-distorting domestic support and export subsidies), plus agreements on sanitary and phytosanitary (SPS) measures and intellectual property (TRIPS). Bhutan applied in 1999 and has been an observer; accession talks have been on hold since about 2008 because of concerns over small farmers, services and culture.
Recommendation (one well-argued view): Bhutan should not rush. It should first strengthen its agriculture and institutions and then join on negotiated terms that suit a small, mountainous least developed country - with high bound tariffs on sensitive food products (rice, maize, dairy, meat, vegetables), freedom to keep input subsidies and support for smallholders allowed to LDCs, a long transition period, and strong SPS and food-safety capacity - while using membership to secure market access for its niche exports (cardamom, potato, apples, mandarins, organic and high-value products).
(An answer recommending immediate accession, or staying out, also earns full marks if it is clear and justified.)', null, '[{"point": "Background: WTO rules (most-favoured nation, national treatment, tariff binding, Agreement on Agriculture - market access, domestic support, export subsidies; SPS and TRIPS); Bhutan applied in 1999, observer, accession on hold", "marks": 6}, {"point": "A clear recommendation (join, join later/ with conditions, or stay out) stated for agricultural goods", "marks": 6}, {"point": "Conditions/ negotiating position: LDC special and differential treatment, bound tariffs high enough, protection for sensitive products (rice, dairy, meat), SPS standards, GI/ organic branding, transition period, readiness of institutions", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s WTO status (applied 1999, observer, accession on hold since about 2008) and the rules quoted are given in general terms: an officer should check them. Either recommendation earns full marks if well justified."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-case1', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan is currently on the fence with regard to joining WTO or not. If you were an advisor to the current government of Bhutan, what will be your recommendation, particularly in the context of agricultural goods? Give justifications for your recommendation.

2. Give justifications for your recommendation. (30 marks)', 'Why join (in time):
1. Market access: WTO membership gives rule-based, non-discriminatory access to many markets and lower tariffs for Bhutan''s exportable farm products - cardamom, potato, mandarin, apples, areca, ginger and organic/ niche goods such as red rice and cordyceps.
2. Security and fairness: trade disputes can be taken to the dispute settlement system; small countries are protected from arbitrary restrictions.
3. Investment and inputs: predictable rules attract investment in agro-processing; cheaper imported inputs and technology.
4. Assistance and flexibility: LDCs receive special and differential treatment, longer transition periods and technical help (e.g. for SPS standards).
Why caution:
1. Competition: Bhutanese farms are small, on steep land and with high costs; cheap rice, vegetables, dairy and meat from large producers could undercut farmers and increase fallow land and rural-urban migration.
2. Policy space: WTO rules restrict trade-distorting support and require bound tariffs; Bhutan needs to support farmers (inputs, irrigation, fencing, prices) to pursue food self-sufficiency and GNH.
3. Standards and intellectual property: meeting SPS requirements, plant variety protection and other commitments needs laboratories, laws and skilled staff that are still limited.
4. Limited gain: most of Bhutan''s farm trade is with India, already duty-free under the bilateral trade agreement, so extra market access gains are modest compared with the cost of accession.
Balance: because the benefits for agriculture are mainly long-term while the risks fall on small farmers now, Bhutan should first raise productivity, standards (BAFRA, SPS labs), value addition and branding (organic, GI), then join on negotiated terms that keep protection for sensitive products and LDC flexibilities. This protects food security and farmers while opening markets for its niche exports.', null, '[{"point": "Benefits of joining: secure rule-based market access and lower tariffs for exports (cardamom, potato, oranges, apples, organic/ niche products), dispute settlement, credibility for investment, technical assistance, cheaper inputs, policy discipline", "marks": 10}, {"point": "Risks for agriculture: smallholders on steep land cannot compete with cheap imports from India/ abroad; limits on subsidies and protection; SPS and TRIPS costs (seed/ plant variety rules); food self-sufficiency and GNH concerns; weak institutions; high cost of accession commitments", "marks": 10}, {"point": "Bhutan context and balance: most trade already duty-free with India under the bilateral agreement; LDC flexibilities; need for capacity, standards, value addition; justified conclusion consistent with the recommendation", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan''s WTO status (applied 1999, observer, accession on hold since about 2008) and the rules quoted are given in general terms: an officer should check them. Either recommendation earns full marks if well justified."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-case1', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
In Bhutan nowadays cases of wild animals like monkeys, wild boars or elephants attacking crops; and leopards and tigers preying on domestic animals are all too common issues in the rural areas. The food security of farmers is threatened.

1. What could be the reasons for this surge in human-wildlife conflict? (15 marks)', '1. More wildlife: Bhutan''s strong conservation policy - over 70% forest cover, more than half the country in protected areas and biological corridors, a ban on hunting and Buddhist values - has allowed populations of wild boar, monkeys, deer, elephants, tigers and leopards to grow.
2. Habitat change: roads, hydropower, settlements and farm expansion fragment forests and cut migration routes (e.g. of elephants in the south); forest fires, invasive plants and changes in natural food supply drive animals to farms.
3. Farms next to forests: most fields border forests, and crops such as maize, rice, potato and fruit are easy, rich food; animals learn to raid them.
4. Rural-urban migration and fallow land: fewer people stay to guard crops, abandoned fields turn to bush that shelters wild animals right next to the remaining fields (gungtong).
5. Livestock practices: cattle and other animals are free-grazed in forests with little herding, and night corrals are weak, so predators take them; fewer guard dogs or herders.
6. Food waste and garbage attract animals near settlements, and climate change shifts the range and food of some species.', null, '[{"point": "Wildlife side: strong conservation laws and protected areas (more than half the country), ban on hunting, forest cover over 70% - wildlife numbers have grown; loss/ degradation of natural food and habitat, corridors cut by roads and settlements; animals learn crop raiding is easy", "marks": 7}, {"point": "Human side: farms next to forests, fields left fallow and villages emptied by migration (forest regrows near fields, fewer people guarding), less herding, free-grazing livestock, crops attractive to wildlife; waste/ garbage", "marks": 6}, {"point": "Climate/ other: changes in food availability, fire, development activities", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The ministry''s measures (fencing, compensation, crop insurance, guarding huts, etc.) are given in general terms: an agriculture officer should check names and dates."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-case2', 1, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
In Bhutan nowadays cases of wild animals like monkeys, wild boars or elephants attacking crops; and leopards and tigers preying on domestic animals are all too common issues in the rural areas. The food security of farmers is threatened.

2. What are your observations with regard to how the Ministry of Agriculture and Forests is dealing with human-wildlife conflict? (15 marks)', 'Measures taken: the ministry adopted a human-wildlife conflict management strategy and, with conservation partners, supported (1) electric (solar-powered) fencing for villages, which has cut crop losses where it is maintained; (2) guard huts, community crop guarding and scaring devices (sirens, lights, firecrackers); (3) compensation or community-based endowment and insurance schemes for livestock killed by predators, with gewog funds; (4) predator-proof corrals and better herding advice; (5) translocation or removal of problem animals in serious cases, and awareness programmes; (6) research and monitoring of conflict hotspots.
Observations: the approach has helped, especially electric fencing, but (1) coverage is limited and many fences fail because of poor maintenance, power or materials and weak community ownership; (2) compensation is slow, partial and covers only some losses, and crop damage is rarely compensated; (3) data on losses are weak, making planning hard; (4) agriculture, livestock and forestry staff do not always work together, and actions are short-term and reactive rather than addressing habitat and land-use causes; (5) farmers still spend many nights guarding fields and some abandon farming. (Since 2023 the work is under the Ministry of Agriculture and Livestock and the Ministry of Energy and Natural Resources; accept the current set-up.)', null, '[{"point": "Measures taken: electric (solar) fencing and later chain-link fencing, guard huts, community-based crop guarding, scaring devices; compensation/ endowment fund and crop/ livestock insurance schemes; predator-proof corrals; relocation of problem animals; awareness; HWC management strategy/ policy", "marks": 8}, {"point": "Assessment: helpful where well maintained (electric fences reduced damage) but coverage limited, maintenance and ownership weak, compensation slow/ low, few data and research, sectors work separately; little attention to landscape-level/ root causes", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The ministry''s measures (fencing, compensation, crop insurance, guarding huts, etc.) are given in general terms: an agriculture officer should check names and dates."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-case2', 2, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
In Bhutan nowadays cases of wild animals like monkeys, wild boars or elephants attacking crops; and leopards and tigers preying on domestic animals are all too common issues in the rural areas. The food security of farmers is threatened.

3. Give your own practical suggestions or ideas to deal with this issue. (20 marks)', '1. Protect crops at cluster level: build solar electric or chain-link fences around whole clusters of fields rather than single plots; form user groups with a maintenance fund and trained caretakers so fences keep working; consolidate scattered fields and encourage group farming inside the fences.
2. Use low-cost deterrents suited to each animal: early-warning alarms and sirens, lights, guard dogs, rotational community guarding; beehive and chilli fences or trenches for elephants; nets and bio-fences (thorny hedges) for monkeys and wild boar.
3. Protect livestock: predator-proof night sheds and corrals, herding and guard dogs, keeping young and weak animals near home, and livestock insurance with quick payment.
4. Change land use near forests: plant crops less liked by wildlife (e.g. chilli, ginger, turmeric, cardamom, tea) at the forest edge; keep a cleared buffer strip; reduce fallow land through leasing or group farming so bush does not grow next to fields.
5. Manage habitat and problem animals: restore food plants and water in forests, keep corridors open, and remove or translocate repeat problem animals within the law.
6. Insurance and compensation: a crop and livestock insurance scheme or endowment fund with simple, fast claims, so farmers do not bear the whole loss.
7. Institutions and knowledge: joint planning by agriculture, livestock and forestry staff with communities; record losses and hotspots with GIS and apps; research on deterrents; awareness for farmers and schools.
8. Alternative incomes: support ecotourism, non-timber forest products and off-farm work in high-conflict areas, so that conservation also benefits the people who live with wildlife.', null, '[{"point": "Crop protection: durable fencing (electric/ chain-link) with community maintenance funds, group/ cluster farming so fences cover more land, guarding and early warning (sirens, bio-fences, chilli/ beehive fences for elephants)", "marks": 6}, {"point": "Livestock protection: predator-proof sheds/ corrals, herding and guard dogs, livestock insurance with fast payment", "marks": 4}, {"point": "Landscape and land use: buffer zones, growing crops less attractive to wildlife near forests, managing fallow land, restoring habitat and food (fruit trees) in forests, corridors, problem-animal management", "marks": 5}, {"point": "Institutions and incentives: crop insurance/ compensation fund, research and data, joint agriculture-forestry plans, community participation, awareness, alternative incomes", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The ministry''s measures (fencing, compensation, crop insurance, guarding huts, etc.) are given in general terms: an agriculture officer should check names and dates."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Agriculture", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-agri2013-case2', 3, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a high-altitude grassland, if snow leopards (the top predator) are removed, what is most likely to happen first?', null, 'Without the predator, the herbivore population is no longer kept in check, so it grows and overgrazes the pasture (a trophic cascade).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nothing changes in the food web', false, 1), ('B', 'Blue sheep numbers fall', false, 2), ('C', 'Grass grows taller because fewer animals graze', false, 3), ('D', 'Numbers of grazing animals such as blue sheep rise and grassland is overgrazed', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A main reason for rotating crops of different families on the same field is to', null, 'Pests, diseases and weeds that depend on one host build up under continuous cropping; changing the crop family starves them out (rotation also improves soil fertility and yield).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keep the same crop''s roots in the same soil layer', false, 1), ('B', 'Break the life cycles of pests and diseases specific to one crop', true, 2), ('C', 'Increase soil salinity', false, 3), ('D', 'Avoid the use of any fertiliser for ever', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a ''beneficial element'', essential only for some plants (e.g. some C4 and salt-tolerant species), rather than for all plants?', null, 'Sodium is essential only for some C4 and CAM/ halophytic species; N, K and Mg are essential for all plants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magnesium', false, 1), ('B', 'Potassium', false, 2), ('C', 'Sodium', true, 3), ('D', 'Nitrogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which element was the most recent to be accepted as an essential plant nutrient (in 1987), being needed for the enzyme urease?', null, 'Nickel was shown to be essential in 1987 (Brown, Welch and Cary, barley); it is part of urease, which breaks down urea in plants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boron', false, 1), ('B', 'Zinc', false, 2), ('C', 'Iron', false, 3), ('D', 'Nickel', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Coppicing is a tree management system in which', null, 'In coppicing, broadleaved trees (willow, poplar, alder, many fodder trees) are cut back to a stump that sends up new shoots, harvested in a cycle of a few years.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only the side branches are pruned and the main stem is left', false, 1), ('B', 'Trees are uprooted and replanted elsewhere', false, 2), ('C', 'Trees are cut near ground level and allowed to regrow shoots from the stump', true, 3), ('D', 'Seedlings are grown in containers before planting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Secondary salinisation of irrigated farmland is mainly caused by', null, 'Poorly drained irrigation lifts saline groundwater; evaporation then concentrates salts in the topsoil. Good drainage and leaching prevent it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Irrigation without adequate drainage, which raises the water table so that salts are left at the surface as water evaporates', true, 1), ('B', 'Adding compost', false, 2), ('C', 'Growing legumes', false, 3), ('D', 'Mulching with straw', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Cartagena Protocol is an international agreement on', null, 'The Cartagena Protocol on Biosafety (2000, under the Convention on Biological Diversity) governs the movement of living modified (GM) organisms between countries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Protection of the ozone layer', false, 1), ('B', 'Trade in endangered species', false, 2), ('C', 'The safe transfer, handling and use of living modified organisms (biosafety)', true, 3), ('D', 'Climate change and greenhouse gas emissions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

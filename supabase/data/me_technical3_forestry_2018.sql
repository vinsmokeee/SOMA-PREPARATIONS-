-- ME Paper III (Technical, Forestry): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'forestry', 'Forestry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'forestry') is null then raise exception 'unknown specialisation forestry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which two plant species of Thymelaeaceae family are used as raw materials for paper making?', null, 'Daphne bholua and Edgeworthia gardneri (Thymelaeaceae) provide the bark fibre for traditional Bhutanese paper (dey-sho).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Daphne bholua and Edgeworthia gardneri', true, 1), ('B', 'Edgeworthia gardneri and Symplocos paniculata', false, 2), ('C', 'Daphne bholua and Lyonia ovalifolia', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Flowers having stamens, pistils, petals and sepals are', null, 'A complete flower has all four whorls: sepals, petals, stamens and pistil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incomplete flower', false, 1), ('B', 'Perfect flower', false, 2), ('C', 'Complete flower', true, 3), ('D', 'Imperfect flower', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan is located along the humid East Himalayan Range covering sub-tropical forest type in the Southern Foothills to Alpine type in the Northern High Himalayas. Which one of the following tree species belongs to the Dipterocarpaceae family of a tropical origin found in the Southern Foothills?', null, 'Shorea robusta (sal) belongs to Dipterocarpaceae and grows in the southern foothills; teak is Lamiaceae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alstonia', false, 1), ('B', 'None of the above', false, 2), ('C', 'Tectona grandis', false, 3), ('D', 'Shorea robusta', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The geographic source or origin of the seed or any reproductive material is termed as', null, 'Provenance is the geographic origin of seed or other reproductive material.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provenance', true, 1), ('B', 'Clone seed', false, 2), ('C', 'Seed orchard', false, 3), ('D', 'Seed origin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT the beneficial effect of mulching in the forest nursery?', null, 'Mulch helps seedlings; suppressing seed development is not a benefit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Suppresses the development of desired tree seeds.', true, 1), ('B', 'Lessens both the frequency of watering and amount of water required.', false, 2), ('C', 'Prevents cracking or hardening of the soil surface.', false, 3), ('D', 'Prevents sown seeds from being exposed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following pine species is exotic to Bhutan?', null, 'Pinus wallichiana (excelsa), P. roxburghii and P. bhutanica are all native to Bhutan, so none of the listed pines is exotic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pinus bhutanica', false, 1), ('B', 'Pinus roxurghii', false, 2), ('C', 'Pinus excelsa', false, 3), ('D', 'None of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the following different pines found in Bhutan, which pine is mainly used for the extraction of resin?', null, 'Chir pine (Pinus roxburghii) is the pine tapped for resin in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pinus patula', false, 1), ('B', 'Pinus roxburghii', true, 2), ('C', 'Pinus wallichiana', false, 3), ('D', 'Pinus bhutanica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Royal Society for Protection of Nature (RSPN) is a Non-Governmental Organization established in the year 1987 with the objective to conserve Bhutan’s unique environment. Critically endangered White-bellied Heron (Ardea insignis Hume) is one of the priority bird species that the RSPN is protecting. What is the main reason for protecting White-bellied Heron?', null, 'The white-bellied heron is critically endangered because its population is very small and still declining.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Population is significantly decreasing.', true, 1), ('B', 'Socially and culturally important.', false, 2), ('C', 'Declining of habitats due to developmental activities.', false, 3), ('D', 'Rampant poaching by the locals.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Day of Forest 2018 was celebrated around the world with the theme...', null, 'The theme of the International Day of Forests 2018 was Forests and Sustainable Cities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forests and Clean Environment', false, 1), ('B', 'Forests and Water', false, 2), ('C', 'Forests and Energy', false, 3), ('D', 'Forests and Sustainable Cities', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'World Rangers Day is celebrated worldwide to commemorate Rangers killed or injured in the line of duty and to celebrate the work Rangers do to protect the planet’s natural treasures and cultural heritage. When is World Ranger Day celebrated?', null, 'World Ranger Day is celebrated on 31 July.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'March 22', false, 1), ('B', 'July 31', true, 2), ('C', 'June 5', false, 3), ('D', 'March 21', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Three pilot schemes of payment for environmental services (PES) are established in the country with the objective to', null, 'Payment for environmental services is meant to benefit both the service providers (upstream) and the users (downstream).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'meet the demand of forest fuelwood.', false, 1), ('B', 'reduce forest fire.', false, 2), ('C', 'benefit both the service providers and users.', true, 3), ('D', 'enhance the forest productivity.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan is considered as one of the watershed located along the Himalayan Range and comprises of numerous watersheds within it. It is an area of', null, 'A watershed is a topographically delineated area drained by a river or river system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Composed of wetland, rivers, springs and lakes.', false, 1), ('B', 'Topo-graphically delineated land drained by a river or river systems.', true, 2), ('C', 'Landform with many water bodies.', false, 3), ('D', 'Forest, land and water bodies.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Social forestry is the practice of forestry on an area outside the forest area for the benefit of the rural and urban communities. The term is coined by', null, 'The term social forestry is credited to J. C. Westoby.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key not verified: Bhutan-specific figure or attribution - a forester must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'J. C. Westoby', true, 1), ('B', 'Roy Calpham', false, 2), ('C', 'Tansley', false, 3), ('D', 'Ernst Haeckel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As the country develops, several developmental activities are implemented without much mitigation measures. However, it is necessary to assess those developmental plans before implementation. One of issue is related to drying up of water sources. What is necessary to reduce such happenings in future for similar developments?', null, 'Mapping aquifers, detailed EIA and stakeholder consultation all help prevent water sources from drying up.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carry out detail environmental impact assessment.', false, 1), ('B', 'Map hydrogeological (aquifer zone) zone.', false, 2), ('C', 'Stakeholder consultation.', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The basic instrument used in measuring tree height during the forest inventory is', null, 'A hypsometer (e.g. Suunto clinometer, Vertex) is the basic instrument for measuring tree height.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypsometer', true, 1), ('B', 'Baltimore stick', false, 2), ('C', 'Diameter tape', false, 3), ('D', 'Digital caliper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following timber species is exotic to Bhutan but widely preferred for its quality?', null, 'Teak (Tectona grandis) is not native to Bhutan; hemlock, larch and sal are native.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tsuga dumosa,', false, 1), ('B', 'Larix griffithii', false, 2), ('C', 'Shorea robusta', false, 3), ('D', 'Tectona grandis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan''s total land area under forest cover stands at 71% (NFI 2016), one of the highest forest covers in the world. On the other hand, some people argue that "more trees mean less water". Should we cut down trees to conserve water? Discuss briefly.', 'No, cutting down trees is not the way to conserve water in Bhutan.
It is true that trees use water: leaves intercept rain and roots transpire it back to the air, and fast-growing exotic plantations (such as eucalyptus or dense pine) can reduce stream flow in some studies.
However, natural forests do much more good than harm for water. The litter layer and root channels make the soil porous, so rain soaks in instead of running off; this recharges groundwater and releases it slowly as spring and stream flow in the dry winter. Forests reduce surface runoff, flash floods, soil erosion and landslides, keep water clean and, in montane areas, capture fog and cloud water. When forests are cleared on steep slopes, rain runs off quickly, springs dry up and rivers carry heavy sediment.
So the right approach is to protect and sustainably manage forests in watersheds and spring sheds, avoid planting water-demanding species near water sources, and restore degraded land - not to cut trees.', null, '[{"point": "Trees use water (interception, transpiration), especially fast-growing exotic plantations - partly true", "marks": 1.5}, {"point": "But forests improve infiltration (litter, roots), recharge groundwater, sustain dry-season spring flow, reduce runoff, floods, erosion and sediment; cloud/ fog interception", "marks": 2.5}, {"point": "Conclusion: do not cut; protect and manage forests for water, avoid water-demanding species near sources, restore degraded watersheds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Environmental Impact Assessment (EIA) is one of the fundamental processes of any development activity. What do you understand by EIA? What are the benefits of EIA? Discuss briefly.', 'EIA is a systematic process of identifying, predicting and evaluating the likely effects of a proposed project (such as a road, hydropower plant or mine) on the environment and on people, before approval is given. It also proposes measures to avoid, reduce or compensate for the harm and a plan to monitor it. In Bhutan it is required by law for projects above set thresholds, and an environmental clearance is needed before work starts.
Benefits: (i) it improves project design and site choice by finding problems early; (ii) it reduces or prevents environmental damage such as loss of forest, landslides, drying of springs and pollution; (iii) it saves money by avoiding costly repairs and delays later; (iv) it ensures that land, water and other resources are used efficiently; (v) it gives decision makers reliable information and involves local people through consultation; (vi) it helps meet national laws and international commitments; and (vii) it supports sustainable development.', null, '[{"point": "EIA: a systematic process of identifying, predicting and evaluating the likely environmental (and social) impacts of a proposed project before decisions are made, and proposing mitigation and monitoring", "marks": 2.5}, {"point": "Benefits: better project design, avoids/ reduces damage, saves cost, efficient resource use, informed decisions, public participation, legal compliance, sustainable development", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan has declared three wetlands of international importance. Name all three sites and say why these sites were declared wetlands of international importance.', 'The three Ramsar sites of Bhutan (Wetlands of International Importance) are Gangtey-Phobji (Phobjikha) in Wangdue Phodrang, Khotokha in Wangdue Phodrang, and Bumdeling in Trashiyangtse (Bumdeling Wetland Reserve in the Bumdeling Wildlife Sanctuary).
They were declared because they meet Ramsar criteria: they are important wintering or staging habitat of the vulnerable black-necked crane and other threatened or migratory birds; they hold distinctive wetland types (high-altitude marshes, bogs, streams and meadows) with rich plant and animal diversity; they regulate water and feed rivers; and they are tied to the culture and livelihoods of local communities (for example the annual crane festival at Gangtey). Declaration gives them international recognition and a duty to use them wisely.
(Note for editors: sources differ on which site was designated in which year, so the year is not asked.)', null, '[{"point": "Three sites: Gangtey-Phobji (Phobjikha), Khotokha and Bumdeling", "marks": 2}, {"point": "Reasons: they meet Ramsar criteria - winter habitat of the vulnerable black-necked crane and other threatened birds, rich biodiversity and unique wetland types, water regulation, culture and livelihoods", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Ramsar designation details (which sites carry which criterion) written from general knowledge: a forester should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'short_answer', 'Electric fencing is said to be a proven successful technology in addressing human-wildlife conflict in Bhutan. Is it sustainable and advisable to adopt this technology widely in Bhutan? Discuss briefly.', 'Electric fencing has reduced crop damage by wild pig, deer and elephants in many villages, cutting crop loss and the time farmers spend guarding fields at night, and at a modest cost per hectare. But it is not a perfect, stand-alone solution.
Limits: the fence needs regular maintenance (clearing vegetation, repairing wires, batteries or solar panels, earthing), and many fences fail within a few years when nobody is responsible; steep, scattered terraces are hard to fence; long fences can block wildlife movement and fragment habitat; animals such as macaques and monkeys learn to climb or jump it; there is a risk to people and livestock if poorly designed; and it protects crops but not livestock. The cost of fencing a whole country is also high.
Conclusion: it is advisable but not for wide, blanket use. Use it for clustered fields and with an organised user group that owns and maintains it, with training and spare parts; combine it with habitat management, crop choices unattractive to wildlife, guarding, early warning, compensation or insurance and land-use planning.', null, '[{"point": "Advantages: effective against wild pig, deer, monkeys, elephants if maintained; reduces crop loss, guarding labour; cheap per unit", "marks": 1.5}, {"point": "Limits: cost and maintenance (batteries, solar, vegetation touching wire), community management needed, fragments habitat/ blocks wildlife movement, shock risk, fails in steep or dispersed fields, only protects crops", "marks": 2}, {"point": "Conclusion: advisable where fields are in clusters and a group will maintain it, as part of a package (habitat management, crop choice, guarding, insurance)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'passage', 'Case Study I: Pine die-back along the mid-altitudes of the Bhutan Himalayas
Periodic pine die-backs were observed several times in the last few decades, from 1994 to 2018, along the mid-altitudes of the dry river valleys of the Bhutan Himalaya, mainly affecting Pinus wallichiana (blue pine). Initial investigations focused on the biotic factors of the die-back and ruled out any entomological or pathological association. Later research focused on the abiotic factors, mainly rainfall, temperature and soil moisture.
The adverse environmental conditions found to be the possible factors causing pine die-back in the plantation forest are a low soil moisture content (6%), a high evapotranspiration ratio (1.4) and a low aridity index (24.7).
Plantations were carried out several times by both the Field Divisions and the Research Centre along the same site to revegetate the open areas.

As a trained technical expert in forest management, how will you manage the affected forest (pine die-back) to prevent it from further dying? (25 marks)', 'As a forest manager I would take these steps.
1. Diagnose and monitor: map the die-back area and its severity (age, slope, aspect, soil depth) and set up permanent monitoring plots with rain gauges and soil-moisture and temperature records. Since insects and diseases were ruled out, I would confirm that drought stress (low soil moisture 6%, evapotranspiration ratio 1.4, low aridity index 24.7) is the cause.
2. Sanitation and protection: remove dead and dying trees for local use where permitted, because dead pine is a fire hazard; make fire lines and keep watch in the dry season; stop grazing, lopping and fuelwood cutting in the stand so soil cover and seedlings survive.
3. Reduce water stress on the surviving trees: thin over-dense stands so fewer trees share the limited water, weed around trees, mulch with litter or grass, and build soil and water conservation works such as contour trenches, half-moon pits and small ponds to hold monsoon water.
4. Regenerate: encourage natural regeneration under healthy seed trees; underplant or enrich with drought-tolerant native species, in mixtures rather than pure blue pine stands; use seed from suitable (drier-site) provenances.
5. Adapt the plan: stop repeating blue pine plantations on the same dry sites; work with the Research Centre and local communities; and review results each year (adaptive management).
Salvage of useful timber should be allowed under permit so that value is not wasted.', null, '[{"point": "Diagnose and map: survey extent, severity, age, aspect, soil depth and moisture; permanent monitoring plots; weather and soil moisture records; confirm abiotic cause", "marks": 4}, {"point": "Sanitation and fire protection: remove dead and dying trees (fuel, wood use), firebreaks, fire watch; no grazing/ lopping", "marks": 4}, {"point": "Reduce water stress: thin overcrowded stands, remove competing weeds, mulch, soil and water conservation (contour trenches, half-moons, small ponds), protect soil cover", "marks": 6}, {"point": "Regenerate: natural regeneration from healthy seed trees; enrichment/ underplanting with drought-tolerant native species, mixed species; seed from suitable provenances", "marks": 5}, {"point": "Management plan and institutions: restrict further blue pine planting on dry sites, involve communities, research-field division cooperation, adaptive management, report and review", "marks": 4}, {"point": "Short-term emergency salvage use of timber where legal", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case1', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study I: Pine die-back along the mid-altitudes of the Bhutan Himalayas
Periodic pine die-backs were observed several times in the last few decades, from 1994 to 2018, along the mid-altitudes of the dry river valleys of the Bhutan Himalaya, mainly affecting Pinus wallichiana (blue pine). Initial investigations focused on the biotic factors of the die-back and ruled out any entomological or pathological association. Later research focused on the abiotic factors, mainly rainfall, temperature and soil moisture.
The adverse environmental conditions found to be the possible factors causing pine die-back in the plantation forest are a low soil moisture content (6%), a high evapotranspiration ratio (1.4) and a low aridity index (24.7).
Plantations were carried out several times by both the Field Divisions and the Research Centre along the same site to revegetate the open areas.

If the problem is related to the adverse site conditions stated above, is it still beneficial and advisable to carry out extensive plantation in these areas? What alternative measures will you carry out to address the issue of pine dying? (20 marks)', 'No, extensive planting of the same species is not advisable. If the die-back is caused by an unsuitable climate and soil (very low soil moisture, high evaporative demand, low aridity index), more blue pine seedlings will die again, wasting money, labour and seedlings and possibly drying the soil further.
Alternative measures:
(i) Match species to site: choose species that tolerate dry conditions (for example local drought-tolerant pines and broadleaves, shrubs and nitrogen-fixing species), starting with small trials at different aspects and altitudes before scaling up.
(ii) Assisted natural regeneration: protect the site from fire and grazing and help seedlings of species already growing there; natural seedlings are better adapted.
(iii) Improve the site: contour trenches, half-moons, mulch and ground cover to catch rain and cut evaporation; plant on moister, sheltered pockets and north-facing slopes.
(iv) Land-use alternatives: agroforestry, fodder and shrub cover where forest is not suitable.
(v) Research and monitoring with the Research Centre on species, seed sources and climate trends, and involve local communities so plantations are protected.', null, '[{"point": "Not advisable: repeated plantations of the same species on a dry, water-limited site fail; waste money and seedlings; may deplete soil moisture further", "marks": 5}, {"point": "Site-species matching: choose species adapted to dry valleys (drought-tolerant native pines/ shrubs/ broadleaves), small trials first", "marks": 4}, {"point": "Alternatives: assisted natural regeneration, protection/ closure, soil and water conservation, agroforestry or silvopasture, shrubs and grass cover", "marks": 6}, {"point": "Research and monitoring; climate-smart plans; involve communities; limit planting to sheltered sites with better soil moisture", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case1', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study I: Pine die-back along the mid-altitudes of the Bhutan Himalayas
Periodic pine die-backs were observed several times in the last few decades, from 1994 to 2018, along the mid-altitudes of the dry river valleys of the Bhutan Himalaya, mainly affecting Pinus wallichiana (blue pine). Initial investigations focused on the biotic factors of the die-back and ruled out any entomological or pathological association. Later research focused on the abiotic factors, mainly rainfall, temperature and soil moisture.
The adverse environmental conditions found to be the possible factors causing pine die-back in the plantation forest are a low soil moisture content (6%), a high evapotranspiration ratio (1.4) and a low aridity index (24.7).
Plantations were carried out several times by both the Field Divisions and the Research Centre along the same site to revegetate the open areas.

Will you advise planting deciduous broad-leaved species in the affected sites? Please justify your viewpoint. (5 marks)', 'Yes, but only in a careful, tested way. Deciduous broadleaved species shed their leaves in the dry winter and spring, so they lose much less water than evergreen conifers in the driest season; their leaf litter adds organic matter that holds moisture and improves soil. Native species adapted to dry valleys would also add diversity and reduce the risk that one pest or drought kills the whole plantation. I would first test a few native deciduous species in small plots, plant them in mixtures, and protect them from grazing and fire. They are not a guaranteed solution on very thin, dry soils, so site conditions and survival data must guide further planting.', null, '[{"point": "Yes, conditionally: deciduous broadleaves drop leaves in the dry season and so lose less water; native species adapted to dry valleys; litter improves soil moisture and fertility", "marks": 3}, {"point": "Caveats: choose only species proven on such sites, test first, mixed planting, protect from browsing; not a guaranteed fix, depends on soil depth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case1', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II: Human-wildlife conflict in Bhutan
Human-wildlife conflict remains one of the major issues in Bhutan, leading to abandonment of agricultural fields in rural areas. Despite various strategies, the conflict continues to be a major problem for farmers. Farmers experience crop damage and animal depredation by different wildlife species. Wild pig appeared as a major crop raider compared to Assamese macaque, grey langur and barking deer. Predators (cat family) and others are considered a major cause of livestock depredation. According to the State of the Nation report, 70 percent of farmers reported crop damage by wildlife and about 12 percent reported loss of livestock to wildlife. Rural-urban migration is also partly attributed to human-wildlife conflict.
On the other hand, the National Forest Inventory (Vol. 1, 2016) revealed 71% forest cover of the total area of the country, making a suitable habitat for all types of wildlife. Bhutan falls within the High Forest cover, Low Deforestation (HFLD) countries of the world and is eligible for payments for conservation. Bhutan is currently implementing about USD 9 million of REDD+ Readiness grant.

Habitat enrichment is one strategy for conflict control. However, despite the huge forest cover, the conflict still exists in Bhutan. Discuss long-term measures to reduce human-wildlife conflict. (20 marks)', 'Forest cover alone does not stop conflict, because animals still enter fields when forest quality is poor or crops are more attractive than natural food. Long-term measures:
1. Habitat management: improve habitat quality, not just area - enrich forests and meadows with wild food plants and water sources, restore degraded forest, keep biological corridors connected, and control invasive weeds that reduce wild food.
2. Farming and land use: grow crops that animals dislike (for example spices, cardamom, ginger, mustard) in vulnerable fields, keep buffer crops, consolidate and fence compact fields, avoid cultivating right beside forest edges, and improve livestock husbandry with night corrals and herding.
3. Prevention technology: community-managed electric fences, early warning and guarding groups, solar lights and predator-proof sheds.
4. Social and economic measures: compensation or insurance schemes for crop and livestock loss, awareness and training, community participation, and sharing benefits from conservation (ecotourism, payments for ecosystem services, REDD+ conservation finance) so that people tolerate wildlife.
5. Policy and research: land-use planning that avoids new conflict hot spots, keeping a database of conflict cases, monitoring wildlife populations, and reviewing the strategy regularly.', null, '[{"point": "Habitat: improve quality, not just area - enrich with food plants and water, restore degraded forest, biological corridors, control invasive weeds", "marks": 4}, {"point": "Land-use and farming: crop choice (less palatable crops, spices), buffer crops, fenced clusters, land consolidation, livestock management (night corrals, herders), improved husbandry", "marks": 5}, {"point": "Technology and prevention: electric fencing groups, early warning, guarding, solar lights, predator-proof sheds", "marks": 4}, {"point": "Social and economic: compensation/ insurance schemes, community-based management, awareness, benefit-sharing from conservation/ ecotourism, REDD+/ conservation payments", "marks": 4}, {"point": "Policy and research: land-use planning, monitoring of conflict data, research on wildlife populations, adaptive management", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case2', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II: Human-wildlife conflict in Bhutan
Human-wildlife conflict remains one of the major issues in Bhutan, leading to abandonment of agricultural fields in rural areas. Despite various strategies, the conflict continues to be a major problem for farmers. Farmers experience crop damage and animal depredation by different wildlife species. Wild pig appeared as a major crop raider compared to Assamese macaque, grey langur and barking deer. Predators (cat family) and others are considered a major cause of livestock depredation. According to the State of the Nation report, 70 percent of farmers reported crop damage by wildlife and about 12 percent reported loss of livestock to wildlife. Rural-urban migration is also partly attributed to human-wildlife conflict.
On the other hand, the National Forest Inventory (Vol. 1, 2016) revealed 71% forest cover of the total area of the country, making a suitable habitat for all types of wildlife. Bhutan falls within the High Forest cover, Low Deforestation (HFLD) countries of the world and is eligible for payments for conservation. Bhutan is currently implementing about USD 9 million of REDD+ Readiness grant.

What could be the continuing reasons of human-wildlife conflict besides the several measures in place such as electric fencing, guarding, etc.? (20 marks)', 'Even with fences and guarding, conflict continues for several reasons.
(i) Wildlife is increasing and spreading because of Bhutan''s strong protection laws and large forest cover; animals such as wild pig, macaques and tigers/ leopards move into villages and lose their fear of people.
(ii) Habitat quality: degraded, fragmented or invaded forests offer less natural food and water, and crops and livestock are easier and richer food.
(iii) Land-use change: fields abandoned next to forest turn into scrub that hides animals, and new roads, settlements and development push wildlife closer to farms.
(iv) Weak maintenance and labour shortage: electric fences are often left unmaintained and guarding drops because young people migrate to towns, so fields and livestock are left unprotected - and abandonment of fields increases the problem further.
(v) Poor livestock management (free grazing in forest) raises predation.
(vi) Climate change alters food supply and animal movement, and there is limited compensation, awareness, data and coordination among agencies and communities.', null, '[{"point": "Wildlife population increase and range expansion due to strong conservation, wildlife protected by law; animals lose fear of humans", "marks": 4}, {"point": "Habitat degradation, fragmentation, shortage of natural food/ water, invasive plants; forest regrowth next to fields", "marks": 4}, {"point": "Land-use change: farmland left fallow near forest, new roads, settlements and development pushing wildlife into fields; crops attractive and easy food", "marks": 4}, {"point": "Weak maintenance/ implementation of measures: electric fences not maintained, guarding reduces as labour is short (rural-urban migration), poor livestock management", "marks": 4}, {"point": "Climate change, limited compensation/ incentives, limited awareness, lack of data and coordination", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case2', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study II: Human-wildlife conflict in Bhutan
Human-wildlife conflict remains one of the major issues in Bhutan, leading to abandonment of agricultural fields in rural areas. Despite various strategies, the conflict continues to be a major problem for farmers. Farmers experience crop damage and animal depredation by different wildlife species. Wild pig appeared as a major crop raider compared to Assamese macaque, grey langur and barking deer. Predators (cat family) and others are considered a major cause of livestock depredation. According to the State of the Nation report, 70 percent of farmers reported crop damage by wildlife and about 12 percent reported loss of livestock to wildlife. Rural-urban migration is also partly attributed to human-wildlife conflict.
On the other hand, the National Forest Inventory (Vol. 1, 2016) revealed 71% forest cover of the total area of the country, making a suitable habitat for all types of wildlife. Bhutan falls within the High Forest cover, Low Deforestation (HFLD) countries of the world and is eligible for payments for conservation. Bhutan is currently implementing about USD 9 million of REDD+ Readiness grant.

What are your strategies in addressing the issues of increasing human-wildlife conflict in Bhutan? (10 marks)', 'My strategy would be integrated and community-based.
1. Plan: set up a national and local human-wildlife conflict plan using data on conflict hot spots, wildlife numbers and crop and livestock loss; use land-use zoning and keep biological corridors connected.
2. Act locally: organise farmers into groups that own and maintain electric fences and guarding, promote crops unattractive to wildlife and better livestock management (night corrals, herders), and enrich habitat so animals find food in the forest.
3. Reduce the economic burden: provide crop and livestock insurance or compensation and income from conservation, ecotourism and non-wood forest products, funded partly by REDD+ and other payments Bhutan is eligible for as a HFLD country.
4. Build capacity and awareness: train communities and forest staff, share good practices and strengthen cooperation between forestry, agriculture, livestock, local government and communities.
5. Monitor and adapt: record incidents, evaluate which measures work and update the plan regularly.', null, '[{"point": "Integrated national strategy: planning, zoning, corridors, using conflict data; clear responsibility of agencies and communities", "marks": 3}, {"point": "Local measures: community-managed fencing/ guarding, crop choice, livestock husbandry, compensation or insurance", "marks": 4}, {"point": "Use of conservation finance (REDD+, HFLD payments) to support farmers; awareness; monitoring and review", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Forestry", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forest2018-case2', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Growing trees together with agricultural crops or livestock on the same piece of land is called:', null, 'Agroforestry combines trees with crops and/or livestock on the same land.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coppicing', false, 1), ('B', 'Clear felling', false, 2), ('C', 'Agroforestry', true, 3), ('D', 'Afforestation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following measures most directly helps to recharge springs in a catchment?', null, 'Contour trenches and ponds slow runoff and let water soak into the ground, recharging springs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Draining nearby wetlands', false, 1), ('B', 'Paving the catchment with concrete', false, 2), ('C', 'Building contour trenches and recharge ponds', true, 3), ('D', 'Cutting all trees near the source', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Removing the lower branches of a growing tree to produce clean, knot-free timber is called:', null, 'Pruning is the cutting of side branches to improve stem form and give knot-free wood; thinning removes whole trees.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Girdling', false, 1), ('B', 'Pruning', true, 2), ('C', 'Coppicing', false, 3), ('D', 'Thinning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Autecology is the study of:', null, 'Autecology deals with one species and its relation to its environment; synecology deals with communities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The structure of a community', false, 1), ('B', 'Energy flow in a food chain', false, 2), ('C', 'The relationship of a single species with its environment', true, 3), ('D', 'A whole ecosystem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a non-lethal measure used to reduce crop damage by wild animals such as wild pig?', null, 'Electric fencing deters animals without killing them; poisoning and hunting are lethal and illegal for protected species.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poisoning', false, 1), ('B', 'Clearing nearby forest completely', false, 2), ('C', 'Hunting all animals', false, 3), ('D', 'Electric fencing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gas is mainly taken up by growing forests and stored as carbon in wood?', null, 'Trees take in carbon dioxide in photosynthesis and store the carbon in their biomass.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nitrogen', false, 1), ('B', 'Carbon dioxide', true, 2), ('C', 'Oxygen', false, 3), ('D', 'Methane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strips of vegetation left along a stream during logging mainly help to:', null, 'Streamside buffers filter sediment and keep banks stable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Attract pests', false, 1), ('B', 'Protect water quality and stabilise the stream bank', true, 2), ('C', 'Dry out the stream', false, 3), ('D', 'Increase soil erosion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following trees fixes nitrogen with the help of Frankia bacteria and is common in agroforestry in Bhutan?', null, 'Alder (Alnus nepalensis) has root nodules with Frankia that fix atmospheric nitrogen and is widely used in farmland and fallow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quercus griffithii', false, 1), ('B', 'Pinus roxburghii', false, 2), ('C', 'Alnus nepalensis', true, 3), ('D', 'Picea spinulosa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

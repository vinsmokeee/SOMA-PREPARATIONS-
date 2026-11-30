-- ME Paper III (Technical, Forestry): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'forestry', 'Forestry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'forestry') is null then raise exception 'unknown specialisation forestry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cultivation of forest trees, or woodland management for timber and other wood products is:', null, 'Silviculture is the growing and tending of forest trees for timber and other products.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silviculture', true, 1), ('B', 'Agro-forestry', false, 2), ('C', 'Forest ecology', false, 3), ('D', 'Aviculture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A branch of science which deals with trees and their association with crops, livestock and other non-woody perennials:', null, 'Agroforestry combines trees with crops, livestock and other non-woody perennials on the same land.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plantation forestry', false, 1), ('B', 'Agro-forestry', true, 2), ('C', 'Forest management', false, 3), ('D', 'Forestry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A process used to predict the environmental consequences or effects of a proposed major developmental project and to plan appropriate measures to reduce the effects:', null, 'Environmental impact assessment (EIA) predicts the effects of a project and plans mitigation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Environment and social safeguard systems (ESS)', false, 1), ('B', 'Forest clearance approval', false, 2), ('C', 'Environmental impact assessment (EIA)', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The onset of Monsoon South Asia starts from West to East along the Himalayan Range and Bhutan is located in the midst of eastern Himalayas. The monsoon reaches Bhutan annually in the month of:', null, 'The south-west monsoon usually reaches Bhutan in June.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'July', false, 1), ('B', 'August', false, 2), ('C', 'May', false, 3), ('D', 'June', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan has four major river systems and several smaller tributary rivers and streams. The sources of water feeding into the river system comes from:', null, 'Bhutan''s rivers are fed by glaciers, wetlands and forested watersheds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wetlands', false, 1), ('B', 'All of the above', true, 2), ('C', 'Forest watersheds', false, 3), ('D', 'Glaciers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The evergreen broad-leaved forest constitutes a major forest type of Bhutan. Among the many species of oak (Quercus), one of the following oaks is deciduous and serves as a useful resource for the people:', null, 'Quercus griffithii is a deciduous oak; its leaves are collected as litter and fodder. The other three are evergreen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quercus lanata', false, 1), ('B', 'Quercus lamellosa', false, 2), ('C', 'Quercus griffithii', true, 3), ('D', 'Quercus semecarpifolia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Day of Forests is observed on March 21 every year. The Theme for International Day of Forests of this year (2022) is:', null, 'The 2022 theme was ''Forests and sustainable production and consumption''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forest & Biodiversity', false, 1), ('B', 'Forest and Education', false, 2), ('C', 'Forests and sustainable production and consumption', true, 3), ('D', 'Forest restoration: a path to recovery and well-being', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bark beetle is one of the most destructive forest pests in Bhutan. The outbreak of bark beetle in the mixed conifer forests of Bhutan was reported as early as 1975 from the western part of Bhutan (Schmutzenhofer 1988, Chhetri 1990). The spread of bark beetle infection can be controlled through', null, 'Infested trees must be felled and removed (or debarked) from the site so the beetle broods cannot spread.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'keeping the infected trees in the forest ecosystem.', false, 1), ('B', 'selectively felling the infected trees.', false, 2), ('C', 'burying the infected logs under the soil.', false, 3), ('D', 'felling and extracting the infected trees from the site.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Blue pine and Chir pine are the dominant conifers in the mid dry valleys of the Bhutan Himalayas. These two pines are known to have colonized the disturbed, abandoned and fallow land after the enactment of the Forest Act of 1969. The colonization pattern is called:', null, 'Colonisation of disturbed, abandoned or fallow land (soil already present) is secondary succession.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Secondary succession', true, 1), ('B', 'Regeneration succession', false, 2), ('C', 'Inhibition', false, 3), ('D', 'Primary succession', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A total of 8.61 % of the total land area of Bhutan falls under the biological corridors (BCs) which provides linkages and connectivity between the various protected areas. The 8 BCs were declared as gift to the earth and people of Bhutan in:', null, 'The biological corridors were declared in 1999 as a ''Gift to the Earth''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2001', false, 1), ('B', '1997', false, 2), ('C', '1998', false, 3), ('D', '1999', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dwarf mistletoe (Arceuthobium minutissimum) is a leafless parasitic plant considered to be the smallest known dicotyledonous plant. It very commonly occurs on the following tree species:', null, 'Arceuthobium minutissimum parasitises blue pine (Pinus wallichiana), as the case study also states.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pinus wallichiana', true, 1), ('B', 'Tsuga dumosa', false, 2), ('C', 'Picea spinulosa', false, 3), ('D', 'Pinus roxburghii', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What distinguishes a keystone predator?', null, 'A keystone predator has a large effect on the community relative to its abundance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is extremely abundant.', false, 1), ('B', 'It regulates its prey below the carrying capacity of the habitat.', false, 2), ('C', 'It has a large impact on the community, even though it is not particularly abundant.', true, 3), ('D', 'It is a specialist, meaning that it preys on only one species.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following ecosystems would you expect to have the highest productivity?', null, 'Tropical wet forests have the highest net primary productivity of land ecosystems.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boreal forest', false, 1), ('B', 'Sub-tropical desert', false, 2), ('C', 'Temperate grassland', false, 3), ('D', 'Tropical wet forest', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When forested habitats are fragmented, why does their quality decline?', null, 'Edge effects - windthrow, more light and heat, less humidity and invasion by weeds - all lower habitat quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The edges of the forests are exposed to more sunlight, which increases temperatures and decreases humidity', false, 1), ('B', 'All of the above', true, 2), ('C', 'Weedy species from the deforested areas invade the edge.', false, 3), ('D', 'Trees on the edge of the fragments are frequently blown down', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Biological corridors (BCs) constitute 8.61% of the total land area and connect the protected areas. State 2 reasons why BCs are important.', '1. Movement and dispersal: corridors link the national parks and wildlife sanctuaries so wide-ranging animals such as tigers, elephants, takins and leopards can move between them for food, mates, territory and seasonal migration; without them each protected area becomes an isolated ''island''.
2. Genetic exchange and long-term survival: by allowing gene flow between populations, corridors prevent inbreeding and local extinction of small, isolated populations, and they let species shift their range up or down slopes as the climate changes. (Other valid reasons: they protect forests and watersheds between protected areas and the ecosystem services these provide.)', null, '[{"point": "Reason 1 explained, e.g. allow wildlife (tiger, elephant, takin) to move between protected areas for food, mates and seasonal migration", "marks": 2.5}, {"point": "Reason 2 explained, e.g. gene flow - avoid inbreeding/ isolation of small populations; or resilience to climate change (species shift range); or protect watersheds and ecosystem services", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Payment for environmental services (PES) is adopted as a means to reward upland land managers/ communities for ecosystem services provided. Is this mechanism sustainable?', 'PES is a voluntary arrangement in which the users of an ecosystem service (for example a town''s water users or a hydropower plant downstream) pay the upland communities who manage the land that provides it, on condition that they keep the agreed practices - protecting forests around water sources, controlling grazing, fire and erosion. In Bhutan it has been piloted for drinking-water sources (for example Yakpugang in Mongar).
It can be sustainable if the service is clearly defined and valued, the buyers are willing and able to keep paying (built into water tariffs or hydropower revenue rather than one-off project money), payments are conditional and monitored, benefits are shared fairly within the community, and there is legal and institutional support.
It is not sustainable when it depends on donor funds that end, payments are too small to change behaviour, the link between land use and the service cannot be shown, or transaction costs are high. Stand: PES is sustainable only when designed with a secure, user-based funding source and good governance.', null, '[{"point": "PES explained: voluntary transaction - downstream users (buyers) pay upstream managers (sellers) for a well-defined service, e.g. clean water, conditional on agreed land use", "marks": 1.5}, {"point": "Sustainable when: clear service and users willing to pay, secure long-term funding, conditionality and monitoring, fair benefit sharing, legal/ institutional backing, community ownership", "marks": 2}, {"point": "Limits/ risks: dependence on donor or project funding, low payments, hard to measure service, elite capture, high transaction costs; reasoned stand", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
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
  values ('ME', 'short_answer', 'Define the following terms:

a) Nurse log (2.5 marks)', 'a) A nurse log is a fallen tree trunk that, as it decays, provides a raised, moist and nutrient-rich seedbed on which seedlings (for example hemlock, spruce and fir in moist conifer forests) germinate and grow, away from the competition, thick litter and fungal pathogens of the forest floor. Later the trees may stand in a row on ''stilt'' roots where the log has rotted away.', null, '[{"point": "Fallen, decaying tree trunk that provides a moist, nutrient-rich, raised seedbed for seedlings (e.g. hemlock, spruce, fir regeneration); free of competition and pathogens on the forest floor", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-s4', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms:

b) Primary succession (2.5 marks)', 'b) Primary succession is the development of vegetation on bare ground where no soil or previous community existed - for example bare rock, a fresh glacial moraine, a lava flow or a deep landslide scar. Pioneer species such as lichens and mosses colonise first and slowly build soil; they are followed by herbs, shrubs and finally trees until a stable climax community develops. It is much slower than secondary succession.', null, '[{"point": "Establishment of vegetation on bare, newly exposed ground with no soil or previous life (rock, lava, glacial moraine, landslide scar); pioneers (lichens, mosses) build soil; slow progression to climax", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-s4', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Blue pine forests and its resources.
Blue pine forests are distributed along the mid-altitude temperate forests of Bhutan such as Bumthang, Phobjikha & Khotokha in Wangduephodrang, Thimphu, Paro, Haa and a part of Trongsa & Chukha Dzongkhag covering an area of 800.24 km² (LCMP, 2010). Blue pine forests appear as transitional forest between human use landscape and natural mixed conifer forest, and are monospecific (single species dominant) and occasionally mixed with oak, hemlock, spruce with understory of Lyonia, Rosa, Pieris, Berberis spp etc. Blue pine timbers are one of the most widely used timbers in the construction sector. Ecologically, blue pine regenerates profusely on newly disturbed landscapes and clear-felled sites within its ecological range.
Blue pine is prone to attack by mistletoes such as Arceuthobium minutissimum and Taxillus kaempferi. The mistletoe-infested trees are weakened and are prone to secondary attacks by insects, including bark beetle.

1. What are the silvicultural practices recommended for the improvement of blue pine timber quality? (15 marks)', '1. Regeneration: blue pine is light-demanding and regenerates well on exposed mineral soil, so use small clear-fell, seed-tree or shelterwood coupes and allow dense natural regeneration (or plant seedlings from selected good-quality seed stands). Dense early stocking produces straight stems and natural pruning of lower branches.
2. Tending: weeding and cleaning of shrubs (Lyonia, Pieris, Berberis) in young stands; pre-commercial thinning to remove forked, crooked and suppressed stems; later commercial thinnings to give the best-formed trees space to grow in diameter; artificial pruning of lower branches to produce knot-free timber.
3. Forest health: sanitation and salvage fellings to remove trees infested with dwarf mistletoe (Arceuthobium, Taxillus) and bark beetle-attacked or diseased trees, removing the material from the site; protect stands from fire and heavy grazing, which damage regeneration and cause fire scars and rot.
4. Management: an appropriate rotation age, harvest in planned coupes under a management plan, and careful felling and extraction so remaining trees are not damaged.', null, '[{"point": "Regeneration: natural regeneration on cleared/ disturbed sites (small clear-fell or seed-tree/ shelterwood coupes), dense initial stocking for straight stems and natural pruning; enrichment planting with good seed sources", "marks": 4}, {"point": "Tending: weeding/ cleaning, pre-commercial and commercial thinning to favour best-formed trees, pruning of lower branches for knot-free timber", "marks": 5}, {"point": "Health: sanitation felling and removal of mistletoe-infested, diseased and bark beetle-attacked trees; fire and grazing control", "marks": 4}, {"point": "Rotation/ harvest planning and protection of residual trees during logging", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case1', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Blue pine forests and its resources.
Blue pine forests are distributed along the mid-altitude temperate forests of Bhutan such as Bumthang, Phobjikha & Khotokha in Wangduephodrang, Thimphu, Paro, Haa and a part of Trongsa & Chukha Dzongkhag covering an area of 800.24 km² (LCMP, 2010). Blue pine forests appear as transitional forest between human use landscape and natural mixed conifer forest, and are monospecific (single species dominant) and occasionally mixed with oak, hemlock, spruce with understory of Lyonia, Rosa, Pieris, Berberis spp etc. Blue pine timbers are one of the most widely used timbers in the construction sector. Ecologically, blue pine regenerates profusely on newly disturbed landscapes and clear-felled sites within its ecological range.
Blue pine is prone to attack by mistletoes such as Arceuthobium minutissimum and Taxillus kaempferi. The mistletoe-infested trees are weakened and are prone to secondary attacks by insects, including bark beetle.

2. What is the scientific name of blue pine and why is blue pine timber widely used in the construction sector? Name any three Pinus species found in Bhutan. (15 marks)', 'The scientific name of blue pine is Pinus wallichiana (also known as P. excelsa or P. griffithii).
It is widely used in construction because: it grows near settlements and roads in the dry valleys, so it is easy to extract and abundant; it grows fast and regenerates profusely; it has a tall, straight, cylindrical stem giving long, clear timber; the wood is light, soft and easy to saw, plane and nail, yet strong enough for frames, beams, floors, doors and windows; it seasons well and its resin gives it fair durability; and it is cheaper than broadleaved hardwoods and higher conifers.
Three pine species found in Bhutan: Pinus wallichiana (blue pine), Pinus roxburghii (chir pine) and Pinus bhutanica (Bhutan white pine).', null, '[{"point": "Pinus wallichiana (syn. P. excelsa, P. griffithii)", "marks": 3}, {"point": "Reasons: easily available near settlements and roads, fast growth, straight tall bole, light, easy to saw and work, good strength-to-weight, takes nails/ paint, cheaper than other timbers, resinous - fairly durable when seasoned", "marks": 6}, {"point": "Three species: Pinus wallichiana (blue pine), P. roxburghii (chir pine), P. bhutanica (Bhutan pine); also others reported (e.g. P. kesiya)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case1', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Blue pine forests and its resources.
Blue pine forests are distributed along the mid-altitude temperate forests of Bhutan such as Bumthang, Phobjikha & Khotokha in Wangduephodrang, Thimphu, Paro, Haa and a part of Trongsa & Chukha Dzongkhag covering an area of 800.24 km² (LCMP, 2010). Blue pine forests appear as transitional forest between human use landscape and natural mixed conifer forest, and are monospecific (single species dominant) and occasionally mixed with oak, hemlock, spruce with understory of Lyonia, Rosa, Pieris, Berberis spp etc. Blue pine timbers are one of the most widely used timbers in the construction sector. Ecologically, blue pine regenerates profusely on newly disturbed landscapes and clear-felled sites within its ecological range.
Blue pine is prone to attack by mistletoes such as Arceuthobium minutissimum and Taxillus kaempferi. The mistletoe-infested trees are weakened and are prone to secondary attacks by insects, including bark beetle.

3. As a trained forester, do you recommend creating blue pine plantations on a large scale to meet the timber demand? (10 marks)', 'Stand (one reasonable view): blue pine plantations are useful, but should be created at a moderate scale on degraded and suitable land, not as large single-species plantations replacing natural forest.
For: blue pine grows fast, regenerates and establishes easily, and its timber is in high demand, so plantations can meet construction needs and reduce pressure on natural mixed conifer and broadleaved forests; it can restore degraded land within its natural range.
Against large monocultures: they support little biodiversity; they are highly susceptible to mistletoe, bark beetle outbreaks and fire (pine needles and resin are very flammable); they may increase soil acidity and reduce water yield; and they can replace natural habitats.
Recommendation: plant within its ecological range on degraded or abandoned land, mix with broadleaved species, use good seed sources, keep firebreaks and buffer zones along streams, and manage with thinning, sanitation and fire protection under an approved plan.', null, '[{"point": "Clear stand with reasons", "marks": 2}, {"point": "For: fast growth, regenerates easily, high demand, reduces pressure on natural forests, uses degraded land in its range", "marks": 3}, {"point": "Against/ cautions: monoculture - low biodiversity, pests (mistletoe, bark beetle), fire risk, soil acidification/ water, should not replace natural forest; recommend mixed species, within ecological range, on degraded land with management plans", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case1', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Blue pine forests and its resources.
Blue pine forests are distributed along the mid-altitude temperate forests of Bhutan such as Bumthang, Phobjikha & Khotokha in Wangduephodrang, Thimphu, Paro, Haa and a part of Trongsa & Chukha Dzongkhag covering an area of 800.24 km² (LCMP, 2010). Blue pine forests appear as transitional forest between human use landscape and natural mixed conifer forest, and are monospecific (single species dominant) and occasionally mixed with oak, hemlock, spruce with understory of Lyonia, Rosa, Pieris, Berberis spp etc. Blue pine timbers are one of the most widely used timbers in the construction sector. Ecologically, blue pine regenerates profusely on newly disturbed landscapes and clear-felled sites within its ecological range.
Blue pine is prone to attack by mistletoes such as Arceuthobium minutissimum and Taxillus kaempferi. The mistletoe-infested trees are weakened and are prone to secondary attacks by insects, including bark beetle.

4. Blue pine forests are prone to forest fire and most of the fire cases are reported from the pine zones. What management options do you recommend to mitigate such incidences? (10 marks)', 'Prevention: public awareness in schools and villages before the dry winter-spring fire season; controlling the main human causes (burning of pasture, field debris and waste, careless cigarettes and campfires, short-circuits from power lines) with burning permits and enforcement of fire rules; involving communities and community forest groups.
Fuel management: create and maintain fire lines and firebreaks along ridges, roads and settlements; collect pine needle litter for farmyard manure and remove logging slash; controlled (prescribed) burning in the cool season where appropriate; thinning and pruning to reduce ladder fuels; plant fire-resistant broadleaved buffers.
Preparedness and response: fire watchers, patrols and lookout points during the fire season, early-warning using satellite fire alerts, trained and equipped volunteer fire-fighting groups with hand tools and water, rapid reporting and suppression, and restoration of burnt areas afterwards.', null, '[{"point": "Prevention: awareness, control of burning (pasture, tseri, debris, cigarettes), enforcement of fire rules/ permits, community forest fire groups", "marks": 3}, {"point": "Fuel management: firebreaks/ fire lines, removal of pine litter and slash, controlled/ prescribed burning, thinning and pruning, mixed broadleaved buffers", "marks": 4}, {"point": "Preparedness and response: fire season watch towers/ patrols, early warning/ satellite alerts, trained volunteer teams, tools, quick suppression, restoration after fire", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case1', 4, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Forests and climate
Bhutan is located in the midst of the eastern Himalayas and is a mountainous country with limited arable land along the river valleys. Bhutan is the only country with its constitution mandated to keep 60 % forest cover for all time to come and currently Bhutan has 71 % forest cover. Bhutan emits 3.8 Mt CO₂e per year (GHG) and sequesters 9.4 Mt CO₂e per year and is currently carbon negative.
However, mountainous terrain coupled with climate change, and considering the sensitivity of the fragile mountainous ecosystem, Bhutan is likely to be impacted severely if our developmental activities are not carefully planned with effective mitigation plans in place.

1. What are the recommended strategies to balance Bhutan''s economic development and its conservation measures? (15 marks)', '1. Planning and safeguards: apply GNH policy screening and the ''middle path'' of development; integrated land-use planning that zones areas for conservation, production and settlement; environmental impact assessment and environmental clearances for every major project (roads, hydropower, mines), with strategic environmental assessment for sector plans and strict monitoring of mitigation measures.
2. Green growth: develop clean run-of-river hydropower; sustainable forest management with community forests and NWFP enterprises; high-value, low-volume ecotourism; organic and climate-smart agriculture; and low-impact industries.
3. Finance: payment for ecosystem services, carbon markets, conservation trust funds (Bhutan Trust Fund, Bhutan for Life), green taxes, and compensatory afforestation for forest land used by development.
4. Resilience: climate-proof infrastructure, slope stabilisation and disaster risk reduction, research and monitoring of forests and biodiversity, and participation of communities so they benefit from conservation.', null, '[{"point": "Policy: GNH screening, ''middle path'', integrated land-use planning and zoning, environmental impact assessment and clearances, strategic environmental assessment", "marks": 4}, {"point": "Green economy: run-of-river hydropower, sustainable forest management and community forestry, high-value low-volume tourism, organic/ climate-smart agriculture, NWFP enterprises, eco-friendly industry", "marks": 5}, {"point": "Finance and mechanisms: PES, carbon markets, Bhutan for Life/ conservation trust funds, green taxes; offsets and compensatory plantation", "marks": 3}, {"point": "Mitigation and monitoring: climate-proof infrastructure, disaster risk reduction, research and monitoring, public participation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case2', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Forests and climate
Bhutan is located in the midst of the eastern Himalayas and is a mountainous country with limited arable land along the river valleys. Bhutan is the only country with its constitution mandated to keep 60 % forest cover for all time to come and currently Bhutan has 71 % forest cover. Bhutan emits 3.8 Mt CO₂e per year (GHG) and sequesters 9.4 Mt CO₂e per year and is currently carbon negative.
However, mountainous terrain coupled with climate change, and considering the sensitivity of the fragile mountainous ecosystem, Bhutan is likely to be impacted severely if our developmental activities are not carefully planned with effective mitigation plans in place.

2. Human-wildlife conflict is a serious challenge to address and is always blamed on the strong conservation policies. How can you justify this statement? (15 marks)', 'Partly true: strong conservation laws and a high forest cover have allowed populations of wild pigs, deer, monkeys, porcupines, elephants, bears, leopards and tigers to recover; killing problem animals is restricted; and farmers lose crops and livestock, sometimes their lives, which is a reason given for fallow land and rural-urban migration. So farmers often link conflict to conservation policies.
But conflict has other causes: forest regrowth on abandoned and fallow fields brings wildlife closer to farms; fewer people in villages to guard crops; habitat loss and fragmentation from roads and development; free-ranging livestock in forests; changes in cropping; and climate change shifting animal ranges.
Justified view: conservation policies are one factor but not the whole cause. The answer is to manage conflict while keeping conservation - solar/ electric fencing, crop and livestock insurance and compensation schemes, community guarding, better livestock management (corrals), problem-animal management, land-use planning, and sharing benefits from conservation (ecotourism, PES) with affected communities.', null, '[{"point": "Why policies are blamed: protection increased wildlife numbers (wild pigs, deer, monkeys, elephants, tigers, leopards), restrictions on killing problem animals, crop and livestock losses, fallow land/ rural-urban migration", "marks": 5}, {"point": "Other causes: habitat loss and fragmentation, land-use change, abandoned fields and forest regrowth near farms, fewer guarding labour, poor crop guarding, climate change shifting ranges, free-ranging livestock", "marks": 5}, {"point": "Balanced view and solutions: electric fencing, crop and livestock insurance/ compensation, community guarding, problem-animal management, land-use planning; conservation and livelihoods together", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case2', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Forests and climate
Bhutan is located in the midst of the eastern Himalayas and is a mountainous country with limited arable land along the river valleys. Bhutan is the only country with its constitution mandated to keep 60 % forest cover for all time to come and currently Bhutan has 71 % forest cover. Bhutan emits 3.8 Mt CO₂e per year (GHG) and sequesters 9.4 Mt CO₂e per year and is currently carbon negative.
However, mountainous terrain coupled with climate change, and considering the sensitivity of the fragile mountainous ecosystem, Bhutan is likely to be impacted severely if our developmental activities are not carefully planned with effective mitigation plans in place.

3. Bhutan is a carbon negative country. How can Bhutan benefit from being carbon negative? (10 marks)', 'Because Bhutan absorbs more carbon than it emits, it can: (1) earn from carbon markets and results-based climate finance - selling verified credits under Article 6 of the Paris Agreement and receiving payments for reduced deforestation and forest conservation (REDD+), and accessing funds such as the Green Climate Fund; (2) strengthen its international image and leadership in climate negotiations, which attracts donors, partners and high-value tourists and supports a green brand for its products; (3) keep the co-benefits of its forests - water for hydropower and agriculture, biodiversity, soil protection - and export clean hydroelectricity that reduces emissions in the region.', null, '[{"point": "Carbon markets/ credits (Paris Agreement Article 6), climate finance and results-based payments (REDD+, Green Climate Fund)", "marks": 4}, {"point": "Brand/ reputation: high-value tourism, green products, diplomacy and leadership in climate negotiations", "marks": 3}, {"point": "Co-benefits: water for hydropower, ecosystem services, biodiversity, clean energy exports offset emissions in the region", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case2', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Forests and climate
Bhutan is located in the midst of the eastern Himalayas and is a mountainous country with limited arable land along the river valleys. Bhutan is the only country with its constitution mandated to keep 60 % forest cover for all time to come and currently Bhutan has 71 % forest cover. Bhutan emits 3.8 Mt CO₂e per year (GHG) and sequesters 9.4 Mt CO₂e per year and is currently carbon negative.
However, mountainous terrain coupled with climate change, and considering the sensitivity of the fragile mountainous ecosystem, Bhutan is likely to be impacted severely if our developmental activities are not carefully planned with effective mitigation plans in place.

4. Bhutan committed to remain carbon neutral during COP 21 in 2015. What do you understand by carbon neutral and what is the international treaty on climate change? (10 marks)', 'Carbon neutral means that a country''s net greenhouse gas emissions are zero: the amount of greenhouse gases it emits is no more than the amount removed by its sinks (mainly forests) or offset. Bhutan pledged to remain carbon neutral and reaffirmed this in its Nationally Determined Contribution under the Paris Agreement.
The international treaty on climate change is the United Nations Framework Convention on Climate Change (UNFCCC), adopted in 1992 at the Rio Earth Summit, whose aim is to stabilise greenhouse gas concentrations at a level that prevents dangerous interference with the climate. Its parties meet every year at the Conference of the Parties (COP). Under it, the Kyoto Protocol (1997) set binding targets for developed countries, and the Paris Agreement (COP 21, 2015) commits all countries to keep warming well below 2 °C, pursuing 1.5 °C, through nationally determined contributions.', null, '[{"point": "Carbon neutral: net zero - greenhouse gas emissions do not exceed removals by sinks (forests), i.e. emissions balanced by sequestration/ offsets", "marks": 4}, {"point": "Treaty: UNFCCC (1992, Rio Earth Summit) - framework to stabilise GHG concentrations; Kyoto Protocol (1997); Paris Agreement (2015, COP 21) - keep warming well below 2 °C, pursue 1.5 °C, NDCs", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Forestry", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2022-case2', 4, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The altitude above which trees cannot grow because the growing season is too cold and short is called the', null, 'The treeline is the upper limit of tree growth, set mainly by low temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'treeline', true, 1), ('B', 'cloud line', false, 2), ('C', 'permafrost line', false, 3), ('D', 'snowline', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a well-known invasive alien plant in the forests and grasslands of the Eastern Himalayas?', null, 'Lantana camara, native to tropical America, has invaded forests across South Asia; the other three are native species.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abies densa', false, 1), ('B', 'Lantana camara', true, 2), ('C', 'Rhododendron arboreum', false, 3), ('D', 'Quercus griffithii', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bamboo species that flower only once in their life and then die are described as', null, 'Monocarpic plants flower and seed once, then die - typical of gregarious bamboo flowering.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'apomictic', false, 1), ('B', 'evergreen', false, 2), ('C', 'polycarpic', false, 3), ('D', 'monocarpic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which category of protected area gives the strictest protection, with no human use except scientific research and monitoring?', null, 'A strict nature reserve (IUCN category Ia) is set aside for science and protection only.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Strict nature reserve', true, 1), ('B', 'Wildlife sanctuary', false, 2), ('C', 'Biological corridor', false, 3), ('D', 'National park', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The value of standing trees before felling - the market price of the timber minus the costs of harvesting and transport - is called the', null, 'Stumpage value is what the standing tree is worth after logging and transport costs are taken off.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'salvage value', false, 1), ('B', 'stumpage value', true, 2), ('C', 'royalty', false, 3), ('D', 'sawn timber price', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tiger is an apex predator. Removing apex predators from a forest ecosystem usually leads to', null, 'Without top predators, deer and other herbivores increase and overbrowse regeneration - a trophic cascade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'more plant regeneration', false, 1), ('B', 'fewer herbivores', false, 2), ('C', 'more herbivores and overbrowsing of vegetation', true, 3), ('D', 'no change in the food web', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under CITES, species threatened with extinction, in which commercial international trade is generally prohibited, are listed in', null, 'CITES Appendix I lists species threatened with extinction; commercial trade is banned.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Appendix I', true, 1), ('B', 'Appendix IV', false, 2), ('C', 'Appendix III', false, 3), ('D', 'Appendix II', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shifting cultivation becomes unsustainable mainly when', null, 'With growing population pressure, short fallows do not let soil and vegetation recover, causing erosion and degradation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'farmers grow mixed crops', false, 1), ('B', 'the fallow period becomes too short for soil fertility and forest to recover', true, 2), ('C', 'the fallow period is longer than 15 years', false, 3), ('D', 'the plots are small', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

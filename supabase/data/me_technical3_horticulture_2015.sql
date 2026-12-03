-- ME Paper III (Technical, Horticulture): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'horticulture', 'Horticulture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'horticulture') is null then raise exception 'unknown specialisation horticulture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Domestication in horticulture is the process of selecting specific kinds of', null, 'Domestication is the process of selecting wild plants and adapting them, over generations, to cultivation and human use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wild plants and adapting them for human use', true, 1), ('B', 'Techniques useful for changing the form of the plant', false, 2), ('C', 'Crops and apples that are grown in the garden', false, 3), ('D', 'Unwanted traits from the desired crop and breeding it', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The overall appearance, performance and adaptation of a particular plant is called', null, 'The phenotype is the observable appearance and performance of a plant, the result of its genotype interacting with the environment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Genotype', false, 1), ('B', 'DNA based genetics', false, 2), ('C', 'Phenotype', true, 3), ('D', 'Phenology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Callus tissue composed of parenchyma cell is a response to', null, 'Callus, a mass of undifferentiated parenchyma cells, forms in response to wounding - e.g. at the cut surfaces of a graft union or a cutting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pruning and tree recovery', false, 1), ('B', 'Wounding of tissues', true, 2), ('C', 'Trenching of the roots for grafting', false, 3), ('D', 'Abiotic stress in plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Harvest maturity is the time during which the', null, 'Harvest (horticultural/ commercial) maturity is the stage at which the produce can be harvested to meet its purpose, e.g. storage and later ripening; eating ripeness comes later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The highest level of pigmentation is achieved', false, 1), ('B', 'Seed development is ideal for harvest for reproduction', false, 2), ('C', 'The ideal time for eating is reached', false, 3), ('D', 'Fruit is ready for harvest for storage', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One reason why the scion and root stock are incompatible may be because they are', null, 'Graft incompatibility is most likely when stock and scion are genetically (taxonomically) distant; closely related plants usually unite well.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bench grafted', false, 1), ('B', 'Irradiation of the scion', false, 2), ('C', 'Closely related and with similar characteristics', false, 3), ('D', 'Genetically unrelated', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Planting one or more crops in a given area by utilizing the space between the main crops is also called', null, 'A catch crop is a quick-growing crop raised in the space (or the interval) between main crops; crop rotation, fallow and sequential cropping are different practices.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crop rotation', false, 1), ('B', 'Catch cropping', true, 2), ('C', 'Sequential cropping of the same crop in different years', false, 3), ('D', 'Fallow cropping', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Damage to rind tissue by oil released from damaged oil glands in fruit is', null, 'Oleocellosis (oil spotting) is rind damage of citrus caused by oil released from ruptured oil glands, e.g. when turgid fruit is handled roughly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oleocellosis', true, 1), ('B', 'Senescent breakdown', false, 2), ('C', 'Rind staining oil', false, 3), ('D', 'Regreening of skin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In apples, bitter pit is a disorder caused by', null, 'Bitter pit of apple is a physiological disorder linked to low calcium in the fruit (often with high N or K and uneven water supply); calcium sprays reduce it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low levels of calcium in fruit', true, 1), ('B', 'High level of potassium in soil', false, 2), ('C', 'High level of calcium in fruit', false, 3), ('D', 'Lack of Potassium in the soil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Soil texture refers to the', null, 'Soil texture is the relative proportion of sand, silt and clay particles; grouping of particles into aggregates is soil structure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Organization of the soil particles into clumps or aggregates', false, 1), ('B', 'Composition and size of the individual particles of soil', true, 2), ('C', 'The character that enables the percolation of water through the roots', false, 3), ('D', 'Capacity to hold the good amount of nutrients among the particles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Spring ephemerals', null, 'Spring ephemerals are perennial woodland plants that grow, flower and die back in a short spring season and survive underground (bulbs, rhizomes, tubers) until next year.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Develop over-wintering tissue along woody stems and in buds', false, 1), ('B', 'Live through several growing seasons, and can survive a period of dormancy', false, 2), ('C', 'Germinate from seed in the fall, with flowering and seed development the following spring, followed by plant death.', false, 3), ('D', 'Have a relatively short growing season but return next season from underground', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A structurally complex tissue that conducts water and nutrients from the roots to all parts of the plant is', null, 'Xylem is a complex tissue (vessels, tracheids, fibres, parenchyma) that conducts water and dissolved minerals from the roots upward.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phloem tissue', false, 1), ('B', 'Xylem tissue', true, 2), ('C', 'Sclerenchyma tissue', false, 3), ('D', 'Meristematic tissue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fruit developed from the fusion of separate, independent flowers borne on a single structure is a', null, 'A multiple fruit (e.g. pineapple, mulberry, jackfruit) develops from many separate flowers of one inflorescence; an aggregate fruit comes from many pistils of one flower.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hesperidium', false, 1), ('B', 'Aggregate', false, 2), ('C', 'Multiple', true, 3), ('D', 'Simple', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Seed dormancy that is due to physiological conditions or germination blocks in the embryo itself, and that needs a specific period of cold (or heat) with available moisture and oxygen to be overcome, is called', null, 'Embryo (internal/ physiological) dormancy lies in the embryo and is broken by moist chilling or warm stratification; double dormancy combines it with seed-coat dormancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Double dormancy', false, 1), ('B', 'Rudimentary embryo dormancy', false, 2), ('C', 'Seed coat dormancy', false, 3), ('D', 'Embryo dormancy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rhizobium is a beneficial soil organism that forms a symbiotic relationship with plants, primarily those in the bean/pea family. These make atmospheric nitrogen available to plants. What are they?', null, 'Rhizobium is a bacterium that forms root nodules on legumes and fixes atmospheric nitrogen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fungi', false, 1), ('B', 'Virus', false, 2), ('C', 'Bryophytes', false, 3), ('D', 'Bacterium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term “strain” in taxonomic classification is', null, 'A strain is a sub-group of a cultivar differing in a particular trait such as better colour, earlier maturity or disease resistance (e.g. coloured strains of Delicious apple); b describes a clone, c a line.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A sub-group of cultivar with specific characteristics like resistance to a disease or better colour.', true, 1), ('B', 'A sub-group of cultivar propagated by seed', false, 2), ('C', 'Is based on selection by growth habit, not reproducible by seed. For example, Columnar Norway Maple.', false, 3), ('D', 'A sub-group of cultivar derived by asexual propagation. The offspring have one parent and therefore are identical to the parent because no exchange of genetic materials has occurred.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Crown is a plant part that can be used for propagation. It is a', null, 'A crown is a compressed stem with leaves and flowers on very short internodes above and roots below (e.g. strawberry, asparagus); a is a runner/ stolon, c a corm or bulb.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressed stem having leaves and flowers growing above and roots beneath', true, 1), ('B', 'Enlarged rhizome containing stored food.', false, 2), ('C', 'Short, thickened, underground stem with reduced scaly leaves', false, 3), ('D', 'Horizontal, above-ground stems often forming roots and/or plantlets at their tips or nodes.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An indeterminate flower with repeated branching which can be made up of racemes, spikes, corymbs, or umbels is a', null, 'A panicle is an indeterminate, repeatedly branched inflorescence whose branches may be racemes, spikes, corymbs or umbels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Composite', false, 1), ('B', 'Catkin', false, 2), ('C', 'Panicle', true, 3), ('D', 'Cyme', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The form of tree training that shows a strong tree trunk and pyramidal tree shape is called', null, 'Central leader training keeps one dominant upright trunk with tiers of scaffold branches, giving a strong trunk and a pyramidal (Christmas-tree) shape.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the central leader system', true, 1), ('B', 'the cordon system', false, 2), ('C', 'the espaliered system', false, 3), ('D', 'the free form system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a useful maturity indicator for deciding when to harvest a fruit?', null, 'Sugar content (TSS), starch content (iodine test) and flesh firmness (penetrometer) are standard maturity indices; salt content is not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flesh firmness', false, 1), ('B', 'Salt content', true, 2), ('C', 'Starch content', false, 3), ('D', 'Sugar content', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most economically damaging disease in potato is', null, 'Late blight (Phytophthora infestans) is the most destructive and costly disease of potato worldwide; the others cause powdery scab, soft rot and common scab.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Streptomyces scabies', false, 1), ('B', 'Phytophthora infestans', true, 2), ('C', 'Erwinia carotovora', false, 3), ('D', 'Spongospora subterranea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a plant is grown in partial darkness with light coming from one side, its shoots bend and grow towards the light. This growth response is called', null, 'Phototropism is growth towards (or away from) light; geotropism responds to gravity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Geotropism', false, 1), ('B', 'Aquatropism', false, 2), ('C', 'Phytotropism', false, 3), ('D', 'Phototropism', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plants that flower in response to short periods of night darkness are called', null, 'Long-day plants flower when nights are shorter than a critical length (i.e. in long days); short-day plants need long nights.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Day neutral plants', false, 1), ('B', 'Short day plants', false, 2), ('C', 'None of the above', false, 3), ('D', 'Long day plants', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Application of lime to soil helps to', null, 'Lime (calcium carbonate or calcium hydroxide) neutralises soil acidity and raises the soil pH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enable better water transfer in the cells of the plant', false, 1), ('B', 'Make the soil lighter in colour', false, 2), ('C', 'Increase the pH of the soil', true, 3), ('D', 'Bind NPK to the plant roots for better utilisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Biological pest control is the use of living organism to control a problem caused by another organism. In this method the key material used is', null, 'Biological control uses living natural enemies - parasitoids, predators and pathogens - to suppress pests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biological extracts from green plants', false, 1), ('B', 'Botanical concoctions from organic plants', false, 2), ('C', 'Beneficial parasites, predators, pathogens', true, 3), ('D', 'Other botanical plants that have repulsive odour', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Aeroponic is a technology of growing plants without soil but with the use of', null, 'In aeroponics the roots hang in the air and are sprayed with a fine mist of nutrient solution; roots in nutrient water is hydroponics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above answers', false, 1), ('B', 'Nutrients through mist', true, 2), ('C', 'Nutrients in artificial media', false, 3), ('D', 'Nutrients in water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the technologies that is not allowed in organic farming is', null, 'Organic standards forbid or restrict open burning of crop residues (they must be recycled as organic matter); saving seed, sprayers and modern equipment are allowed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Use of sprayers to spray your crops', false, 1), ('B', 'Burning crop debris in the field', true, 2), ('C', 'Use of modern technology to improve efficiency', false, 3), ('D', 'Saving your own seeds from your crops', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name five reasons or benefits for which cover crops would be encouraged on fields.', 'Cover crops are grown mainly to cover and protect the soil rather than for harvest. Benefits:
1. Erosion control - the canopy breaks the force of rain and wind and the roots bind the soil, which is important on Bhutan''s sloping fields and orchard floors.
2. Organic matter and soil structure - their biomass adds organic matter, improving aggregation, infiltration, aeration and water-holding capacity.
3. Soil fertility - legume cover crops (clovers, vetch, cowpea, beans) fix atmospheric nitrogen, and other cover crops take up left-over nutrients (catch crops) that would otherwise leach, returning them when they decompose.
4. Weed suppression - a dense cover shades out and competes with weeds, and some (e.g. rye, buckwheat) release chemicals that check weed growth.
5. Other benefits - they conserve soil moisture and moderate soil temperature, increase soil organisms and habitat for beneficial insects and pollinators, help break pest and disease cycles, and can give fodder for livestock.', null, '[{"point": "Protect soil from erosion by rain and wind (ground cover, roots bind soil)", "marks": 1}, {"point": "Add organic matter and improve soil structure, infiltration and water-holding capacity", "marks": 1}, {"point": "Add nitrogen (legume cover crops fix N) and catch/ recycle nutrients that would leach", "marks": 1}, {"point": "Suppress weeds (shading, competition, some allelopathy)", "marks": 1}, {"point": "Any one more: conserve soil moisture and moderate soil temperature, increase soil life/ beneficial insects and pollinators, break pest and disease cycles, fodder/ extra income", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the functions of crop rotation? Give at least five functions.', 'Crop rotation is growing different crops in a planned sequence on the same land. Its functions are:
1. Maintaining soil fertility - crops with different nutrient needs and rooting depths use the soil evenly, and legumes in the rotation add nitrogen for the next crop.
2. Controlling pests and diseases - growing a crop of another family breaks the life cycles of host-specific soil-borne pathogens, nematodes and insects (e.g. not following potato with tomato or chilli).
3. Controlling weeds - crops with different growth habits, sowing times and cultivation prevent any one weed from building up.
4. Improving soil structure and organic matter - alternating deep- and shallow-rooted crops and including grasses, legumes or green manures improves structure and reduces erosion.
5. Better and more stable yields and income - the rotation effect raises yields, spreads labour and income over the year, lowers the risk of total crop failure and reduces the need for fertilisers and pesticides; it also avoids the build-up of toxic root exudates from one crop.', null, '[{"point": "Maintains soil fertility and balances nutrient use (deep- and shallow-rooted crops, legumes add nitrogen)", "marks": 1}, {"point": "Breaks the life cycle of pests and diseases (especially soil-borne ones and nematodes)", "marks": 1}, {"point": "Controls weeds (different crops, timing and cultivation break weed cycles)", "marks": 1}, {"point": "Improves soil structure and organic matter, reduces erosion", "marks": 1}, {"point": "Any one more: higher and more stable yields, spreads risk and labour/ income through the year, less use of fertilisers and pesticides, avoids toxic build-up from one crop", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pruning of fruit trees.

a) Explain the difference between summer pruning and winter pruning. (2 marks)', 'a) Winter (dormant) pruning is done in late winter when deciduous trees are leafless and dormant. Because the root system and stored food stay the same while the number of buds is reduced, it invigorates the tree and stimulates strong shoot growth near the cuts. Summer pruning is done while the tree is in active growth; it removes leaves that would make food, so it checks or slows growth and has a dwarfing effect.', null, '[{"point": "Winter (dormant) pruning: done when the tree is leafless and dormant, invigorates - stimulates strong new growth; summer pruning: done on actively growing trees, removes leaf area, so it checks/ dwarfs growth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-s3', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pruning of fruit trees.

b) Give three possible reasons for summer pruning and for winter pruning, and the tree types for which each is recommended. (2 marks)', 'b) Reasons for summer pruning: to control vigour and tree size; to remove water sprouts, suckers and crowding shoots; to open the canopy to light and air for better fruit colour, quality and less disease; to train young shoots and encourage fruit-bud formation. It is recommended for vigorous trees, trained and high-density trees (espalier, cordon, high-density apple) and for stone fruits such as cherry, plum and apricot, where wounds heal quickly and silver leaf and canker infection is lower. Reasons for winter pruning: to form the framework and shape of young trees; to remove dead, diseased, broken and crossing branches; to renew fruiting wood and thin fruiting spurs so that fruit is of good size; and to balance growth and cropping. It is recommended for deciduous fruits such as apple, pear, peach, plum, kiwi and grape, especially young trees being trained.', null, '[{"point": "Summer: control vigour/ tree size, remove water sprouts and suckers, improve light and air for fruit colour and less disease, train young shoots/ form fruit buds; winter: build the framework/ shape, remove dead, diseased, crossing branches, renew fruiting wood and thin fruiting spurs; summer for vigorous trees, trained trees (espalier, high density apple), stone fruits (less silver leaf/ canker); winter for deciduous pome fruits (apple, pear), grapes, young trees being trained", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-s3', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pruning of fruit trees.

c) Which is more important or useful? (1 mark)', 'c) For deciduous fruit trees, winter pruning is the main and more important pruning, because it shapes the tree and regulates fruiting with the least stress; summer pruning is a useful supplement to control vigour and improve fruit quality, especially in vigorous and high-density orchards.', null, '[{"point": "Winter (dormant) pruning is the main, more important pruning for shaping and fruiting of deciduous fruit trees; summer pruning is a useful supplement (or a reasoned case for summer pruning on vigorous/ high-density trees)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-s3', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pick a vegetable you would like to grow as a crop and describe some important preparations and plans you will make before actually growing the crop, keeping in mind the needs of production and marketing.', 'Example: chilli grown for the early-season market.
1. Choice of crop and variety - chilli is in high demand in Bhutan all year; I would choose a high-yielding variety suited to my altitude and plan an early (off-season) crop, when prices are highest, after checking market demand and prices.
2. Site and soil - a sunny, well-drained field with irrigation; soil test for pH and nutrients, lime if acidic, ploughing and bed making, and a manure and fertiliser plan (well-rotted FYM or compost plus balanced NPK); fencing against wild animals; a polyhouse or low tunnels for raising early seedlings.
3. Inputs and crop calendar - source certified seed, raise seedlings in a nursery (protected and disease-free), fix transplanting dates, spacing and plant population, plan irrigation, weeding and mulching, and an integrated pest and disease management plan (e.g. for damping-off, blight, wilt, thrips and mites); plan labour for planting and picking.
4. Marketing plan - identify buyers before planting (local vegetable market, schools and institutions, hotels, traders or the Food Corporation of Bhutan), agree prices or quantities where possible, plan harvest times and picking frequency, grading, packing and transport, and drying part of the crop if fresh prices fall.
5. Budget and risk - estimate costs (seed, manure, fertiliser, labour, irrigation, packaging, transport), expected yield and income, arrange credit if needed, keep records, and plan for risks such as bad weather, pests, wildlife damage and price falls (staggered planting, crop insurance where available).', null, '[{"point": "Choice of crop and variety justified by market demand, season (off-season advantage), climate/ altitude of the site", "marks": 1}, {"point": "Site and soil: soil test, land preparation, manure/ fertiliser plan, irrigation source, protected structures if needed", "marks": 1}, {"point": "Inputs and calendar: quality seed/ seedlings, nursery, planting date, spacing, labour, IPM/ disease plan, harvest schedule", "marks": 1}, {"point": "Market plan: buyers identified (local market, schools, hotels, FCB/ traders), price and timing, grading, packing, transport, storage", "marks": 1}, {"point": "Budget: cost of production, expected yield and income, credit, records and risk (weather, wildlife, prices)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A farmer in Tsirang wants to rehabilitate her old citrus orchard and establish a crop that is suitable in her location and make it into a profitable farm with good returns on investment. She has asked for guidance and is willing to do as you instruct.

1. Describe the type of assistance you will provide her as in different methods of extension. (10 marks)', 'I would combine individual, group and mass extension methods:
Individual methods: farm visits to diagnose the old orchard (tree age, citrus decline/ HLB symptoms, psyllids, soil fertility, drainage, irrigation) and to agree a plan with her; result demonstrations on her own farm (e.g. a block managed with recommended practices beside her usual practice); regular follow-up visits and advice by phone or office calls.
Group methods: method demonstrations of practical skills - planting, training and pruning, manuring, budding, psyllid and disease control, harvest and post-harvest handling; farmer field school or group trainings with neighbouring citrus growers; group meetings; study tours to well-managed orchards, research centres and nurseries.
Mass methods: radio and TV farm programmes, leaflets, booklets and posters in local language, social media groups and mobile messages for timely alerts (e.g. psyllid sprays), agriculture fairs and exhibitions.
Linking her to services: certified disease-free planting material, inputs and any government support schemes, credit from financial institutions, and to a farmers'' group or cooperative for buying inputs and marketing together. Regular monitoring and record keeping close the extension cycle.', null, '[{"point": "Individual methods: farm and home visits, on-farm diagnosis of the orchard (HLB, decline, soil), office calls/ phone advice, result demonstration on her own farm", "marks": 3}, {"point": "Group methods: method demonstrations (pruning, budding, manuring, IPM), farmer field school, group meetings and trainings, study tours/ exposure visits to model orchards and research centres", "marks": 3}, {"point": "Mass methods: radio/ TV programmes, leaflets and booklets, social media and mobile apps, exhibitions, agriculture fairs", "marks": 2}, {"point": "Linking support: quality planting material from certified nurseries, inputs/ subsidies, credit, cooperative/ group formation, follow-up and monitoring", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case1', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case 1
A farmer in Tsirang wants to rehabilitate her old citrus orchard and establish a crop that is suitable in her location and make it into a profitable farm with good returns on investment. She has asked for guidance and is willing to do as you instruct.

2. List some crops you would recommend, write the reasons for the choices and their advantages for the farmer. (10 marks)', 'Tsirang has a warm subtropical to midhill climate, so I would recommend:
1. Mandarin, replanted properly - the traditional crop of the area, well adapted, with an established domestic and export market. Replanting must use certified disease-free (HLB- and CTV-free) seedlings from approved nurseries, with psyllid control, so the new orchard does not decline like the old one.
2. Diversification with other subtropical fruits - e.g. avocado, passion fruit, dragon fruit, guava, banana or litchi, depending on the exact altitude, slope and water. They spread market and disease risk, some bear within 1-3 years, and there is growing demand in towns and hotels.
3. High-value cash crops - large cardamom in moist shaded gullies, ginger and turmeric, and arecanut on the lower warmer slopes: they have good prices, are light to transport and store well.
4. Intercrops while the fruit trees are young - vegetables (chilli, beans, cabbage, off-season vegetables), legumes and pineapple between rows give early income and cash flow, cover and enrich the soil and make full use of the land.
Advantages for the farmer: regular income throughout the year rather than once, lower risk from a single crop''s pests or price falls, better use of labour and land, and a quicker return on investment.', null, '[{"point": "Mandarin replanted with certified disease-free (HLB-free) seedlings - traditional, well-adapted crop with known market and export demand", "marks": 2}, {"point": "Other subtropical fruits suited to warm midhills, e.g. avocado, passion fruit, dragon fruit, guava, banana, litchi, with reasons (diversification, local and urban demand, shorter gestation for some)", "marks": 3}, {"point": "Cash/ spice crops: large cardamom, ginger, turmeric, arecanut (lower slopes) - high value, easy to store/ transport", "marks": 2}, {"point": "Intercrops for early income while trees are young: vegetables, legumes, pineapple; advantages - cash flow, soil cover, spread risk, better land use", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case1', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case 1
A farmer in Tsirang wants to rehabilitate her old citrus orchard and establish a crop that is suitable in her location and make it into a profitable farm with good returns on investment. She has asked for guidance and is willing to do as you instruct.

3. How and where would you recommend her to market the produce to capitalise on her production? (10 marks)', 'To get the best return I would advise her to use several marketing channels:
1. Domestic markets - sell fresh fruit and vegetables in local markets and weekend markets, to wholesalers and retailers in Thimphu and other towns, and directly to hotels, schools and institutions; a roadside stall on a busy road can also earn good prices.
2. Export - mandarin has long been exported to Bangladesh and India through exporters and the auction yards in border towns (Gelephu, Phuentsholing) and through the Food Corporation of Bhutan; she can sell her best grades for export when prices are good.
3. Quality and value addition - harvest at the right maturity, grade, sort and pack carefully in clean crates or cartons, and label or brand the produce (e.g. as Tsirang mandarins); process lower grades and surplus into juice, squash, marmalade or dried products, alone or through a local processing unit.
4. Collective marketing and timing - join or form a farmers'' group or cooperative to pool produce, bargain for better prices, share transport and reach bigger buyers; seek contract or buy-back arrangements; follow market price information; use cool storage to spread sales; and use social media and online orders for direct sales to consumers.', null, '[{"point": "Domestic markets: local and weekend markets, Thimphu/ town wholesalers, hotels, schools and institutions, roadside stalls", "marks": 3}, {"point": "Export: through exporters/ auction yards in border towns (e.g. Gelephu, Phuentsholing) and the Food Corporation of Bhutan to Bangladesh and India", "marks": 3}, {"point": "Value addition: grading, sorting, good packing, brand/ label, processing (juice, squash, marmalade, dried products) to sell surplus or lower grades", "marks": 2}, {"point": "Collective marketing and timing: farmers'' group/ cooperative, contract or buy-back arrangements, market information, storage to sell when prices are better, online/ social media sales", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case1', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A farmer in Tsirang wants to rehabilitate her old citrus orchard and establish a crop that is suitable in her location and make it into a profitable farm with good returns on investment. She has asked for guidance and is willing to do as you instruct.

4. Develop a farm rehabilitation plan for citrus, and a management plan to achieve her project target. (20 marks)', 'Step 1 - Assessment and target. Survey the old orchard with the extension officer: age and number of trees, yield, signs of citrus decline and HLB (yellow shoots, blotchy mottle, lopsided fruit), tristeza, gummosis and trunk borer; test suspect trees; soil test (pH, organic matter, nutrients); water source, slope and drainage. Set a clear target - e.g. how many trees to replant, the year of first harvest, expected yield and income - and a budget.
Step 2 - Rehabilitation. Uproot and destroy trees with HLB or severe decline and those too old to recover; prune and rejuvenate healthy trees (remove dead wood, water sprouts and crowded branches, paint cuts). Control citrus psyllids before replanting. Prepare contour terraces or bunds, drains and large pits filled with topsoil and well-rotted FYM; correct acidity with lime if needed. Plant certified disease-free seedlings from an approved nursery at recommended spacing, preferably in the monsoon, with staking, basins and windbreaks; plant short-term intercrops (vegetables, legumes, pineapple) for early income.
Step 3 - Management plan. Nutrition: FYM/ compost every year plus split doses of NPK according to tree age, and micronutrient sprays (especially zinc) when deficiency appears. Water: irrigation in the dry winter-spring season, mulching and basin weeding. Training and pruning to a strong framework, then light annual pruning. Integrated pest and disease management: regular monitoring; psyllid control and removing infected trees; fruit fly control (field sanitation, collecting fallen fruit, traps and bait sprays); trunk borer control; Bordeaux paste and good drainage against Phytophthora foot rot and gummosis; encourage natural enemies.
Step 4 - Harvest and post-harvest. Harvest at correct maturity with clippers, avoid injury (oleocellosis), grade, pack in crates and arrange transport and buyers in advance.
Step 5 - Implementation and monitoring. A year-by-year work plan (year 1 assessment, removal and replanting; years 2-3 intercrops, training and care; years 3-5 first crops; then full bearing), labour and cost plan, finance (own savings, credit, any support schemes), farm records of inputs, yields and income, and regular follow-up with the extension officer to adjust the plan and keep to the target.', null, '[{"point": "Assessment: survey of the old orchard - tree age, health, HLB/ tristeza/ decline testing, soil test, water, slope; decide which trees to keep or remove; set a target (area, yield, income, time)", "marks": 4}, {"point": "Rehabilitation: remove and destroy diseased/ unproductive trees, control psyllids before replanting, prepare pits and terraces, drainage, replant with certified disease-free seedlings at proper spacing, windbreaks/ intercrops", "marks": 5}, {"point": "Orchard management: manuring and fertiliser schedule (FYM plus NPK and zinc/ micronutrients), irrigation/ mulching, basin weeding, training and pruning, IPM for psyllid, fruit fly, trunk borer, Phytophthora/ foot rot", "marks": 6}, {"point": "Harvest and post-harvest, labour and cost plan, timeline (year-by-year activities), records, monitoring with extension staff, markets and finance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case1', 4, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Aap Penjor is a prosperous mixed farmer in Semtokha who grows apples and vegetables and some herbs and has five cows on 10 acres of land facing north-west. He wants to make his farm a profitable integrated organic farm and maximise the returns by diversifying his activities and what he can offer to customers. Your guidance and advice is sought.

1. What are your broad strategies and plans for his farm to make it successful? (10 marks)', 'Broad strategy: turn the farm into an integrated, certified organic enterprise in which each part supports the others, and earn more by adding value and services.
1. Integration and zoning - plan the 10 acres into zones: apple orchard (improved varieties and density, with legumes or cover crops under the trees), vegetable and herb plots in rotation, a fodder area and the cattle shed, a compost and vermicompost unit and a biogas plant. Cow dung and urine become compost, liquid manure and biogas; crop residues and fodder feed the cows. On a north-west-facing slope at Semtokha, choose crops and varieties that suit the cooler aspect and use polyhouses for warmth.
2. Organic conversion - follow the national organic standard, keep records for the conversion period and seek certification or a participatory guarantee system; build soil fertility with compost, green manure and rotation; manage pests with resistant varieties, traps, biocontrol and permitted botanicals.
3. Diversification - high-value organic vegetables and off-season production in polyhouses, culinary and medicinal herbs, organic dairy products (milk, butter, cheese/ datshi, yoghurt), processed products (apple juice, cider vinegar, jam, dried apple, herbal teas), and services such as farm visits, farm-stay and a farm shop, as Semtokha is close to Thimphu.
4. Markets and management - a farm brand, direct sales to Thimphu households, hotels, restaurants and organic outlets, a business plan with costs and returns, skilled labour, finance and good records.', null, '[{"point": "Integrated organic farm plan: apples, vegetables, herbs and dairy linked - manure/ compost from cows to crops, crop residues and fodder to cows; zoning of 10 acres", "marks": 3}, {"point": "Organic conversion and certification under the national organic standard/ guarantee system; soil fertility and organic pest management", "marks": 2}, {"point": "Diversification: high-value organic vegetables, off-season production in polyhouses, herbs, dairy products, processing, agro-tourism/ farm stay", "marks": 3}, {"point": "Markets, branding and business management: direct sales, hotels, organic outlets, records, finance, labour and skills", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case2', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case 2
Aap Penjor is a prosperous mixed farmer in Semtokha who grows apples and vegetables and some herbs and has five cows on 10 acres of land facing north-west. He wants to make his farm a profitable integrated organic farm and maximise the returns by diversifying his activities and what he can offer to customers. Your guidance and advice is sought.

2. Where do you see risks and challenges and skill gaps that need to be addressed? Identify the problem areas along the value chain. (10 marks)', 'Production: yields usually fall during the organic conversion period; pests and diseases (apple scab, woolly aphid, fruit borers, aphids and caterpillars in vegetables) are harder to control without synthetic chemicals; keeping soil fertility with only organic sources needs a lot of manure; a north-west-facing slope gets less winter sun, so frost, cold and hail can damage crops; wildlife, water shortage in the dry season and climate variability add risk.
Skills: organic farming methods, standards and record keeping for certification; quality composting and vermicomposting; organic pest and disease management; dairy herd management, clean milk production and dairy processing; food processing, hygiene and food safety; packaging and labelling; marketing, pricing, customer service and running agro-tourism; business planning and accounts.
Value chain: inputs - limited supply of organic seed, biofertilisers and biocontrol agents; production - labour shortage; post-harvest - losses from poor handling and lack of cold storage; processing - small volumes, equipment, licences and food-safety approval; marketing - certification cost, irregular supply, uncertain price premium, competition from cheaper imported produce, transport and consumer trust in the organic claim.
Finance: investment in polyhouses, processing equipment, cattle shed, biogas and tourism facilities, and cash flow during conversion.', null, '[{"point": "Production risks: lower yields during organic conversion, pests and diseases without synthetic chemicals (apple scab, woolly aphid, codling moth/ fruit borers, vegetable pests), soil fertility, cold/ frost and hail on a north-west slope, wildlife damage, water", "marks": 3}, {"point": "Skill gaps: organic production and certification rules, composting, organic pest control, dairy hygiene and processing, food safety, marketing/ business and tourism skills", "marks": 3}, {"point": "Value chain problems: inputs (organic seeds, biocontrol agents), post-harvest losses and storage, processing and packaging, certification cost, small/ irregular volumes, price premium not assured, competition from imports, transport", "marks": 3}, {"point": "Labour shortage, finance/ investment, regulations (food and dairy licences)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case2', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case 2
Aap Penjor is a prosperous mixed farmer in Semtokha who grows apples and vegetables and some herbs and has five cows on 10 acres of land facing north-west. He wants to make his farm a profitable integrated organic farm and maximise the returns by diversifying his activities and what he can offer to customers. Your guidance and advice is sought.

3. Suggest interventions or actions required to be taken by the farmer. (10 marks)', '1. Soil fertility: set up compost and vermicompost units using cow dung, urine and crop residues; install a biogas plant and use the slurry; grow green manures and legumes; follow crop rotation; mulch the orchard and beds.
2. Organic plant protection: plant resistant varieties; keep orchard sanitation (remove fallen leaves and fruit, prune out cankers and infested shoots); use pheromone, light and sticky traps, biocontrol agents and permitted botanical sprays; grow flowering plants and herbs to attract natural enemies.
3. Infrastructure: polyhouses for off-season vegetables and seedlings, drip irrigation and water storage, an improved cattle shed with a fodder plan, fencing against wildlife, a small cool store and a hygienic processing room.
4. Skills and certification: attend trainings and exposure visits on organic farming, dairy and processing, and hospitality; follow the national organic standard, keep records and apply for organic certification; get the required food and dairy licences.
5. Marketing and finance: create a farm brand and labels, sell directly through a farm shop, weekend market, social media and home delivery in Thimphu, make supply agreements with hotels and restaurants, develop farm visits and a farm-stay, prepare a business plan and seek credit or any available support schemes; work with other organic farmers to supply steady volumes.', null, '[{"point": "Soil and nutrient actions: compost/ vermicompost, biogas slurry, green manure, legumes, rotation, mulching", "marks": 2}, {"point": "Organic pest management: resistant varieties, orchard sanitation, pruning, pheromone/ sticky traps, biocontrol, permitted botanicals, crop diversity", "marks": 2}, {"point": "Infrastructure: polyhouses, irrigation (drip), improved cattle shed and fodder, cool store, small processing unit, fencing", "marks": 2}, {"point": "Skills and certification: trainings, exposure visits, follow national organic standard, records, get certified", "marks": 2}, {"point": "Market and finance: brand, direct sales/ farm shop/ online, contracts with hotels, agro-tourism, credit/ support schemes, farmers'' group", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case2', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Aap Penjor is a prosperous mixed farmer in Semtokha who grows apples and vegetables and some herbs and has five cows on 10 acres of land facing north-west. He wants to make his farm a profitable integrated organic farm and maximise the returns by diversifying his activities and what he can offer to customers. Your guidance and advice is sought.

4. Describe a brief redevelopment plan into an organic farm with a list of products or services you could offer to customers, including some key issues that need to be included in the proposal. Make an outline of the project proposal for a business-financing institution (the paper named BOIC, the Business Opportunity and Information Centre of that time) with what information would be included under the main topics. (20 marks)', 'Redevelopment plan. Year 1: assess soils and land, zone the farm (orchard, vegetables and herbs, fodder, livestock, compost and biogas, buildings), stop synthetic inputs and start the conversion records; set up compost, vermicompost and biogas; plant green manures and legumes. Years 1-2: build polyhouses, drip irrigation, an improved cattle shed and a small processing and storage room; improve the orchard (pruning, gap filling with suitable varieties, cover crops). Years 2-3: complete conversion and obtain organic certification; launch processed products and farm visits/ farm-stay.
Products and services: certified organic apples and apple products (juice, cider vinegar, jam, dried apple chips); organic seasonal and off-season vegetables; fresh and dried herbs and herbal teas; organic milk, butter, cheese (datshi) and yoghurt; compost, vermicompost and organic seedlings for sale; farm tours, pick-your-own apples, farm-stay and farm meals; training and demonstration on organic farming for schools and farmers.
Key issues: certification costs and the conversion period, real market demand and price premium, food safety and licences for dairy and processed products, labour, water, frost and hail on the north-west slope, wildlife, waste management and the sustainability of the whole system.
Outline of the project proposal:
1. Title and applicant details - name, location, land ownership (thram), experience.
2. Background and justification - present farm, the problem or opportunity, link to national organic and food self-sufficiency goals.
3. Objectives - specific, measurable targets (area converted, products, income, jobs).
4. Project description - activities, technology and practices, products and services, location map and layout.
5. Market analysis and marketing plan - customers, demand, competition, prices, channels, branding.
6. Implementation plan - work plan and timeline, labour and management, training needs.
7. Cost and financing - investment and operating costs, own contribution, loan amount, collateral and repayment period.
8. Financial analysis - projected income and expenditure, cash flow, profit, break-even and repayment capacity.
9. Risks and mitigation - production, market, climate and financial risks and how they will be handled.
10. Social and environmental benefits - employment, organic production, soil and water conservation.
11. Monitoring and records; annexes - quotations, land documents, licences, CV, letters of support.', null, '[{"point": "Redevelopment plan: conversion timeline, land-use zones, organic practices, integration of livestock, infrastructure to be built", "marks": 5}, {"point": "Products and services: organic apples and apple products, organic vegetables and herbs (fresh, dried, herbal tea), dairy products, compost/ vermicompost, seedlings, farm visits, farm-stay, training/ demonstration farm", "marks": 4}, {"point": "Key issues: certification, market demand and price, food safety and licences, labour, water, climate risks, waste management, sustainability", "marks": 3}, {"point": "Proposal outline: title and applicant details; background/ problem; objectives; project description (activities, technology, location); market analysis and marketing plan", "marks": 4}, {"point": "Proposal outline (cont.): implementation plan and timeline; costs, financing, loan amount and collateral; financial analysis (income, cash flow, break-even, repayment); risks and mitigation; social/ environmental benefits (jobs, organic policy); annexes", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Horticulture", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2015-case2', 4, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Temperate fruit trees gradually gain tolerance to freezing in autumn as days shorten and temperatures fall. This process is called', null, 'Cold acclimation is the gradual build-up of freezing tolerance triggered by short days and low temperatures; vernalisation is cold-induced flowering and stratification breaks seed dormancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cold acclimation (hardening)', true, 1), ('B', 'Etiolation', false, 2), ('C', 'Stratification', false, 3), ('D', 'Vernalisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Allelopathy is best defined as', null, 'Allelopathy is a chemical interaction: e.g. juglone from black walnut roots and leaves inhibits tomatoes and apples nearby; the effect may be harmful or beneficial.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The effect of one plant on the growth of another through chemicals it releases into the environment', true, 1), ('B', 'The attack of one plant on another as a parasite', false, 2), ('C', 'Competition between plants for light, water and nutrients', false, 3), ('D', 'A symbiosis in which bacteria fix nitrogen in plant roots', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a budded or grafted fruit tree, the part that forms the root system and the lower part of the trunk is called the', null, 'The rootstock provides the roots and lower trunk; the scion (or bud) of the desired variety forms the fruiting top, and an interstock is a piece grafted between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interstock', false, 1), ('B', 'Budwood', false, 2), ('C', 'Rootstock', true, 3), ('D', 'Scion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A green manure crop such as sunn hemp or dhaincha gives the most benefit to the soil when it is ploughed in', null, 'At about flowering the crop has its maximum green biomass and nitrogen and a narrow C:N ratio, so it decomposes quickly; mature, woody material breaks down slowly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As dry stubble after harvesting the grain', false, 1), ('B', 'Only after it has been composted for a year', false, 2), ('C', 'At or just before flowering, while it is still succulent', true, 3), ('D', 'After the seeds are fully mature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

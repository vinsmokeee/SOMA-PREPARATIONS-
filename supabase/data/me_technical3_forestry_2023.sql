-- ME Paper III (Technical, Forestry): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'forestry', 'Forestry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'forestry') is null then raise exception 'unknown specialisation forestry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A forest management tool that improves growth rate, health and timber value of the remaining trees;', null, 'Thinning removes some trees so the remaining ones grow faster and healthier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thinning', true, 1), ('B', 'Horticulture', false, 2), ('C', 'None of the above', false, 3), ('D', 'Aviculture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A floating wood that has been washed up on the shore or riverbed is termed as', null, 'Driftwood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Debris', false, 1), ('B', 'Driftwood', true, 2), ('C', 'Log', false, 3), ('D', 'Plank', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An organism that uses carbon dioxide as its main or sole source of carbon', null, 'Autotrophs fix CO₂ as their carbon source.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heterotroph', false, 1), ('B', 'Autotroph', true, 2), ('C', 'Auxin', false, 3), ('D', 'Autosome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There are five major river basins in Bhutan. One of the following major river originates from outside of Bhutan', null, 'The Drangmechhu rises outside Bhutan (in India); the other three rise in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Punatsangchhu', false, 1), ('B', 'Mangdechhu', false, 2), ('C', 'Drangmechhu', true, 3), ('D', 'Wangchhu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fir, hemlock, spruce, larch and Junipers are found at the higher altitudes of the Bhutan Himalayas while blue pine and chirpine are found at the lower valleys. One of the following conifer species can thrive relatively in a drier site;', null, 'Chir pine (Pinus roxburghii) grows on hot, dry lower slopes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abies densa', false, 1), ('B', 'Pinus roxburghii', true, 2), ('C', 'Juniperus recurva', false, 3), ('D', 'Pinus wallichiana', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Second National Tiger Survey report 2021-2022 was launched on 29th July 2023 coinciding with the International Tiger Day. The survey report revealed increase in Tiger numbers from 2015 to 2023 by', null, 'Tigers rose from 103 (2015) to 131 (2022-23): about 27%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18%', false, 1), ('B', '26%', false, 2), ('C', '20 %', false, 3), ('D', '27%', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Conifer species are ideal for timber due to its fast growth, good wood properties and its availability. One of the following conifer species sheds leaves annually and is not widely used as timber.', null, 'Larch is a deciduous conifer, little used for timber in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cryptomeria japonica', false, 1), ('B', 'Larix griffithii', true, 2), ('C', 'Cupressus corneyana', false, 3), ('D', 'Pinus excelsa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The second national forestry inventory report was launched on 31st July 2023 coinciding with the World Rangers Day. The total forest area has reduced from 71 % in 2016 to 69.71 % in 2023. One of the reasons of forest cover reduction is', null, 'Land-use change (roads, power lines, farms, settlements) reduces forest cover.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Climate change', false, 1), ('B', 'Increase in forest biomass', false, 2), ('C', 'Pest and diseases', false, 3), ('D', 'Land-use change', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The forest regeneration assessment was carried out in 2 hectares under conifer forest types. The 2 hectares is equivalent to', null, '1 ha = 10 000 m², so 2 ha = 20 000 m².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2000 m2', false, 1), ('B', '20000 m2', true, 2), ('C', '25000 m2', false, 3), ('D', '2500 m2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The science which deals with the investigation of physical & chemical processes in the atmosphere, including observation, forecasting and modelling:', null, 'Meteorology.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydrology', false, 1), ('B', 'Meteorology', true, 2), ('C', 'Climatology', false, 3), ('D', 'Ecology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Daphne bark is used in making traditional paper. Which one of the following natural polymers is an essential constituent in paper making?', null, 'Cellulose fibres form paper.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cellulose', true, 1), ('B', 'Elastin', false, 2), ('C', 'Keratin', false, 3), ('D', 'Chitin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The impact of a person or community on the environment, expressed as the amount of land required to sustain their use of natural resources:', null, 'Ecological footprint: land needed to sustain consumption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ecological footprint', true, 1), ('B', 'Human footprint', false, 2), ('C', 'Climate impact', false, 3), ('D', 'Carbon footprint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The establishment of vegetation in an open barren area through natural process is termed as:', null, 'Colonisation of bare, lifeless ground is primary succession.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reforestation', false, 1), ('B', 'Natural regeneration', false, 2), ('C', 'Primary succession', true, 3), ('D', 'Secondary succession', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During the National Forest Inventory exercise, one of the parameters measured is diameter at breast height of a tree (DBH at 1.3 m). Why DBH data is important?', null, 'DBH is used for age/ size class, biomass and regeneration analysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biomass estimation,', false, 1), ('B', 'Regeneration dynamics,', false, 2), ('C', 'All of the above', true, 3), ('D', 'Age class distribution,', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Photosynthesis in the presence of sunlight produces sugar (later stored as starch) and oxygen. What is the chemical equation of photosynthesis?', null, '6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', '2Na+2H2O → 2NaOH + H2', false, 2), ('C', 'C6H12O6+ 6O2 → 6CO2 + 6H2O', false, 3), ('D', '6CO2 + 6H2O → C6H12O6+ 6O2.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The establishment of a forest or stand of trees in an area where there was no recent tree cover;', null, 'Afforestation: planting where there was no recent forest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Afforestation', true, 1), ('B', 'Succession', false, 2), ('C', 'Plantation', false, 3), ('D', 'Reforestation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An interaction in population ecology, whereby members of the same species compete for limited resources is called;', null, 'Competition within a species is intra-specific.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Competition', false, 1), ('B', 'Intra-specific competition', true, 2), ('C', 'All of the above', false, 3), ('D', 'Extra-specific competition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The part of the Earth’s environment in which living organisms are found and with which they interact to produce a steady-state system, effectively a whole-planet:', null, 'Biosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biosphere reserve', false, 1), ('B', 'Biosphere', true, 2), ('C', 'Biogeocoenosis', false, 3), ('D', 'Biogenesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The beginning of a seed, spore or other structure usually following a period of dormancy is:', null, 'Germination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Germination', true, 1), ('B', 'Dormancy', false, 2), ('C', 'Phenology', false, 3), ('D', 'Birth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The development of roots on a stem while it is still attached to the parent plant is termed as:', null, 'Air layering roots a stem while still on the parent plant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grafting', false, 1), ('B', 'Stem cutting', false, 2), ('C', 'Root cuttings', false, 3), ('D', 'Air layering', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The characteristics of populations change through time;', null, 'Change in populations over time is evolution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Selection', false, 1), ('B', 'Progression', false, 2), ('C', 'Stagnation', false, 3), ('D', 'Evolution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The evolutionary history of a taxonomic group;', null, 'Phylogeny.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phycology', false, 1), ('B', 'Ecology', false, 2), ('C', 'Phylogeny', true, 3), ('D', 'Phenology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The functional position of an organism in its environment, comprising the habitat in which the organism lives, the periods of time during which it occurs and is active there, and the resources it obtains there.', null, 'Ecological niche.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biosphere', false, 1), ('B', 'Biomes', false, 2), ('C', 'Ecological niche', true, 3), ('D', 'Ecosystem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutan is located in the humid eastern part of the Himalayas and is blessed with different types of forest. The evergreen oak-laurel forest dominates along the mid altitudes. These forest types are important for the community’s livelihood;', null, 'Oak-laurel forests give timber, NWFPs, fodder, leaf litter and water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Timber and non-timber resource', false, 1), ('B', 'Fodder and litter for cattle bedding', false, 2), ('C', 'Main water source', false, 3), ('D', 'All of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following ecosystems would you expect to have the highest biodiversity?', null, 'Tropical wet forests have the highest biodiversity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sub-tropical desert', false, 1), ('B', 'Temperate grassland', false, 2), ('C', 'Tropical wet forest', true, 3), ('D', 'Boreal forest', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Department of forest is prescribing a clear-fell silvicultural system in an experimental watershed. What would be the effect on the ecosystem dynamics?', null, 'Clear-felling raises surface run-off and nutrient and soil loss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase nutrient export and surface run-off', true, 1), ('B', 'Enhance growth of aboveground biomass', false, 2), ('C', 'Increases the water discharge throughout the year', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The only country in the world with its constitution mandated to keep 60 % forest cover for all time to come.', null, 'Bhutan (not listed) is the country with the 60% forest-cover mandate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Japan', false, 1), ('B', 'Korea', false, 2), ('C', 'None of the above', true, 3), ('D', 'Belgium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is watershed and why watershed management is important particularly in the mountainous country? (5 marks)', 'A watershed (catchment) is the area of land, bounded by ridges, from which all rainfall drains to a common outlet such as a stream, river or lake. In a mountainous country like Bhutan watershed management is vital because steep slopes and heavy monsoon rain cause soil erosion, landslides and flash floods; forests and soils in watersheds regulate water for drinking, irrigation and hydropower (the main source of national revenue) and reduce sedimentation of reservoirs; many springs are drying; and upstream land use directly affects downstream communities. Managing land use, forest cover and water sources together keeps water secure and reduces disasters.', null, '[{"point": "Watershed: land area draining to a common outlet (stream/ river), bounded by ridges", "marks": 1.5}, {"point": "Importance in mountains: steep slopes - erosion and landslides; water supply for drinking, irrigation and hydropower; floods and sedimentation; springs drying; livelihoods; downstream link", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is sustainable forest management? Give 3 examples of prescribed silvicultural practices in Bhutan. (5 marks)', 'Sustainable forest management means managing forests so that they provide timber, non-wood products and ecosystem services to people today while keeping their biodiversity, productivity, regeneration capacity and vitality for future generations - balancing ecological, economic and social values. Silvicultural practices prescribed in Bhutan''s forest management units include: (1) group selection or single-tree selection felling in mixed conifer forests; (2) shelterwood or seed-tree systems to encourage natural regeneration of blue pine and fir; (3) small clear-fell coupes with replanting in plantations, plus thinning and enrichment planting; community forests follow approved management plans.', null, '[{"point": "SFM: managing forests to meet present needs for products and services without compromising future generations - maintaining ecological, economic, social values", "marks": 2}, {"point": "Three examples (1 each): group selection/ single-tree selection in conifer forests, shelterwood, clear-felling in small coupes with replanting (chir pine), thinning, enrichment planting, community forestry management plans", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Waste management is a major problem in Bhutan. Why waste management is still a challenge? What are your innovative ideas in tackling the waste management? Please do not cite the ideas and plans that are already in practice. (5 marks)', 'Challenges: urban growth and changing lifestyles produce more waste, especially imported plastic packaging; households rarely segregate; collection is weak in rural areas and landfills like Memelakha are full; small volumes and long transport make recycling uneconomic; enforcement of the Waste Prevention and Management Act is weak; and attitudes (''someone else will clean'') persist. Ideas (marked on originality and practicality): a deposit-refund system on bottles and cans collected at shops; a points app rewarding households for segregated waste, redeemable for electricity or phone credit; requiring importers to take back packaging at Phuentsholing; turning farm and food waste into biochar or briquettes by youth enterprises; and ''zero-waste'' certification for hotels and offices linked to tax benefits.', null, '[{"point": "Challenges: rapid urbanisation and consumption, imported packaging/ plastics, poor segregation, limited landfills/ collection in rural areas, low recycling markets/ small volumes, behaviour and enforcement, steep terrain/ transport cost", "marks": 2.5}, {"point": "Original, practical ideas (e.g. deposit-refund for bottles, digital incentives, producer take-back at border, biochar from organic waste, community composting enterprises) explained", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the following:

a) Ecological niche (2.5 marks)', 'a) An ecological niche is the functional role and position of a species in its ecosystem - the habitat it lives in, the resources it uses (food, light, space), when it is active, and how it interacts with other species. The fundamental niche is what it could occupy; the realised niche is what it actually occupies because of competition. Two species cannot share exactly the same niche for long (competitive exclusion).', null, '[{"point": "Role and position of a species in its ecosystem - habitat, resources used, activity time, interactions; fundamental vs realised niche; no two species share the same niche", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-s4', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the following:

b) Species area curve (2.5 marks)', 'b) A species-area curve is a graph of the number of species recorded against the area sampled. It rises steeply at first and then levels off as fewer new species are found (S = cA^z). It is used to decide the minimum sample (quadrat) size in vegetation surveys and shows that losing habitat area leads to loss of species.', null, '[{"point": "Graph of number of species against area sampled; rises steeply then levels off; S = cA^z; used to find minimum sampling area and in conservation (habitat loss → species loss)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-s4', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY I: Vegetation pattern of the Bhutan Himalayas and its importance
Bhutan is a mountainous country located in the humid eastern part of the Himalayas with a relatively limited flat-land along the river valleys. These river valleys are so called dry valleys running north-south direction along the mid-altitudes where major settlements are located. These river valleys are distributed from east to west separated by the mountain passes that make up the entire country. Dry valleys are defined by drier conditions along the valley bottoms and moisture conditions increases along the altitudes leading to moist-wet conditions under cloud cover on the mountaintops. These local climatic phenomena are influenced by the mountain-valley wind circulation system. As a result, a unique distribution pattern of vegetation are formed along the altitudinal gradient from humid conifer forest on the mountain top, wet oak-laurel forest along the mid-altitude to dry pine forest at the lower altitude near the valley bottom. Thus, forming an important habitat for different types of lifeforms of the mountain ecosystems.

1. How important are the mountain forest resources to the communities along the downstream river valleys? Briefly state at least two important resources besides timber and non-timber forest resources. (15 marks)', 'Mountain forests support valley communities'' livelihoods and culture: fuelwood, fodder, leaf litter for manure, building materials and sacred sites. Beyond timber and non-timber products, the key resources are: (1) water - the moist conifer and oak forests on the ridges capture cloud moisture and rain and release it slowly to springs and streams that supply drinking water, irrigation for paddy and hydropower; (2) soil protection - forest cover stabilises steep slopes, preventing erosion, landslides and floods that would bury fields and settlements below; also climate regulation and carbon storage, biodiversity and pollinators for crops, grazing land and ecotourism. What happens upstream directly affects the safety and prosperity of the valleys downstream.', null, '[{"point": "Importance: livelihoods, subsistence (fuelwood, fodder, leaf litter, building materials), cultural/ spiritual", "marks": 5}, {"point": "Two+ resources besides timber/ NWFP: water (drinking, irrigation, hydropower), soil protection/ slope stability, climate regulation and carbon, biodiversity/ pollinators, recreation/ ecotourism, grazing", "marks": 7}, {"point": "Upstream-downstream link explained", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case1', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY I: Vegetation pattern of the Bhutan Himalayas and its importance
Bhutan is a mountainous country located in the humid eastern part of the Himalayas with a relatively limited flat-land along the river valleys. These river valleys are so called dry valleys running north-south direction along the mid-altitudes where major settlements are located. These river valleys are distributed from east to west separated by the mountain passes that make up the entire country. Dry valleys are defined by drier conditions along the valley bottoms and moisture conditions increases along the altitudes leading to moist-wet conditions under cloud cover on the mountaintops. These local climatic phenomena are influenced by the mountain-valley wind circulation system. As a result, a unique distribution pattern of vegetation are formed along the altitudinal gradient from humid conifer forest on the mountain top, wet oak-laurel forest along the mid-altitude to dry pine forest at the lower altitude near the valley bottom. Thus, forming an important habitat for different types of lifeforms of the mountain ecosystems.

2. Why are major settlements located along the valley bottom? (10 marks)', 'The valley bottoms provide the limited flat or gently sloping land available in Bhutan for houses and farming, with fertile alluvial soils for paddy and other crops; rivers and streams supply water for drinking and irrigation; the dry valleys have a warmer, sunnier and less wet climate than the cloudy, cold ridges; communication routes, roads and trade follow the rivers; and historically dzongs were built at confluences, so towns and services grew around them.', null, '[{"point": "Flat or gentle land for building and farming (paddy terraces), fertile alluvial soils", "marks": 3}, {"point": "Water from rivers for drinking/ irrigation; warmer, drier climate in dry valleys, less rain and cloud", "marks": 3}, {"point": "Access/ transport along rivers and roads, historical dzongs at confluences, trade and services", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case1', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY I: Vegetation pattern of the Bhutan Himalayas and its importance
Bhutan is a mountainous country located in the humid eastern part of the Himalayas with a relatively limited flat-land along the river valleys. These river valleys are so called dry valleys running north-south direction along the mid-altitudes where major settlements are located. These river valleys are distributed from east to west separated by the mountain passes that make up the entire country. Dry valleys are defined by drier conditions along the valley bottoms and moisture conditions increases along the altitudes leading to moist-wet conditions under cloud cover on the mountaintops. These local climatic phenomena are influenced by the mountain-valley wind circulation system. As a result, a unique distribution pattern of vegetation are formed along the altitudinal gradient from humid conifer forest on the mountain top, wet oak-laurel forest along the mid-altitude to dry pine forest at the lower altitude near the valley bottom. Thus, forming an important habitat for different types of lifeforms of the mountain ecosystems.

3. Which forest types are potential for commercial logging along the altitudinal gradient? What are the recommended silvicultural treatments? (10 marks)', 'The productive commercial forests are the mixed conifer forests (spruce, hemlock, fir, with some broadleaves) at about 2,500-3,500 m and the blue pine forests at about 2,000-3,000 m; chir pine forests in the lower dry valleys also yield timber. High fir forests near the treeline, steep slopes and critical watersheds should be protected. Recommended treatments: single-tree or group selection and shelterwood systems in mixed conifer and fir to keep continuous cover and encourage regeneration; for light-demanding pines, small clear-fell or seed-tree coupes followed by natural regeneration or replanting; pre-commercial and commercial thinning; enrichment planting; and cable cranes rather than ground skidding to reduce soil damage.', null, '[{"point": "Commercial: mixed conifer (spruce, hemlock, fir) and blue pine at mid-high altitudes; chir pine at lower; some broadleaf; not fir near treeline/ steep/ watershed protection areas", "marks": 5}, {"point": "Treatments: selection/ group selection and shelterwood in mixed conifer and fir, clear-felling in small coupes with replanting/ seed trees in blue and chir pine, thinning, enrichment planting, cable logging to reduce damage", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case1', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY I: Vegetation pattern of the Bhutan Himalayas and its importance
Bhutan is a mountainous country located in the humid eastern part of the Himalayas with a relatively limited flat-land along the river valleys. These river valleys are so called dry valleys running north-south direction along the mid-altitudes where major settlements are located. These river valleys are distributed from east to west separated by the mountain passes that make up the entire country. Dry valleys are defined by drier conditions along the valley bottoms and moisture conditions increases along the altitudes leading to moist-wet conditions under cloud cover on the mountaintops. These local climatic phenomena are influenced by the mountain-valley wind circulation system. As a result, a unique distribution pattern of vegetation are formed along the altitudinal gradient from humid conifer forest on the mountain top, wet oak-laurel forest along the mid-altitude to dry pine forest at the lower altitude near the valley bottom. Thus, forming an important habitat for different types of lifeforms of the mountain ecosystems.

4. What are the economic and ecological potentials of these mountain forest ecosystems? (15 marks)', 'Economic: sustainable timber supply for construction and wood-based industries; non-wood forest products such as cordyceps, mushrooms, medicinal plants, bamboo, cane and lemongrass oil; ecotourism (trekking, birding, cultural sites); the water that drives hydropower and agriculture; and carbon credits and payment for ecosystem services, creating rural jobs. Ecological: rich biodiversity and habitat for species such as tiger, red panda, takin and many birds along the altitudinal gradient; regulation of water flow and quality; soil and slope protection; carbon storage that keeps Bhutan carbon negative; nutrient cycling; and connectivity for wildlife through corridors.', null, '[{"point": "Economic: timber and wood industries, NWFPs (cordyceps, mushrooms, medicinal plants, lemongrass), ecotourism, hydropower via water, carbon credits/ payment for ecosystem services, employment", "marks": 7}, {"point": "Ecological: biodiversity and habitats (tiger, red panda, takin), watershed regulation, soil conservation, carbon sequestration/ climate regulation, nutrient cycling, connectivity", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case1', 4, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II: Gangtey-Phobji RAMSAR site (Wetland of International importance)
Gangtey-Phobji wetland is the third RAMSAR site (wetland of international importance) declared in 2016. It is located at 2900 m a.s.l. in Wangduephodrang, West-Central Bhutan. Gangtey-Phobji has the largest high-altitude wetland and serves as an important winter roosting habitat for over 300 black-necked cranes (Grus nigricollis) every year. The core wetland area occupies the valley bottom while lower slopes were dominated by agricultural fields mainly potato cultivation and buckwheat.
Higher soil moisture contents were recorded on the surrounding mountaintops and decreased towards the lower altitude in the pine forest zone and again soil moisture increased towards the wetland. The major life-form of forests along the North-East were mixed-conifer at the mountain top and Blue Pine Forest at the lower altitude. On the contrary, along the South-West Mountain slopes, the major life-form was mainly Blue Pine Forest stretching from mountain top to the lower altitude.

1. Why Bhutan declared RAMSAR sites when 51.44 % of the total geographical area is already under the protected area system comprising of National Parks, Wildlife Sanctuaries, Strict Nature Reserves and Biological Corridors? Justify your stand. (20 marks)', 'Stand: declaring Ramsar sites was justified. Most of Bhutan''s protected area system covers forests and mountains, but wetlands such as Gangtey-Phobji, Bumdeling and Khotokha lie in inhabited valleys largely outside strict protection, where farming, roads and settlements put pressure on them. Wetlands are small, fragile and unique ecosystems - high-altitude marshes and peatlands that are the winter home of over 300 endangered black-necked cranes - so they need specific management. Ramsar designation gives international recognition and commitment to ''wise use'', which suits areas where people live; it brings technical and financial support, research and monitoring, and supports Bhutan''s commitments on biodiversity and climate (peat stores carbon). It also boosts ecotourism (the Black-necked Crane Festival) and community pride, and protects cultural values.', null, '[{"point": "Wetlands like Gangtey-Phobji lie largely outside PAs/ in inhabited valleys - need specific protection", "marks": 5}, {"point": "Ramsar gives international recognition, commitments to wise use, access to technical/ financial support, monitoring", "marks": 5}, {"point": "Wetlands are unique, fragile, small ecosystems (black-necked crane habitat, high-altitude peat) not covered by PA zoning; community-based wise use rather than strict protection", "marks": 5}, {"point": "Supports ecotourism, cultural values, climate commitments; clear stand and justification", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case2', 1, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II: Gangtey-Phobji RAMSAR site (Wetland of International importance)
Gangtey-Phobji wetland is the third RAMSAR site (wetland of international importance) declared in 2016. It is located at 2900 m a.s.l. in Wangduephodrang, West-Central Bhutan. Gangtey-Phobji has the largest high-altitude wetland and serves as an important winter roosting habitat for over 300 black-necked cranes (Grus nigricollis) every year. The core wetland area occupies the valley bottom while lower slopes were dominated by agricultural fields mainly potato cultivation and buckwheat.
Higher soil moisture contents were recorded on the surrounding mountaintops and decreased towards the lower altitude in the pine forest zone and again soil moisture increased towards the wetland. The major life-form of forests along the North-East were mixed-conifer at the mountain top and Blue Pine Forest at the lower altitude. On the contrary, along the South-West Mountain slopes, the major life-form was mainly Blue Pine Forest stretching from mountain top to the lower altitude.

2. What are the wetland conservation benefits to the livelihoods of the local communities? State ecological importance of the wetland conservation. (15 marks)', 'Livelihoods: crane tourism brings income from homestays, guiding, handicrafts and the annual Black-necked Crane Festival; the wetland supplies water for drinking, potatoes and other crops and pasture for cattle and horses; it supports cultural and spiritual values linked to the cranes and Gangtey Goenpa. Ecological importance: winter roosting habitat for the vulnerable black-necked crane and other water birds; acts as a sponge that stores water, recharges groundwater, regulates stream flow and reduces floods; filters sediments and nutrients, improving water quality; stores carbon in peat soils; and supports diverse plants, insects and amphibians.', null, '[{"point": "Livelihood: ecotourism income (homestays, guides, crane festival), water for drinking/ irrigation, grazing, fertile soils, cultural/ spiritual values, NWFPs", "marks": 7}, {"point": "Ecological: habitat for black-necked cranes and other birds, water regulation (sponge, flood control, groundwater recharge), water purification, carbon storage in peat, biodiversity", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case2', 2, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II: Gangtey-Phobji RAMSAR site (Wetland of International importance)
Gangtey-Phobji wetland is the third RAMSAR site (wetland of international importance) declared in 2016. It is located at 2900 m a.s.l. in Wangduephodrang, West-Central Bhutan. Gangtey-Phobji has the largest high-altitude wetland and serves as an important winter roosting habitat for over 300 black-necked cranes (Grus nigricollis) every year. The core wetland area occupies the valley bottom while lower slopes were dominated by agricultural fields mainly potato cultivation and buckwheat.
Higher soil moisture contents were recorded on the surrounding mountaintops and decreased towards the lower altitude in the pine forest zone and again soil moisture increased towards the wetland. The major life-form of forests along the North-East were mixed-conifer at the mountain top and Blue Pine Forest at the lower altitude. On the contrary, along the South-West Mountain slopes, the major life-form was mainly Blue Pine Forest stretching from mountain top to the lower altitude.

3. How important are the surrounding forests in sustainable management of wetland? And what are the potential threats to wetland conservation and its implication to other biodiversity conservation? (15 marks)', 'The surrounding mixed-conifer and blue pine forests form the catchment that feeds the wetland: they capture rain and cloud moisture and release it slowly, keep soil moisture, prevent erosion and siltation of the marsh, moderate the microclimate and link habitats. Threats: draining and converting marsh to potato fields, fertiliser and pesticide runoff, overgrazing and trampling, roads, buildings and power lines (cranes collide with lines - Gangtey''s lines were put underground for this reason), unregulated tourism, invasive plants, forest degradation upstream and climate change drying the wetland. Implications: loss of crane habitat and other wetland species, reduced water for people, and wider loss of biodiversity and landscape connectivity, so the wetland must be managed together with its forests and farms as one landscape.', null, '[{"point": "Forests: catchment that feeds water and soil moisture to the wetland, reduce erosion/ siltation, regulate microclimate, habitat connectivity", "marks": 5}, {"point": "Threats: drainage and conversion for potato farming, fertiliser/ pesticide runoff, overgrazing, roads/ power lines (crane collisions), settlement and tourism pressure, invasive species, climate change, forest degradation upstream", "marks": 6}, {"point": "Implications: loss of cranes and other species, reduced water, cascading effects on food webs and landscape connectivity; need integrated landscape management", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Forestry", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-forestry2023-case2', 3, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The College of Natural Resources, which trains Bhutan''s foresters, is located at', null, 'CNR (Royal University of Bhutan) is at Lobesa, Punakha.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lobesa, Punakha', true, 1), ('B', 'Paro', false, 2), ('C', 'Gedu, Chukha', false, 3), ('D', 'Kanglung, Trashigang', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gregarious flowering in many bamboo species is usually followed by', null, 'Most bamboos are monocarpic: clumps die after mass flowering and seeding, often followed by rodent outbreaks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'doubling of culm height', false, 1), ('B', 'faster growth of the same clumps', false, 2), ('C', 'no change', false, 3), ('D', 'death of the flowering clumps', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan''s protected area system, biological corridors are mainly meant to', null, 'Corridors link national parks and sanctuaries so animal populations are not isolated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'forestry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Forestry): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'forestry'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'connect protected areas for wildlife movement and gene flow', true, 1), ('B', 'mark district boundaries', false, 2), ('C', 'serve as hydropower reservoirs', false, 3), ('D', 'allow commercial logging', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

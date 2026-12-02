-- ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'environmental-science', 'Environmental Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'environmental-science') is null then raise exception 'unknown specialisation environmental-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an air pollutant?', null, 'Nitrogen gas makes up about 78% of clean air and is harmless; smoke and sulphur dioxide are pollutants, and excess carbon dioxide is treated as a pollutant (greenhouse gas).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nitrogen Gas', true, 1), ('B', 'Carbon Dioxide', false, 2), ('C', 'Sulphur Dioxide', false, 3), ('D', 'Smoke', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which part of the plant evaporates water?', null, 'Water evaporates from leaves through the stomata (transpiration).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stomata', true, 1), ('B', 'Branch', false, 2), ('C', 'Fruit', false, 3), ('D', 'Root', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which energy is converted into electrical energy by a solar cell?', null, 'A solar (photovoltaic) cell converts the energy of sunlight directly into electricity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chemical Energy', false, 1), ('B', 'Solar Energy', true, 2), ('C', 'Nuclear Energy', false, 3), ('D', 'Magnetic Energy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which state of matter is the distance between the molecules minimum?', null, 'In solids the particles are packed most closely, held by strong forces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gas', false, 1), ('B', 'Plasma', false, 2), ('C', 'Liquid', false, 3), ('D', 'Solid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tobacco addiction is caused due to', null, 'Nicotine is the addictive substance in tobacco.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Caffeine', false, 1), ('B', 'Histamine', false, 2), ('C', 'Nicotine', true, 3), ('D', 'Cocaine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ozone layer is found in', null, 'Most of the ozone layer lies in the stratosphere, about 15-35 km above the Earth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thermosphere', false, 1), ('B', 'Mesosphere', false, 2), ('C', 'Stratosphere', true, 3), ('D', 'Troposphere', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sugar is a form of', null, 'Sugars (glucose, sucrose) are carbohydrates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbohydrate', true, 1), ('B', 'Water', false, 2), ('C', 'Fat', false, 3), ('D', 'Protein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following plays an important role in the cause of rainfall?', null, 'Water evaporates, the vapour rises, cools and condenses into cloud droplets that fall as rain - both processes are needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Evaporation', false, 1), ('B', 'Both Evaporation and Condensation', true, 2), ('C', 'Filtration', false, 3), ('D', 'Condensation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When we exhale, our lungs have to', null, 'When we breathe out the diaphragm and rib muscles relax, the chest cavity becomes smaller and the lungs contract, pushing air out.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contract', true, 1), ('B', 'Expand', false, 2), ('C', 'Be still', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Non-green plants like mushroom cannot make their own food because', null, 'Mushrooms (fungi) have no chlorophyll, so they cannot photosynthesise and live on dead or living organic matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They lack photo-tropism', false, 1), ('B', 'They lack roots to suck water', false, 2), ('C', 'They lack chlorophyll', true, 3), ('D', 'They are too small', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When cool air flows from a high mountain region to a region of lower elevation, the air will', null, 'Descending air is compressed by the higher pressure and warms adiabatically (about 10 °C per km when dry).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Undergo adiabatic warming', true, 1), ('B', 'Increase in moisture content', false, 2), ('C', 'Condense, forming large amounts of dew', false, 3), ('D', 'Undergo adiabatic cooling', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Animals in which of the following groups may have a backbone and a spinal cord?', null, 'Chordates (which include vertebrates) have a notochord and nerve cord; vertebrates have a backbone and spinal cord.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Invertebrates', false, 1), ('B', 'Echinoderms', false, 2), ('C', 'Chordates', true, 3), ('D', 'Mollusks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Royal Government of Bhutan ratified the Nagoya Protocol under the Convention on Biological Diversity in', null, 'Bhutan deposited its instrument of ratification of the Nagoya Protocol on 30 September 2013 (UN Treaty Event).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'August 2013', false, 1), ('B', 'January 2014', false, 2), ('C', 'January 2013', false, 3), ('D', 'September 2013', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A high Biological Oxygen Demand (BOD) indicates', null, 'A high BOD means a lot of organic matter that microbes are breaking down, using up oxygen: a sign of heavy (organic/ microbial) pollution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'absence of microbial action', false, 1), ('B', 'that water is pure', false, 2), ('C', 'low level of microbial pollution', false, 3), ('D', 'high level of microbial pollution', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Group of individuals of the same species that share common attributes are called', null, 'A population is a group of individuals of the same species living in an area and sharing common attributes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Society', false, 1), ('B', 'Population', true, 2), ('C', 'Ecotype', false, 3), ('D', 'Community', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What will be the outcome of eutrophication of surface waters?', null, 'Excess nutrients (N and P) cause algal blooms and overproduction of plant biomass, which then decays and uses up oxygen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease in phosphorus concentration', false, 1), ('B', 'Decrease in nitrogen concentration', false, 2), ('C', 'Decrease in both nitrogen and phosphorus concentrations', false, 3), ('D', 'Overproduction of biomass', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bacterial decomposition of biological materials under aerobic condition is', null, 'Composting is the aerobic decomposition of organic material by microbes; fermentation is anaerobic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Contamination', false, 1), ('B', 'Fermentation', false, 2), ('C', 'Fertilizer', false, 3), ('D', 'Composting', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When you go shopping, what are you expected to do to save the environment?', null, 'Buying products with less packaging reduces waste at the source.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shop for products that have as little packaging as possible.', true, 1), ('B', 'Buy paper towels and napkins.', false, 2), ('C', 'Do not reduce the frequency of shopping.', false, 3), ('D', 'In any shop, use a bag even if it is not needed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Climatic stress is caused by insufficient and/or excessive regime of', null, 'Too little or too much heat, humidity or solar radiation all cause climatic stress in organisms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Temperature', false, 1), ('B', 'Solar radiation', false, 2), ('C', 'All of the above', true, 3), ('D', 'Humidity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chemical that is used to ripen mangoes is', null, 'Calcium carbide reacts with moisture to release acetylene, which ripens fruit (a practice now banned in many countries because of impurities).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium sulphide', false, 1), ('B', 'Calcium carbonate', false, 2), ('C', 'Calcium carbide', true, 3), ('D', 'Calcium chloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a renewable energy source?', null, 'Natural gas is a fossil fuel formed over millions of years and cannot be renewed; wind, solar and biomass are renewable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Solar', false, 1), ('B', 'Natural gas', true, 2), ('C', 'Biomass', false, 3), ('D', 'Wind', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term "exothermic" refers to a chemical reaction', null, 'An exothermic reaction gives out heat to the surroundings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in which heat is absorbed.', false, 1), ('B', 'that proceeds very rapidly.', false, 2), ('C', 'that requires high temperature to begin the reaction.', false, 3), ('D', 'in which heat is given out.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mercury is particularly hazardous to human health because', null, 'Mercury (as methylmercury) bioaccumulates and biomagnifies up the food chain, reaching high levels in fish and the people who eat them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'as a pure metal, it is very soluble in water, hence easily absorbed through drinking water.', false, 1), ('B', 'it bioaccumulates high up in the food chain.', true, 2), ('C', 'it is light and volatile, and so is widely dispersed through the environment by wind.', false, 3), ('D', 'as a heavy metal, it can cause serious impact injury.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name four segments of environment and explain them in brief. (5 marks)', 'The environment is commonly divided into four interacting segments. (1) Atmosphere: the envelope of gases around the Earth - about 78% nitrogen, 21% oxygen, argon, carbon dioxide, water vapour and traces of other gases - in layers (troposphere, stratosphere, mesosphere, thermosphere). It supplies oxygen for breathing and carbon dioxide for photosynthesis, its ozone layer absorbs harmful ultraviolet radiation, and it keeps the Earth warm and drives weather and climate. (2) Hydrosphere: all the water on Earth - oceans and seas (about 97%), polar ice and glaciers, rivers, lakes, groundwater and water vapour. Water is essential for all life and moves through the water cycle. (3) Lithosphere: the solid outer layer of the Earth - the crust and upper mantle - made of rocks, minerals and soil; it supports plants and land animals and is the source of minerals, nutrients and fossil fuels. (4) Biosphere: the thin zone where air, water and land meet and life exists; it includes all living organisms - plants, animals and microorganisms - and their interactions with each other and with the physical environment in ecosystems.', null, '[{"point": "Atmosphere: the layer of gases (N₂ 78%, O₂ 21%, Ar, CO₂, water vapour) around the Earth - troposphere, stratosphere (ozone) etc.; supplies O₂ and CO₂, protects from UV, regulates temperature and weather", "marks": 1.25}, {"point": "Hydrosphere: all water on Earth - oceans (about 97%), ice caps and glaciers, rivers, lakes, groundwater, water vapour; needed by all life, water cycle", "marks": 1.25}, {"point": "Lithosphere: the solid outer crust and upper mantle - rocks, minerals and soil; supports plants and land life, source of minerals and nutrients", "marks": 1.25}, {"point": "Biosphere: the zone where life exists, where the atmosphere, hydrosphere and lithosphere meet; all living organisms and their interactions (ecosystems)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is endangered species? (5 marks)', 'An endangered species is a species of plant or animal whose population has fallen so low, or whose range has shrunk so much, that it faces a very high risk of becoming extinct in the wild in the near future unless the threats are removed. In the IUCN Red List, ''Endangered'' is one of the three threatened categories (Vulnerable, Endangered, Critically Endangered), assessed by criteria such as the rate of population decline, the size of the geographic range and the number of mature individuals left. Species become endangered mainly through habitat loss and fragmentation, poaching and illegal wildlife trade, pollution, invasive species, disease and climate change. Examples found in Bhutan include the tiger, red panda, snow leopard, Asian elephant and golden langur (all Endangered), and the white-bellied heron (Critically Endangered). They are conserved through protected areas and biological corridors, legal protection (totally protected species under Bhutan''s forest and nature conservation law; CITES for international trade), captive breeding and reintroduction, and community awareness and participation.', null, '[{"point": "Definition: a species at very high risk of extinction in the wild in the near future because its numbers or range have fallen sharply", "marks": 1.5}, {"point": "IUCN Red List: ''Endangered'' (EN) is one of the threatened categories, between Vulnerable and Critically Endangered; criteria - population decline, small range, few mature individuals", "marks": 1}, {"point": "Causes: habitat loss and fragmentation, poaching and illegal trade, pollution, invasive species, climate change, disease", "marks": 1}, {"point": "Examples, including Bhutan: tiger, red panda, snow leopard, Asian elephant, golden langur (Endangered); white-bellied heron (Critically Endangered)", "marks": 1}, {"point": "Conservation: protected areas and corridors, laws (Forest and Nature Conservation Act; Schedule I species), CITES, captive breeding, community awareness", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the causes of soil pollution? (5 marks)', 'Soil pollution is the presence of harmful substances in the soil at levels that damage soil life, plants, animals and people. Its main causes are: (1) agricultural chemicals - excessive or improper use of chemical fertilisers, pesticides, herbicides and fungicides; persistent chemicals such as DDT stay in the soil for years; (2) solid waste - open dumping and poor landfilling of municipal waste, plastics, batteries, e-waste and medical waste, whose leachate carries chemicals and heavy metals into the soil; (3) industrial and mining activities - discharge of effluents and sludge, heavy metals (lead, cadmium, mercury, chromium, arsenic), fly ash, mine tailings and chemical spills; (4) other sources - untreated sewage and leaking septic tanks, spills of oil and fuel from vehicles and storage tanks, acid rain and the fallout of air pollutants, and irrigation with polluted water. Deforestation and erosion also degrade the soil and make pollution worse.', null, '[{"point": "Agricultural chemicals: excessive or wrong use of chemical fertilisers, pesticides, herbicides and fungicides; persistent chemicals such as DDT", "marks": 1.25}, {"point": "Solid waste: open dumping of municipal waste, plastics, e-waste, medical waste; leachate from landfills", "marks": 1.25}, {"point": "Industrial and mining activities: effluents, sludge, heavy metals (lead, cadmium, mercury, chromium), fly ash, mine tailings and spills", "marks": 1.25}, {"point": "Others: untreated sewage and septic leakage; oil and fuel spills; acid rain and deposition of air pollutants; deforestation and erosion bringing salinity/ degradation", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is payment for environmental services? (5 marks)', 'Payment for environmental (ecosystem) services (PES) is an arrangement in which the people who benefit from a service provided by nature pay those who manage the land or resource that produces it, so that they keep protecting or improving it. It is usually voluntary and conditional: there is a clearly defined service (such as clean and regular water supply, carbon storage, biodiversity, soil protection or scenic beauty), at least one buyer (e.g. downstream water users, a town''s water utility, a hydropower plant, tourists or a carbon buyer), at least one seller (e.g. upstream farmers or community forest groups), and the payment is made only if the agreed land use or service is maintained. For example, downstream households and water users may pay an upstream community to stop grazing and burning in the forest around a water source; in Bhutan, community watershed PES schemes (such as the one at Yakpugang in Mongar) and a national PES framework have been developed. PES applies the ''beneficiary pays'' principle, gives rural communities income for conservation and provides lasting finance for protecting ecosystems.', null, '[{"point": "Definition: a voluntary, conditional arrangement in which beneficiaries (users) of an ecosystem service pay the providers (land owners/ managers) to maintain or improve that service", "marks": 2}, {"point": "Elements: a well-defined service (e.g. clean water, carbon, biodiversity, scenic beauty); buyer(s); seller(s); payment conditional on the service/ land use being delivered", "marks": 1}, {"point": "Examples: downstream water users or a hydropower company paying upstream communities to protect forests and watersheds; carbon payments (REDD+); in Bhutan, community watershed PES schemes (e.g. in Mongar) and a national PES framework", "marks": 1}, {"point": "Benefits: rewards conservation, gives income to rural communities, internalises environmental values (''beneficiary pays''), sustainable financing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan has the Constitutional mandate to maintain 60% of the forest cover at all times to come and currently has 51.40% of the total land area under Protected Area networks. Based on this, answer the following questions:

1. What are the different types of Protected Areas networks in the country? (10 marks)', 'Bhutan''s protected area network is made up of several types. (1) National parks - five: Jigme Dorji National Park, Jigme Singye Wangchuck National Park, Royal Manas National Park, Phrumsengla National Park and Wangchuck Centennial National Park. They conserve large representative ecosystems while allowing the people living in them to continue sustainable use under zoning. (2) Wildlife sanctuaries - four: Bumdeling, Sakteng, Jomotsangkha and Phibsoo Wildlife Sanctuaries, set aside mainly to protect particular wildlife species and their habitats (e.g. black-necked cranes at Bumdeling, sal forest and spotted deer at Phibsoo). (3) Strict nature reserve - one: Jigme Khesar Strict Nature Reserve (formerly Toorsa) in Haa and Samtse, kept with minimal human interference for conservation and research. (4) Biological corridors - eight corridors (in most sources) linking the parks and sanctuaries so that animals such as tigers and elephants can move between them and populations stay genetically connected. (5) The Royal Botanical Park at Lampelri is also part of the conservation network. Together the parks, sanctuaries, reserve and corridors cover about 51% of the country.', null, '[{"point": "National parks (five): Jigme Dorji, Jigme Singye Wangchuck, Royal Manas, Phrumsengla and Wangchuck Centennial National Parks", "marks": 3}, {"point": "Wildlife sanctuaries (four): Bumdeling, Sakteng, Jomotsangkha and Phibsoo Wildlife Sanctuaries", "marks": 2.5}, {"point": "Strict nature reserve (one): Jigme Khesar Strict Nature Reserve (Toorsa)", "marks": 1.5}, {"point": "Biological corridors (eight in most sources) linking the protected areas; and the Royal Botanical Park (Lampelri)", "marks": 2}, {"point": "Purpose of each type briefly (parks: conservation with sustainable use by residents; sanctuaries: wildlife/ species habitats; strict reserve: minimal human use, research; corridors: movement and gene flow); together about 51% of the country", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case1', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan has the Constitutional mandate to maintain 60% of the forest cover at all times to come and currently has 51.40% of the total land area under Protected Area networks. Based on this, answer the following questions:

2. What are some of the benefits of maintaining Protected Areas in the country? (10 marks)', 'Protected areas bring many benefits. (1) Biodiversity: they keep the habitats of Bhutan''s rich wildlife and plants - including tigers, snow leopards, red pandas, takins, golden langurs, black-necked cranes and white-bellied herons - and conserve genetic resources and representative ecosystems from subtropical forests to alpine meadows. (2) Water and soil: most of the country''s rivers rise in or flow through protected areas; the forests regulate river flows and protect watersheds that supply drinking water, irrigation and the hydropower that is Bhutan''s main source of revenue, and they hold the soil, reducing landslides, erosion, sedimentation and floods. (3) Climate: the forests store carbon and absorb more carbon dioxide than the country emits, so Bhutan stays carbon negative; healthy ecosystems also make communities more resilient to climate change. (4) People and economy: they support ecotourism (trekking, birdwatching) and local jobs, provide non-wood forest products such as cordyceps and medicinal plants under sustainable management, protect sacred mountains, lakes and cultural sites, and serve as places for research and education. They help Bhutan meet its constitutional mandate of 60% forest cover and the environmental pillar of Gross National Happiness, and they enhance the country''s international image.', null, '[{"point": "Biodiversity conservation: habitats for flagship and threatened species (tiger, snow leopard, red panda, takin, golden langur, white-bellied heron); genetic resources; ecosystem representation", "marks": 2.5}, {"point": "Ecosystem services: watershed protection and steady river flows for drinking water, irrigation and hydropower; soil protection, landslide and flood control; clean air", "marks": 2.5}, {"point": "Climate: carbon sink - helps Bhutan remain carbon negative; climate change adaptation and resilience", "marks": 2}, {"point": "Economic and social: ecotourism and livelihoods, non-wood forest products, cultural and sacred sites, research and education, international image; meets constitutional 60% forest mandate and GNH environmental pillar", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case1', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Bhutan has the Constitutional mandate to maintain 60% of the forest cover at all times to come and currently has 51.40% of the total land area under Protected Area networks. Based on this, answer the following questions:

3. Would you support maintaining Protected Areas in the country? Yes or No. Substantiate your answer. (30 marks)', 'Yes, I would support maintaining protected areas, while improving how they are managed so that the people living in and around them also benefit.
Biodiversity: Bhutan lies in the Eastern Himalaya, part of a global biodiversity hotspot, and its protected areas cover every major ecosystem from subtropical forests to alpine meadows. They are the last strongholds of many endangered and endemic species - tiger, snow leopard, red panda, Asian elephant, golden langur, white-bellied heron - and the biological corridors keep populations connected so they remain genetically healthy. Once habitats are lost, species cannot be recovered.
Ecosystem services and the economy: the forests of the protected areas protect the headwaters of the main rivers. Hydropower, Bhutan''s largest source of revenue, depends on steady, clean river flows with little sediment; farmers depend on the same water for irrigation and towns for drinking water. Protected areas also support high-value, low-volume tourism (trekking, birdwatching, cultural sites), non-wood forest products and jobs for local people. Long-term financing such as the Bhutan for Life initiative makes them more secure.
Climate change: the forests store large amounts of carbon and absorb more carbon dioxide than the country emits, allowing Bhutan to remain carbon negative and keep its pledge to stay carbon neutral. Intact forests reduce landslides, floods and erosion and help communities adapt to a changing climate.
Legal, cultural and GNH basis: the Constitution requires at least 60% forest cover for all time, and conservation of the environment is one of the pillars of Gross National Happiness. Buddhist values of respect for all living beings, sacred mountains and lakes, and international commitments under the Convention on Biological Diversity all support protection.
Challenges and solutions: protected areas also have costs. Wildlife damages crops and kills livestock (human-wildlife conflict); residents face restrictions on collecting timber and other resources and on building roads and other infrastructure; and management needs money and staff. These problems should be handled, not used as reasons to abandon protection: zoning (core, buffer and multiple-use zones), crop and livestock insurance or compensation schemes, solar and electric fencing, community participation in planning and benefit-sharing from tourism and NWFPs, sustainable use, and integrated conservation and development programmes that improve livelihoods.
Conclusion: protected areas are essential for Bhutan''s environment, economy, climate commitments and identity. With fair benefit-sharing and good management they can serve both nature and people, so I support maintaining them.', null, '[{"point": "Clear position stated (e.g. Yes) with a short summary of reasons", "marks": 3}, {"point": "Biodiversity and ecological argument: Bhutan in the Eastern Himalaya biodiversity hotspot; endangered and endemic species; corridors keep populations connected", "marks": 6}, {"point": "Ecosystem services and economy: watersheds for hydropower, irrigation and drinking water; ecotourism; NWFPs; long-term financing (e.g. Bhutan for Life)", "marks": 6}, {"point": "Climate change: carbon sink, carbon-neutral commitment, adaptation, reduced disasters (landslides, floods, GLOF buffering)", "marks": 5}, {"point": "Legal, cultural and GNH basis: Constitution (60% forest cover), Forest and Nature Conservation laws, GNH conservation pillar, Buddhist values, international commitments (CBD)", "marks": 4}, {"point": "Balanced view: acknowledges costs - human-wildlife conflict, restrictions on development and resource use for residents, management cost - and proposes solutions (zoning, compensation/ insurance, community participation, benefit-sharing, sustainable use, integrated conservation and development); conclusion", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case1', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Wastes in Bhutan have become one of the emerging environmental issues. Wherever we go, near the water bodies, forests, villages or towns, one can find all kinds of wastes. There are several institutions involved in the management of wastes in the country. To help curb the waste issues, the Royal Government of Bhutan enacted the Waste Prevention and Management Act in 2009. Based on this scenario, answer the following questions:

1. What is waste? (5 marks)', 'Waste is any material, substance or object that its owner discards, intends to discard or has no further use for. It may be solid (garbage, plastics, scrap), liquid (sewage, effluents) or gaseous (emissions), and it arises from households, offices, shops, industries, farms, hospitals and construction sites. If not managed properly it pollutes land, water and air and harms human health and wildlife; the Waste Prevention and Management Act 2009 makes the producer responsible for managing it properly. Much of what is thrown away can also be a resource - through reduction, reuse, recycling and composting (''waste to wealth'').', null, '[{"point": "Waste: any material, substance or object that is discarded, intended to be discarded or no longer useful to its owner", "marks": 2}, {"point": "It can be solid, liquid or gaseous; arises from households, institutions, commerce, industry, agriculture, health care and construction", "marks": 1.5}, {"point": "If not managed it can harm human health and the environment; under the Waste Prevention and Management Act 2009 its producer must handle it properly; it can also be a resource (reuse, recycling, compost - ''waste to wealth'')", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case2', 1, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Wastes in Bhutan have become one of the emerging environmental issues. Wherever we go, near the water bodies, forests, villages or towns, one can find all kinds of wastes. There are several institutions involved in the management of wastes in the country. To help curb the waste issues, the Royal Government of Bhutan enacted the Waste Prevention and Management Act in 2009. Based on this scenario, answer the following questions:

2. Name different categories of wastes found in Bhutan. (5 marks)', 'Wastes found in Bhutan are grouped mainly as: (1) municipal solid waste - waste from households, shops, hotels, offices and institutions, such as food and other organic waste, paper and cardboard, plastics, glass, metals and textiles; (2) medical (health-care) waste - infectious waste, sharps, pathological, pharmaceutical and chemical waste from hospitals and BHUs; (3) industrial waste - waste from factories and mines, such as slag, fly ash, sludge, chemicals and packaging; (4) electrical and electronic waste (e-waste) - old phones, computers, televisions, appliances; and also (5) hazardous waste such as batteries, used oil and chemicals, construction and demolition waste, and agricultural waste. The Waste Prevention and Management Regulation assigns each of these to particular implementing agencies.', null, '[{"point": "Municipal (solid) waste: household, commercial and institutional waste - organic/ food waste, paper, plastics, glass, metals", "marks": 1.5}, {"point": "Medical (health-care) waste: infectious, sharps, pathological, pharmaceutical and chemical waste", "marks": 1}, {"point": "Industrial waste: from factories and mines - slag, fly ash, sludge, chemicals", "marks": 1}, {"point": "E-waste: discarded electrical and electronic equipment; hazardous waste (batteries, chemicals, used oil); construction and demolition waste; agricultural waste", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case2', 2, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Wastes in Bhutan have become one of the emerging environmental issues. Wherever we go, near the water bodies, forests, villages or towns, one can find all kinds of wastes. There are several institutions involved in the management of wastes in the country. To help curb the waste issues, the Royal Government of Bhutan enacted the Waste Prevention and Management Act in 2009. Based on this scenario, answer the following questions:

3. What are the negative impacts of wastes on the environment? (20 marks)', 'Poorly managed waste damages almost every part of the environment.
Water: rainwater passing through open dumps and landfills produces leachate full of organic matter, chemicals and heavy metals that seeps into groundwater and runs into streams and rivers; waste thrown directly into rivers and drains pollutes them further. Organic waste and sewage use up dissolved oxygen and cause eutrophication, killing fish, and contaminated water spreads diseases such as diarrhoea, typhoid and cholera.
Soil and land: batteries, e-waste, paints, chemicals and industrial waste release lead, mercury, cadmium and other toxic substances into the soil, from where they can enter crops and food chains. Plastics do not decompose for hundreds of years, and dumps take up land that could be used for other purposes.
Air and climate: burning waste in the open releases smoke, particulates, carbon monoxide and highly toxic dioxins and furans that harm the lungs and can cause cancer. Organic waste decomposing in dumps produces methane, a greenhouse gas much stronger than carbon dioxide, plus foul odours; dumps can catch fire.
Wildlife and ecosystems: cattle, wild animals, birds and fish swallow plastic or get entangled in it and die; waste attracts and feeds stray dogs, rats and other scavengers, upsetting the natural balance; microplastics enter soils, rivers and food chains; litter degrades forests, wetlands and riverbanks.
Human health and society: heaps of waste breed flies, mosquitoes and rats that spread disease; plastic and litter block drains and cause flooding in towns during the monsoon; medical waste and sharps can transmit infections such as hepatitis and HIV to waste workers and scavengers.
Aesthetic and economic: litter along roads, rivers, trekking routes and sacred sites spoils Bhutan''s scenic beauty and pristine image, on which tourism depends; clean-up and treatment cost the government money; and valuable materials that could have been recycled are lost.', null, '[{"point": "Water pollution: leachate from dumps contaminates groundwater and streams; waste thrown into rivers; sewage causes eutrophication, oxygen depletion and water-borne diseases (diarrhoea, typhoid, cholera)", "marks": 4}, {"point": "Soil and land: toxic chemicals and heavy metals from e-waste, batteries and industrial waste contaminate soil and crops; plastics persist for hundreds of years; dumps take up land", "marks": 3.5}, {"point": "Air and climate: open burning releases smoke, dioxins, furans and particulates; decomposing organic waste in dumps releases methane (a strong greenhouse gas) and foul smell; dumpsite fires", "marks": 3.5}, {"point": "Wildlife and ecosystems: animals (cattle, dogs, wild animals, fish) eat or are entangled in plastics; feral dogs and scavengers multiply; habitat degradation, microplastics in food chains", "marks": 3.5}, {"point": "Human health and society: breeding of flies, mosquitoes and rats spreading disease; blocked drains causing flooding; injury from sharps and medical waste", "marks": 3}, {"point": "Aesthetic and economic: litter spoils the scenic beauty that tourism depends on; cost of clean-up; loss of resources that could be recycled", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case2', 3, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Wastes in Bhutan have become one of the emerging environmental issues. Wherever we go, near the water bodies, forests, villages or towns, one can find all kinds of wastes. There are several institutions involved in the management of wastes in the country. To help curb the waste issues, the Royal Government of Bhutan enacted the Waste Prevention and Management Act in 2009. Based on this scenario, answer the following questions:

4. How can you help reduce waste in the country? (20 marks)', 'I can help reduce waste in several ways, starting with my own habits and extending to my community and workplace.
Reduce at source: buy only what I need, choose products with little or no packaging and avoid single-use plastics; carry my own cloth or bamboo shopping bag, water bottle, cup and lunch box; repair clothes, furniture and gadgets instead of throwing them away; and print less and use both sides of paper.
Reuse and recycle: reuse jars, bottles, boxes and bags; segregate waste at home and work into wet (organic), dry recyclable (paper, plastic, glass, metal) and hazardous waste, so recyclables can go to scrap dealers and recycling enterprises and the rest to proper disposal.
Compost: turn kitchen and garden waste - about half of household waste in Bhutan - into compost in a pit or bin at home (or through community/ Takakura composting) and use it in kitchen gardens, cutting the amount going to landfill.
Proper disposal: never litter, throw waste into rivers and drains or burn it; use bins and the Thromde/ Gewog collection services; return e-waste, used batteries, expired medicines and other hazardous items through the proper channels.
Awareness and community action: take part in and organise clean-up campaigns (for example on national cleaning days), teach family, friends and school children about the 3Rs, support the plastic ban and zero-waste initiatives, follow the Waste Prevention and Management Act 2009 and its regulations, and report illegal dumping to the authorities.
At work: as an environmental officer I would promote the 3Rs and green procurement in offices, encourage waste-to-wealth enterprises and recycling businesses, support extended producer responsibility so that producers take back their packaging, and lead by example. Small actions by every citizen add up to a cleaner Bhutan.', null, '[{"point": "Reduce at source: buy less and only what is needed; avoid over-packaged and single-use items; carry cloth/ bamboo bags, own water bottle and cup; repair instead of replace", "marks": 4}, {"point": "Reuse and recycle: reuse containers and bags; segregate waste at source (wet/ organic, dry recyclable, hazardous) and give recyclables to scrap dealers/ recycling enterprises", "marks": 4}, {"point": "Compost organic/ kitchen waste at home or in the community (pit, bin or Takakura method) and use it in gardens", "marks": 3}, {"point": "Proper disposal: never litter, dump in rivers or burn waste; use bins and collection services; dispose of e-waste, batteries and medicines through proper channels", "marks": 3}, {"point": "Awareness and community action: clean-up campaigns, educating family, school and community, supporting zero-waste and plastic ban rules, following the Waste Prevention and Management Act and reporting violations", "marks": 4}, {"point": "As a professional/ civil servant: promote 3R and green procurement in office, waste-to-wealth enterprises, extended producer responsibility; set an example", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Environmental Science", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-envsci2016-case2', 4, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The active ingredients of most household mosquito coils, mats and vaporiser liquids belong to which group of chemicals?', null, 'Coils and mats release synthetic pyrethroids (e.g. allethrin, transfluthrin), insecticides modelled on natural pyrethrins from chrysanthemum flowers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pyrethroids', true, 1), ('B', 'Chlorofluorocarbons', false, 2), ('C', 'Antibiotics', false, 3), ('D', 'Nitrogen fertilisers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main constituent of wood and plant cell walls, and the raw material from which paper is made, is', null, 'Paper is a mat of cellulose fibres obtained from wood, bamboo, grasses or rags; starch is only added in small amounts as sizing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chitin', false, 1), ('B', 'Cellulose', true, 2), ('C', 'Starch', false, 3), ('D', 'Glycogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following practices does NOT help to conserve water?', null, 'Flooding fields through unlined channels loses much water by seepage and evaporation; the other practices store or save water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'environmental-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Environmental Science): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'environmental-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Watershed protection', false, 1), ('B', 'Flood irrigation through unlined earth channels', true, 2), ('C', 'Drip irrigation', false, 3), ('D', 'Rainwater harvesting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

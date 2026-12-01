-- ME Paper III (Technical, Mining): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is a crimper?', null, 'A crimper firmly fixes (crimps) a plain detonator onto the end of the safety fuse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A tool to detect cracks in the blast holes.', false, 1), ('B', 'A tool to make holes in the explosives.', false, 2), ('C', 'A tool to explode the explosives.', false, 3), ('D', 'A tool to bind safety fuse and detonators together.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the major raw materials required for production of cement?', null, 'Cement raw mix: limestone (lime), sandstone/ silica, iron ore (iron oxide) and gypsum added to the clinker; coal is the fuel, not a raw material.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Limestone, Quartz, Sandstone and Dolomite.', false, 1), ('B', 'Limestone, Quartzite, Iron Ore and Dolomite.', false, 2), ('C', 'Limestone, Gypsum, Sandstone and Iron Ore.', true, 3), ('D', 'Limestone, Gypsum, Sandstone and Coal.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bench has a length of 200 metres and a width and height of 5 metres each. How much material can be excavated if the whole bench is blasted for extraction? (Specific gravity of the material is 2.65.)', null, 'Volume = 200 x 5 x 5 = 5000 m³; tonnage = 5000 x 2.65 = 13 250 MT.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13,200 MT', false, 1), ('B', '13,250 MT', true, 2), ('C', '5000 MT', false, 3), ('D', '12,000 MT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is Placer Mining?', null, 'Placer mining uses water to excavate, wash and concentrate heavy minerals (gold, tin, gems) from alluvial deposits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mining method adopted to do mining in steep topography.', false, 1), ('B', 'Mining method to excavate heavy minerals.', false, 2), ('C', 'Mining method adopted to do mining in plain topography.', false, 3), ('D', 'Mining method by using water to excavate, transport, concentrate, and recover heavy minerals from alluvial deposits.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is fossicking?', null, 'Fossicking is small-scale searching for and collecting gemstones (and minerals) by hand.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A mining method adopted to collect semi-precious and precious gemstones.', true, 1), ('B', 'A mining method to mine precious metals.', false, 2), ('C', 'A mining method to mine diamonds.', false, 3), ('D', 'A mining method to locate the petroleum.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hematite is an ore of which one of the following metals?', null, 'Hematite (Fe₂O₃) is the main ore of iron.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tungsten', false, 1), ('B', 'Iron', true, 2), ('C', 'Gold', false, 3), ('D', 'Copper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an open cast mine, the width which is extracted from the working bench is termed as', null, 'The width taken out of the working bench in one pass is the cut.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cut', true, 1), ('B', 'Bench width', false, 2), ('C', 'Bank width', false, 3), ('D', 'Bench face', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The source of energy for Pneumatic Jackhammer is', null, 'A pneumatic jackhammer is driven by compressed air from a compressor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electricity', false, 1), ('B', 'Kerosene generator', false, 2), ('C', 'Diesel', false, 3), ('D', 'Compressed air', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What do you mean by relieving hole?', null, 'A relieving hole is drilled parallel to, and at a safe distance from, a misfired hole to blast it out.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A hole drilled to blast the mine bench face.', false, 1), ('B', 'A hole drilled to blast a mine bench.', false, 2), ('C', 'A hole drilled adjacent to blast hole to treat misfire.', true, 3), ('D', 'A hole in the mining bench to keep explosives.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a mine lease area is 30 acres, what would be its area in hectare?', null, '1 acre = 0.4047 ha, so 30 acres = 12.14 ha.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12.14 hectares', true, 1), ('B', '14.12 hectares', false, 2), ('C', '12.44 hectares', false, 3), ('D', '14.14 hectares', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the full form of GPS?', null, 'GPS stands for Global Positioning System.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Global Partition System', false, 1), ('B', 'Globe Position System', false, 2), ('C', 'Global Position System', false, 3), ('D', 'Global Positioning System', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the use of a tailings dam in mining?', null, 'A tailings dam stores the fine waste (tailings) left after the valuable mineral is extracted in processing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A dam to check the runoff water flowing out from the mine area.', false, 1), ('B', 'A dam used to store the waste by-products produced while extracting the valuable product from an ore.', true, 2), ('C', 'A dam constructed to check the erosion of soil down the slope.', false, 3), ('D', 'A dam constructed along the base of a waste dump to check the spillage of waste.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is high grade coal?', null, 'Anthracite has the highest carbon content and rank of the coals listed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sub-bituminous', false, 1), ('B', 'Anthracite', true, 2), ('C', 'Brown Coal', false, 3), ('D', 'Bituminous Coal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the Mines and Mineral Management Regulation 2002, a Mines Inspector is authorized for all of the following EXCEPT', null, 'Preparing the promoter''s FMFS report, mine plan changes and returns is the lessee''s job, not the inspector''s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prepare FMFS Report for the promoter, make necessary changes in the mine plan, prepare monthly and annual report of the mine/quarry for Promoter.', true, 1), ('B', 'Call for and examine all reports, registers and records required to be maintained by all holders of a mining lease.', false, 2), ('C', 'Visit, enter, inspect and examine, with or without previous notice, all facilities related to operation directly or indirectly related to a mining lease.', false, 3), ('D', 'Investigate the circumstances surrounding an accident, dangerous occurrence, or activity connected with the health and safety of workers or the public.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mining company has a target to excavate 1000 MT of ore in one day, and has only jackhammers to drill the blast holes. A jackhammer takes 10 minutes to make one drill hole. Approximately how many jackhammers are required to excavate the target quantity? (One blast hole breaks 20.82 MT per blast, and as per job routine a blaster has only 2 hours a day to make the holes.)', null, 'Holes needed = 1000 / 20.82 ≈ 48; one jackhammer drills 120 / 10 = 12 holes in 2 hours; 48 / 12 = 4 jackhammers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 Jackhammers', false, 1), ('B', '5 Jackhammers', false, 2), ('C', '4 Jackhammers', true, 3), ('D', '1 Jackhammer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Suppose you are a mining engineer working at Gidaphu Marble Mine in Thimphu Dzongkhag. Draw an imaginary mine plan of the mine for its 2nd year of operation, showing all the important features.', 'The drawing (an imaginary plan, not a real survey) should show:
- Title block (mine name, year of plan, scale e.g. 1:1000 or 1:2000), north arrow, legend and contour lines with their heights (the quarry is on a hillside).
- The lease boundary with numbered demarcation (boundary) pillars, and buffer/ safety zones from roads, streams, houses and forest.
- The area worked in year 1 and the benches planned for year 2: working faces with bench height (e.g. 5-6 m) and width, bench numbers and floor levels, working top-down.
- Access road, ramps and haul road with gradient, leading to the stockyard and the main road.
- Overburden dump on stable ground away from drainage, with a toe (retaining) wall; topsoil stockpile kept separately.
- Drains round the working area, catch drains and a settling pond before water leaves the lease.
- Infrastructure: site office, explosives magazine at a safe distance, store/ workshop, first-aid room, check post/ weighbridge, marble block stockyard.
- Areas already reclaimed or planted, and nearby features (road, stream, settlements).', null, '[{"point": "Title block, scale, north arrow, legend, contour lines with heights", "marks": 1}, {"point": "Lease boundary with demarcation pillars, buffer/ safety zones, nearby features (road, stream, houses, forest)", "marks": 1}, {"point": "Benches: year 1 worked area and year 2 working faces/ benches with height and width, ramps and haul road", "marks": 1.5}, {"point": "OB dump with toe wall, topsoil stockpile, drains and settling pond, stockyard, office, magazine, store/ workshop, first aid, check post/ weighbridge, reclaimed/ plantation area", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are some of the major parameters you need to consider while preparing a Final Mine Feasibility Study (FMFS) report of a mine or quarry?', 'An FMFS report sets out, in reasonable detail, the technical, financial, environmental and social analyses needed before a lease is approved. Main parameters:
1. Location, access, land use and ownership of the site.
2. Geology and reserve: type and quality (grade/ chemistry) of the deposit, extent, reserve estimate, overburden thickness and stripping ratio.
3. Mining method and mine design: bench height and width, slope angles, haul roads, production rate, schedule and mine life, drilling and blasting design, equipment selection.
4. Waste management: overburden and topsoil quantities, dump design and location.
5. Infrastructure: power, water, office, magazine, workshop, stockyard, processing/ crushing.
6. Environment: EIA findings and environmental management plan, drainage, dust, noise and vibration control, water protection, progressive restoration, closure plan and restoration bond.
7. Social: affected communities, consultation, employment and benefits.
8. Health and safety: hazards, safety plan, OHS and emergency arrangements.
9. Economics: capital and operating costs, royalty and taxes, market and price, cash flow, NPV/ IRR and payback.
10. Legal: lease conditions and the clearances required.', null, '[{"point": "Geology and reserve: deposit type, quality/ grade, reserve estimate, overburden and stripping ratio", "marks": 1}, {"point": "Mining method and design: bench parameters, production schedule, mine life, equipment, drilling and blasting, OB/ waste dumps, infrastructure and access", "marks": 1.5}, {"point": "Environment and social: EIA/ EMP, drainage and pollution control, restoration/ closure plan and bond, community, land and forest", "marks": 1.5}, {"point": "Safety/ OHS and economics: capital and operating costs, royalty, market, cash flow/ NPV, viability; legal clearances", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are some of the advantages of doing open cast mining?', 'Advantages of open cast (surface) mining:
- High recovery: almost the whole deposit can be extracted, with little left in pillars.
- High production and productivity, since large drills, excavators and dumpers can be used; cost per tonne is lower than underground.
- Safer working conditions: no roof falls, mine gases, or problems of underground ventilation, lighting and drainage; easier supervision.
- Quicker and cheaper development and start of production.
- Flexible: output can be increased or reduced easily; selective mining and grade control are easier.
- Low-grade and large deposits near the surface can be mined economically.
- Needs less specialised labour, and working conditions are better.', null, '[{"point": "Higher recovery of the deposit and less mineral lost in pillars", "marks": 1}, {"point": "Large machines: high production and productivity, lower cost per tonne", "marks": 1.5}, {"point": "Safer: no roof falls, gas or underground ventilation and lighting problems; easier supervision", "marks": 1.5}, {"point": "Faster development, simpler planning, flexible output, can work low-grade deposits", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a consulting mining engineer. You are hired by a potential mining promoter to carry out a Pre-Feasibility Study (PFS) of a stone deposit located at Tading under Samtse Dzongkhag and prepare a PFS report for onward submission to the Department of Geology & Mines. Following the site visit with your associate geologist, the site is found feasible for operation as a stone quarry. The following assumptions are made:
- The construction material found in the area is grey quartzite.
- The mineable reserve of the quartzite deposit is 2.5 million MT.
- The average thickness of overburden is 5 m, distributed over an area of 300 m x 300 m.
- The site is accessible by a farm road up to its base, and an additional access road of 0.5 km must be constructed to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with dry depressions on both sides.

1. Following the assumptions made above, prepare an imaginary PFS report for the deposit. You may make your own assumptions, other than those above, where applicable. (30 marks)', 'PRE-FEASIBILITY STUDY REPORT: TADING QUARTZITE QUARRY, SAMTSE (illustrative)
1. Introduction: the promoter proposes a stone quarry to produce crushed aggregate and building stone for construction in Samtse and the southern region. This PFS judges whether the project is technically, environmentally and economically feasible and is submitted to the Department of Geology & Mines.
2. Location and access: Tading, Samtse Dzongkhag. A farm road reaches the base of the deposit; a new 0.5 km access road (about 8% gradient, 6-7 m wide, with side drains) is needed to reach the top. Land ownership, forest cover and nearby settlements, streams and religious sites are to be confirmed.
3. Geology: grey quartzite forming a gently sloping, protruding ridge with dry depressions on both sides. Quartzite is hard and durable and suits aggregate, ballast and building stone. Dip and joints to be mapped; samples to be tested (crushing strength, aggregate impact value, water absorption).
4. Reserve and overburden: mineable reserve 2.5 million t. Overburden = 300 x 300 x 5 = 4,50,000 m³ (assumed density 2.0 t/m³: about 0.9 million t). Ore volume = 2.5 million / 2.65 ≈ 9,43,000 m³, so the stripping ratio ≈ 4,50,000 / 9,43,000 ≈ 0.48 : 1 (waste : ore by volume), about 0.18 m³ of OB per tonne - favourable.
5. Mining method: open-cast, mechanised, hillside benching from the ridge crest downwards, with benches about 6 m high, berms at least 6-8 m wide and bench face 60-70°. Drilling and blasting (quartzite is hard), with controlled blasting near the road and houses.
6. Production and life: assumed 2,00,000 t a year, 250 working days, one shift: about 800 t a day. Life = 2.5 million / 2,00,000 = 12.5 years.
7. Equipment and manpower: one crawler/ wagon drill or jackhammers with compressor, two hydraulic excavators (about 1-1.2 m³), four to six tippers (10-16 t), one dozer, a rock breaker, a crushing and screening plant (about 100 t/h), water tanker; manpower about 30-40 (mine manager, blaster, operators, drivers, workers).
8. Infrastructure: site office, explosives magazine at a safe distance, store/ workshop, first aid, weighbridge and check post, stockyard, water supply and power.
9. Overburden and topsoil: topsoil stripped and stored separately for restoration; OB placed in the dry depression on stable ground away from streams, in layers with a toe wall and drains, and used later for backfilling and road work.
10. Environment and social: dust control (water sprays, covered loads), noise and vibration limits, drains and settling ponds so no muddy water reaches streams, buffer zones, progressive plantation, restoration and closure plan, Environmental Restoration Bond; public consultation, local employment and community support; EIA and environmental clearance.
11. Safety: approved blasting procedure, PPE, safe benches and haul roads, signs, training, emergency plan and first aid.
12. Economics (indicative): capital cost (road, equipment, crusher, buildings) and operating cost per tonne compared with the selling price after royalty and taxes give the expected profit, payback and NPV; a market survey confirms demand.
13. Conclusion: the deposit has a good reserve, a low stripping ratio and easy access, so it is feasible as a quarry. Next steps: detailed exploration and testing, FMFS, EIA and the clearances needed for the lease.', null, '[{"point": "Introduction and location: promoter, purpose, Tading (Samtse), access by farm road plus 0.5 km new road, land use/ ownership", "marks": 3}, {"point": "Geology and reserve: grey quartzite (hard, durable, suited to aggregate/ building stone), ridge topography, reserve 2.5 Mt; OB 300 x 300 x 5 = 4,50,000 m³ (about 0.9 Mt at an assumed 2.0 t/m³); stripping ratio about 0.48 : 1 by volume", "marks": 6}, {"point": "Mining plan: open-cast, top-down benching from the ridge crest, bench height/ width, drilling and blasting, production rate and mine life shown with a calculation (e.g. 2,00,000 t/yr -> 12.5 years; about 800 t/day at 250 days)", "marks": 6}, {"point": "Equipment, manpower and infrastructure: drills/ compressor, excavators, tippers, dozer, crusher, magazine, office, water, power", "marks": 4}, {"point": "OB and topsoil management: dumps in a stable place with toe walls and drains, topsoil stockpile for restoration", "marks": 3}, {"point": "Environment, social and safety: dust, noise, vibration, drainage and settling ponds, forests and streams, community consultation, OHS, restoration and closure plan, ERB", "marks": 5}, {"point": "Economics and conclusion: rough capital and operating cost, royalty, market/ price, profit; recommendation that the project is feasible and the next steps (FMFS, EIA, clearances)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["PFS figures (overburden density, production rate, equipment and costs) are illustrative assumptions: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a consulting mining engineer. You are hired by a potential mining promoter to carry out a Pre-Feasibility Study (PFS) of a stone deposit located at Tading under Samtse Dzongkhag and prepare a PFS report for onward submission to the Department of Geology & Mines. Following the site visit with your associate geologist, the site is found feasible for operation as a stone quarry. The following assumptions are made:
- The construction material found in the area is grey quartzite.
- The mineable reserve of the quartzite deposit is 2.5 million MT.
- The average thickness of overburden is 5 m, distributed over an area of 300 m x 300 m.
- The site is accessible by a farm road up to its base, and an additional access road of 0.5 km must be constructed to reach the top of the deposit.
- The proposed site is a gently sloping, protruding ridge with dry depressions on both sides.

2. What type of mining method will you recommend, and why? Also mention the types of machinery and equipment you recommend, with justifications. (15 marks)', 'Method: open-cast, mechanised quarrying by the hillside (contour) benching method, working top-down from the crest of the ridge in benches about 6 m high with safety berms.
Reasons: the quartzite forms a protruding ridge above the road, so it can be worked from the surface with natural drainage; the overburden is thin (5 m) and the stripping ratio is low; quartzite is hard, so drilling and blasting with benches is needed; top-down benching keeps slopes stable and safe, allows progressive restoration and is the normal practice for stone quarries.
Machinery and justification:
- Crawler/ wagon drill (or jackhammers) with an air compressor: to drill blast holes in hard quartzite.
- Explosives with non-electric (shock tube) initiation and controlled blasting: safe, reduces fly rock and vibration.
- Hydraulic excavators (about 1-1.2 m³ bucket): to remove overburden and load blasted rock; versatile on narrow benches.
- Tippers/ dumpers (10-16 t): to haul rock to the crusher and OB to the dump; matched to the excavator (4-6 passes).
- Bulldozer: to strip topsoil, prepare benches, build and maintain the access road and spread dumps.
- Hydraulic rock breaker: to break boulders without secondary blasting.
- Crusher and screens: to produce graded aggregate for the market.
- Wheel loader: to load finished products at the stockyard.
- Water tanker/ sprinklers: for dust suppression on roads and at the crusher.', null, '[{"point": "Method: open-cast mechanised quarrying by hillside benching, top-down from the ridge crest", "marks": 3}, {"point": "Reasons: deposit forms a ridge above the access road, low overburden/ stripping ratio, hard quartzite needs drilling and blasting, natural drainage, safe, economical, standard practice", "marks": 4}, {"point": "Machinery with justification: drills and compressor, explosives/ controlled blasting, hydraulic excavators, tippers/ dumpers, dozer, rock breaker, crusher and screens, wheel loader, water tanker", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["PFS figures (overburden density, production rate, equipment and costs) are illustrative assumptions: check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A'').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method.

1. What do you understand by the box-cut method of quarrying? Explain it with the help of a cross-sectional diagram showing all the important features. You can use the map to draw a cross-section along A-A'' to illustrate your answer. (12 marks)', 'A box cut is an excavation driven through the ground with walls on both sides and a floor at the required level - like an open trench or ''box''. It is used to open access to a deposit or, as here, to cut straight through a spur so that the road no longer has to go round it. The material is removed top-down in benches, and both side walls are left at safe slope angles.
Cross-section A-A'': draw a horizontal scale along A-A'' and a vertical scale (e.g. 710-740 m). Where A-A'' crosses each contour, plot its height: the ground rises from about road level (715 m) through 720, 725 and 730 m to the top of the spur (about 730-735 m) and falls again towards the road at the other end. Join the points to show the hill profile.
On the section show: the proposed road formation level (the box floor) at road level; the excavated area between the ground profile and the floor (hatched); the side walls cut in benches (e.g. 5-6 m high) with berms; the crest and toe of each bench and the overall slope angle; catch drains at the crest and side drains at the floor; the RRoW limit (50 ft from the road centre) and the part beyond it that is regularised as quarrying; and labels, scale and legend.', null, '[{"point": "Box cut: an excavation through the ground with walls (benches) on both sides and a floor at the required level, used to cut through a spur/ open access", "marks": 3}, {"point": "Section A-A'' drawn from the contours: ground rising from road level (about 715 m) to the spur top (about 730-735 m) and falling again, with vertical and horizontal scales", "marks": 4}, {"point": "Features shown: road formation level (floor), side walls in benches with berms and safe slope angles, crest and toe, side drains and catch drains, RRoW limit, excavated material", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Section A-A'' heights are read from the printed map (contours 715-735 m): check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2020-boxcut.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A'').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method.

2. What are the different types of mining methods adopted in the world? Explain each one briefly, with diagrams and sketches if possible. (13 marks)', 'Mining methods are grouped as surface, underground and special methods.
Surface methods:
- Open-pit mining: a large, deepening pit with benches and ramps, for massive or steep ore bodies near the surface (copper, iron, gold).
- Open-cast/ strip mining: overburden removed in strips and cast into the mined-out area, for flat seams near the surface (coal).
- Quarrying: extraction of building stone, limestone, aggregate and dimension stone in benches; the usual method in Bhutan.
- Placer, hydraulic and dredging mining: water and floating dredges used to work loose alluvial deposits of gold, tin and gems.
- Mountaintop removal, and auger/ highwall mining, which drills into seams exposed in a highwall.
Underground methods:
- Room (bord) and pillar: rooms are mined, leaving pillars to support the roof (flat coal, salt, potash).
- Longwall: a long face is extracted by shearers under powered supports, and the roof caves behind (flat coal seams).
- Stoping: open stoping/ sublevel stoping (strong rock), shrinkage stoping (steep narrow veins; broken ore used as a working floor), cut and fill (weak walls; mined voids backfilled).
- Caving: block caving and sublevel caving, where the ore is undercut and caves under gravity (large low-grade ore bodies).
Special methods: in-situ (solution) leaching of uranium and copper, solution mining of salt and potash, and borehole mining.
Sketches: an open pit with benches, ramps and the ultimate pit slope; a strip mine with a dragline casting overburden; room and pillar in plan; and longwall in plan.', null, '[{"point": "Surface methods: open pit, open cast/ strip mining, quarrying, placer/ dredging/ hydraulic mining, mountaintop removal, auger/ highwall mining - brief explanation", "marks": 5}, {"point": "Underground methods: room (bord) and pillar, longwall, stoping methods (open/ sublevel stoping, shrinkage, cut and fill), caving (block, sublevel caving) - brief explanation", "marks": 5}, {"point": "Special methods: in-situ/ solution leaching, borehole mining; sketches of at least two methods", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Section A-A'' heights are read from the printed map (contours 715-735 m): check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2020-boxcut.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A'').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method.

3. If DoR intends to use the material found between the box cut and all along the curved road for road maintenance, by making that area flat down to road level, what method would you adopt to excavate the material? (10 marks)', 'I would excavate the spur by open-cast, top-down benching (slicing): start from the top of the hill between the box cut and the curved road and remove the material in horizontal slices down to road level, never undercutting from the road at the toe. Steps: clear vegetation and strip and store the topsoil for later restoration; build a temporary access ramp to the top; work benches about 3-6 m high with berms, so that excavators can reach safely; dig soil and weathered rock with hydraulic excavators, and break hard rock with a rock breaker or controlled blasting (small charges, blast mats, fixed timings, road closed during blasts); load into tippers and stockpile the material by size at a safe place for road maintenance. Manage traffic on the highway with flag men, signs and fixed closure times; provide drains so that runoff does not damage the road; control dust with water spraying; leave the final edges at stable slope angles; and get the work regularised by the Department of Geology & Mines as quarrying.', null, '[{"point": "Method: open-cast top-down benching (slicing) of the spur from its top down to road level, never undercutting from the road", "marks": 3}, {"point": "Operations: clear vegetation, strip and store topsoil, bench height 3-6 m with berms, excavator/ rock breaker or controlled blasting for hard rock, load into tippers", "marks": 4}, {"point": "Safety and controls: traffic management on the highway, drains, dust control, stable final slopes, stockpile material for road maintenance, regularisation by DGM", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Section A-A'' heights are read from the printed map (contours 715-735 m): check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2020-boxcut.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A'').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method.

4. If you are asked to prepare the Mine Restoration Plan of the area after making it flat, what would you suggest to reclaim the excavated part of the area? (5 marks)', 'Restoration suggestions: grade the flattened area and dress the cut slopes to stable angles, removing loose rock and benching high slopes; build drains and safe outlets so water does not erode the area or flow onto the road; spread the stored topsoil and add organic matter; plant native grasses, shrubs and trees, using bioengineering (grass slips, brush layering, jute netting) on slopes; decide a suitable after-use, such as a roadside lay-by, parking or viewpoint, or a green belt; and maintain, water and monitor the plantation, replacing failed plants until it is self-sustaining.', null, '[{"point": "Landform: grade and dress the flat area and cut slopes to stable angles, remove loose rock", "marks": 1.5}, {"point": "Drainage and soil: drains and outlets, spread stored topsoil", "marks": 1.5}, {"point": "Revegetation and after-use: native grasses, shrubs and trees, bioengineering on slopes, possible roadside use (lay-by, parking, plantation), maintenance and monitoring", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Section A-A'' heights are read from the printed map (contours 715-735 m): check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case2', 4, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2020-boxcut.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Government is widening the highway from west to east of Bhutan. The Department of Roads (DoR) is shortening curved stretches of highway on hill slopes, wherever possible, by excavating the rock and soil by the box-cut method (see the figure: the existing curved road, the proposed straight road alignment, contours in metres and section line A-A'').
DoR can excavate within the Road Right of Way (RRoW), that is 50 feet from the centre of the road; any excavation beyond 50 feet, or any other heavy excavation, has to be forwarded to the Department of Geology & Mines for regularisation. Therefore, the whole operation of shortening the highway has to be considered and processed as quarrying by the box-cut method.

5. What precautionary or mitigation measures would you suggest to keep the slopes of the box-cut area stable? Explain with the help of a diagram wherever possible. (5 marks)', 'Measures for stable box-cut slopes:
- Cut the walls in benches with berms (e.g. 3-6 m high benches), with face angles suited to the material (gentler in soil and weathered rock, steeper in sound rock).
- Control water: catch drains above the crest, drains on each berm, and weep holes or drain holes to reduce water pressure.
- Support the toe with retaining walls or gabion walls; use rock bolts, wire mesh or shotcrete on jointed rock.
- Use controlled (smooth/ pre-split) blasting, and scale off loose rock.
- Protect the surface with bioengineering (grass, shrubs, jute netting).
- Monitor the slopes for cracks and movement, especially in the monsoon.
Diagram: a cross-section of a benched wall showing the crest drain, berms with drains, bench faces at their angles, the toe wall and the road with its side drain.', null, '[{"point": "Geometry: benching with berms, safe bench height and slope angle suited to the rock/ soil", "marks": 1.5}, {"point": "Water control: crest catch drains, berm drains, weep holes/ drain holes", "marks": 1.5}, {"point": "Support and protection: retaining/ gabion walls at the toe, rock bolts, wire mesh, shotcrete, bioengineering, controlled blasting, scaling, monitoring; diagram of a benched slope", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Section A-A'' heights are read from the printed map (contours 715-735 m): check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mining", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2020-case2', 5, null, null, (select id from public.specialisations where code = 'mining'), '/papers/me/tech3-mining-2020-boxcut.png')
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the same pit depth, making the overall pit slope angle steeper will usually', null, 'A steeper slope removes less waste (lower stripping ratio) but lowers the factor of safety, so the angle is a balance between cost and stability.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce the stripping ratio but reduce the factor of safety of the slope', true, 1), ('B', 'increase both the stripping ratio and the factor of safety', false, 2), ('C', 'have no effect on the stripping ratio', false, 3), ('D', 'increase the stripping ratio and improve slope stability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Emulsion explosives are preferred to ANFO in wet blast holes mainly because they', null, 'ANFO dissolves and fails in water; emulsions are water resistant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'produce no fumes at all', false, 1), ('B', 'are water resistant', true, 2), ('C', 'are cheaper than ANFO', false, 3), ('D', 'do not need a detonator or primer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A weighbridge at the exit of a mine or quarry is mainly used to', null, 'Weighing each loaded truck gives the dispatched tonnage used for production records and payment of royalty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'test the strength of the rock', false, 1), ('B', 'check the speed of trucks', false, 2), ('C', 'record the quantity of mineral dispatched, for production and royalty records', true, 3), ('D', 'measure the moisture of the mineral', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the BEST way to protect workers from dust at a stone crusher?', null, 'The hierarchy of controls puts engineering control at source before PPE.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Control dust at source with water sprays and dust extraction, with dust masks as a last line of defence', true, 1), ('B', 'Work only at night', false, 2), ('C', 'Increase the crusher speed', false, 3), ('D', 'Give workers longer breaks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sponge iron is produced by', null, 'Sponge iron (direct reduced iron) is made by removing oxygen from iron ore without melting it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'melting iron ore in a blast furnace', false, 1), ('B', 'electrolysis of iron ore', false, 2), ('C', 'roasting limestone', false, 3), ('D', 'reducing iron ore in the solid state with coal or natural gas (direct reduction)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which mineral is the main ore of aluminium?', null, 'Bauxite is the aluminium ore; galena is lead, chalcopyrite copper, cassiterite tin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chalcopyrite', false, 1), ('B', 'Bauxite', true, 2), ('C', 'Galena', false, 3), ('D', 'Cassiterite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A booster (primer) is used when blasting with ANFO because', null, 'ANFO is not cap-sensitive, so a high-explosive primer or booster, set off by the detonator, is needed to start it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it delays the blast by several minutes', false, 1), ('B', 'it makes ANFO water resistant', false, 2), ('C', 'it reduces the cost of drilling', false, 3), ('D', 'ANFO cannot be reliably initiated by a detonator alone', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mining lease normally gives the lessee the right to', null, 'A lease grants the right to mine within its area and term, under the conditions set by the government.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mine any mineral anywhere in the country', false, 1), ('B', 'own the land permanently', false, 2), ('C', 'extract the specified mineral within the leased area for the lease period, subject to its conditions', true, 3), ('D', 'sell the lease without permission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before firing an electric blasting round, the continuity of the circuit is checked with a', null, 'A blasting galvanometer/ ohmmeter safely checks continuity and resistance of the circuit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'blasting galvanometer or blasting ohmmeter', true, 1), ('B', 'tamping rod', false, 2), ('C', 'measuring tape', false, 3), ('D', 'crimper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which property of a rock deposit matters most for producing large dimension-stone slabs?', null, 'Large sound blocks can only be cut from a massive, homogeneous deposit with widely spaced joints.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High content of clay', false, 1), ('B', 'Thin, closely spaced bedding', false, 2), ('C', 'Few joints and fractures, with uniform texture and colour', true, 3), ('D', 'Very high porosity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Precipitated calcium carbonate, used in paper, paint, toothpaste and food, is made mainly from', null, 'High-purity limestone is calcined, slaked and re-carbonated to give precipitated calcium carbonate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'quartzite', false, 1), ('B', 'high-purity limestone', true, 2), ('C', 'coal', false, 3), ('D', 'talc', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is fly rock in bench blasting? Explain its main causes and the measures to control it.', 'Fly rock is rock thrown by a blast far beyond the normal throw of the muck pile. It is one of the main causes of blasting accidents and damage to property.
Causes: burden too small or uneven at the face (bulges, overhangs, back-break), so the explosive breaks through; stemming too short or of poor material (fines that blow out); overcharging or too high a powder factor; weak zones, cavities, mud seams or open joints that let gas escape; incorrect delay timing that leaves holes without relief; and holes drilled off line.
Control: survey the face and drill accurately to the designed burden and spacing; use enough stemming (about 0.7-1 times the burden) of crushed stone/ angular chips; use the correct charge and avoid charging into cavities; use proper delays and initiation sequence; cover blasts near roads or houses with blasting mats or earth; fire at fixed times, clear people and machines from the danger zone, post guards and sound warnings.', null, '[{"point": "Fly rock: rock fragments thrown far beyond the blast area, a major cause of blasting accidents", "marks": 1}, {"point": "Causes: too small burden or front face irregularities, too short or poor stemming, overcharging/ high powder factor, weak zones/ cavities, poor timing or delay sequence", "marks": 2}, {"point": "Control: correct burden and spacing (check face), enough good stemming, correct charge, proper delays, blast mats/ covering, clear and guard the danger zone (e.g. 500 m), warning signals", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
commit;

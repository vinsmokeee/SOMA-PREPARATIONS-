-- ME Paper III (Technical, Mining): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the material collected to represent a rock type, or a formation or an ore body in a quantitative sense, then it is termed as:', null, 'Material collected to represent a rock or ore body quantitatively is a sample; a specimen is a single piece for study or display.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both specimen and sample can be used', false, 1), ('B', 'Quantitative specimen', false, 2), ('C', 'Specimen', false, 3), ('D', 'Sample', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strip mining is a method of', null, 'Strip mining is a surface (opencast) method using large machines, e.g. draglines, for flat-lying seams.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'horizon mining.', false, 1), ('B', 'underground mining.', false, 2), ('C', 'opencast mining with high degree of mechanization.', true, 3), ('D', 'longwall mining.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Blasting gelatin is made up of', null, 'Blasting gelatin is nitroglycerine gelatinised with about 8% nitrocellulose (guncotton/ collodion cotton).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nitroglycerine and sodium nitrate.', false, 1), ('B', 'nitroglycerine and guncotton.', true, 2), ('C', 'nitroglycerine only.', false, 3), ('D', 'nitroglycerine and ammonium nitrate.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A horizontal coal deposit of 15 meters thickness with 500 meters strike length is found below 200 meters sub-surface on a flat topography. What type of mining method would you apply to win the coal?', null, 'A 15 m seam under 200 m of cover on flat ground gives a very high stripping ratio, and adits/ drifts need a hillside, so underground (shaft) mining is used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drifting', false, 1), ('B', 'Adit mining', false, 2), ('C', 'Underground mining', true, 3), ('D', 'Open cast mining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A proposed mining has a deposit of 1.2 million MT of rocks. The stripping ratio (ore: overburden) estimated for the deposit is 1:0.35. What would be the volume of overburden for the whole deposit if it is excavated?', null, 'Overburden = 0.35 x 1.2 million = 420 000 (the ratio is applied per tonne of rock, giving m³).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '320,000m3', false, 1), ('B', '420,000m3', true, 2), ('C', '450,000m3', false, 3), ('D', '480,000m3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is artisanal mining?', null, 'Artisanal mining is small-scale mining by individuals or groups using basic hand tools.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A mining method to mine precious metals.', false, 1), ('B', 'A small scale mining using basic hand held tools.', true, 2), ('C', 'A mining method to mine diamonds.', false, 3), ('D', 'A mining method to locate the petroleum.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dimensional stones and floor slabs are usually made from which one of the following rocks type?', null, 'Granite and marble are the main dimension stones for slabs and flooring.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Granite and marble', true, 1), ('B', 'Gypsum and sandstone', false, 2), ('C', 'Limestone and slate', false, 3), ('D', 'Quartzite and dolomite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, which one of the following machines is mostly used to excavate material from mines/quarries?', null, 'Hydraulic excavators are the main excavating machines in Bhutan''s mines and quarries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dozer', false, 1), ('B', 'Pay Loader', false, 2), ('C', 'Dragline excavators', false, 3), ('D', 'Excavator', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The colour of the mineral in powder form is termed as:', null, 'Streak is the colour of a mineral''s powder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colour', false, 1), ('B', 'Cleavage', false, 2), ('C', 'Streak', true, 3), ('D', 'Luster', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The conversion factor of land area from hectare to acre is:', null, '1 hectare = 2.471 acres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.471', true, 1), ('B', '2.147', false, 2), ('C', '2.741', false, 3), ('D', '2.714', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is an igneous rock?', null, 'Granite is a plutonic igneous rock; quartzite and gneiss are metamorphic, limestone sedimentary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gneiss', false, 1), ('B', 'Granite', true, 2), ('C', 'Limestone', false, 3), ('D', 'Quartzite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is a coal seam deposited in a hilly terrain and is having overburden of about 100 m thick. Traces of coal deposit are exposed at the base of the hill. Which of the following mining methods will be most suitable to extract the coal deposit efficiently?', null, 'The seam crops out at the base of the hill, so it can be entered by a horizontal adit, avoiding 100 m of overburden.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incline mining', false, 1), ('B', 'Shaft mining', false, 2), ('C', 'Adit mining', true, 3), ('D', 'Opencast mining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dumper takes 10 minutes to travel from crusher point to working face when empty and 15 minutes to travel the other way around with load. It takes 1 minute to position to get loaded and another minute to position and unload the material at crusher site. If the loader takes 4 minutes to load the dumper, how many trips can it make in a shift of 8 hours?', null, 'Cycle = 10 + 15 + 1 + 1 + 4 = 31 min; 480/31 = 15.5, so 15 complete trips.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 trips', false, 1), ('B', '17 trips', false, 2), ('C', '16 trips', false, 3), ('D', '15 trips', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following, by geological definition, is not a rock?', null, 'Gypsum is a mineral (CaSO4·2H2O); limestone, granite and quartzite are rocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Granite', false, 1), ('B', 'Limestone', false, 2), ('C', 'Quartzite', false, 3), ('D', 'Gypsum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a drilling method to drill blast hole?', null, 'Blast holes are drilled by percussion, rotary or rotary-percussion methods; ''circular'' is not a drilling method.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Circular', true, 1), ('B', 'Rotary Percussion', false, 2), ('C', 'Rotary', false, 3), ('D', 'Percussion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Environment Impact Assessment (EIA) of a proposed mining site is done usually to study which one of the following?', null, 'EIA collects baseline data, predicts impacts and proposes mitigation for each impact.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To see the feasibility of a proposed mining site.', false, 1), ('B', 'To study the environmental condition of a mining site.', false, 2), ('C', 'To find how much the material can be excavated from the proposed mining site.', false, 3), ('D', 'To collect environmental baseline data of the mining site, identify environmental impact and to propose mitigation method for each impact.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Demarcation pillar in a mine plan is a pillar to indicate which one of the following?', null, 'Demarcation pillars mark the boundary of the lease/ mine area.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magazine', false, 1), ('B', 'Mine boundary', true, 2), ('C', 'Mine bench', false, 3), ('D', 'Access road to the mine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mining company has target to excavate 500 MT of ore materials in one day. A Jackhammer takes 10 minutes to make one drill hole. Approximately, how many Jackhammers are required to excavate the targeted quantity of material? Note: A blast hole can excavate 20.8 MT per one blast and as per job routine a blaster has only 2 hours to make the hole in one shift.', null, 'Holes needed = 500/20.8 ≈ 24; one jackhammer drills 120/10 = 12 holes in 2 hours, so about 2 jackhammers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 Jackhammers', true, 1), ('B', '3 Jackhammers', false, 2), ('C', '5 Jackhammers', false, 3), ('D', '1 Jackhammer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is TRUE?', null, 'Bhutan''s mineral wealth is mainly non-metallic (dolomite, limestone, gypsum, quartzite, coal, talc).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhutan is rich in non-metallic mineral deposits', true, 1), ('B', 'Bhutan is rich in metallic mineral deposit', false, 2), ('C', 'Bhutan is rich in precious mineral deposits', false, 3), ('D', 'Bhutan is rich in petroleum deposits.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glass is produced from which one of the following minerals?', null, 'Glass is made mainly from silica (quartz sand), with soda ash and limestone/ dolomite as fluxes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dolomite', false, 1), ('B', 'Gypsum', false, 2), ('C', 'Limestone', false, 3), ('D', 'Quartz', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When some limestone be called as dolomitic limestone?', null, 'Limestone with appreciable magnesium (MgO, from dolomite) is dolomitic limestone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'When limestone has more percentage of calcium carbonate.', false, 1), ('B', 'When limestone has more percentage of iron oxide.', false, 2), ('C', 'When limestone has more percentage of magnesium oxide.', true, 3), ('D', 'When limestone has more percentage of calcium oxide.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Give some of the reasons why all mines/quarries are operated by the open cast mining method in Bhutan. (5 marks)', 'Bhutan''s mined commodities - dolomite, limestone, gypsum, quartzite, stone, sand and small coal deposits - are mostly low-value industrial and construction minerals that occur at or near the surface, often exposed on hill slopes with thin overburden, so the stripping ratio is low. The hilly terrain allows hillside (contour) quarries worked in benches from the top down, with natural drainage and short haul roads; no shafts, hoisting or deep pumping are needed. Open cast mining has much lower capital and operating costs, starts faster, gives higher production and recovery with simple machines such as excavators, breakers and dumpers, and is safer and easier to supervise (no ventilation, roof support or gas problems). Bhutan also has little underground mining expertise, equipment and specific regulation, and for low-value minerals the high cost of underground mining would make projects uneconomic.', null, '[{"point": "Deposits are industrial minerals/ construction materials of low unit value, near the surface or exposed on hill slopes (thin overburden, low stripping ratio)", "marks": 1.5}, {"point": "Hilly terrain allows hillside (contour) quarrying with benches, gravity drainage and easy access; no deep shafts/ hoisting needed", "marks": 1}, {"point": "Lower capital and operating cost, quicker start, higher production and recovery; simpler machinery (excavators, dumpers)", "marks": 1}, {"point": "Safer and easier to supervise; lack of underground expertise, equipment, ventilation/ support skills and regulations; underground would be uneconomic for low-value minerals", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'short_answer', 'Explain the ideal features of a good mining site in Bhutan. (5 marks)', 'A good mining site in Bhutan has: (1) a sufficient, proven reserve of the required quality, fairly uniform, with thin overburden and a low stripping ratio, in competent rock that stands in stable benches; (2) good access - close to a motorable road, the market, industries or the border, with short haul distances, power and water available and enough flat or gently sloping land for the crusher, stockpiles, office, magazine and waste dumps; (3) minimal environmental and social impact - away from settlements, schools, drinking water sources, rivers, religious and cultural sites, protected areas, biological corridors and critical forest, and not on productive farmland, with the support of the local community; (4) safe ground - not in landslide-, flood- or GLOF-prone areas, with natural drainage and suitable sites for dumps; and (5) land and clearances that can be obtained, and conditions that allow progressive reclamation.', null, '[{"point": "Geology: enough proven reserve of required quality/ grade, uniform deposit, thin overburden, low stripping ratio, stable rock", "marks": 1.5}, {"point": "Access and logistics: near road/ market/ border or industry, short haul, power and water available, space for crusher, stockpiles and dumps", "marks": 1}, {"point": "Environment and social: away from settlements, water sources, religious/ cultural sites, protected areas and critical forests; minimal impact on agriculture; community acceptance", "marks": 1.5}, {"point": "Safety and hazards: stable slopes, not in landslide/ flood-prone areas; good drainage; land available/ clearances obtainable; reclamation possible", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'short_answer', 'List down and explain each of the properties of explosives. (5 marks)', 'Strength: the energy or work done by an explosive, expressed as weight strength or bulk (volume) strength, often relative to ANFO. Density: mass per unit volume; it determines how much energy fits in a hole and affects sensitivity. Velocity of detonation (VOD): the speed at which the detonation wave travels through the column (about 2000-7000 m/s); high VOD gives shattering effect for hard rock. Detonation pressure: the pressure in the detonation front, related to density and VOD, important for primers and hard rock. Sensitivity/ sensitiveness: how easily the explosive is initiated (cap-sensitive or needing a booster) and how well detonation passes across gaps; critical diameter is the smallest diameter that sustains detonation. Water resistance: ability to work after exposure to water (ANFO poor; emulsions, slurries good). Stability: ability to stay safe and effective in storage (shelf life). Fume characteristics: amount of toxic gases (CO, NOx) produced, depending on oxygen balance - important for ventilation and health. Safety in handling: resistance to accidental initiation by friction, impact or heat.', null, '[{"point": "Strength (weight/ bulk strength) and density", "marks": 1}, {"point": "Velocity of detonation (VOD) and detonation pressure", "marks": 1}, {"point": "Sensitivity/ sensitiveness (ease of initiation, gap sensitivity) and critical diameter", "marks": 1}, {"point": "Water resistance and stability (shelf life, storage)", "marks": 1}, {"point": "Fume characteristics/ oxygen balance and safety in handling", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'As per MMMA 1995, what are some of the offences while carrying out mining/quarrying in Bhutan? (5 marks)', 'Offences under the Mines and Minerals Management Act include, for example: (1) carrying out exploration, mining or quarrying without a valid permit or lease, or outside the approved lease boundary; (2) violating the terms and conditions of the lease, the approved mine plan/ feasibility study or the environmental and safety conditions, including failing to carry out restoration; (3) failing to pay royalty, mineral rent and other dues, keeping false records or submitting false returns, and removing, selling or transporting minerals illegally; (4) obstructing or refusing information to authorised inspectors, failing to report accidents, and transferring or subletting the lease without approval. Such offences attract fines, suspension or cancellation of the lease, confiscation of minerals and equipment and, for serious cases, prosecution, as set out in the Act and Regulations.', null, '[{"point": "Mining/ quarrying or exploring without a valid lease or permit, or outside the lease area", "marks": 1.5}, {"point": "Violating lease conditions, approved mine plan/ feasibility study, or environmental and safety conditions; not restoring/ reclaiming", "marks": 1.5}, {"point": "Not paying royalty, mineral rent or other dues; false records/ returns; illegal sale or transport of minerals", "marks": 1}, {"point": "Obstructing inspectors, not reporting accidents, transferring the lease without approval", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a mining engineer working for the State Mining Corporation Limited (SMCL). The company intends to operate a stone quarry in the southern belt of the country.

1. What are the processes you will go through to complete formalities of mine lease as required by the Mines and Minerals Management Act, 1995 and the Mines and Minerals Management Regulations, 2022? Briefly describe how you will handle each processing step. (14 marks)', '1. Site identification and exploration: confirm the stone deposit, its quality and reserve through mapping, pitting/ drilling and testing. 2. Application: submit the lease application to the Department of Geology and Mines in the prescribed form with maps, company documents and fees. 3. Site verification: joint field inspection by the department with the Dzongkhag, Gewog and other agencies, and public consultation with nearby communities. 4. Sectoral clearances: local government (Gewog/ Dzongkhag) clearance, land clearance (state land lease), forestry clearance and any others needed (roads, heritage, water). 5. Environmental clearance: prepare the IEE/ EIA with an environmental management plan and obtain clearance from the environmental authority. 6. Final Mine Feasibility Study: prepare the FMFS (reserve, mine design, production, equipment, safety, environment, reclamation, financials) and get it approved. 7. Securities: deposit the Environment Restoration Bond and other dues. 8. Lease agreement: approval by the competent authority and signing of the lease deed; demarcation of the lease boundary with pillars; notice of start of operations. For each step I would prepare complete documents, coordinate with each agency, follow up within the time limits, keep records and respond quickly to queries.', null, '[{"point": "Identify the site/ deposit; exploration and reserve assessment; application to the Department of Geology and Mines in the prescribed form with fees", "marks": 3}, {"point": "Site verification/ joint inspection; public consultation and local government (Gewog/ Dzongkhag) clearance; land and forestry clearances", "marks": 3}, {"point": "Environmental assessment (IEE/ EIA as required) and environmental clearance", "marks": 2}, {"point": "Final Mine Feasibility Study (FMFS)/ mine plan prepared and approved; deposit of Environment Restoration Bond and other securities", "marks": 3}, {"point": "Approval and signing of the lease agreement; boundary demarcation (pillars); permission to start operations; how each step is handled (documents, coordination, timelines)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a mining engineer working for the State Mining Corporation Limited (SMCL). The company intends to operate a stone quarry in the southern belt of the country.

2. The site was assessed to be feasible for operation, sought all the required clearances and has got the following details: tentative lease area of the quarry is 42 acres; mineable reserve of the quartzite deposit is 3 million MT; average thickness of overburden is 10 m distributed over an area of 300 x 100 m²; the site was accessible by a farm road till its base and an additional access road of 1 km is required to be constructed to reach the top of the deposit; the proposed site is a gently sloping protruding ridge with dry depression on both the sides. Now SMCL intends to operate the quarry and export the construction material as ballast for the North-Eastern Frontier Railway lines in India. Therefore, prepare a tentative Plan/ Final Mine Feasibility Study (FMFS) report of the proposed site: how would you go about the operation of the proposed quarry to produce ballast material? (18 marks)', 'Introduction: SMCL''s quartzite quarry in southern Bhutan on a 42-acre lease, to supply railway ballast to the Northeast Frontier Railway. Geology and reserve: mineable reserve 3 million t of hard quartzite; overburden 10 m x 300 m x 100 m = 300 000 m³ (about 600 000 t at an assumed density of 2.0), giving a stripping ratio of about 0.1 m³ of overburden per tonne of rock. Mining method: open cast, top-down benching on the protruding ridge after building the 1 km access road to the top; remove and stockpile topsoil, strip overburden to the dump, then develop benches 6-10 m high with 60-70° faces and berms; drill holes (e.g. 76-115 mm) with compressor or crawler drills, blast with designed burden, spacing and stemming using delays to control fly rock and vibration, load with hydraulic excavators and haul with dumpers to the crusher. Production (assumed): about 300 000 t/year, giving a mine life of about 10 years; working one or two shifts, about 300 days a year. Processing: primary jaw and secondary cone crushers with screens to produce ballast meeting the railway specification (hard, durable, angular, cubical stone, typically 25-65 mm, tested for aggregate impact value, abrasion, water absorption and flakiness); fines sold as aggregate/ sand. Equipment and manpower: drills, excavators, dumpers, wheel loader, crusher plant, water tanker; mine manager, blaster, operators, mechanics, safety officer. Infrastructure: access road and ramps, crusher, stockpiles, weighbridge, magazine, office, workshop, water and power. Transport: trucks to the railway siding/ border point with export documentation. Environment and safety: dust suppression, noise and vibration control, drainage and settling ponds, stable dumps, ERB, progressive reclamation and closure plan; safety rules, PPE, blasting procedures and training; CSR for local communities. Financials: capital cost, operating cost per tonne, royalty and rent, selling price, cash flow, NPV, IRR, payback and break-even to show viability.', null, '[{"point": "Introduction, location/ access, geology and reserve (3 Mt quartzite); OB 10 x 300 x 100 = 300 000 m³; stripping ratio ≈ 0.1 m³/t", "marks": 3}, {"point": "Mining method: open cast, top-down benches (e.g. 6-10 m high, 60-70° face), 1 km access road and ramps; drilling (e.g. 76-115 mm), blasting design, loading by excavator, haulage by dumpers", "marks": 4}, {"point": "Production plan and mine life (e.g. 300 000 t/yr → 10 years), equipment and manpower; crushing and screening to ballast specification (size ~25-65 mm, hard, angular, cubical; impact/ abrasion tests)", "marks": 4}, {"point": "Infrastructure: crusher, stockpiles, magazine, office, weighbridge, water, power; transport to railway/ border", "marks": 2}, {"point": "Environment, safety and social: dust, noise, vibration, drainage, dumps, ERB, progressive reclamation; safety plan; CSR", "marks": 3}, {"point": "Financial analysis: capital and operating cost, royalty, revenue, NPV/ IRR, break-even", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 18,
    1944, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 11.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a mining engineer working for the State Mining Corporation Limited (SMCL). The company intends to operate a stone quarry in the southern belt of the country.

3. Assume a suitable place as dump yard (ideal dump yard) and illustrate the dumping design with an appropriate diagram. Explain why you have chosen such a location. (5 marks)', 'Location: one of the dry depressions on the side of the ridge, close to the working area (short haul), away from the deposit so it does not sterilise reserves, on stable ground without springs or streams, and not upslope of settlements, roads, farms or water sources, so a dump failure would not cause damage. Design (diagram): plan and section of the depression with a toe retaining wall or gabion wall at the downslope end; topsoil stripped and stored separately; the dump built bottom-up in compacted lifts of about 5-10 m with benches/ berms, giving an overall slope of about 26-28° (or flatter); catch drains around the dump and on each berm leading to a settling pond; the top and berms revegetated progressively. This choice keeps the dump stable, contained and drained, reduces erosion and siltation, and makes reclamation easier.', null, '[{"point": "Location: one of the dry depressions beside the ridge, close to the pit, on stable ground, no stream/ spring, not upslope of houses, roads or farms, not on the deposit", "marks": 2}, {"point": "Design and diagram: topsoil removed, toe wall/ gabion, dump built in lifts/ terraces (e.g. 5-10 m) with berms, overall slope about 26-28° or flatter, drains around and on berms, settling pond, revegetation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case1', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Assume that you are a mining engineer working for the State Mining Corporation Limited (SMCL). The company intends to operate a stone quarry in the southern belt of the country.

4. Calculate the tentative Environmental Restoration Bond (ERB) fund required to be deposited using the approved formula Ax + By + Cz and also making your own assumptions. (8 marks)', 'Formula: ERB = Ax + By + Cz, where (as assumed here) A = area to be disturbed in acres and x = restoration cost per acre; B = volume of overburden/ waste to be handled in m³ and y = rate per m³; C = length of access road in km and z = restoration cost per km. Assumptions: A = 42 acres, x = Nu 50 000 per acre; B = 300 000 m³ (10 m x 300 m x 100 m), y = Nu 10 per m³; C = 1 km, z = Nu 500 000 per km. Calculation: Ax = 42 x 50 000 = Nu 2 100 000; By = 300 000 x 10 = Nu 3 000 000; Cz = 1 x 500 000 = Nu 500 000. ERB = Nu 5 600 000 (Nu 5.6 million). It is deposited with the government (cash, fixed deposit or bank guarantee) before operations, as prescribed, and released after satisfactory restoration.', null, '[{"point": "Formula terms stated: e.g. A = area to be disturbed (acres) x rate x; B = volume of overburden/ waste (m³) x rate y; C = length of road or other disturbed feature x rate z (as in the regulations)", "marks": 3}, {"point": "Assumptions stated clearly (area, OB volume, road length, rates)", "marks": 2}, {"point": "Correct calculation and total with units; payment/ refund noted", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case1', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios.

1. One of the proponents of the mine did not understand the ad valorem system of royalty payment put forth by the government. Explain how you will make him understand the ad valorem royalty system. (7 marks)', 'I would explain that ''ad valorem'' means ''according to value'': instead of a fixed amount per tonne (specific royalty), the royalty is a percentage of the value of the mineral sold. Royalty = rate (%) x value per tonne (the sale/ export price shown on the invoice or a reference price set by the government) x quantity sold. Example: if the rate were 10% and he exported 1000 t at Nu 2000 per tonne, the value would be Nu 2 000 000 and the royalty Nu 200 000; if the price rose to Nu 2500, the royalty would rise to Nu 250 000. He must keep invoices and export documents and pay as prescribed. The system is fair because the payment rises and falls with market prices, and it lets the state share in higher values. (The rate in the example is illustrative; the actual rates are set in the rules.)', null, '[{"point": "Meaning: royalty as a percentage of the value (price) of the mineral, not a fixed amount per tonne", "marks": 2}, {"point": "How it is calculated and paid: rate (%) x value (sale/ export price or reference price) x quantity; documents/ invoices; when and where paid", "marks": 3}, {"point": "Simple example and comparison with specific royalty; why the government uses it (revenue follows market price)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios.

2. Explain why underground mining is not possible or not done in Bhutan. (8 marks)', 'Underground mining is technically possible but is not done because: (1) Bhutan''s deposits (dolomite, limestone, gypsum, quartzite, stone) are low-value bulk minerals that outcrop on hill slopes with little overburden, so open cast quarrying is far cheaper and recovers more of the deposit; (2) underground mining needs high capital and operating costs - shafts or adits, ventilation, roof support, hoisting, pumping and lighting - that these minerals cannot pay for; (3) the young, highly fractured and weathered Himalayan rocks, active faults, high seismicity and heavy rainfall with groundwater make underground openings unstable and dangerous; (4) Bhutan lacks trained underground miners, mine engineers and rescue services, equipment and detailed underground safety regulations; and (5) the small domestic market and limited high-value deposits do not justify the investment.', null, '[{"point": "Deposits are near-surface, low-value industrial minerals; open cast is cheaper and recovers more", "marks": 3}, {"point": "High capital/ operating cost, need for ventilation, support, hoisting, pumping; young, fractured, weak Himalayan rocks, high seismicity and groundwater make underground workings risky", "marks": 3}, {"point": "Lack of skilled manpower, equipment, experience and specific underground regulations; small market", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios.

3. As per MMMA 1995, what are the different types of offences and write down the penalties for each? (10 marks)', 'Types of offences and penalties (in general terms, as provided in the Act and Regulations): (1) unauthorised exploration, mining or quarrying without a permit or lease, or outside the lease boundary - stop-work order, confiscation of the mineral, equipment and vehicles, fines and prosecution; (2) violation of lease terms, the approved mine plan or environmental and safety conditions - warning and fine, suspension and, if repeated, cancellation of the lease and forfeiture of the Environment Restoration Bond; (3) non-payment or late payment of royalty, mineral rent and other dues, or false returns and records - recovery of the dues with penalty or interest, fines and possible cancellation; (4) illegal sale or transport of minerals - confiscation and fines; (5) obstructing inspectors or refusing information, and failure to report accidents - fines and prosecution; (6) failure to restore the land - forfeiture of the bond and the cost of restoration recovered from the lessee. The exact amounts are fixed in the Act and Regulations.', null, '[{"point": "Offences: mining/ exploring without a lease/ permit or outside the area; violation of lease terms, mine plan, environmental/ safety conditions; non-payment of royalty/ rent; false records; illegal sale/ transport; obstruction of inspectors; failure to restore", "marks": 5}, {"point": "Penalties: fines (as prescribed), suspension or cancellation of the lease/ permit, forfeiture of ERB/ securities, confiscation of minerals, equipment and vehicles, recovery of dues with penalty, prosecution/ imprisonment for serious offences", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios.

4. What is a Mine Restoration Plan and what information should be included in it? (10 marks)', 'A Mine Restoration (Reclamation) Plan is the lessee''s plan for returning land disturbed by mining to a safe, stable and productive condition, progressively during operations and fully at closure; it is part of the feasibility study and environmental management plan and is secured by the Environment Restoration Bond. It should include: baseline conditions before mining (land use, vegetation, soil, drainage, wildlife, community use); maps of areas to be disturbed in each phase (pit, dumps, roads, plant); topsoil stripping, storage and reuse; backfilling and re-grading of pits and benches; stabilisation of slopes and dumps; surface drainage, sediment control and protection of streams; revegetation - plant species (native), methods, plantation density and after-care; rehabilitation of dumps, roads and buildings; proposed final land use; a time schedule linked to mining progress; cost estimates; monitoring indicators and maintenance; responsibilities; and closure and post-closure measures.', null, '[{"point": "Definition: plan to restore/ reclaim land disturbed by mining progressively and at closure to a safe, stable, productive state; part of FMFS/ EMP; linked to ERB", "marks": 3}, {"point": "Contents: baseline (land use, vegetation, soil, drainage), areas and phases to be disturbed, topsoil management, backfilling/ re-grading, slope stabilisation, drainage, revegetation species and methods, dump rehabilitation, final land use, schedule, costs, monitoring and maintenance, responsibilities, closure and post-closure, ERB", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case2', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'passage', 'CASE II
You are a Mining Engineer working with the Department of Geology and Mines. Answer the following scenarios.

5. Explain your job responsibilities if you are selected through this exam to work with the Department of Geology & Mines. (10 marks)', 'As a mining engineer in the Department of Geology and Mines my responsibilities would be: process applications for exploration permits and mining leases - site verification, joint inspections and review of feasibility studies and mine plans; inspect and monitor mines and quarries for compliance with approved plans, safety, blasting and environmental conditions, and issue notices and enforcement action; assess and collect royalty and mineral rent, verify production and dispatch records, and manage Environment Restoration Bonds and closure; investigate accidents and illegal mining; advise lessees and state enterprises on mine planning, slope stability, blasting, safety and reclamation; contribute to mineral policy, regulations, standards and guidelines; maintain mining data, maps and GIS databases; coordinate with Dzongkhags, environmental and forest agencies and communities; raise awareness on safe and responsible mining; and serve with integrity, impartiality and professional skill in the public interest.', null, '[{"point": "Regulatory: processing lease/ permit applications, site verification, reviewing FMFS/ mine plans, inspections and monitoring of mines for compliance (safety, environment, approved plans)", "marks": 4}, {"point": "Revenue and records: royalty/ rent assessment and collection, production records, ERB; enforcement against illegal mining, accident investigation", "marks": 3}, {"point": "Development and service: mine planning advice, technical support to SMCL/ lessees, policy and regulation inputs, data/ GIS, public awareness, coordination with agencies, professional conduct", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law (MMMA 1995/ MMMR 2022 or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Mining", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2022-case2', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Limestone used for making white cement must be especially low in', null, 'Iron and manganese oxides colour cement grey; white cement needs very pure, low-iron limestone and clay.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'carbon dioxide', false, 1), ('B', 'calcium oxide', false, 2), ('C', 'iron oxide (and manganese)', true, 3), ('D', 'calcium carbonate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bench 200 m long, 5 m wide and 5 m high is completely blasted. If the specific gravity of the rock is 2.6, the quantity of rock is about', null, 'Volume = 200 x 5 x 5 = 5000 m³; tonnage = 5000 x 2.6 = 13 000 MT.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '26 000 MT', false, 1), ('B', '13 000 MT', true, 2), ('C', '5000 MT', false, 3), ('D', '12 500 MT', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Immediately before firing a blast, the blaster must make sure that', null, 'Clearing the danger zone, posting guards and sounding warnings prevent injuries from fly rock and blast effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'all people have left the danger zone, guards are posted and warning signals are given', true, 1), ('B', 'stemming is removed from the holes', false, 2), ('C', 'the excavator is parked next to the face', false, 3), ('D', 'the explosives magazine is open', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In longwall mining, the roof behind the advancing face (the goaf) is usually', null, 'Powered supports protect the face; behind them the roof is allowed to collapse into the goaf.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'filled with water', false, 1), ('B', 'left open for ventilation', false, 2), ('C', 'supported permanently by large pillars', false, 3), ('D', 'allowed to cave in a controlled way', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For loaded dump trucks, the sustained gradient of an open-pit haul road is generally kept to about', null, 'About 8-10% (roughly 1 in 10 to 1 in 12) balances truck speed, safety, fuel use and road length.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1-2%', false, 1), ('B', '25-30%', false, 2), ('C', '8-10%', true, 3), ('D', '40-50%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Topsoil removed at the start of a surface mine should be', null, 'Topsoil is a scarce resource for revegetation, so it is stored separately (and protected) for restoration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dumped into the nearest stream', false, 1), ('B', 'stockpiled separately and reused for reclamation', true, 2), ('C', 'mixed with overburden in the waste dump', false, 3), ('D', 'burnt to remove roots', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A quarry removes 60 000 m³ of overburden to extract 20 000 m³ of stone. The stripping ratio (waste : ore, by volume) is', null, '60 000 / 20 000 = 3, i.e. 3 : 1 (waste to ore).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3 : 1', true, 1), ('B', '4 : 1', false, 2), ('C', '2 : 1', false, 3), ('D', '1 : 3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What factors must be considered when designing a haul road for an open-cast mine or quarry? (5 marks)', 'Width: for two-way traffic the running width should be at least about 3.5-4 times the width of the largest truck (about 2-3 times for one-way), with extra width on curves and passing bays. Gradient: sustained grades are kept to about 8-10% for loaded trucks, with shorter, gentler sections at curves, intersections and the loading and dumping points. Alignment and safety: adequate curve radius and superelevation, good sight distance, safety berms (windrows) at least half the height of the largest wheel along open edges, escape lanes or arrester beds on long downgrades, clear signs, speed limits and separation of light vehicles. Construction: a strong, well-compacted sub-base and a durable wearing course of crushed rock to carry heavy axle loads. Drainage: a cross-fall of about 2-3% and side drains with culverts so water does not soften the road, which is critical in Bhutan''s monsoon. Maintenance and environment: regular grading, repair of potholes and spillage, and water spraying to control dust.', null, '[{"point": "Width: at least 3-4 times the widest truck for two-way traffic; curves and passing bays", "marks": 1}, {"point": "Gradient: sustained about 8-10% maximum; gentler on curves and near intersections", "marks": 1}, {"point": "Safety: safety berm/ windrow at least half the wheel height on open edges, sight distance, curve radius and superelevation, signs, escape lanes", "marks": 1.5}, {"point": "Construction and maintenance: well-compacted sub-base and wearing course, cross-fall (2-3%) and side drains, dust suppression, regular grading", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
commit;
